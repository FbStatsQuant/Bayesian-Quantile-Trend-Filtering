Published growth curves recovered from the paper's vector figures (the fitted arrays behind them were never committed; HQ audit
2026-12-02, item 8). Source: paper/figures/growth_{lms,pmala}_{boys,girls}.pdf as of commit cf8df62 (2026-11-22).
Method (extract_curves.py): zlib-decompress the largest PDF content stream, keep polylines with > 20 points (the 5 centile curves,
in drawing order tau = .1,.3,.5,.7,.9), and map page coordinates to (age, cm) by the light-grey gridlines (x every 2 years; y at the panel's labelled breaks,
50/100/150/200 cm for boys and 40/80/120/160 cm for girls). Resolution about 0.005 cm (the PDF writes 2 decimals in points; 1 cm is about 1.6-1.8 pt).
Regenerate (from the repo root):
  for k in lms pmala; do for s in boys:50,100,150,200 girls:40,80,120,160; do python3 -I engineering/E48_Growth_Rerun/reference/extract_curves.py \
    paper/figures/growth_${k}_${s%%:*}.pdf engineering/E48_Growth_Rerun/reference/paper_${k}_${s%%:*}.csv ${s#*:} 2; done; done
Checks: LMS panels have 221 points per curve (ages 0..22 by 0.1); PMALA boys 220 (slots 0.1..22.0), girls 221. The old PMALA boys
curves cross once, at age 0.1 (0.5 curve 0.55 cm above the 0.7), matching the paper's "0.6 cm"; the old girls curves do not cross (paper: none).
Columns: curve (1..5 = tau .1..9), colour (PDF stroke RGB), age (years), cm.
