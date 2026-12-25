---
pretty_name: Surrogacy Laws and Costs by Country (SurrogacyCost.org)
license: cc-by-4.0
language:
- en
- de
- fr
- es
- pt
- ja
- he
- ko
- zh
multilinguality: multilingual
size_categories:
- n<1K
task_categories:
- table-question-answering
- question-answering
tags:
- surrogacy
- law
- legal
- family-law
- assisted-reproduction
- ivf
- costs
- tabular
configs:
- config_name: laws_by_country
  default: true
  data_files: data/laws_by_country.csv
- config_name: laws_by_country_i18n
  data_files: data/laws_by_country_i18n.csv
- config_name: home_country_rules
  data_files: data/home_country_rules.csv
- config_name: law_changes
  data_files: data/law_changes.csv
- config_name: us_state_laws
  data_files: data/us_state_laws.csv
- config_name: cost_estimates
  data_files: data/cost_estimates.csv
- config_name: cost_inputs
  data_files: data/cost_inputs.csv
- config_name: model_probabilities
  data_files: data/model_probabilities.csv
- config_name: published_costs
  data_files: data/published_costs.csv
---

# Surrogacy laws and costs by country

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24979581.svg)](https://doi.org/10.5281/zenodo.24979581)

Who can use gestational surrogacy where, under what rules, and what it costs. This is the dataset
behind [SurrogacyCost.org](https://surrogacycost.org/), an independent, non-commercial reference
for intended parents (no ads, no referral fees, no provider links). Every value here is the value
the live site shows; nothing was added for this release.

**New in v1.1.0:** a dated record of 17 surrogacy law changes and proposals since December 2024
(`law_changes`), including Georgia's ban of 10 December 2026. Georgia is now `prohibited`, and its
cost model has been withdrawn.

- **Law first:** 16 destination countries (status, who is eligible by family type, whether intended
  parents from abroad can use it, non-medical sex selection, pending bills, sources), the rules in
  15 countries or regions of residence (plus a default for everywhere else), and all 50 US states plus DC.
- **Costs second:** modelled totals for 7 destinations (typical P50 and plan-for P90 from 4,000
  simulated journeys), every sourced cost input, the probabilities the model uses, and 37 cost
  figures published elsewhere (surveys, studies and individual journeys).

Data as of **31 October 2026** (law rows for Kyrgyzstan, Armenia, Thailand, Hong Kong and Greece
verified **9 November 2026**; Georgia, Colombia and the law-change record checked **24 December
2026**; published-cost rows checked **10 November 2026**). Release v1.1.0, 25 December 2026.

> **Not legal advice.** Surrogacy law changes often, sometimes within weeks (Kazakhstan closed to
> foreigners on 26 July 2026 and Georgia banned surrogacy on 10 December 2026; bills are pending in
> Mexico, Colombia, Ukraine, Kyrgyzstan and Thailand).
> Check the current position with a licensed lawyer in every country involved before acting.

## Tables

| Config / file | Rows | What one row is | Live page |
|---|---|---|---|
| `laws_by_country` (default) | 16 | a destination country's surrogacy law | [Where is surrogacy legal?](https://surrogacycost.org/where-is-surrogacy-legal) |
| `laws_by_country_i18n` | 160 | the same summary in one of 10 site languages | same page in each language |
| `home_country_rules` | 16 | what the law where intended parents *live* says about surrogacy abroad | [Where is surrogacy legal?](https://surrogacycost.org/where-is-surrogacy-legal) |
| `law_changes` | 17 | one dated law change, court ruling, order, bill or official report | [Surrogacy law changes](https://surrogacycost.org/surrogacy-law-changes) |
| `us_state_laws` | 51 | one US state or DC | [Surrogacy laws by state](https://surrogacycost.org/surrogacy-laws-by-state) |
| `cost_estimates` | 7 | modelled total for one destination | [Surrogacy cost calculator](https://surrogacycost.org/) |
| `cost_inputs` | 90 | one sourced cost line (low / typical / high) | [Methodology](https://surrogacycost.org/methodology) |
| `model_probabilities` | 18 | one probability the simulation draws from | [Methodology](https://surrogacycost.org/methodology) |
| `published_costs` | 37 | a cost figure published by someone else | [Real surrogacy costs](https://surrogacycost.org/real-surrogacy-costs) |

Each table is in `data/` as CSV (UTF-8, comma, header row) and JSON (array of records).
`data/manifest.json` lists row counts and as-of dates.

```python
from datasets import load_dataset
laws = load_dataset("surrogacycost/surrogacy-laws-costs", "laws_by_country", split="train")
```

```python
import pandas as pd
laws = pd.read_csv("https://raw.githubusercontent.com/blowxian/surrogacy-laws-costs-dataset/main/data/laws_by_country.csv")
```

## Fields

### `laws_by_country`

| Field | Type | Meaning |
|---|---|---|
| `country_id` | string | short id used across tables (`us`, `mx`, `co`, `ar`, `ge`, `ca`, `uk`, `kz`, `ua`, `in`, `ru`, `kg`, `am`, `th`, `hk`, `gr`) |
| `country` | string | English name |
| `region` | enum | `north-america`, `latin-america`, `europe`, `asia` |
| `status` | enum | `regulated` (compensated gestational surrogacy permitted under statute or settled case law) · `altruistic` (only without compensation beyond expenses) · `unregulated` (no statute; practised; outcome depends on courts) · `restricted` (some family types only) · `closed-foreigners` (closed to intended parents from abroad) · `prohibited` |
| `status_label` | string | the label the site shows |
| `foreign_intended_parents` | enum | can intended parents from abroad use it: `yes` / `no` / `grey` (no rule either way; practised; outcome uncertain) |
| `eligible_married_different_sex`, `eligible_unmarried_different_sex`, `eligible_two_fathers`, `eligible_two_mothers`, `eligible_single_man`, `eligible_single_woman` | enum | eligibility of each family type under the rule: `yes` / `no` / `grey` |
| `non_medical_sex_selection` | enum | choosing a baby's sex without a medical reason: `banned` / `unregulated` (no rule prohibits it) / `unknown` (not verified at a primary source). Embryo testing for disease is a different question. |
| `pending_change` | bool | a bill that would change who is eligible is before the legislature (details in `summary`) |
| `has_cost_model` | bool | the calculator has a cost model for this destination |
| `confidence` | enum | `primary` = read in the statute, gazette or court record; `secondary` = reliable secondary reporting, not yet read at the primary source |
| `verified_at` | date | when this row was last checked |
| `summary` | string | plain-English summary shown on the site |
| `law_page_url` | url | page on surrogacycost.org with this country's law |
| `cost_page_url` | url | country cost page, when there is one |
| `source_labels`, `source_urls` | string | ` \| `-separated, same order. Commercial providers are named but never linked (empty URL). |

### `laws_by_country_i18n`

`country_id`, `language` (`en`, `de`, `fr`, `es`, `pt` = Brazilian Portuguese, `ja`, `he`, `ko`, `zh` = Simplified, `zh-hant` = Traditional Chinese), `country`, `status_label`, `summary`, `verified_at`, `law_page_url`. Text is the site's own wording in that language, written for readers living in those countries.

### `home_country_rules`

| Field | Type | Meaning |
|---|---|---|
| `residence_id` | string | country (or region) of residence; `au-nsw-qld-act` = New South Wales, Queensland, ACT; `other` = everywhere else |
| `residence` | string | English name |
| `exposure` | enum | `none-known` · `intermediary-ban` (arranging or advertising surrogacy is an offence; targets intermediaries) · `criminal-abroad` (residents can commit an offence by arranging commercial surrogacy anywhere) · `recognition-risk` (no offence for parents, but parentage after a birth abroad may need a court or adoption procedure) |
| `summary` | string | plain-English summary |
| `source_labels`, `source_urls` | string | ` \| `-separated |
| `page_url` | url | page on surrogacycost.org |

### `law_changes`

| Field | Type | Meaning |
|---|---|---|
| `change_id` | string | stable id, `date-place` |
| `event_date` | date | date of the event itself |
| `place` | string | country, state or city |
| `country_id` | string | id in `laws_by_country`, when the country is covered there |
| `status` | enum | `in-force` · `enacted` (passed, not yet in force) · `court` (ruling) · `order` (executive order) · `bill` (not law) · `report` (official recommendation, not law) |
| `effect` | enum | `closes` · `opens` · `papers` (parentage, citizenship or registration) · `proposal` (nothing has changed yet) |
| `title`, `summary`, `affects`, `deadline` | string | what happened, who it affects, and any later fixed date |
| `confidence` | enum | `primary` = legal text or court document read; `secondary` = based on reporting |
| `checked_at` | date | when the entry was last checked |
| `source_labels`, `source_urls` | string | ` \| `-separated, same order |
| `page_url` | url | the entry on surrogacycost.org |

The Georgia entry is `primary` for the criminal-law text (Matsne 7065175, in Georgian). The 1 April
2028 birth-registration date in it comes from Civil.ge reporting.
The record is not a complete history of surrogacy law.

### `us_state_laws`

`state`, `category` (`Permitted by statute` 25 · `Permitted by case law or practice` 21 · `Restricted` 2 · `Contracts unenforceable` 3), `main_statute_or_basis`, `notes`, `secondary_source` (bool: the row relies on law-firm, professional-body or agency summaries, mainly the ASRM Legal Professional Group state survey, rather than statute text we read), `as_of`, `page_url`. Practice in case-law states, especially pre-birth orders, varies by county and judge.

### `cost_estimates`

`destination_id` (`us`, `us-ca` = California, `mx`, `co`, `ar`, `ca`, `kg`), `destination`, `model_kind` (`itemised` = priced line by line; `package` = one program price bundling surrogate, clinic and local legal costs), `scenario` (the calculator's default answers), `typical_p50_usd` (median of 4,000 simulated journeys, rounded to $1,000), `plan_for_p90_usd` (90th percentile: "budget for bad luck"), `mean_embryo_transfers`, `share_more_than_one_transfer`, `simulations`, `page_url`, `as_of`. Figures are 2026 US dollars. The model is deterministic (fixed seed), so the calculator reproduces every row.

### `cost_inputs`

`destination_id`, `model_kind`, `item` (model key), `item_label`, `low_usd`, `typical_usd`, `high_usd`, `assumption` (bool: no published source; a labelled assumption), `source_labels`, `source_urls`, `as_of`. One row per destination × line item. The simulation draws each fixed cost from its low/typical/high range and simulates transfers, retrievals, rematches, twins and C-sections per journey.

### `model_probabilities`

`parameter`, `value` (probability, or a count/multiplier where the name says so), `assumption`, `source_label`, `as_of`. Success and twin rates are SART 2023 national averages; the cesarean rate is CDC/NCHS 2023.

### `published_costs`

`source_type` (`public_study` or `public_journey`), `id`, `kind`, `destination`, `year`, `year_is_report_year` (bool: the year is when the journey was reported, not when it happened), `sample`, `summary`, `figure_original` (as published, original currency), `share_pct`, `approx_usd` (journeys only, approximate), `scope`, `drivers`, `notes`, `source`, `source_url` (empty for commercial providers), `checked`, `page_url`. These are kept apart from the model and from reader reports on purpose.

## Sources and method

- **Law.** Each destination row is a statement about statute text or a court decision on `verified_at`, with its sources. `primary` rows were read in the statute, official gazette or court record; `secondary` rows rely on reliable secondary reporting and are marked as pending primary verification on the site. There is deliberately **no ranking field**: this is a description of eligibility, never a recommendation.
- **Costs.** Ranges come from published fee schedules, nonprofit budgeting guides (Men Having Babies 2023/2024), SART 2023 national success rates and CDC/NCHS 2023 birth data. Values without a published source are marked `assumption = true`. The method is described in full at [surrogacycost.org/methodology](https://surrogacycost.org/methodology).
- **Build.** The files are exported by `scripts/export-dataset.ts` in the site's source from the same data modules that render the pages, and were checked row by row against the live site (`/data/*.csv` endpoints and the rendered law, state and cost pages) on 25 December 2026. `model_probabilities` comes from the same export and was not compared separately.

## Known limitations

- **Not legal advice.** A row can be out of date the day after a law changes. Use `verified_at` and the sources.
- Coverage is 16 destination countries and 15 residence countries or regions, chosen for where intended parents actually go or live; it is not every country.
- `secondary` rows and `secondary_source` states have not been checked against primary text.
- `grey` means no rule either way: practice exists, but the legal outcome is uncertain. It is not "allowed".
- Cost figures are a model of typical journeys in US dollars. NICU stays, premature delivery, lost wages and currency movements are not modelled. Package prices come from providers' published figures, not invoices.
- Published-cost journeys over-represent unusual cases (news coverage); treat them as examples, not typical prices.

## License

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). You may share and adapt the data, including commercially, with attribution to **SurrogacyCost.org** and a link to https://surrogacycost.org/.

## Citation

SurrogacyCost.org (2026). *Surrogacy laws and costs by country* (Version 1.1.0) [Data set]. Zenodo. https://doi.org/10.5281/zenodo.24979581 · Data as of 31 October 2026, law changes to 24 December 2026. https://surrogacycost.org/ · https://github.com/blowxian/surrogacy-laws-costs-dataset

```bibtex
@misc{surrogacycost_2026_laws_costs,
  author       = {{SurrogacyCost.org}},
  title        = {Surrogacy laws and costs by country},
  year         = {2026},
  version      = {1.1.0},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.24979581},
  note         = {Data as of 31 October 2026, law changes to 24 December 2026. CC BY 4.0},
  howpublished = {\url{https://github.com/blowxian/surrogacy-laws-costs-dataset}},
  url          = {https://surrogacycost.org/}
}
```

## Updates and contact

The site is the source of truth; this dataset is re-exported when the data changes (see `CHANGELOG.md`).
Corrections: contact@surrogacycost.org or an issue on GitHub.

- Website: https://surrogacycost.org/
- GitHub: https://github.com/blowxian/surrogacy-laws-costs-dataset
- Hugging Face: https://huggingface.co/datasets/surrogacycost/surrogacy-laws-costs
- Zenodo (DOI, all versions): https://doi.org/10.5281/zenodo.24979581
