# BIB_CHECK — `paper/references.bib`

Date: 2026-12-07. Reviewer: review sub-agent (Claude Opus 5.5). Sources: the Crossref REST API (`api.crossref.org/works/<DOI>` or a bibliographic query by public title and authors), plus a web search for the two records Crossref could not settle.

## Header

- **Entries checked: 46 / 46.** The 36 entries cited in `paper/sections/*.tex` were checked first. The 10 uncited entries were checked too: yang2017joint, fahrmeir2013regression, ramdas2016fast, park2008bayesian, boyd2011distributed, cobb1978nile, rue2005gaussian, faulkner2018locally, anderson1955integral, hoeffding1963probability. BibTeX leaves uncited entries out of the bibliography, so they do not affect the PDF.
- **Entries with problems:**
  - 1 clear: goulart2024clarabel, an arXiv preprint now published in a journal. **Fixed.**
  - 2 doubtful: koenker1978regression and liu2000generalised. In both, the Crossref record differs from the printed byline. The bib entries already follow the byline, so nothing was changed.
  - Style items are listed below. None was applied.
- **Entries not verifiable: 0.**
  - prekopa1973logarithmic is not in Crossref because Acta Sci. Math. (Szeged) has no DOI. It was confirmed from the full-text PDF on CORE and from citing literature.
- Every other field (authors, order, spelling, year, title, venue, volume, issue, pages, DOI) matches the DOI or publisher record.
  - Where Crossref's "issued" year is the online-first year, the bib uses the print year, which is the volume year. This applies to fasiolo (online 2020, print 2021), onizuka (2023/2024), pereyra (2015/2016), madrid (2021/2022), schonbeck (2012/2013) and yang2016 (2015/2016). These are correct and unchanged.

## Findings

| bib key | field | current | correct | evidence URL | class |
|---|---|---|---|---|---|
| goulart2024clarabel | type / venue / vol / issue / pages / year / doi | `@misc`, note `arXiv:2405.12762`, year 2024 | `@article`, Mathematical Programming Computation 18(4):1279–1361, 2026, doi 10.1007/s12532-026-00320-7. Same title and same two authors; online 2026-05-21, issue 2026-12 | https://doi.org/10.1007/s12532-026-00320-7 · https://api.crossref.org/works/10.1007/s12532-026-00320-7 | **clear** (applied) |
| koenker1978regression | author | `Bassett, Jr., Gilbert` | Crossref lists "Bassett, Gilbert" without the suffix. The JSTOR/Econometrica byline reads "Gilbert Bassett, Jr." Keep as is | https://doi.org/10.2307/1913643 | doubtful (no change) |
| liu2000generalised | author | `Liu, Jun S. and Sabatti, Chiara` | The Crossref record lists only "Liu, J.", which is incomplete metadata. The article and citing literature give Jun S. Liu and Chiara Sabatti. The bib is correct | https://doi.org/10.1093/biomet/87.2.353 · https://www.bohrium.com/paper-details/generalised-gibbs-sampler-and-multigrid-monte-carlo-for-bayesian-computation/812327358722736129-861 | doubtful (no change) |
| sriram2013posterior | (note) | — | A published correction exists: Bayesian Analysis 12(4):1217–1219, 2017, doi 10.1214/17-BA1067. The entry itself is correct. Citing the correction is an author's choice | https://doi.org/10.1214/17-BA1067 | doubtful (informational) |
| goulart2024clarabel | key | key says 2024 | The citation now prints "Goulart and Chen, 2026". The key is not visible, and renaming it would mean editing `.tex` | — | style |
| koenker1978regression | publisher | `JSTOR` | JSTOR is the host, not the publisher (that is the Econometric Society). The field is not printed by apalike | https://doi.org/10.2307/1913643 | style |
| onizuka2024fast | pages | `15` | 15 is the article number, not a page range (Crossref `article-number` 15). This is the usual Springer practice | https://doi.org/10.1007/s11222-023-10327-y | style |
| (30 entries) | doi | missing | The DOI is available for koenker (10.2307/1913643), madrid (10.1093/biomet/asab045), tibshirani (10.1214/13-AOS1189), fahrmeir (10.1007/978-3-642-34333-9), schonbeck (10.1038/pr.2012.189), vanbuuren (10.18637/jss.v045.i03), cole (10.1002/sim.4780111005), rigby (10.1111/j.1467-9876.2005.00510.x), ramdas (10.1080/10618600.2015.1054033), boyd (10.1561/2200000016), mehrotra (10.1137/0802028), cobb (10.1093/biomet/65.2.243), rue (10.1201/9780203492024), faulkner (10.1214/17-BA1050), anderson (10.1090/S0002-9939-1955-0069229-1), andrews (10.1111/j.2517-6161.1974.tb00989.x), atchade (10.1214/16-AOS1526), belloni (10.1214/10-AOS827), borell (10.1007/BF02018814), boucheron (10.1093/acprof:oso/9780199535255.001.0001), donoho (10.1214/aos/1024691081), efron (10.1214/aos/1176345462), ghosal (10.1214/aos/1016218228), hoeffding (10.1080/01621459.1963.10500830), knight (10.1214/aos/1028144858), ledoux (10.1007/978-3-642-20212-4), sriram (10.1214/13-BA817), syring (10.3150/22-BEJ1491), vandervaart (10.1007/978-1-4757-2545-2) and yang2016 (10.1111/insr.12114). Other entries carry a `doi` field | Crossref, per DOI | style |
| several | author initials | e.g. `Halley L`, `Eric C`, `Simon N` with no period | Other entries write `Eric C.`. apalike abbreviates given names, so the output is the same | — | style |
| several | publisher | present in 10 entries, absent in the rest | This is inconsistent only. apalike does not print the publisher for `@article` | — | style |
| andrews1974scale | journal | `... Series B (Methodological)` | This is correct for 1974; Crossref shows the journal's current name. No change | https://doi.org/10.1111/j.2517-6161.1974.tb00989.x | style (no action) |

### Verified without issue (per DOI or publisher record)
brantley2020baseline, fasiolo2021fast, madrid2022risk, onizuka2024fast, pereyra2016proximal, tibshirani2014adaptive, yang2017joint, fahrmeir2013regression, schonbeck2013tallest, vanbuuren2011mice (JSS 45(3), 67 pp.), cole1992smoothing, rigby2005generalized, heng2023bayesian, ramdas2016fast, kozumi2011gibbs, yu2011center, roberts2007coupling, neal2003slice, park2008bayesian, durmus2018efficient, boyd2011distributed, mehrotra1992implementation, cobb1978nile, rue2005gaussian, faulkner2018locally, anderson1955integral, andrews1974scale, atchade2017contraction, belloni2011l1, borell1975convex, boucheron2013concentration, donoho1998minimax, efron1981jackknife, ghosal2000convergence, hoeffding1963probability, knight1998limiting, ledoux1991probability, prekopa1973logarithmic (CORE full text https://core.ac.uk/download/147063895.pdf, vol 34, pp. 335–343, 1973), sriram2013posterior, syring2023gibbs, vandervaart1996weak, yang2016posterior, schwan2023piqp, plus koenker1978regression and liu2000generalised (see the doubtful rows).

## Corrections applied to `paper/references.bib`

1. `goulart2024clarabel`: changed from an arXiv `@misc` (2024) to the published `@article`: Mathematical Programming Computation, vol. 18, no. 4, pp. 1279–1361, 2026, doi 10.1007/s12532-026-00320-7. Title and both authors match the preprint. The key is unchanged, and no `.tex` file was touched.

No other edits were made.

## Build

`latexmk -g main.tex` in `paper/` (MiKTeX, pdflatex + BibTeX/apalike):

- **exit 0**, 0 errors, 0 LaTeX warnings, 0 undefined citations or references, 0 BibTeX warnings (`main.blg` has no "Warning--" lines);
- **78 pages**;
- the bbl now reads "Goulart and Chen (2026), Mathematical Programming Computation".

The first forced run in this session ended with latexmk exit code 12, with no error or warning in the log. The forced rebuild that followed exited 0, so the final state is clean.
