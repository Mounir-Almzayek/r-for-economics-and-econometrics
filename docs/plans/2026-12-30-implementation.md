# R Economics Teaching Lab Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: use the appropriate execution-plan workflow task-by-task. Steps use checkbox syntax.

**Goal:** Deliver a 58-lesson independent, offline teaching lab using ready R functions and packages from syntax through mathematical economics, econometrics, and forecasting.

**Architecture:** Each numbered folder owns one `lesson.R`. Shared execution/build utilities independently run each lesson, capture outputs, and render a self-contained HTML from source, curated scene metadata, and actual R outputs.

**Tech Stack:** R 4.6.2 on user's Windows; base R, selective CRAN packages, HTML/CSS/JavaScript (offline), Rscript and browser QA.

**Spec:** [DESIGN.md](../DESIGN.md), [CURRICULUM.md](../CURRICULUM.md), [lesson-manifest.json](../lesson-manifest.json).

## Commands and acceptance evidence
- `Rscript --vanilla setup.R --group core` (explicit installation) and `Rscript --vanilla setup.R --check --group core` (read-only package check); data/math/statistics/bayesian/econometrics/forecasting/build groups.
- `Rscript --vanilla run_lesson.R 02`; `Rscript --vanilla run_all.R`; `Rscript --vanilla tests/test_runners.R`; `Rscript --vanilla tools/build_lab.R` and `Rscript --vanilla tests/test_prototypes.R`. Run every lesson separately and capture R/session/exit/hash, no network by default.
- Browser tests on local file with network disabled; verify state synchronization at target sizes, actual source/output correspondence, accessibility and console errors. No paid billing changes.

## Global Constraints
- Original repository stays unchanged, all 25 concepts mapped. 58 independent lessons exactly as the manifest.
- Base functions preferred; no scratch implementations of statistics or matrix algorithms. Explicit package installation and data-refresh only.
- Each lesson has a concrete economic example, genuine R output and a numerical/structural check.
- Generated plots/outputs excluded from Git except explicitly reviewed small snapshot datasets and final self-contained HTML. No network request by the default lesson runner or HTML.
- Source code and dynamic visual state must agree; Arabic RTL and code LTR, few controls.
- No leakage, no unqualified causal claims, no fabricated data, no silent missing values.

## Review Focus
1. Clean R processes: missing dependency gives package/command; no implicit setup or earlier lesson scope.
2. Missing or duplicate keys and mixed units: explicit error/flag; never zero-fill unknown economic values.
3. Forecast leakage: chronological split and rolling evaluation; no fit/model selection on holdout.
4. Degenerate matrix/root/optimization: explicit infeasible/singular case; no fake solution.
5. Mobile/offline and graph/code drift: same selected example, genuine precomputed output, no network/overflow.

### Task 1 — Course foundation
Files: `.gitignore`, `R-Learning-Lab.Rproj`, `setup.R`, `run_lesson.R`, `run_all.R`, `tools/lesson_registry.R`, `tests/test_runners.R`.
Interfaces: registry returns unique numbered lesson paths from manifest; runnable lesson number exactly two-digit or numeric; output folder local `results/`. Run each lesson in fresh R process, working directory repo root, collect stdout/stderr/elapsed/exit code and any plot artifact; report PASS/WARN/FAIL distinctly; nonzero exit on any FAIL. No prior lessons loaded.
- [ ] Write test with two small fixture lessons whose same variable names are isolated and a deliberately failing fixture; assert two PASS, one FAIL, nonzero runner exit, and invalid ID rejected.
- [ ] Run test before implementation, confirm missing interfaces fail.
- [ ] Implement runner and setup with explicit package groups, no automatic install from a lesson. Add separate checks for missing package and missing source.
- [ ] Run test under Rscript; require clean output and capture R/sessionInfo; test path containing spaces and non-ASCII.
- [ ] Commit foundation and test evidence.

### Task 2 — Two teaching prototypes
Files: exact lesson paths 02-0.2-variables-types-and-operators/lesson.R and 38-5.1-supply-demand-equilibrium/lesson.R; `tools/scene-metadata.json`, `tests/test_prototypes.R`, `tools/build_lab.R`, `R-Teaching-Lab.html`, `tests/browser/`.
- [ ] Write tests: revenue 100×12−850=350; Qd=100−2P, Qs=20+2P gives price 20 and quantity 60; infeasible root bracket emits a useful error.
- [ ] Implement the two scripts with direct builtins; keep source and outputs from actual run, no scratch solver.
- [ ] Generate simple two-column HTML prototype. Include actual source blocks with line numbers, two scenes per lesson and a question with hidden answer; output one self-contained HTML. For equilibrium, use a small defined table of price scenarios computed by R and update chart/caption/code reference together.
- [ ] Verify offline, source digest equality, all expected states, keyboard, 390/768/1366/1920 widths. Read page visually against old lab.
- [ ] Commit only after reviewing prototype and keeping controls minimal.

### Task 3 — Syntax and data literacy
Files: manifest IDs 0.1–0.9 excluding completed 0.2; `data/README.md`, `tests/test_foundation.R`.
- [ ] Define fixture CSV with missing numeric cell and duplicated join key, plus units. Assert type detection, NA preservation, exact aggregation, duplicate key rejection.
- [ ] Write and execute each standalone lesson in order. Include optional package-group checks and simple exercises with answers verified.
- [ ] Capture actual outputs and plots, compare to assertions, add scenes one by one. Ensure no `setwd()` or dependency on earlier scripts.
- [ ] Run all syntax tests and HTML source checks; commit batch.

### Task 4 — Linear algebra
Files: manifest IDs 1.1–1.13, `tests/test_linear_algebra.R`.
- [ ] Define explicit tests: 2×3 matrix byrow; A x=b; duplicated-column rank; Q'Q and A' residual within 1e-8; eigen relation; factorization reconstruction including pivot; singular and non-PD rejection; Kronecker dimensions; numeric derivative tolerance.
- [ ] Implement each economic scenario using base/Matrix/numDeriv, no scratch algorithms. Use conditioning awareness and verify requested formula without unnecessary inverses.
- [ ] Run every lesson separately and test all assertions. Add visual scenes linking matrix entries and operations to economic interpretation.
- [ ] Commit only after original-concept mapping 13/13 check.

### Task 5 — Statistics, regression and Bayesian
Files: manifest 2.0–4.3, `tests/test_statistics.R`, `tests/test_bayesian.R`.
- [ ] Provide seeded data and explicit tolerances; test OLS coefficient match against lm.fit, residual consistency, variance MLE vs unbiased, probabilities [0,1], conjugate Beta posterior shape, distributions sums; test singular predictors and compare models on same observations.
- [ ] Implement statistics lessons and 2.5 split with lm/glm/nlme, then multivariate and Bayesian examples with tested CRAN package APIs. Exact conjugate regression uses stated prior and direct matrix/distribution calls; advanced Gibbs and MH use package samplers. Use at least four explicit independently seeded chains and diagnostics; do not assume convergence.
- [ ] Validate model output, PP checks, pointwise log-likelihood dimensions and WAIC/LOO diagnostics. Different priors must be explicitly distinguished: Normal–Inverse-Gamma β|σ² in 2.6 is not independent β as in MCMCregress. Verify B0 precision and IG(c0/2,d0/2). PPC simulated yrep and pointwise log_lik are draws × observations; report Pareto-k and WAIC diagnostics.
- [ ] Run and inspect outputs; document any known warnings; commit.

### Task 6 — Mathematical economics
Files: IDs 5.2–5.5 plus prototype 5.1; `tests/test_mathematical_economics.R`.
- [ ] Test tax wedge and exact tax=10 scenario Pc=25 Pp=15 Q=50 DWL=50 for the prototype equations; binding/nonbinding controls, surplus integration, constrained optimum feasibility, nonnegative quantities, invalid interval/Leontief feasibility.
- [ ] Implement ready functions uniroot/optim/integrate/solve; examples make economic assumptions explicit. Show scenarios with changing prices/quantities and coherent graph/caption.
- [ ] Run all five lessons and browser visual checks; commit.

### Task 7 — Applied econometrics
Files: IDs 6.1–6.6; `tests/test_econometrics.R`.
- [ ] Fixtures: logs with nonpositive values rejected, same coefficients with alternative robust SE, panel unique country/year, known synthetic IV/DID examples with correct identification assumptions.
- [ ] Implement one model family at a time; model selection and validation independent of outcome leakage, mark illustrative identification assumptions and diagnostic limitations.
- [ ] Run models and checks, inspect coefficient/country/time visualizations and interpretation; commit.

### Task 8 — Macroeconomic forecasting
Files: IDs 7.1–7.7; `data/metadata.csv`, optional `tools/refresh_data.R`, `tests/test_forecasting.R`.
- [ ] Select official/licensed series with coverage and frequency documented. Use a public reproducible snapshot and refresh tool opt-in. Test years unique/ordered, percent vs index units, missingness and annual series rejected for seasonal model.
- [ ] Test chronological training/validation/final holdout with no future values in fit; baseline predictions and metrics aligned on same dates; MASE denominator train-only, zero denominator => explicit NA. Test rolling-origin evaluation: forecast::tsCV for univariate, separate multivariate rolling window calling VAR on training only.
- [ ] Implement WDI and selected official series, stationarity, ETS, ARIMA/SARIMA, VAR/VECM only with adequate data. Show observed vs forecast intervals and uncertainty, not only point forecasts.
- [ ] Run and compare each model with naive baseline, capture actual metrics and checks; commit.

### Task 9 — Three capstones
Files: IDs 8.1–8.3, `exercises/`, `tests/test_capstones.R`.
- [ ] Write acceptance criteria for equilibrium scenario, full econometric analysis and forecasting (split, baseline, uncertainty, interpretation), independent datasets and verifiable results.
- [ ] Implement each project with reproducible data, exact scripts, separate exercises and solutions. No fabricated empirical outcomes.
- [ ] Run all three, validate outputs and interpretation, commit.

### Task 10 — Whole-course QA and release candidate
Files: generated `R-Teaching-Lab.html`, `tests/`, `README.md`.
- [ ] Verify manifest 58/58, exact path/number/title uniqueness, 25/25 original concepts covered, every script tested from a clean process with source/output integrity and explicit failure reporting.
- [ ] Audit every scene against actual source and output: graph values, captions, source ranges, data provenance, answer keys, labels and units. Test selected states, offline no network, responsive widths and navigation/dark code contrast.
- [ ] Run whole suite twice with fixed seeds: deterministic examples same outputs, stochastic model acceptance tolerances; produce signed-off verification matrix with package versions and runtimes.
- [ ] Final review with Mounir of lesson flow and prototype, only then make public if he explicitly wants publication. No fake completion.
