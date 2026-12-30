# خريطة المنهج — R for Economics and Econometrics

**الحالة:** المنهج مخطط؛ لا تعني القائمة أن ملفات الدروس نُفذت بعد.

المرجع: [Advanced R from Scratch](https://github.com/Mounir-Almzayek/advanced-r-from-scratch/tree/38153ce7533d6026c4b8de9bd00c7945927c2e0a) (25 درساً). نحتفظ بالمفاهيم 1.1–4.3؛ نقسم درس 2.5 إلى أربعة دروس لأنه يجمع أربع عائلات نماذج. نُضيف أساسيات اللغة، ثم اقتصاد رياضي، قياسي، وتنبؤ، ثم مشاريع. الناتج 58 درساً ولا يشترط إنهاء الجميع في جلسة واحدة.

كل صف هو عقد تعليمي: رقم ثابت ومجلد مستقل، سؤال اقتصادي، توابع R ونقطة تحقق. تمت المراجعة الأولية لكل ملفات المرجع الـ25 وأهم واجهات R الحساسة؛ يبقى تشغيل التوابع وإثبات المخرجات واجباً عند التنفيذ. يربط manifest كل درس من 1–4 بمسار الملف الأصلي. الأمثلة المقترحة ليست نتائج تدريب حقيقية قبل تنفيذها.

## 0 — أساسيات لغة R وتحليل البيانات

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 01 · 0.1 | بيئة R والمشاريع والبكجات | `Rscript --vanilla, getwd(), help(), library(), requireNamespace(), ::, sessionInfo()` | فتح مشروع اقتصادي ومعرفة مصدر كل تابع | التفريق بين install.packages() وlibrary() وpkg::؛ عدم تثبيت أي بكج أثناء الدرس |
| 02 · 0.2 | المتغيرات والأنواع والعمليات | `<-, class(), typeof(), arithmetic` | حساب إيرادات متجر وتكلفته وربحه | 100×12−850 = 350 |
| 03 · 0.3 | المتجهات والفهرسة وNA | `c(), seq(), rep(), [, is.na(), sum(na.rm=TRUE)` | أسعار 6 أشهر ومؤشرات مفقودة | لا يعامل NA كصفر؛ الفهرسة تبدأ من 1 |
| 04 · 0.4 | Lists وfactors وdata frames | `list(), data.frame(), factor(), str(), $` | جدول أسعار مناطق وأشهر | كل عمود بطول صحيح؛ factor لا يتحول إلى سعر رقمي خاطئ |
| 05 · 0.5 | الشروط والحلقات والـvectorization | `if, else, for, while, ifelse(), lapply()` | تصنيف التضخم وحساب تغير الأسعار | الحل الحلقي والـvectorized يعيدان نفس التصنيف |
| 06 · 0.6 | التوابع، الوسائط، scope وseed | `function(), return(), set.seed(), stopifnot()` | تابع صغير لحساب النمو النسبي (ليس إعادة بناء خوارزمية) | الزيادة من 100 إلى 110 هي 10%؛ المقام صفر، NA، والمدخل غير العددي يُعامل صراحة؛ seed ثابت |
| 07 · 0.7 | قراءة وتنظيف البيانات | `readr::read_csv(), dplyr::mutate(), tidyr::drop_na()` | CSV مؤشرات: أنواع تواريخ ووحدات وقيم مفقودة | count الصفوف قبل/بعد، readr::problems()، وحدات وتردد واضحان؛ لا إسقاط NA صامت |
| 08 · 0.8 | تصفية وتجميع وربط البيانات | `dplyr::filter(), select(), group_by(), summarise(), left_join(), tidyr::pivot_longer()` | ربط مؤشرات البلدان على المفتاح بلد/سنة | كشف تكرار المفتاح وفشل many-to-many غير المقصود |
| 09 · 0.9 | رسوم وإحصاء وصفي | `ggplot2::ggplot(), geom_line(), geom_point(), summary(), quantile()` | سلاسل أسعار ودخل وتوزيع | محاور ووحدات صحيحة ونتائج summary حقيقية |

## 1 — الجبر الخطي: المقابل المباشر لـ1.1–1.13 في المسار القديم

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 10 · 1.1 | Scalars, vectors, matrices | `matrix(), dim(), nrow(), ncol()` | جدول كميات قطاعات وفترات | matrix(1:6,2,3,byrow=TRUE) أبعاد 2×3 |
| 11 · 1.2 | عمليات المصفوفات | `+, *, t(), %*%, crossprod(), rowSums(), colSums()` | مصفوفة كميات × أسعار لإجمالي القيمة | تطابق العمليات الأربع القديمة (الجمع، Hadamard، ضرب مصفوفات، transpose)؛ أبعاد متوافقة |
| 12 · 1.3 | أنظمة المعادلات الخطية | `solve(A,b), qr.solve()` | حل عرض وطلب خطيين كسطرين | A %*% x ≈ b؛ كشف singular وnear-singular باستخدام rcond()؛ الفرق بين solve() وleast squares |
| 13 · 1.4 | فضاءات وشبه فضاءات واستقلال ورتبة | `qr(A, LAPACK=FALSE, tol=...), qr.R(), Matrix::rankMatrix()` | مؤشرات اقتصادية تعيد التعبير عن نفس المعلومة | متغير مكرر يخفض الرتبة؛ توضيح الرتبة العددية والتسامح؛ LAPACK=TRUE لا يكتشف rank deficiency |
| 14 · 1.5 | الأساس والبعد والتحويلات الخطية | `qr(A, LAPACK=FALSE), qr.Q(), qr.R(), %*%` | تحويل متجه كميات إلى متجه إيرادات قطاعية | اختيار أول rank أعمدة Q فقط كأساس؛ التحقق من reconstruction مع pivot ومن نفس الفضاء |
| 15 · 1.6 | المحدد والمقلوب | `det(), determinant(), solve()` | قابلية عكس نظام سوقين | A %*% solve(A) ≈ I؛ لا inverse لحل المعادلة دون ضرورة |
| 16 · 1.7 | الرتبة والتعامد | `crossprod(v1,v2), qr(), Matrix::rankMatrix()` | تمييز عوامل اقتصادية متعامدة | crossprod(v1,v2)=0 لغير صفريين؛ Q^T Q≈I للدوران؛ تمييز basis من rank |
| 17 · 1.8 | الجداء الداخلي والإسقاط العمودي | `crossprod(), sqrt(sum(x^2)), acos(), qr.fitted(), qr.resid()` | إسقاط استهلاك على فضاء الدخل والأسعار | الجداء 32، النورم sqrt(14)، الزاوية ≈12.93°؛ رفض زاوية متجه صفري؛ A^T r≈0، P²≈P للمثالين |
| 18 · 1.9 | القيم الذاتية والمتجهات والقطرية | `eigen(symmetric=TRUE), qr(), solve()` | استقرار نموذج انتقال بين قطاعين | شرح صلة QR algorithm بـeigen دون إعادة بناء الخوارزمية؛ Av≈λv، A≈VΛV⁻¹ عند قابلية القطرية |
| 19 · 1.10 | المصفوفات موجبة التعريف | `isSymmetric(), eigen(symmetric=TRUE), chol()` | مصفوفة تباين لمحفظة ونفقات | التماثل أولاً؛ قيم ذاتية موجبة؛ chol يفشل للمثال غير PD؛ لا نفترض أن أي covariance موجب قطعاً |
| 20 · 1.11 | Cholesky, LU, QR, SVD | `chol(), Matrix::lu(), Matrix::expand(), qr(), svd()` | حل وتلخيص مصفوفة مؤشرات | إعادة البناء مع permutation من factorization الحقيقي؛ SVD signs غير فريدة؛ لا مقارنة اتجاه singular vector حرفياً |
| 21 · 1.12 | معايير المصفوفات وحساب المشتقات | `norm(A,type='F'/'2'/'1'/'I'), numDeriv::grad(), numDeriv::hessian()` | حساسية دالة التكلفة والتقريب المحلي | Frobenius وspectral و1 و∞؛ تدرج x^T A x يساوي (A+A^T)x؛ تسامح عددي |
| 22 · 1.13 | Kronecker وHadamard | `kronecker(), *` | توسيع مصفوفة القطاعات عبر السنوات | الأبعاد والضرب العنصري صحيحان |

## 2 — الإحصاء والاستدلال والنماذج (المقابل لـ2.0–2.6)

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 23 · 2.0 | التوزيعات والتوابع الإحصائية | `gamma(), lgamma(), beta(), lbeta(), d/p/q/rnorm, d/p/q/rgamma, d/p/q/rbeta, pt(), qt(), pf(lower.tail=FALSE), dnorm(log=TRUE), quantile(type=7)` | عدم يقين النمو والطلب | تغطية كل التوابع الـ15 الأصلية؛ inverse CDF بعيداً عن الأطراف؛ F upper tail بلا 1-pf؛ التمييز بين sample quantile وtheoretical quantile |
| 24 · 2.1 | الانحدار المتعدد OLS وMLE الغاوسي | `lm(), model.matrix(), coef(), logLik(), sigma(), residuals()` | محددات الطلب مع السعر والدخل | مقارنة مع lm.fit؛ التفريق RSS/n وRSS/(n-k) |
| 25 · 2.2 | الاستدلال ومجالات الثقة والاختبارات | `summary(), confint(), t.test(), anova(), pf(lower.tail=FALSE)` | هل أثر السعر مختلف عن الصفر؟ | overall F-test وsequential Type-I ANOVA تتغير بإعادة ترتيب المتغيرات؛ تفسير CI وp دون افتراض احتمال صحة H0 |
| 26 · 2.3 | VIF والبواقي والتباين | `car::vif(), plot.lm(), lmtest::bptest(), influence.measures()` | تشخيص نموذج الاستهلاك | الرسوم تربط بأخطاء افتراضات النموذج |
| 27 · 2.4 | AIC, BIC واختيار النموذج | `AIC(), BIC(), extractAIC(), step(direction='forward', scope=..., k=2 أو log(n)), predict()` | مقارنة نماذج الطلب | المقارنة على نفس observations؛ AIC(lm) وextractAIC قد يختلفان بثابت؛ لا خلط selection/test أو تفسير post-selection p كأنها مسبقة |
| 28 · 2.5a | WLS | `lm(weights=...)` | خطأ متزايد مع حجم المتجر | الأوزان موجبة ومقلوب التباين عندما تكون معلومة؛ لا خلطها مع تكرار الملاحظات |
| 29 · 2.5b | GLS | `nlme::gls(), nlme::corAR1()` | بواقي مرتبطة زمنياً | ترتيب الوقت داخل المجموعة؛ معامل AR(1) قابل للتقدير؛ بيانات OLS وGLS نفسها؛ المقارنة بين fixed effects بـML لا REML |
| 30 · 2.5c | GLM واللوجستي | `glm(family=binomial()), predict(type='response')` | احتمال شراء سلعة أو تعثر | الاحتمال بين 0 و1؛ لا تفسر log-odds كنقطة مئوية |
| 31 · 2.5d | Linear mixed-effects | `nlme::lme(method='REML'), nlme::fixef(), nlme::ranef()` | اختلاف مستويات الفروع/البلدان | random intercept منفصل عن fixed effect؛ تفسير shrinkage؛ التحقق من convergence وعدم مقارنة REML بين fixed effects مختلفة |
| 32 · 2.6 | Bayesian linear regression: exact Normal–Inverse-Gamma | `crossprod(), solve(), qt(), MCMCpack::rinvgamma(), mvtnorm::rmvnorm()` | تحديث التوقعات السابقة لنمو الطلب | β\|σ²~N(m₀,σ²V₀), σ²~IG(a₀,b₀)؛ mn/Vn/an/bn ومجالات Student-t وmean إذا an>1؛ تحقق analytic vs Monte Carlo تحت prior نفسه |

## 3 — الإحصاء متعدد المتغيرات (المقابل لـ3.1–3.2)

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 33 · 3.1 | Random vectors, covariance, Mahalanobis | `cov(), cor(), mahalanobis(), mvtnorm::rmvnorm()` | مؤشرات دخل وتضخم وبطالة مترابطة | mahalanobis() يعيد المسافة المربعة D²؛ covariance sample denominator n-1؛ كشف covariance singular |
| 34 · 3.2 | Wishart, Multinomial, Dirichlet | `rWishart(), rmultinom(), MCMCpack::rdirichlet()` | توزيع حصص الإنفاق وعدم يقين التباين | rWishart: E[W]=dfΣ؛ rmultinom: مجموع الأعمدة n؛ Dirichlet: مجموع الصفوف 1؛ تحقق orientation |

## 4 — Bayesian (المقابل لـ4.1–4.3)

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 35 · 4.1 | Conjugate Beta–Binomial | `dbeta(), qbeta(), rbeta(), dbinom()` | احتمال الاستجابة لعرض ترويجي | posterior Beta(a+x,b+n-x) |
| 36 · 4.2 | MCMC: Metropolis–Hastings وGibbs | `MCMCpack::MCMCmetrop1R(), MCMCpack::MCMCregress(), coda::mcmc.list(), coda::effectiveSize(), coda::gelman.diag()` | تقدير توزيع تأثير السعر | MH normal mean مقابل posterior analytic؛ Gibbs mean/unknown variance عبر intercept-only MCMCregress؛ seed صريح منفصل لكل chain؛ trace/ESS/R-hat وتشخيص convergence |
| 37 · 4.3 | Bayesian regression: PPC, WAIC, LOO | `MCMCpack::MCMCregress(), bayesplot::ppc_dens_overlay(), dnorm(log=TRUE), loo::waic(), loo::loo(), loo::loo_compare()` | توزيع الطلب المتوقع ومقارنة نماذج | prior β~N(b0,B0^-1) مستقل عن σ²؛ IG(c0/2,d0/2)؛ yrep/log_lik draw×observation؛ PPC mean/sd/max ليس p-value كلاسيكي؛ Pareto-k/WAIC warnings |

## 5 — الاقتصاد الرياضي

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 38 · 5.1 | العرض والطلب والتوازن | `uniroot(), ggplot2::geom_line()` | Qd=100−2P, Qs=20+2P | P*=20, Q*=60؛ مجال [0,50]، bracket بلا sign change يرفض، الحد الاقتصادي للكمية غير السالبة |
| 39 · 5.2 | مرونة الطلب والعرض وفائض المستهلك والمنتج | `numDeriv::grad(), integrate()` | تغير السعر وتأثيره على الكمية والرفاه | وحدات المرونة صحيحة، الفائض مساحات بين المنحنيات |
| 40 · 5.3 | ضرائب ودعم وحدود سعرية | `uniroot(), integrate()` | وتد ضريبي وانتقال العبء وفقدان الرفاه | Pc−Pp=tax؛ مثال tax=10: Pc=25, Pp=15, Q=50, DWL=50 (نفس السوق الخطي)؛ سقف/أرضية سعرية تشمل binding/nonbinding ونقص/فائض |
| 41 · 5.4 | منفعة المستهلك والإنتاج والتكلفة | `optim(), optimize(), constrOptim()` | اختيار سلة مع قيد ميزانية وإنتاج بتكلفة دنيا | constrOptim يبدأ strictly feasible؛ قيد ميزانية feasible، حدود عدم السلبية، corner solution عند تحقق شروطه |
| 42 · 5.5 | Leontief Input–Output والنمو الاقتصادي | `solve(), eigen(), %*%` | صدمات الطلب على القطاعات وديناميكية رأس المال البسيطة | تحقق spectral radius/feasibility؛ تفريق النمو الاسمي والحقيقي |

## 6 — الاقتصاد القياسي التطبيقي

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 43 · 6.1 | نماذج اقتصادية log-linear وlog-log | `lm(), broom::tidy(), predict()` | مرونة دخل وأسعار مقدرة | قيم log موجبة وتفسير المعامل حسب الصيغة |
| 44 · 6.2 | Robust وHAC standard errors | `sandwich::vcovHC(), sandwich::NeweyWest(), lmtest::coeftest()` | تباين غير ثابت وارتباط متسلسل | HC لمشاهدات مستقلة بتباين غير ثابت؛ HAC عند dependence زمني مرتب؛ coef ثابت وVCOV يتغير؛ lag موثق |
| 45 · 6.3 | Dummy variables والتفاعلات | `factor(), lm(), model.matrix()` | اختلاف الطلب حسب البلد/الموسم | reference group وتفسير التفاعل وعدم dummy trap |
| 46 · 6.4 | Panel data: fixed/random effects | `plm::pdata.frame(), plm::plm(), plm::phtest()` | بلدان وسنوات ومؤشرات اقتصادية | المفتاح بلد/سنة فريد؛ تفسير within vs between |
| 47 · 6.5 | Endogeneity وIV/2SLS | `fixest::feols() بصيغة IV, fixest::fitstat()` | تقدير أثر السعر عند تزامن العرض والطلب | relevance وexclusion (الأخير ليس مثبتاً باختبار واحد)؛ first-stage/weak-IV diagnostics؛ لا ادعاء السببية آلياً |
| 48 · 6.6 | Difference-in-Differences | `fixest::feols(), fixest::i()` | تغيير ضريبة/سياسة في مجموعتين | مثال 2×2 ثم event-time إن كانت البيانات تسمح؛ pre-trends ليست إثبات parallel trends؛ لا TWFE بسيط مع staggered treatment غير متجانس |

## 7 — المؤشرات الاقتصادية والتنبؤ

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 49 · 7.1 | GDP وCPI والتضخم والبطالة وسعر الصرف | `WDI::WDI() تحديث اختياري، dplyr, readr` | تحليل بيانات رسمية سنوية | GDP الحقيقي/نموه، CPI level/Inflation rate، البطالة وتعريف العملة؛ السلاسل السنوية من WDI غير مناسبة لseasonal monthly؛ توثيق التاريخ والوحدة |
| 50 · 7.2 | ts، الاتجاه، الموسمية، معدلات النمو | `ts(), diff(), log(), stl(), acf()` | استهلاك أو مؤشر أسعار شهري | stl فقط لسلسلة موسمية منتظمة كافية؛ growth=100*(x_t/x_{t-1}-1)؛ نمو log ≈ النسبة للتغيرات الصغيرة |
| 51 · 7.3 | Stationarity وADF وKPSS | `urca::ur.df(), urca::ur.kpss(), diff()` | GDP و التضخم والفرق الأول | ADF H0 unit root وKPSS H0 stationarity؛ نوع deterministic term وlag موضحان؛ عدم تفسير عدم الرفض كإثبات |
| 52 · 7.4 | Baseline وExponential Smoothing | `forecast::naive(), forecast::snaive(), forecast::ets(), forecast::forecast()` | توقع مبيعات أو CPI | المقارنة مع baseline على نفس horizon؛ seasonal عند ملاءمة التردد |
| 53 · 7.5 | ARIMA وSARIMA | `forecast::auto.arima(), forecast::Arima(), forecast::checkresiduals()` | توقع مؤشر اقتصادي | التشخيص والفترات؛ seasonal فقط مع بيانات ملائمة |
| 54 · 7.6 | VAR وcointegration/VECM | `vars::VAR(), vars::VARselect(), vars::roots(), urca::ca.jo(), vars::vec2var()` | نمو وتضخم وفائدة | lag من train فقط؛ VAR مستقر للبيانات المناسبة، VECM فقط عند cointegration؛ sample adequacy؛ توقع جدول زمن مطابق |
| 55 · 7.7 | Backtesting وscenario forecasting | `forecast::tsCV() للـunivariate، forecast::accuracy()، rolling origins مستقلة للـVAR` | مقارنة ETS/ARIMA/VAR وسيناريوهات | fit لكل origin على تاريخه فقط؛ نفس horizon والفترات؛ MAE/RMSE/MASE train-only scaling (denom=0 => NA موثق)؛ prediction interval coverage |

## 8 — مشاريع اقتصادية متكاملة

| # | المفهوم | التوابع المرشحة | المثال الاقتصادي | تحقق الدرس |
|---|---|---|---|---|
| 56 · 8.1 | مشروع سوق العرض والطلب | `uniroot(), ggplot2, integrate()` | سوق افتراضي بضريبة ودعم وسيناريوهات | التوازن، الآثار، وتوثيق الافتراضات |
| 57 · 8.2 | مشروع اقتصاد قياسي | `lm(), sandwich, lmtest, plm/fixest حسب التصميم` | بيانات فعلية مفتوحة أو dataset موثقة | EDA، فرضيات، نموذج بديل، تفسير وقيود، لا causal claims دون تصميم |
| 58 · 8.3 | مشروع توقع مؤشر اقتصادي | `WDI (بيانات سنوية) أو مصدر شهري رسمي، forecast, vars عند توفر عينة` | توقع GDP أو CPI (حسب التردد وتغطية السلسلة) | تجميد cutoff وtest منهجي قبل الاختيار؛ rolling-origin داخل train/validation؛ naïve/seasonal baseline، intervals، مقارنة عادلة وتقرير محدوديات |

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
