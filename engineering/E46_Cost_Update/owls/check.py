"""Independent check using only compact Owls outputs and the standard library."""
from csv import DictReader
from math import isclose
from pathlib import Path
from statistics import median

root = Path(__file__).resolve().parent


def rows(name):
    with (root / f"{name}.csv").open() as stream:
        return list(DictReader(stream))


def near(x, y):
    assert isclose(float(x), float(y), rel_tol=1e-10, abs_tol=1e-8), (x,y)


fits = rows("fits")
h = rows("H_phases")
oz = rows("Onizuka_phases")
env = rows("environment_fits")
by_job = {r["job"]:r for r in env}
cost = rows("cost_scaling")
assert len(cost)==5 and len(fits)==39 and len(h)==45 and len(oz)==48
assert set(r["job"] for r in fits)=={r["job"] for r in env if r["status"]=="accepted" and r["job"].startswith("grid-")}
assert len({r["job"] for r in fits})==39
assert len(rows("optional_ess"))==15
assert all(float(r["unit_swap_max_MiB"])==0 for r in env)
for f in fits:
    assert by_job[f["job"]]["status"]=="accepted"
    assert float(f["cpu"])/float(f["wall"])>=.97
    p = [r for r in h+oz if r["job"]==f["job"]]
    assert sum(int(r["sweeps"]) for r in p)==int(f["total"])
    near(sum(float(r["ms"])*int(r["sweeps"])/1000 for r in p)+float(f["refresh_s"])+float(f["loop_residual_s"]),f["loop_s"])
    for r in p:
        keys = ("move","lines","z","lambda","asis","sigma","other") if f["method"]=="H" else ("assembly","inverse","gaussian","other")
        near(sum(float(r[k]) for k in keys),r["ms"])
        if f["method"]=="H":
            assert int(r["line_calls"])==(0 if r["phase"]=="warm" else int(r["sweeps"]))
            assert int(r["directions"])==int(r["q"])*int(r["line_calls"])
for c,n,ncomp in zip(cost,[250,500,1000,2000,4000],[3,3,3,2,1]):
    assert int(c["n"])==n
    for rep in range(1,4):
        group = [f for f in fits if int(f["n"])==n and int(f["rep"])==rep]
        assert len(group)==(3 if rep<=ncomp else 1)
        assert len({f["y_sha256"] for f in group})==1
    for m in ("H","Lap","HS"):
        x = [float(r["ms"]) for r in h+oz if int(r["n"])==n and r["method"]==m and r["phase"]=="retained"]
        assert len(x)==int(c[m+".count"])==(3 if m=="H" else ncomp)
        for k,fun in (("median",median),("low",min),("high",max)):
            near(fun(x),c[m+"."+k])
        if m!="H":
            near(median(x)/float(c["H.median"]),c[m+"_ratio"])
assert len({f["y_sha256"] for f in fits})==15
print("PASS 39 production fits, 15 distinct data vectors, matched data wherever methods overlap.")
print("PASS 93 phase means and component sums, all direction counts, medians, ranges, counts and 10 ratios.")
print("PASS unit swap zero in all",len(env),"attempts.")
print("Maximum block error, ms",max(float(f["block_error_ms"]) for f in fits))
print("Maximum absolute H loop residual, s",max(abs(float(f["loop_residual_s"])) for f in fits if f["method"]=="H"))
for phase in ("warm","burn","retained"):
    p=[r for r in h if r["phase"]==phase]
    print(phase,"sweeps / calls / directions",*[sum(int(r[k]) for r in p) for k in ("sweeps","line_calls","directions")])
print("Minimum production CPU/wall",min(float(f["cpu"])/float(f["wall"]) for f in fits))
for key in ("load_min","load_max","unit_peak_sample_MiB","app_max_GiB","min_available_GiB","app_swap_max_MiB"):
    vals=[float(by_job[f["job"]][key]) for f in fits]
    print(key,"range across accepted production fits",min(vals),max(vals))
print("Excluded attempts",sum(r["status"]!="accepted" for r in env))
