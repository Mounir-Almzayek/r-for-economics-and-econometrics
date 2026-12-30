# خريطة المنهج — R for Economics and Econometrics

**الحالة:** المنهج مخطط؛ لا تعني القائمة أن ملفات الدروس نُفذت بعد.

المرجع: [Advanced R from Scratch](https://github.com/Mounir-Almzayek/advanced-r-from-scratch/tree/38153ce7533d6026c4b8de9bd00c7945927c2e0a) (25 درساً). نحتفظ بالمفاهيم 1.1–4.3؛ نقسم درس 2.5 إلى أربعة دروس لأنه يجمع أربع عائلات نماذج. نُضيف أساسيات اللغة، ثم اقتصاد رياضي، قياسي، وتنبؤ، ثم مشاريع. الناتج 58 درساً ولا يشترط إنهاء الجميع في جلسة واحدة.

كل صف هو عقد تعليمي: رقم ثابت ومجلد مستقل، سؤال اقتصادي، توابع R ونقطة تحقق. مصادر التوابع والمخرجات الفعلية ستُراجع عند التنفيذ. الأمثلة المقترحة ليست نتائج تدريب حقيقية قبل تنفيذها.

## 0 — أساسيات لغة R وتحليل البيانات

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 01 · 0.1 | بيئة R والمشاريع والبكجات | `getwd(), help(), library(), ::, sessionInfo()` | فتح مشروع اقتصادي ومعرفة مصدر كل تابع | تشغيل مستقل وفهم الفرق بين تثبيت البكج وتحميله |
| 02 · 0.2 | المتغيرات والأنواع والعمليات | `<-, class(), typeof(), arithmetic` | حساب إيرادات متجر وتكلفته وربحه | 100×12−850 = 350 |
| 03 · 0.3 | المتجهات والفهرسة وNA | `c(), seq(), rep(), [, is.na(), sum(na.rm=TRUE)` | أسعار 6 أشهر ومؤشرات مفقودة | لا يعامل NA كصفر؛ الفهرسة تبدأ من 1 |
| 04 · 0.4 | Lists وfactors وdata frames | `list(), data.frame(), factor(), str(), $` | جدول أسعار مناطق وأشهر | كل عمود بطول صحيح؛ factor لا يتحول إلى سعر رقمي خاطئ |
| 05 · 0.5 | الشروط والحلقات والـvectorization | `if, else, for, while, ifelse(), lapply()` | تصنيف التضخم وحساب تغير الأسعار | الحل الحلقي والـvectorized يعيدان نفس التصنيف |
| 06 · 0.6 | التوابع، الوسائط، scope وseed | `function(), return(), set.seed(), stopifnot()` | تابع صغير لحساب النمو النسبي (ليس إعادة بناء خوارزمية) | حماية المقام صفر ونتائج قابلة لإعادة التشغيل |
| 07 · 0.7 | قراءة وتنظيف البيانات | `readr::read_csv(), dplyr::mutate(), tidyr::drop_na()` | CSV مؤشرات: أنواع تواريخ ووحدات وقيم مفقودة | تقرير عدد الصفوف قبل/بعد؛ لا إسقاط صامت |
| 08 · 0.8 | تصفية وتجميع وربط البيانات | `dplyr::filter(), select(), group_by(), summarise(), left_join(), tidyr::pivot_longer()` | ربط مؤشرات البلدان على المفتاح بلد/سنة | كشف تكرار المفتاح وفشل many-to-many غير المقصود |
| 09 · 0.9 | رسوم وإحصاء وصفي | `ggplot2::ggplot(), geom_line(), geom_point(), summary(), quantile()` | سلاسل أسعار ودخل وتوزيع | محاور ووحدات صحيحة ونتائج summary حقيقية |

## 1 — الجبر الخطي: المقابل المباشر لـ1.1–1.13 في المسار القديم

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 10 · 1.1 | Scalars, vectors, matrices | `matrix(), dim(), nrow(), ncol()` | جدول كميات قطاعات وفترات | matrix(1:6,2,3,byrow=TRUE) أبعاد 2×3 |
| 11 · 1.2 | عمليات المصفوفات | `t(), %*%, crossprod(), rowSums(), colSums()` | مصفوفة كميات × أسعار لإجمالي القيمة | تمييز الضرب العنصري عن ضرب المصفوفات |
| 12 · 1.3 | أنظمة المعادلات الخطية | `solve(A,b), qr.solve()` | حل عرض وطلب خطيين كسطرين | A %*% x يساوي b؛ كشف singular |
| 13 · 1.4 | فضاءات وشبه فضاءات واستقلال ورتبة | `qr(), qr.R(), Matrix::rankMatrix()` | مؤشرات اقتصادية تعيد التعبير عن نفس المعلومة | متغير مكرر يخفض الرتبة |
| 14 · 1.5 | الأساس والبعد والتحويلات الخطية | `qr.Q(), qr.R(), %*%` | تحويل متجه كميات إلى متجه إيرادات قطاعية | أعمدة الأساس مستقلة وتولّد نفس الفضاء |
| 15 · 1.6 | المحدد والمقلوب | `det(), determinant(), solve()` | قابلية عكس نظام سوقين | A %*% solve(A) ≈ I؛ لا inverse لحل المعادلة دون ضرورة |
| 16 · 1.7 | الرتبة والتعامد | `qr(), crossprod(), Matrix::rankMatrix()` | تمييز عوامل اقتصادية متعامدة | Q'Q ≈ I |
| 17 · 1.8 | الجداء الداخلي والإسقاط العمودي | `crossprod(), norm(), qr.fitted(), qr.resid()` | إسقاط استهلاك على فضاء الدخل والأسعار | A' residual ≈ 0 |
| 18 · 1.9 | القيم الذاتية والمتجهات والقطرية | `eigen(), qr(), solve()` | استقرار نموذج انتقال بين قطاعين | Av ≈ λv؛ reconstruction للمثال القابل للقطرية |
| 19 · 1.10 | المصفوفات موجبة التعريف | `eigen(symmetric=TRUE), chol()` | مصفوفة تباين لمحفظة ونفقات | chol(A) يفشل للمثال غير موجب التعريف |
| 20 · 1.11 | Cholesky, LU, QR, SVD | `chol(), Matrix::lu(), qr(), svd()` | حل وتلخيص مصفوفة مؤشرات | إعادة بناء A مع permutations الصحيحة |
| 21 · 1.12 | معايير المصفوفات وحساب المشتقات | `norm(), numDeriv::grad(), numDeriv::hessian()` | حساسية دالة التكلفة والتقريب المحلي | مقارنة تدرج عددي بتدرج تحليلي بسيط |
| 22 · 1.13 | Kronecker وHadamard | `kronecker(), *` | توسيع مصفوفة القطاعات عبر السنوات | الأبعاد والضرب العنصري صحيحان |

## 2 — الإحصاء والاستدلال والنماذج (المقابل لـ2.0–2.6)

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 23 · 2.0 | التوزيعات والتوابع الإحصائية | `lgamma(), gamma(), d/p/q/rnorm, d/p/q/rgamma, d/p/q/rbeta, pt(), qt()` | عدم يقين النمو والطلب | p وq متعاكسان تقريباً؛ المجال والتفاوت موضحان |
| 24 · 2.1 | الانحدار المتعدد OLS وMLE الغاوسي | `lm(), model.matrix(), coef(), logLik(), sigma(), residuals()` | محددات الطلب مع السعر والدخل | مقارنة مع lm.fit؛ التفريق RSS/n وRSS/(n-k) |
| 25 · 2.2 | الاستدلال ومجالات الثقة والاختبارات | `summary(), confint(), t.test(), anova()` | هل أثر السعر مختلف عن الصفر؟ | مجال الثقة وتفسير p دون ادعاء احتمال صحة H0 |
| 26 · 2.3 | VIF والبواقي والتباين | `car::vif(), plot.lm(), lmtest::bptest(), influence.measures()` | تشخيص نموذج الاستهلاك | الرسوم تربط بأخطاء افتراضات النموذج |
| 27 · 2.4 | AIC, BIC واختيار النموذج | `AIC(), BIC(), step(), predict()` | مقارنة نماذج الطلب | AIC/BIC على نفس observations؛ holdout مستقل |
| 28 · 2.5a | WLS | `lm(weights=...)` | خطأ متزايد مع حجم المتجر | الأوزان مقلوب التباين عندما تكون معلومة |
| 29 · 2.5b | GLS | `nlme::gls(), nlme::corAR1()` | بواقي مرتبطة زمنياً | المقارنة مع OLS على نفس البيانات |
| 30 · 2.5c | GLM واللوجستي | `glm(family=binomial()), predict(type='response')` | احتمال شراء سلعة أو تعثر | الاحتمال بين 0 و1؛ لا تفسر log-odds كنقطة مئوية |
| 31 · 2.5d | Linear mixed-effects | `nlme::lme() أو lme4::lmer()` | اختلاف مستويات الفروع/البلدان | مقارنة fixed وrandom effects بتصميم صحيح |
| 32 · 2.6 | Bayesian linear regression: exact Normal–Inverse-Gamma | `crossprod(), solve(), qt(), rgamma(), mvtnorm::rmvnorm()` | تحديث التوقعات السابقة لنمو الطلب | صيغ posterior التحليلية تحت prior محدد؛ تحقق مقابل تقريب Monte Carlo |

## 3 — الإحصاء متعدد المتغيرات (المقابل لـ3.1–3.2)

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 33 · 3.1 | Random vectors, covariance, Mahalanobis | `cov(), cor(), mahalanobis(), mvtnorm::rmvnorm()` | مؤشرات دخل وتضخم وبطالة مترابطة | تمييز correlated vs independent ومحاور بوحداتها |
| 34 · 3.2 | Wishart, Multinomial, Dirichlet | `rWishart(), rmultinom(), MCMCpack::rdirichlet()` | توزيع حصص الإنفاق وعدم يقين التباين | الحصص تجمع 1 والمتغيرات العدّية تجمع n |

## 4 — Bayesian (المقابل لـ4.1–4.3)

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 35 · 4.1 | Conjugate Beta–Binomial | `dbeta(), qbeta(), rbeta(), dbinom()` | احتمال الاستجابة لعرض ترويجي | posterior Beta(a+x,b+n-x) |
| 36 · 4.2 | MCMC: Metropolis–Hastings وGibbs | `MCMCpack::MCMCmetrop1R(), MCMCpack::MCMCregress(), coda::effectiveSize()` | تقدير توزيع تأثير السعر | سلاسل مستقلة وتشخيص convergence؛ لا إعادة كتابة sampler |
| 37 · 4.3 | Bayesian regression: PPC, WAIC, LOO | `MCMCpack::MCMCregress(), bayesplot::ppc_dens_overlay(), loo::waic(), loo::loo()` | توزيع الطلب المتوقع ومقارنة نماذج | مصفوفة log-likelihood per draw×observation؛ نفس observations؛ تحقق تشخيصي |

## 5 — الاقتصاد الرياضي

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 38 · 5.1 | العرض والطلب والتوازن | `uniroot(), ggplot2::geom_line()` | Qd=100−2P, Qs=20+2P | P*=20, Q*=60؛ رفض مجال لا يحصر الجذر |
| 39 · 5.2 | مرونة الطلب والعرض وفائض المستهلك والمنتج | `numDeriv::grad(), integrate()` | تغير السعر وتأثيره على الكمية والرفاه | وحدات المرونة صحيحة، الفائض مساحات بين المنحنيات |
| 40 · 5.3 | ضرائب ودعم وحدود سعرية | `uniroot(), integrate()` | وتد ضريبي وانتقال العبء وفقدان الرفاه | سعر المستهلك−سعر المنتج=الضريبة؛ deadweight loss غير سالب |
| 41 · 5.4 | منفعة المستهلك والإنتاج والتكلفة | `optim(), optimize(), constrOptim()` | اختيار سلة مع قيد ميزانية وإنتاج بتكلفة دنيا | قيد الميزانية محترم؛ تحقق من feasible solution |
| 42 · 5.5 | Leontief Input–Output والنمو الاقتصادي | `solve(), eigen(), %*%` | صدمات الطلب على القطاعات وديناميكية رأس المال البسيطة | تحقق spectral radius/feasibility؛ تفريق النمو الاسمي والحقيقي |

## 6 — الاقتصاد القياسي التطبيقي

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 43 · 6.1 | نماذج اقتصادية log-linear وlog-log | `lm(), broom::tidy(), predict()` | مرونة دخل وأسعار مقدرة | قيم log موجبة وتفسير المعامل حسب الصيغة |
| 44 · 6.2 | Robust وHAC standard errors | `sandwich::vcovHC(), sandwich::NeweyWest(), lmtest::coeftest()` | تباين غير ثابت وارتباط متسلسل | المعامل نفسه وتختلف أخطاء التقدير؛ ملاءمة نوع VCOV |
| 45 · 6.3 | Dummy variables والتفاعلات | `factor(), lm(), model.matrix()` | اختلاف الطلب حسب البلد/الموسم | reference group وتفسير التفاعل وعدم dummy trap |
| 46 · 6.4 | Panel data: fixed/random effects | `plm::pdata.frame(), plm::plm(), plm::phtest()` | بلدان وسنوات ومؤشرات اقتصادية | المفتاح بلد/سنة فريد؛ تفسير within vs between |
| 47 · 6.5 | Endogeneity وIV/2SLS | `fixest::feols() بصيغة IV` | تقدير أثر السعر عند تزامن العرض والطلب | شرح relevance وexclusion؛ اختبار weak instruments؛ لا ادعاء السببية آلياً |
| 48 · 6.6 | Difference-in-Differences | `fixest::feols(), fixest::i()` | تغيير ضريبة/سياسة في مجموعتين | pre-trends، التوقيت، افتراض parallel trends؛ عدم التعميم السببي |

## 7 — المؤشرات الاقتصادية والتنبؤ

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 49 · 7.1 | GDP وCPI والتضخم والبطالة وسعر الصرف | `WDI::WDI() تحديث اختياري، dplyr, readr` | تحليل بيانات رسمية سنوية | اسم السلسلة، البلد، الوحدة، السنة والمصدر موثقة؛ لا خلط CPI level بمعدل التضخم |
| 50 · 7.2 | ts، الاتجاه، الموسمية، معدلات النمو | `ts(), diff(), log(), stl(), acf()` | استهلاك أو مؤشر أسعار شهري | محور الزمن صحيح؛ لا حساب موسمية لبيانات سنوية |
| 51 · 7.3 | Stationarity وADF وKPSS | `urca::ur.df(), urca::ur.kpss(), diff()` | GDP و التضخم والفرق الأول | اختلاف الفرضيات الصفرية؛ معالجة الاتجاه |
| 52 · 7.4 | Baseline وExponential Smoothing | `forecast::naive(), forecast::snaive(), forecast::ets(), forecast::forecast()` | توقع مبيعات أو CPI | المقارنة مع baseline على نفس horizon؛ seasonal عند ملاءمة التردد |
| 53 · 7.5 | ARIMA وSARIMA | `forecast::auto.arima(), forecast::Arima(), forecast::checkresiduals()` | توقع مؤشر اقتصادي | التشخيص والفترات؛ seasonal فقط مع بيانات ملائمة |
| 54 · 7.6 | VAR وcointegration/VECM | `vars::VAR(), vars::VARselect(), urca::ca.jo()` | نمو وتضخم وفائدة | اختيار lag من التدريب فقط، استقرار النظام، cointegration ضمن شروطه |
| 55 · 7.7 | Backtesting وscenario forecasting | `forecast::tsCV(), forecast::accuracy(), predict()` | مقارنة ETS/ARIMA/VAR وسيناريوهات | rolling-origin بلا future leakage، MAE/RMSE/MASE على نفس التواريخ |

## 8 — مشاريع اقتصادية متكاملة

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 56 · 8.1 | مشروع سوق العرض والطلب | `uniroot(), ggplot2, integrate()` | سوق افتراضي بضريبة ودعم وسيناريوهات | التوازن، الآثار، وتوثيق الافتراضات |
| 57 · 8.2 | مشروع اقتصاد قياسي | `lm(), sandwich, lmtest, plm/fixest حسب التصميم` | بيانات فعلية مفتوحة أو dataset موثقة | EDA، فرضيات، نموذج بديل، تفسير وقيود، لا causal claims دون تصميم |
| 58 · 8.3 | مشروع توقع مؤشر اقتصادي | `WDI (بيانات سنوية) أو مصدر شهري رسمي، forecast, vars عند توفر عينة` | توقع GDP أو CPI (حسب التردد وتغطية السلسلة) | holdout زمني، rolling backtest، baseline وفترات توقع، تقرير محدوديات |

## المراحل التعليمية
- **مدخل عملي سريع:** 0.1–0.9 ثم 5.1 للطالب الذي يريد تجربة سوق قبل التعمق.
- **المسار الكامل:** 0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 → 8. يبقى كل ملف قابلاً للتشغيل مستقلاً.
- **مسار الاقتصاد القياسي:** 0، الجبر الأساسي، 2.1–2.5، 6، 8.2.
- **مسار التنبؤ:** 0، 2.1–2.4، 3.1، 7، 8.3.
- **مسار الاقتصاد الرياضي:** 0، 1، 5، 8.1.

## مراجع أولية للتنفيذ
- [R manuals](https://cran.r-project.org/manuals.html)، [lm](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/lm.html)، [glm](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/glm.html).
- [Matrix](https://cran.r-project.org/package=Matrix)، [nlme](https://cran.r-project.org/package=nlme)، [car](https://cran.r-project.org/package=car)، [MCMCpack](https://cran.r-project.org/package=MCMCpack)، [coda](https://cran.r-project.org/package=coda).
- [CRAN Econometrics Task View](https://cran.r-project.org/web/views/Econometrics.html)، [plm](https://cran.r-project.org/package=plm)، [fixest](https://cran.r-project.org/package=fixest).
- [forecast](https://cran.r-project.org/package=forecast)، [WDI](https://cran.r-project.org/package=WDI)، [World Bank Indicators API](https://datahelpdesk.worldbank.org/knowledgebase/articles/889392-about-the-indicators-api-documentation).
- [OTexts Forecasting: Principles and Practice](https://otexts.com/fpp3/) مرجع للمفاهيم والتحقق الزمني؛ لا نسخ للنصوص أو الرسوم. نستخدم forecast كواجهة تنفيذ واحدة في المسار لتقليل العبء.
