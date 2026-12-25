# Changelog

## 1.1.0 — RELEASE_ISO

- New table `law_changes` (17): dated law changes, court rulings, orders, bills and official reports.
- Georgia: `restricted` → `prohibited` after the ban of 10 December 2026 (Criminal Code amendment read in
  the official gazette, Matsne 7065175; the 2028 registration date is from Civil.ge). Its cost model is withdrawn: `cost_estimates` 8 → 7 rows,
  `cost_inputs` 99 → 90.
- Colombia: a bill to ban surrogacy passed the first of four debates on 18 November 2026.
- Ukraine: bills 16258 and 16259 added. Florida: Ch. 2026-66 added.

## 1.0.0 — 2026-12-07

First public release, exported from surrogacycost.org (data as of 2026-10-31; law rows for
Kyrgyzstan, Armenia, Thailand, Hong Kong and Greece verified 2026-11-09; published costs checked
2026-11-10). Tables: laws_by_country (16), laws_by_country_i18n (160), home_country_rules (16),
us_state_laws (51), cost_estimates (8), cost_inputs (99), model_probabilities (18),
published_costs (37). Checked row by row against the live site on 2026-12-07.
