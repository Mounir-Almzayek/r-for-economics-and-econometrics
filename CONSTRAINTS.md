# Quality gates

These are requirements, not claims of passing before implementation.

| Gate | Required evidence |
|---|---|
| Curriculum | 58/58 IDs unique; coverage of all 25 old lesson.R sources; every folder independently runnable |
| Correctness | Numerical/structural assertions for each lesson; 1e-8 tolerance for well-conditioned deterministic examples, justified tolerances for stochastic results |
| Source integrity | Every HTML source range and state tied to exact source hash and actual R output; no fake execution |
| Data integrity | 100% datasets labelled synthetic or actual with source/date/unit/frequency/license; no silent NA removal or duplicate join keys |
| Econometrics/forecasting | Same observations for comparable models, identification assumptions explicit, no leakage; baseline and metrics on same horizon; train-only MASE scaling |
| UI | RTL/LTR, minimal controls, visual chart+code+output+explanation in sync; 390/768/1366/1920 widths, no horizontal overflow, keyboard navigation/visible focus, figure text/data equivalent, WCAG 2.2 AA target, 4.5:1 normal text contrast, no serious/critical automated violations |
| Offline | No runtime CDN, remote fonts or network; standalone file, no console errors |
| Dependency discipline | Base where enough, explicit setup, version compatibility and provenance verified; no heavyweight framework, paid service or implicit installs |
| Verification | Tests run after final code changes; failures not hidden or weakened; run R processes and real browser; report exact evidence and limitations |

Never modify the original repository or publish the new private repo without direction. Do not equate static planning checks with execution.
