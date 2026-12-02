#!/bin/bash
# E-21 adviser "fable": the small single-core jobs, one after the other (run through owls_run -j 1).
cd /home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable
Rscript summarize.R > out/summary.txt 2>&1
Rscript eigen_analysis2.R out/base_hier.rds > out/eigen2_base_hier.txt 2>&1
Rscript eigen_analysis2.R out/base_fixed.rds > out/eigen2_base_fixed.txt 2>&1
Rscript eigen_analysis2.R out/e10_base_c1.rds > out/eigen2_e10_base_c1.txt 2>&1
Rscript post_e10.R e10_base_c1 e10_base_c2 > out/e10_summary.txt 2>&1
Rscript post_e10.R st_e10_rec_c1 st_e10_rec_c2 >> out/e10_summary.txt 2>&1
Rscript compare.R line40_hier st_uncap_line40_hier > out/compare.txt 2>&1
Rscript compare.R st_uncap_hier st_uncap_line40_hier >> out/compare.txt 2>&1
Rscript compare.R base_fixed st_rec_fixed >> out/compare.txt 2>&1
Rscript compare.R base_hier st_uncap_line40_hier >> out/compare.txt 2>&1
Rscript kernel_tests2.R > out/kernel_tests2.log 2>&1
Rscript timing.R > out/timing.txt 2>&1
FB_IMPL=cpp Rscript unit_tests.R > out/unit_tests_cpp.log 2>&1
echo done > out/post_all.done
