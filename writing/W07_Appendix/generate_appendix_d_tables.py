#!/usr/bin/env python3
"""Generate and verify the merged, rounded LaTeX tables for Appendix D.

Sources:
- Interior MAD/MCIW (D.1):
  * 6-decimal printed values from engineering/E14_Inner_Rerun/out/{vs,s}_int_{mad,mciw}.tex
    (verified identical to pre-rewrite paper/sections/appendix_simulations.tex).
  * Unrounded Bayesian-PMALA values cross-checked against
    engineering/E14_Inner_Rerun/out/pmala_old_vs_new.csv (column `new`).
  * Rounded half-up to 4 decimal places using decimal.Decimal.
- Extreme upper-quantile crossing counts (D.2):
  * Unrounded source CSVs:
    experiments/extreme_quantiles/tables_20261008/crossings_{neighbor,all}_{VS,S}.csv
    cross-checked against experiments/extreme_quantiles/tables_20261008/summary_all_methods.csv
    (all n_seeds == 100, so every crossing average is exact to 2 decimal places)
    and Bayesian-PMALA rows cross-checked against
    engineering/E15_Extreme_Individual/published_values.csv.
  * Every source value is verified to reproduce the pre-rewrite 2-decimal printed value
    before rounding half-up to 1 decimal place.
"""

from __future__ import annotations

import argparse
import csv
import re
import subprocess
from decimal import Decimal, ROUND_HALF_UP
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
E14_DIR = ROOT / "engineering" / "E14_Inner_Rerun" / "out"
EXT_DIR = ROOT / "experiments" / "extreme_quantiles" / "tables_20261008"
E15_PUB = ROOT / "engineering" / "E15_Extreme_Individual" / "published_values.csv"
APP_D_PATH = ROOT / "paper" / "sections" / "appendix_simulations.tex"

NOISES_ORDER = [("Beta", "Beta"), ("Mixed normal", "Mixed"), ("Gaussian", "Normal")]
METHODS_ORDER = [
    "Onizuka (Laplace)",
    "Onizuka (Horseshoe)",
    "Bayesian-PMALA",
    "ADMM",
]
INT_LEVELS = ["0.05", "0.25", "0.50", "0.75", "0.95"]
EXT_LEVELS = ["0.96", "0.97", "0.98", "0.99"]

D4 = Decimal("0.0001")
D6 = Decimal("0.000001")
D2 = Decimal("0.01")
D1 = Decimal("0.1")


def round_half_up(val: Decimal, quant: Decimal) -> str:
    return str(val.quantize(quant, rounding=ROUND_HALF_UP))


def parse_e14_tex(path: Path) -> dict[tuple[str, str], list[str]]:
    """Parse an E14 6-decimal table .tex into {(noise_label, method): [v1..v5]}."""
    text = path.read_text()
    data: dict[tuple[str, str], list[str]] = {}
    current_noise: str | None = None
    for raw_line in text.splitlines():
        line = raw_line.strip()
        m_hdr = re.match(r"^(Beta|Mixed normal|Gaussian)\s*&", line)
        if m_hdr:
            current_noise = m_hdr.group(1)
            continue
        m_row = re.match(
            r"^(Onizuka \(Laplace\)|Onizuka \(Horseshoe\)|Bayesian-PMALA|ADMM)\s*&(.+)\\\\$",
            line,
        )
        if m_row:
            assert current_noise is not None, f"Row before noise header in {path}"
            method = m_row.group(1)
            vals = [v.strip() for v in m_row.group(2).split("&")]
            assert len(vals) == 5, f"Expected 5 values in {path}: {line}"
            data[(current_noise, method)] = vals
    return data


def load_pmala_unrounded() -> dict[tuple[str, str, str, str], Decimal]:
    """Load unrounded Bayesian-PMALA interior metrics from E14 pmala_old_vs_new.csv."""
    out: dict[tuple[str, str, str, str], Decimal] = {}
    with (E14_DIR / "pmala_old_vs_new.csv").open() as f:
        for row in csv.DictReader(f):
            if row["metric"] not in ("MAD", "MCIW"):
                continue
            tau_str = f"{Decimal(row['tau']):.2f}"
            out[(row["signal"], row["noise"], row["metric"], tau_str)] = Decimal(row["new"])
    return out


def parse_pre_rewrite_crossings(git_rev: str = "5f69f10") -> dict[tuple[str, str, str, str], list[str]]:
    """Read pre-rewrite 2-decimal crossing values from git history for verification."""
    try:
        text = subprocess.check_output(
            ["git", "show", f"{git_rev}:paper/sections/appendix_simulations.tex"],
            cwd=ROOT,
            text=True,
        )
    except subprocess.CalledProcessError:
        return {}

    specs = [
        ("tab:vs_ext_upper_cross_nb", "VS", "neighbor"),
        ("tab:s_ext_upper_cross_nb", "S", "neighbor"),
        ("tab:vs_ext_upper_cross_all", "VS", "all"),
        ("tab:s_ext_upper_cross_all", "S", "all"),
    ]
    out: dict[tuple[str, str, str, str], list[str]] = {}
    for label, sig, kind in specs:
        m_tab = re.search(r"\\label\{" + re.escape(label) + r"\}(.*?)\\end\{table\}", text, re.S)
        assert m_tab is not None, f"Could not find {label} in {git_rev}"
        current_noise: str | None = None
        for raw_line in m_tab.group(1).splitlines():
            line = raw_line.strip()
            m_hdr = re.match(r"^(Beta|Mixed normal|Gaussian)\s*&", line)
            if m_hdr:
                current_noise = m_hdr.group(1)
                continue
            m_row = re.match(
                r"^(Onizuka \(Laplace\)|Onizuka \(Horseshoe\)|Bayesian-PMALA|ADMM|Joint sampler \(non-crossing\))\s*&(.+)\\\\$",
                line,
            )
            if m_row:
                assert current_noise is not None
                method = m_row.group(1)
                vals = [v.strip() for v in m_row.group(2).split("&")]
                assert len(vals) == 4
                out[(sig, kind, current_noise, method)] = vals
    return out


def load_crossing_csv(path: Path) -> dict[tuple[str, str], list[Decimal]]:
    """Load crossings_{neighbor,all}_{VS,S}.csv into {(csv_noise, method): [d1..d4]}."""
    out: dict[tuple[str, str], list[Decimal]] = {}
    with path.open() as f:
        for row in csv.DictReader(f):
            out[(row["noise"], row["method"])] = [Decimal(row[lvl]) for lvl in EXT_LEVELS]
    return out


def verify_and_build_interior(signal: str) -> tuple[str, list[str]]:
    """Build merged MAD + MCIW LaTeX table for signal ('VS' or 'S')."""
    sig_lower = signal.lower()
    mad = parse_e14_tex(E14_DIR / f"{sig_lower}_int_mad.tex")
    mciw = parse_e14_tex(E14_DIR / f"{sig_lower}_int_mciw.tex")
    pmala_raw = load_pmala_unrounded()

    ties: list[str] = []
    rounded_mad: dict[tuple[str, str], list[Decimal]] = {}
    rounded_mciw: dict[tuple[str, str], list[Decimal]] = {}

    body_lines: list[str] = []
    for idx_n, (noise_tex, noise_csv) in enumerate(NOISES_ORDER):
        if idx_n > 0:
            body_lines.append(r"\addlinespace[3pt]")
        body_lines.append(rf"\multicolumn{{11}}{{@{{}}l}}{{\textit{{{noise_tex}}}}} \\")
        for method in METHODS_ORDER:
            mad_cells: list[str] = []
            mciw_cells: list[str] = []

            for i, tau in enumerate(INT_LEVELS):
                s_mad = mad[(noise_tex, method)][i]
                d_mad = Decimal(s_mad)
                if method == "Bayesian-PMALA":
                    raw = pmala_raw[(signal, noise_csv, "MAD", tau)]
                    assert round_half_up(raw, D6) == s_mad, (
                        f"PMALA MAD 6dp mismatch {signal} {noise_tex} {tau}: {raw} vs {s_mad}"
                    )
                    r4 = round_half_up(raw, D4)
                    assert r4 == round_half_up(d_mad, D4), (
                        f"PMALA MAD raw->4dp vs 6dp->4dp mismatch: {raw}"
                    )
                else:
                    r4 = round_half_up(d_mad, D4)
                    if s_mad.endswith("50"):
                        ties.append(
                            f"{signal} MAD | {noise_tex} | {method} | tau={tau}: "
                            f"{s_mad} -> {r4} (printed 6-decimal tie; no unrounded CSV in repo)"
                        )
                mad_cells.append(r4)

            rounded_mad[(noise_tex, method)] = [Decimal(x) for x in mad_cells]

            if method == "ADMM":
                mciw_cells = ["--"] * 5
            else:
                for i, tau in enumerate(INT_LEVELS):
                    s_mciw = mciw[(noise_tex, method)][i]
                    d_mciw = Decimal(s_mciw)
                    if method == "Bayesian-PMALA":
                        raw = pmala_raw[(signal, noise_csv, "MCIW", tau)]
                        assert round_half_up(raw, D6) == s_mciw, (
                            f"PMALA MCIW 6dp mismatch {signal} {noise_tex} {tau}: {raw} vs {s_mciw}"
                        )
                        r4 = round_half_up(raw, D4)
                        assert r4 == round_half_up(d_mciw, D4), (
                            f"PMALA MCIW raw->4dp vs 6dp->4dp mismatch: {raw}"
                        )
                    else:
                        r4 = round_half_up(d_mciw, D4)
                        if s_mciw.endswith("50"):
                            ties.append(
                                f"{signal} MCIW | {noise_tex} | {method} | tau={tau}: "
                                f"{s_mciw} -> {r4} (printed 6-decimal tie; no unrounded CSV in repo)"
                            )
                    mciw_cells.append(r4)
                rounded_mciw[(noise_tex, method)] = [Decimal(x) for x in mciw_cells]

            row_str = f"{method} & " + " & ".join(mad_cells + mciw_cells) + r" \\"
            body_lines.append(row_str)

    # Verify prose findings on the rounded 4-decimal numbers
    for noise_tex, _ in NOISES_ORDER:
        for i in range(5):
            pm_w = rounded_mciw[(noise_tex, "Bayesian-PMALA")][i]
            lap_w = rounded_mciw[(noise_tex, "Onizuka (Laplace)")][i]
            hs_w = rounded_mciw[(noise_tex, "Onizuka (Horseshoe)")][i]
            assert pm_w < lap_w and pm_w < hs_w, (
                f"MCIW claim violated for {signal} {noise_tex} idx={i}: {pm_w} vs {lap_w}, {hs_w}"
            )
            if signal == "S":
                pm_m = rounded_mad[(noise_tex, "Bayesian-PMALA")][i]
                lap_m = rounded_mad[(noise_tex, "Onizuka (Laplace)")][i]
                hs_m = rounded_mad[(noise_tex, "Onizuka (Horseshoe)")][i]
                assert pm_m < lap_m and pm_m < hs_m, (
                    f"S MAD claim violated for {noise_tex} idx={i}: {pm_m} vs {lap_m}, {hs_m}"
                )

    label = f"tab:{sig_lower}_int_mad_mciw"
    lines = [
        r"\begin{table}[htbp]",
        r"\centering",
        r"\footnotesize",
        r"\renewcommand{\arraystretch}{0.88}",
        r"\setlength{\tabcolsep}{3.5pt}",
        rf"\caption{{Interior-quantile MAD and MCIW for the {signal} signal (ADMM unavailable, --).}}",
        rf"\label{{{label}}}",
        r"\begin{tabular}{@{}lrrrrrrrrrr@{}}",
        r"\toprule",
        r" & \multicolumn{5}{c}{MAD} & \multicolumn{5}{c}{MCIW} \\",
        r"\cmidrule(lr){2-6}\cmidrule(l){7-11}",
        r"Method & $0.05$ & $0.25$ & $0.50$ & $0.75$ & $0.95$ & $0.05$ & $0.25$ & $0.50$ & $0.75$ & $0.95$ \\",
        r"\midrule",
        *body_lines,
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ]
    return "\n".join(lines), ties


def verify_and_build_crossings(
    signal: str, pre_rewrite: dict[tuple[str, str, str, str], list[str]]
) -> tuple[str, list[str]]:
    """Build merged Neighboring + All-other crossings LaTeX table for signal ('VS' or 'S')."""
    nb = load_crossing_csv(EXT_DIR / f"crossings_neighbor_{signal}.csv")
    al = load_crossing_csv(EXT_DIR / f"crossings_all_{signal}.csv")

    # Cross-check against summary_all_methods.csv and E15 published_values.csv
    summary: dict[tuple[str, str, str], tuple[int, Decimal, Decimal]] = {}
    with (EXT_DIR / "summary_all_methods.csv").open() as f:
        for row in csv.DictReader(f):
            if row["baseline"] != signal:
                continue
            tau_str = f"{Decimal(row['tau']):.2f}"
            n_seeds = int(row["n_seeds"])
            assert n_seeds == 100, f"Unexpected n_seeds={n_seeds} in summary_all_methods.csv"
            summary[(row["noise"], row["label"], tau_str)] = (
                n_seeds,
                Decimal(row["mean_crossings_neighbor"]),
                Decimal(row["mean_crossings_all"]),
            )

    e15_pub: dict[tuple[str, str, str], Decimal] = {}
    with E15_PUB.open() as f:
        for row in csv.DictReader(f):
            if row["signal"] != signal or row["metric"] not in ("cross_nb", "cross_all"):
                continue
            tau_str = f"{Decimal(row['tau']):.2f}"
            assert int(row["n_seeds"]) == 100
            e15_pub[(row["noise"], row["metric"], tau_str)] = Decimal(row["source_value"])

    # Verify Joint sampler is strictly zero everywhere
    for _, noise_csv in NOISES_ORDER:
        for vals in (
            nb[(noise_csv, "Joint sampler (non-crossing)")],
            al[(noise_csv, "Joint sampler (non-crossing)")],
        ):
            assert all(v == 0 for v in vals), f"Nonzero joint crossing in {signal} {noise_csv}"

    exact_half_ties: list[str] = []
    body_lines: list[str] = []
    for idx_n, (noise_tex, noise_csv) in enumerate(NOISES_ORDER):
        if idx_n > 0:
            body_lines.append(r"\addlinespace[3pt]")
        body_lines.append(rf"\multicolumn{{9}}{{@{{}}l}}{{\textit{{{noise_tex}}}}} \\")
        for method in METHODS_ORDER:
            nb_vals = nb[(noise_csv, method)]
            al_vals = al[(noise_csv, method)]
            nb_cells: list[str] = []
            al_cells: list[str] = []

            for i, tau in enumerate(EXT_LEVELS):
                v_nb = nb_vals[i]
                v_al = al_vals[i]
                _, sum_nb, sum_al = summary[(noise_csv, method, tau)]
                assert v_nb == sum_nb and v_al == sum_al, (
                    f"CSV vs summary mismatch {signal} {noise_csv} {method} {tau}"
                )
                if method == "Bayesian-PMALA":
                    assert v_nb == e15_pub[(noise_csv, "cross_nb", tau)]
                    assert v_al == e15_pub[(noise_csv, "cross_all", tau)]

                # Verify reproduction of pre-rewrite 2-decimal printed value
                s2_nb = round_half_up(v_nb, D2)
                s2_al = round_half_up(v_al, D2)
                if pre_rewrite:
                    assert pre_rewrite[(signal, "neighbor", noise_tex, method)][i] == s2_nb, (
                        f"Pre-rewrite neighbor mismatch {signal} {noise_tex} {method} {tau}: "
                        f"{pre_rewrite[(signal, 'neighbor', noise_tex, method)][i]} vs {s2_nb}"
                    )
                    assert pre_rewrite[(signal, "all", noise_tex, method)][i] == s2_al, (
                        f"Pre-rewrite all mismatch {signal} {noise_tex} {method} {tau}: "
                        f"{pre_rewrite[(signal, 'all', noise_tex, method)][i]} vs {s2_al}"
                    )

                r1_nb = round_half_up(v_nb, D1)
                r1_al = round_half_up(v_al, D1)
                if s2_nb.endswith("5"):
                    exact_half_ties.append(
                        f"{signal} Neighboring | {noise_tex} | {method} | tau={tau}: "
                        f"{s2_nb} (exact over 100 seeds) -> {r1_nb}"
                    )
                if s2_al.endswith("5"):
                    exact_half_ties.append(
                        f"{signal} All other | {noise_tex} | {method} | tau={tau}: "
                        f"{s2_al} (exact over 100 seeds) -> {r1_al}"
                    )
                nb_cells.append(r1_nb)
                al_cells.append(r1_al)

            row_str = f"{method} & " + " & ".join(nb_cells + al_cells) + r" \\"
            body_lines.append(row_str)

    sig_lower = signal.lower()
    label = f"tab:{sig_lower}_ext_upper_cross"
    lines = [
        r"\begin{table}[htbp]",
        r"\centering",
        r"\footnotesize",
        r"\renewcommand{\arraystretch}{0.88}",
        r"\setlength{\tabcolsep}{5pt}",
        rf"\caption{{Average crossing counts at extreme upper quantiles for the {signal} signal. The joint sampler has zero crossings in every cell.}}",
        rf"\label{{{label}}}",
        r"\begin{tabular}{@{}lrrrrrrrr@{}}",
        r"\toprule",
        r" & \multicolumn{4}{c}{Neighboring levels} & \multicolumn{4}{c}{All other levels} \\",
        r"\cmidrule(lr){2-5}\cmidrule(l){6-9}",
        r"Method & $0.96$ & $0.97$ & $0.98$ & $0.99$ & $0.96$ & $0.97$ & $0.98$ & $0.99$ \\",
        r"\midrule",
        *body_lines,
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ]
    return "\n".join(lines), exact_half_ties


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="Verify that all four generated table blocks appear verbatim in appendix_simulations.tex.",
    )
    args = parser.parse_args()

    pre_rewrite = parse_pre_rewrite_crossings()
    assert pre_rewrite, "Failed to load pre-rewrite crossing tables from git rev 5f69f10"

    t_vs_int, ties_vs_int = verify_and_build_interior("VS")
    t_s_int, ties_s_int = verify_and_build_interior("S")
    t_vs_ext, ties_vs_ext = verify_and_build_crossings("VS", pre_rewrite)
    t_s_ext, ties_s_ext = verify_and_build_crossings("S", pre_rewrite)

    tables = [t_vs_int, t_s_int, t_vs_ext, t_s_ext]

    if args.check:
        tex = APP_D_PATH.read_text()
        for idx, blk in enumerate(tables, 1):
            assert blk in tex, f"Generated table block #{idx} not found verbatim in {APP_D_PATH}"
        print("OK: all 4 generated table blocks match paper/sections/appendix_simulations.tex verbatim.")
        return

    print("=== PRINTED-TIE ROUNDINGS (MAD/MCIW, 6dp '...50' -> 4dp, half-up) ===")
    for item in ties_vs_int + ties_s_int:
        print(" ", item)
    print(f"Total MAD/MCIW printed ties: {len(ties_vs_int) + len(ties_s_int)}")

    print("\n=== EXACT HALF-TIES (CROSSINGS, integer mean over n_seeds=100 ending in '.x5' -> 1dp, half-up) ===")
    for item in ties_vs_ext + ties_s_ext:
        print(" ", item)
    print(f"Total exact half-ties in crossings: {len(ties_vs_ext) + len(ties_s_ext)}")

    print("\n=== GENERATED LATEX TABLES ===\n")
    for blk in tables:
        print(blk)
        print()


if __name__ == "__main__":
    main()
