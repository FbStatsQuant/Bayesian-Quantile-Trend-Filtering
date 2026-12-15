# Manuscript figures

Run these base R scripts from the repository root. They read saved results and write PDFs here. Cairo support is required for the ratio and SPod plots.

| Script | Inputs | Outputs |
| --- | --- | --- |
| [make_interior_ratios.R](make_interior_ratios.R) | [90 benchmark cells](../../engineering/E39_Production/results_3242470/compare_vs_s.csv) | [Interior quantile ratios](interior_ratios.pdf) |
| [make_scalability.R](make_scalability.R) | [Times and shares](../../engineering/E46_Cost_Update/owls/) | [Timing](scal_time.pdf) · [Breakdown](scal_breakdown.pdf) |
| [make_spod_window.R](make_spod_window.R) | [50 minutes](../../engineering/E45_SPod_1Hz_Window/results_3265072/) · [two hours](../../engineering/E45_SPod_1Hz_Window/results_3248670/) | [Main figure](spod_window.pdf) · [10th percentile](spod_window_t10.pdf) · [Long window](spod_two_hours.pdf) |

The four growth PDFs show an earlier individual fit and its LMS comparison. The original plotting scripts are unavailable. The [new growth run](../../engineering/E48_Growth_Rerun/) contains separate scripts and outputs.

The earlier [SPod plotting script](make_spod_pmala_figure.R) and corresponding PNGs use the previous 10-second data. The current sensor figures use one-second readings.
