# Verification — R for Economics and Econometrics

- 58 independent R scripts were run twice on R 4.5.3 (2026-03-11), Linux: **58 PASS, 0 WARN, 0 FAIL** in both runs.
- The second run followed source formatting; parsed R expressions were unchanged in all 58 scripts. Scene outputs: 115 of 116 byte-identical across runs; lesson 2.4 prints an R formula environment address which varies by process. The displayed estimates and model-selection results remained unchanged.
- 116 captured text outputs and 61 R-generated SVG figures. Each source file has a verified hash, including in the offline HTML payload. The strict builder rejects missing/stale execution artifacts.
- Independent runner checks: process isolation, invalid lesson ID, deliberate failure detection. Prototype numerical checks passed.
- WDI snapshot contains 156 annual observations (1985–2023) for Canada, Jordan, Türkiye and Syria; missing observations are represented explicitly. See `data/README.md` for sources, units and licensing.
- Tested on Linux R 4.5.3 and Windows R 4.6.2 (2026-10-29 ucrt): Windows 58 PASS, 0 WARN, 0 FAIL, 116 captured text outputs and 61 SVGs. Both runner and prototype tests passed, and the offline HTML passed all 464 scene checks on Windows. No claim is made that every R/package version or OS reproduces byte-identical output.

## Package versions in the tested environment

| Package | Version |
|---|---|
| readr | 2.2.0 |
| dplyr | 1.2.1 |
| tidyr | 1.3.2 |
| ggplot2 | 4.0.5 |
| Matrix | 1.7.6 |
| numDeriv | 2016.8.1.1 |
| car | 3.1.5 |
| nlme | 3.1.170 |
| lmtest | 0.9.40 |
| broom | 1.0.13 |
| mvtnorm | 1.4.2 |
| MCMCpack | 1.7.1 |
| coda | 0.19.4.1 |
| bayesplot | 1.17.0 |
| loo | 2.10.1 |
| sandwich | 3.1.3 |
| plm | 2.6.7 |
| fixest | 0.14.2 |
| WDI | 2.8.0 |
| urca | 1.3.4 |
| forecast | 9.1.0 |
| vars | 1.6.1 |
| jsonlite | 2.1.0 |

## Reproduction

```
Rscript setup.R --group all
Rscript tests/test_runners.R
Rscript tests/test_prototypes.R
Rscript run_all.R
Rscript tools/build_lab.R
python3 tests/test_lab.py
```

Browser suite requires Playwright and Chromium (set `CHROMIUM_PATH` if using a system installation). Student use of the HTML requires neither R nor Python. Execution outputs reside in ignored `results/`, rather than cluttering the course with generated artifacts.

## Offline browser verification

- Four screen sizes: 390×844, 768×1024, 1366×768 and 1920×1080.
- 464 scene checks (all 116 scenes × four widths), 244 successful chart decodes; zero browser errors and no horizontal page overflow.
- Checked search and index navigation, line stepping, hidden practice answer, source view and download hash, and the three observed R market-price scenarios (10, 20, 30). External network requests were blocked during the tests.
- Visual comparison with the original lab: same navy header and R mark, Arabic type assets, right-side visual and left-side dark source panel, green result console and blue interpretation card; responsive one-column mobile layout. The economic content uses new recorded plots and lesson-specific explanations, rather than copying the old curriculum's graph widgets.
- Initial HTML SHA-256: `71201cd2ed19d82c29150e0acc3afb711c2afea77f5a37ff49e570a37f7a1e4c`.

## VS Code Run Source verification

- 58/58 direct source runs from the project root in new Rterm 4.6.2 sessions on Windows, with warnings treated as errors and no manually set R library. All passed.
- Actual VS Code Run Source button tested: startup reported project library ready, the official bundled sess 3.8.0 installed in the extension-managed library, R status attached (4.6.2), and lessons 0.1 and 0.8 produced correct output. No user-global R library changes.
- Reproduce the two-package and dataset startup smoke test: Rscript --vanilla tests/test_project_profile.R.

## Full-file teaching explanation

- 58 complete lesson readings, grouped into 163 pedagogical sections covering all 1,225 source lines (including comments and blank lines). Each contiguous range parses independently in R. Source SHA-256 checks reject stale explanations.
- Original lab style: source code on the left, lesson-specific interpretation on the right, precise highlighted lines, jump selectors, syntax coloring, and expandable captured R results and plots. Arabic remains RTL; code/math runs are isolated LTR.
- Final offline browser checks: **116 full-file views**, 326 displayed source sections, 2,450 displayed source lines, 122 decoded charts, zero browser errors. Original suite repeated: **464 scene checks**, 244 chart decodes, zero browser errors on four screen sizes.
- All 58 original R lesson scripts are unchanged.
- Final HTML SHA-256: `7673394f1d0f0edb41ef3dfe3f63adea0d18b5a79bb806b0179a503a64f54a2e`.
