# Statistics Reference

Use this reference when selecting, implementing, or reviewing statistical methods in R.

## Method Selection

- Start from the study design: independent groups, paired/repeated measures, longitudinal, clustered, nested, time-to-event, count, binary, ordinal, compositional, or high-dimensional data.
- Match the model to the outcome scale:
  - Continuous: `lm`, robust regression, mixed models, GAMs when nonlinear structure matters.
  - Binary: logistic regression with `glm(family = binomial)`.
  - Counts: Poisson or negative binomial; check overdispersion before trusting Poisson inference.
  - Time-to-event: Cox models, Kaplan-Meier estimates, competing-risk methods when relevant.
  - Repeated/clustered: mixed effects (`lme4`, `nlme`) or marginal models when the estimand is population-average.
- For simple two-group comparisons, prefer a model formulation when covariates, blocking, repeated measures, or adjusted estimates are needed.
- Use nonparametric tests only when the estimand and assumptions make sense; do not use them as an automatic replacement for any non-normal result.

## Assumptions and Diagnostics

- Check data structure first: duplicates, missingness, outliers, impossible values, factor levels, and sample sizes by group.
- For linear models, inspect residual plots, leverage/influence, nonlinearity, heteroscedasticity, and collinearity.
- For generalized models, inspect convergence, separation, overdispersion, calibration, and influential observations.
- For mixed models, inspect random-effect structure, singular fits, convergence warnings, and whether the number of groups supports the model.
- For time series or spatial data, avoid treating autocorrelated observations as independent.

## Reporting

- Report sample size used by each model or test.
- Report estimates, uncertainty intervals, test statistic when relevant, degrees of freedom when relevant, p-values, and effect-size interpretation.
- State reference levels for categorical predictors and units for continuous predictors.
- For transformed outcomes or predictors, report results in interpretable units when possible.
- For multiple tests, state whether adjustment was applied and why.

## Useful R Packages

- Core modeling: `stats`, `broom`, `car`, `sandwich`, `lmtest`, `performance`.
- Mixed models: `lme4`, `lmerTest`, `nlme`, `emmeans`.
- Survival: `survival`, `survminer`.
- Counts and GLMs: `MASS`, `glmmTMB`, `DHARMa`.
- Model tables: `modelsummary`, `gtsummary`, `broom`.
- Power and simulation: `pwr`, `simr`, custom simulation scripts.

Check package availability before adding dependencies to an existing project.
