# Pre-implementation review — 2026-12-30

Reviewed all 25 pinned old lesson.R files, project runners, README and teaching HTML structure; verified 58 manifest IDs and original source coverage. 36 manifest rows refined. These are planning findings, not claims that new lesson scripts have passed execution.

| Finding | Correction |
|---|---|
| Old 2.0 contains F-tail, lbeta, sample quantile, log density in addition to distribution helpers | All 15 helper concepts mapped to standard R routines. |
| QR and numerical rank, orthogonality and projections | Explicit rank-aware LAPACK=FALSE example, pivot, original angle, zero-vector case, projection idempotence; LU permutations and SVD nonunique signs. |
| Stepwise AIC formula vs AIC(lm) | Differentiate extractAIC/step from likelihood-based AIC, forward and k, same observations, post-selection inference caveat. |
| Bayesian priors differ | Normal–Inverse-Gamma exact lesson separate from independent Gaussian/Inverse-Gamma Gibbs; B0 precision, c0/2,d0/2, explicit seeds/diagnostics and draw×observation orientation. |
| Multivariate routines | Mahalanobis squared distance; Wishart expectation and multinomial/Dirichlet orientation. |
| Mathematical economics | Tax wedge with analytic values, no-solution/corner and binding controls scenarios. |
| Forecasting | Annual/monthly distinctions, ADF/KPSS nulls, appropriate VAR/VECM, univariate tsCV, temporal rolling validation; train-only MASE and intervals. |
| HTML/runner | Explicit execution/artifact/builder contract; source hashes, offline, minimal controls, accessibility and actual output. |

## Official technical references
- [Base QR](https://stat.ethz.ch/R-manual/R-patched/library/base/html/qr.html), [Matrix rank](https://stat.ethz.ch/R-manual/R-devel/library/Matrix/html/rankMatrix.html), [solve](https://stat.ethz.ch/R-manual/R-patched/library/base/html/solve.html).
- [step](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/step.html), [extractAIC](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/extractAIC.html), [AIC](https://stat.ethz.ch/R-manual/R-patched/library/stats/html/AIC.html).
- [MCMCpack](https://cran.r-project.org/web/packages/MCMCpack/refman/MCMCpack.html), [WAIC/PSIS](https://mc-stan.org/loo/reference/waic.html).
- [tsCV](https://pkg.robjhyndman.com/forecast/reference/tsCV.html), [MASE](https://pkg.robjhyndman.com/forecast/reference/accuracy.forecast.html), [WDI](https://cran.r-project.org/package=WDI).
- [WCAG 2.2](https://www.w3.org/TR/WCAG22/).

## Old-to-new source coverage
| Original | New IDs |
|---|---|
| 01-1.1-scalars-vectors-and-matrices-no-packages/lesson.R | 1.1 |
| 02-1.2-matrix-operations-no-packages/lesson.R | 1.2 |
| 03-1.3-systems-of-linear-equations-gaussian-elimination/lesson.R | 1.3 |
| 04-1.4-vector-spaces-subspaces-linear-independence-rank-by-row-reduction/lesson.R | 1.4 |
| 05-1.5-basis-dimension-linear-transformations/lesson.R | 1.5 |
| 06-1.6-determinant-and-inverse/lesson.R | 1.6 |
| 07-1.7-rank-and-orthogonality/lesson.R | 1.7 |
| 08-1.8-inner-products-and-orthogonal-projections/lesson.R | 1.8 |
| 09-1.9-eigenvalues-eigenvectors-diagonalization-qr-algorithm/lesson.R | 1.9 |
| 10-1.10-positive-definite-matrices/lesson.R | 1.10 |
| 11-1.11-matrix-decompositions-cholesky-lu-qr-svd/lesson.R | 1.11 |
| 12-1.12-matrix-norms-and-matrix-calculus/lesson.R | 1.12 |
| 13-1.13-kronecker-and-hadamard-products/lesson.R | 1.13 |
| 14-2.0-statistical-helper-functions-used-by-sections-2-3-and-4/lesson.R | 2.0 |
| 15-2.1-multiple-linear-regression-matrix-form-ols-mle/lesson.R | 2.1 |
| 16-2.2-inference-confidence-intervals-and-hypothesis-tests/lesson.R | 2.2 |
| 17-2.3-diagnostics-multicollinearity-vif-and-residual-analysis/lesson.R | 2.3 |
| 18-2.4-variable-and-model-selection-aic-bic-forward-stepwise/lesson.R | 2.4 |
| 19-2.5-wls-gls-glm-logistic-and-linear-mixed-effects-models/lesson.R | 2.5a, 2.5b, 2.5c, 2.5d |
| 20-2.6-bayesian-linear-regression-exact-conjugate-normal-inverse-gamma-posterio/lesson.R | 2.6 |
| 21-3.1-random-vectors-covariance-matrices-mahalanobis-distance/lesson.R | 3.1 |
| 22-3.2-multivariate-distributions-wishart-multinomial-dirichlet/lesson.R | 3.2 |
| 23-4.1-conjugate-priors-beta-binomial/lesson.R | 4.1 |
| 24-4.2-mcmc-metropolis-hastings-and-gibbs-sampling/lesson.R | 4.2 |
| 25-4.3-advanced-bayesian-regression-gibbs-posterior-predictive-checks-waic/lesson.R | 4.3 |

## Review boundary
Static plan and original source verification completed. New R programs, package compatibility and HTML acceptance remain implementation gates.

**Implementation update:** the R execution and offline browser gates passed. See [VERIFICATION.md](VERIFICATION.md) for the actual test evidence and limits.
