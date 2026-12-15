# Fifth Dutch Growth Study

The [data](data/fdgs.csv) are from Schönbeck et al. (2013), distributed with the R package `mice` (van Buuren and Groothuis-Oudshoorn, 2011). The [export notes](data/README.txt) describe the sample. The package uses the GNU GPL, version 2 or later.

## Which fit is which?

- The manuscript's four [growth figures](../../paper/figures/) use earlier fits of one level at a time and an LMS comparison. Their original plotting scripts are unavailable.
- The [joint sampler](Growth_Joint_PMALA_k2.R) here fits five levels together. Its [saved outputs](results_joint_k2/) include summaries, diagnostics and figures. See the [checks](Growth_Joint_checks.R) and [known issues](KNOWN_ISSUES.md).
- The [grouped individual rerun](../../engineering/E48_Growth_Rerun/) includes scripts and results for two choices of scale. These outputs are separate from the manuscript figures.

To redraw the joint example, run `Rscript Growth_plots_k2.R` from this directory. The script writes to `results_joint_k2/figures/`.
