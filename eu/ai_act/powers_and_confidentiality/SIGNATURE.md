# SIGNATURE — eu/ai_act/powers_and_confidentiality

## Public query surface

The surface has two layers.

**Contract queries.** The eight contract queries and the input check are fixed by the order's INTERFACE. They are exported by `powers_and_confidentiality.clausal` and re-exported by the package facade.

**Scaffold facade.** The facade predicates wrap the contract queries in one QUESTION term:

    question(QueryName, Profile, Argument, AssessmentDate)

- QueryName is one of the eight query atoms below.
- Argument is the ITEM for `provider_material_access`, the REQUEST for `fundamental_rights_body_access`, and the atom `none` for every other query.

### Totality and determinism

- Every query yields exactly ONE solution for every call, including an unbound or ill-typed input. The input check never fails and never raises.
- No `!`, `->` or `*->` is used. Single-solution behaviour comes from three things:
  - mutually exclusive ladder clauses, guarded by NOT of earlier steps;
  - once/1-guarded defeaters;
  - the deterministic status engine.
- Ground verdict atoms are folded into clause heads (C17).

### Statutory figures

This package owns no imported statutory figures. The four Art 113 dates are its own value facts and live in the slice.

## Verdict STATUS atoms (replace the scaffold placeholder `{required, permitted, not_applicable}`)

`powers_and_confidentiality_status(Question, Status)` maps the RESULT of the query asked to one deontic STATUS atom:

| Status | Results that map to it |
|---|---|
| `required` (a duty binds) | `full_access_to_be_granted_by_the_provider`, `source_code_access_to_be_granted`, `access_to_be_granted_by_the_market_surveillance_authority`, `testing_to_be_organised_by_the_market_surveillance_authority`, `bound_to_respect_confidentiality_under_article_78_1`, `prior_consultation_of_the_originating_authority_and_the_deployer_required` |
| `permitted` (a power is available) | `may_suspend_terminate_or_require_modification` |
| `not_required` (no duty or power arises) | `no_access_right_under_article_74_12`, `no_source_code_access_under_article_74_13`, `no_access_right_under_article_77_1`, `no_testing_duty_under_article_77_3`, `no_measure_under_article_76_3`, `not_bound_by_article_78_1`, `no_prior_consultation_required_under_article_78_3`, `not_a_body_under_article_77_1`, `not_a_high_risk_ai_system` |
| `competence_allocated` (a supervising authority is named) | `ai_office_exclusively_competent_under_article_75_1_a`, `ai_office_exclusively_competent_under_article_75_1_b`, `european_data_protection_supervisor`, `data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680`, `authority_identified_by_the_member_state_under_article_74_7`, `national_financial_supervisory_authority`, `authority_designated_by_the_member_state_under_article_74_3`, `sectoral_market_surveillance_authority_under_annex_i_section_a`, `national_market_surveillance_authority` |
| `competence_not_allocated` | `ai_office_not_competent_for_this_deployer`, `ai_office_not_exclusively_competent`, `no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity` |
| `compliant` | `meets_article_76_4` |
| `non_compliant` | `does_not_indicate_how_to_challenge_it`, `does_not_indicate_the_grounds`, `indicates_neither_the_grounds_nor_how_to_challenge_it` |
| `not_applicable` | `not_applicable_on_date` |
| `indeterminate` | any `indeterminate([Key])` |
| `needs_legal_review` | any `needs_legal_review(_, _)` |
| `input_problems` | any `input_problems(_)` |

The mapping is one fact per result atom: `result_status(ResultAtom, Status)`. The status-compound rows match on the functor and are written as separate head-folded clauses.

## Profile keys (thirty, root_exports order; bare atoms; read only via `profile_get/3`)

| Order | Key | Kind | Values |
|---|---|---|---|
| 1 | `union_institution_status` | enumeration | `not_a_union_institution_body_office_or_agency`, `union_institution_body_office_or_agency`, `court_of_justice_acting_in_its_judicial_capacity` |
| 2 | `supervised_operator_is_the_provider_or_in_the_providers_undertaking` | crisp | true / false |
| 3 | `based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking` | crisp | true / false |
| 4 | `part_of_a_designated_very_large_online_platform_or_search_engine` | outside fact | `attested(true\|false, attestation(By, At, Reason, Evidence))` |
| 5 | `high_risk_classification` | enumeration | `high_risk_under_annex_iii`, `high_risk_under_annex_i_only`, `not_high_risk` |
| 6 | `annex_iii_area` | enumeration | `annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy`, `annex_iii_point_1_other_use`, `annex_iii_point_2`, `annex_iii_point_3`, `annex_iii_point_4`, `annex_iii_point_5`, `annex_iii_point_6`, `annex_iii_point_7`, `annex_iii_point_8_administration_of_justice`, `annex_iii_point_8_other_part`, `not_referred_to_in_annex_iii` |
| 7 | `annex_i_product` | enumeration | `annex_i_section_a`, `annex_i_section_b`, `not_related_to_an_annex_i_product` |
| 8 | `provider_category` | enumeration | `law_enforcement_or_border_management_authority`, `regulated_financial_institution`, `other_provider` |
| 9 | `placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution` | crisp | true / false |
| 10 | `in_direct_connection_with_the_provision_of_financial_services` | judgement | true / false / unsure |
| 11 | `member_state_designated_another_authority_under_article_74_3` | outside fact | attested term |
| 12 | `member_state_identified_another_authority_under_article_74_7` | outside fact | attested term |
| 13 | `access_necessary_to_fulfil_the_tasks` | judgement | true / false / unsure |
| 14 | `reasoned_request_for_source_code_made` | crisp | true / false |
| 15 | `source_code_access_necessary_to_assess_conformity` | judgement | true / false / unsure |
| 16 | `verification_on_data_and_documentation_exhausted_or_insufficient` | judgement | true / false / unsure |
| 17 | `body_supervises_or_enforces_union_law_protecting_fundamental_rights` | crisp | true / false |
| 18 | `information_created_or_maintained_under_this_regulation` | crisp | true / false |
| 19 | `access_necessary_for_the_mandate_within_the_jurisdiction` | judgement | true / false / unsure |
| 20 | `reasoned_request_for_testing_made` | crisp | true / false |
| 21 | `documentation_insufficient_to_ascertain_an_infringement` | judgement | true / false / unsure |
| 22 | `informed_of_a_serious_incident` | crisp | true / false |
| 23 | `grounds_that_the_testing_conditions_are_not_met` | judgement | true / false / unsure |
| 24 | `decision_indicates_the_grounds` | crisp | true / false |
| 25 | `decision_indicates_how_to_challenge_it` | crisp | true / false |
| 26 | `involved_in_the_application_of_this_regulation` | crisp | true / false |
| 27 | `obtained_in_carrying_out_its_tasks_and_activities` | crisp | true / false |
| 28 | `exchanged_on_a_confidential_basis_between_competent_authorities` | crisp | true / false |
| 29 | `used_by_law_enforcement_border_control_immigration_or_asylum_authorities` | crisp | true / false |
| 30 | `disclosure_would_jeopardise_public_and_national_security_interests` | judgement | true / false / unsure |

### Values outside the profile

- **Outside-fact Evidence:** `url(Url, RetrievedAt)`, `document(UploadId, Sha256)` or `none`. The attested fields are never read, compared or computed with.
- **Item atoms** (argument of `provider_material_access/5`): `documentation_and_data_sets`, `source_code`.
- **Request atoms** (argument of `fundamental_rights_body_access/5`): `information_or_documentation`, `testing_of_the_high_risk_ai_system`.
- **ASSESSMENT_DATE:** a `date(Year, Month, Day)` term of integers. It must be a real calendar day with Year from 1 to 9999. It is not a profile key.
- **No numeric keys:** there is no money or count key, so no unit suffix is needed.

## Citation-key atoms (canonical lexicon `_lexicon/citations.yaml`; never shortened)

- **Art 113 (dates):** `eu_reg_2024_1689_art_113`, `eu_reg_2024_1689_art_113_b`, `eu_reg_2024_1689_art_113_c`, `eu_reg_2024_1689_art_113_c_i`, `eu_reg_2024_1689_art_113_c_ii`
- **Art 74 (market surveillance authority and provider access):** `eu_reg_2024_1689_art_74_1`, `eu_reg_2024_1689_art_74_3`, `eu_reg_2024_1689_art_74_6`, `eu_reg_2024_1689_art_74_7`, `eu_reg_2024_1689_art_74_8`, `eu_reg_2024_1689_art_74_9`, `eu_reg_2024_1689_art_74_12`, `eu_reg_2024_1689_art_74_13`, `eu_reg_2024_1689_art_74_13_a`, `eu_reg_2024_1689_art_74_13_b`
- **Art 75 (AI Office competence):** `eu_reg_2024_1689_art_75_1`, `eu_reg_2024_1689_art_75_1_a`, `eu_reg_2024_1689_art_75_1_a_i`, `eu_reg_2024_1689_art_75_1_a_ii`, `eu_reg_2024_1689_art_75_1_a_iii`, `eu_reg_2024_1689_art_75_1_a_iv`, `eu_reg_2024_1689_art_75_1_b`
- **Art 76 (real-world testing):** `eu_reg_2024_1689_art_76_3`, `eu_reg_2024_1689_art_76_3_a`, `eu_reg_2024_1689_art_76_3_b`, `eu_reg_2024_1689_art_76_4`
- **Art 77 (fundamental-rights bodies):** `eu_reg_2024_1689_art_77_1`, `eu_reg_2024_1689_art_77_1a`, `eu_reg_2024_1689_art_77_3`
- **Art 78 (confidentiality):** `eu_reg_2024_1689_art_78_1`, `eu_reg_2024_1689_art_78_3`
- **Outside-fact targets** (used only inside `cross_reference_unresolved/2` and `resolution/2`):
  - `designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065`
  - `member_state_designation_of_a_market_surveillance_authority_under_article_74_3`
  - `member_state_identification_of_a_market_surveillance_authority_under_article_74_7`

## Public predicates (one line each)

### Contract queries

The exact ladders are in the slice section below.

- `ai_office_competence(Profile, AssessmentDate, Result, Basis, Citations)`: is the AI Office exclusively competent for this provider or deployer? Cites Art 75(1), (1)(a), (a)(i) to (iv), (1)(b); Art 113.
- `market_surveillance_authority(Profile, AssessmentDate, Result, Basis, Citations)`: which authority is the market surveillance authority for this system? Cites Art 74(1), (3), (6), (7), (8), (9); Art 113.
- `provider_material_access(Profile, Item, AssessmentDate, Result, Citations)`: must the provider grant documentation and data-set access (Art 74(12)) or source-code access (Art 74(13), (a), (b))? Also cites Art 113, (c), (c)(i), (c)(ii).
- `fundamental_rights_body_access(Profile, Request, AssessmentDate, Result, Citations)`: does a fundamental-rights body get information access (Art 77(1), (1a)) or organised testing (Art 77(3))? Also cites Art 113, (c), (c)(i), (c)(ii).
- `real_world_testing_measure(Profile, AssessmentDate, Result, Citations)`: may the authority suspend, terminate or modify the testing? Cites Art 76(3), (a), (b); Art 113.
- `testing_decision_statement(Profile, AssessmentDate, Result, Citations)`: does the decision or objection state its grounds and how to challenge it? Cites Art 76(4); Art 113.
- `confidentiality_duty(Profile, AssessmentDate, Result, Citations)`: is the person bound by confidentiality? Cites Art 78(1); Art 113, (b).
- `confidential_disclosure_consultation(Profile, AssessmentDate, Result, Citations)`: is prior consultation needed before disclosure? Cites Art 78(3); Art 113, (b), (c), (c)(i).
- `powers_and_confidentiality_input_problems(Profile, Problems)`: the typed input check (bare problem list, never wrapped); cites the input contract, not a provision.

### Scaffold facade (kept names)

- `decide_powers_and_confidentiality(Question, powers_and_confidentiality_verdict(Status, Result, Basis, Citations))`: query type #3 / #14. It dispatches the QUESTION to its contract query; BASIS is [] for queries without one. Cites as the dispatched query.
- `powers_and_confidentiality_status(Question, Status)`: query type #3 status_determination. It returns the deontic STATUS atom from the table above.
- `powers_and_confidentiality_checklist(Question, Checklist)`: query type #7 justification. It returns the checklist of `item(StepId, Status, cite(Key))` rows: one row per ladder step evaluated up to the deciding step, each with its own `cite(...)` (met rows included). It is built with `formalize_lib:eval_requirements/4` over the slice's `requirement/4`.
- `powers_and_confidentiality_obligations(Question, Obligations)`: query type #14 obligation_surfacing. It returns a list of `obligation(Bearer, Action, cite(Key))` for a `required` or `permitted` result, and [] otherwise. Bearers:
  - `provider` for the Art 74(12) and (13) duties;
  - `market_surveillance_authority` for Art 77(1a), Art 77(3) and the Art 76(3) power;
  - `person_involved_in_the_application_of_this_regulation` for Art 78(1);
  - `discloser` for Art 78(3).
- `powers_and_confidentiality_application_date(Provision, Date, Citation)`: query type #15 deadline / timing lookup. It says from when each provision or classification applies:
  - `articles_74_to_77` and `article_75_1_as_amended`: date(2026, 8, 2), `eu_reg_2024_1689_art_113`;
  - `article_78`: date(2025, 8, 2), `eu_reg_2024_1689_art_113_b`;
  - `annex_iii_high_risk_classification`: date(2027, 12, 2), `eu_reg_2024_1689_art_113_c_i`;
  - `annex_i_high_risk_classification`: date(2028, 8, 2), `eu_reg_2024_1689_art_113_c_ii`.

  The consequence of asking before that date is `not_applicable_on_date`. No other deadline is formalised (Q19).
- `powers_and_confidentiality_rule(Topic, Gloss, Citation)`: query type #1 factual_lookup. It returns what the formalised rules say for a topic atom, for example `source_code_access` or `real_world_testing_measures`. Gloss is a ground term `gloss(Atom)`, not a string.
- `powers_and_confidentiality_what_if(Question, Key, Value, Verdict)`: what the verdict would be with Key set to Value. Built on `kit/query_combinators:what_if/5` with the closure `decide_powers_and_confidentiality_on(Question)`.
- `powers_and_confidentiality_fixture(Name, Question, ExpectedResult)`: the fixtures (see the Fixtures section).

### Result constructors

These are exported and never called as queries:

- `date/3`, `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`;
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `resolution/2`, `inputs_relied_on/1`, `provenance/2`;
- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Planned reuse (manifest `uses:`)

**formalize_lib:**

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`: profile access (the only reader of PROFILE);
- `profile_set/3`: building completions;
- `memberd/2`, `not_member/2`;
- `check_tri/4`: tri-state judgement items in the checklist;
- `eval_requirements/4`, `item/3`, `attribute/2`;
- `not_defeated/3`: guarded defeaters, used for the Art 75(1)(a) exceptions as defeaters of point (a), and the Art 74(7) and Art 74(3) derogations as defeaters of the default authority.

**kit/deadline_lib:**

- `month_last_day/3`: calendar-day validity in step (0);
- `date_before/2`: the strict DATE LITERAL.

  Fallback if `date_before/2` does not accept plain `date(Y, M, D)` compounds: a local `calendar_day_before/2` comparing integer triples lexicographically. It is never `@<` on compounds, because of the string-ordering warning in the date_time module notes.

**kit/query_combinators:**

- `what_if/5`: the what-if facade.

**validate_props:**

- `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`: the property test modes.

**Not used:**

- `assess/6` is not used for the ladders, because the ladders are first-match with mixed final atoms rather than a label triple. It may back the checklist only.
- `currency_vocab`, `vat_category`, `country`, `compliance_lib`, `rolling_window` and `library(datetime)` arithmetic are not used: no money, no periods and no date arithmetic (dates are only compared).

**Local candidate for a kit module:** the STATUS RULE engine (completions, matters, behind), authored in kernel.clausal (see NOTES S4).

## kernel.clausal — the shared floor (shared predicates ONLY)

There is one determination slice, so the kernel holds only the domain-independent floor that the slice and the facade both call.

- `kernel_calendar_day(Term)`: true when Term is `date(Y, M, D)` with integers, Y in 1..9999, M in 1..12 and D in 1..LastDay, where LastDay comes from `month_last_day/3`.
- `kernel_day_before(DateA, DateB)`: the strict calendar-day comparison (`date_before/2` or the fallback).
- `kernel_attribute_list(Profile)`: true for a proper, fully bound list whose every element is `attribute(_, _)`. Unbound and partial lists fail, and the check is cut-free.
- `kernel_status_rule(KeySpecs, Profile, LadderClosure, Answer)`: THE STATUS RULE (S1 to S4).
  - KeySpecs is the query's keys in decision order, each `key(Key, Kind, Domain, ReferralCitation)`. Kind is one of `crisp`, `judgement`, `enumeration`, `outside_fact`.
  - It enumerates completions with findall, compares answers as (RESULT, sorted CITATIONS, BASIS), and computes matters and behind exactly as stated in the order.
  - It builds PAIRS in root_exports order. A cross-reference referral adds `Key-absent` for the outside fact.
  - The outside-fact value used in a completion is `attested(V, attestation(completion, completion, completion, none))`. It is internal only and never surfaces, because BASIS is non-empty only when the answer is S1-settled with the fact present.
- `kernel_answer(Result, Basis, Citations)`: the answer record type.

## Slice: powers_and_confidentiality.clausal

This slice is self-contained for the AI Act Chapter IX, Section 3 powers, competences and confidentiality determination.

### Value facts owned (declared once, read with `#Name`)

- `:- constant_value(general_application_date, date(2026, 8, 2)).`: Art 113, second paragraph; Arts 74 to 77.
- `:- constant_value(article_78_application_date, date(2025, 8, 2)).`: Art 113(b).
- `:- constant_value(annex_iii_classification_date, date(2027, 12, 2)).`: Art 113(c)(i).
- `:- constant_value(annex_i_classification_date, date(2028, 8, 2)).`: Art 113(c)(ii).

### Tables (facts)

- **`contract_key(Order, Key, Kind, Domain)`:** thirty rows, in root_exports order.
- **`outside_fact_entry(Key, Citation, Target)`:** three rows:
  - the platform fact: `eu_reg_2024_1689_art_75_1_b`, with the platform target;
  - the Art 74(3) fact: `eu_reg_2024_1689_art_74_3`, with the Art 74(3) target;
  - the Art 74(7) fact: `eu_reg_2024_1689_art_74_7`, with the Art 74(7) target.
- **`query_key(Query, Order, Key)`:** THE QUERY'S KEYS, as listed in the INTERFACE.
- **`referral_row(Query, JudgementKey, Citation)`:** the open_textured citations.

  | Judgement key | Query | Citation |
  |---|---|---|
  | `in_direct_connection_with_the_provision_of_financial_services` | `ai_office_competence` | `eu_reg_2024_1689_art_75_1_a_iii` |
  | `in_direct_connection_with_the_provision_of_financial_services` | `market_surveillance_authority` | `eu_reg_2024_1689_art_74_6` |
  | `access_necessary_to_fulfil_the_tasks` | `provider_material_access` | `eu_reg_2024_1689_art_74_12` |
  | `source_code_access_necessary_to_assess_conformity` | `provider_material_access` | `eu_reg_2024_1689_art_74_13_a` |
  | `verification_on_data_and_documentation_exhausted_or_insufficient` | `provider_material_access` | `eu_reg_2024_1689_art_74_13_b` |
  | `access_necessary_for_the_mandate_within_the_jurisdiction` | `fundamental_rights_body_access` | `eu_reg_2024_1689_art_77_1` |
  | `documentation_insufficient_to_ascertain_an_infringement` | `fundamental_rights_body_access` | `eu_reg_2024_1689_art_77_3` |
  | `grounds_that_the_testing_conditions_are_not_met` | `real_world_testing_measure` | `eu_reg_2024_1689_art_76_3` |
  | `disclosure_would_jeopardise_public_and_national_security_interests` | `confidential_disclosure_consultation` | `eu_reg_2024_1689_art_78_3` |

### Rules / requirements (complete-profile LADDERS; first MET step answers; each step NOT-guards the earlier ones)

**Step (0), in every query: input problems.**

- PROBLEMS are: the profile problems, then `wrong_type(item)` or `wrong_type(request)`, then `wrong_type(assessment_date)`.
- The answer is `input_problems(Problems)`, with BASIS [] and CITATIONS [].

**Input check: `powers_and_confidentiality_input_problems/2`.**

1. A Profile that is not an attribute list gives `[wrong_type(profile)]`.
2. Otherwise, for each contract key in contract order:
   - `duplicate_key(K)` if K occurs more than once (its values are not read);
   - else `wrong_type(K)` if its value is outside its type. An unbound value, an attested term on a non-outside key, a bare true or false on an outside key, and an attestation with a non-ground argument are all outside the type.
3. Then `unknown_key(K)` for each non-contract key, in order of first occurrence. Variables are compared by identity (`==`), and a non-atom key is reported as given.

The check is built with findall and dedup by `==`; it is cut-free.

**THE HIGH-RISK TEST: `high_risk_test_met(Profile, Date)`.** Two clauses:

- `high_risk_under_annex_iii` and not `kernel_day_before(Date, #annex_iii_classification_date)`;
- `high_risk_under_annex_i_only` and not `kernel_day_before(Date, #annex_i_classification_date)`.

#### (A) ai_office_competence

1. Date before #general_application_date: `not_applicable_on_date`, BASIS [], CITATIONS [art_113].
2. `supervised_operator...` is false: `ai_office_not_competent_for_this_deployer`, CITATIONS [art_75_1].
3. Point (a) applies (`based_on...` is true) and is not defeated. The once/1-guarded defeaters are `exception_75_1_a(Profile, Date, Which)`:
   - (i) `annex_i_product` is in {annex_i_section_a, annex_i_section_b};
   - (ii) `annex_iii_area` is annex_iii_point_2;
   - (iii-a) `provider_category` is law_enforcement_or_border_management_authority;
   - (iii-b) `provider_category` is regulated_financial_institution, THE HIGH-RISK TEST is met, and the direct connection is true;
   - (iv) `annex_iii_area` is annex_iii_point_8_administration_of_justice.

   Answer: `ai_office_exclusively_competent_under_article_75_1_a`, CITATIONS [art_75_1, art_75_1_a].
4. The platform outside fact has VALUE true: `ai_office_exclusively_competent_under_article_75_1_b`, BASIS [outside_fact(part_of_..., Attested)], CITATIONS [art_75_1, art_75_1_b].
5. Otherwise: `ai_office_not_exclusively_competent`, CITATIONS [art_75_1, art_75_1_a, art_75_1_a_i, art_75_1_a_ii, art_75_1_a_iii, art_75_1_a_iv, art_75_1_b].

#### (B) market_surveillance_authority

1. Date before 2 August 2026: `not_applicable_on_date`, CITATIONS [art_113].
2. `union_institution_status` is court_of_justice_acting_in_its_judicial_capacity: `no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity`, CITATIONS [art_74_9].
3. `union_institution_status` is union_institution_body_office_or_agency: `european_data_protection_supervisor`, CITATIONS [art_74_9].
4. `high_risk_under_annex_iii`, the date is not before 2 December 2027, and the area is in {point_1_used_for_law_enforcement..., point_6, point_7, point_8_administration_of_justice, point_8_other_part}: `data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680`, CITATIONS [art_74_8].
5. THE HIGH-RISK TEST, financial institution true, direct connection true, and the Art 74(7) fact VALUE true: `authority_identified_by_the_member_state_under_article_74_7`, BASIS [outside_fact(member_state_identified_..., Attested)], CITATIONS [art_74_6, art_74_7]. This step is the defeater of step 6.
6. Same conditions without the Art 74(7) fact: `national_financial_supervisory_authority`, CITATIONS [art_74_6].
7. THE HIGH-RISK TEST, annex_i_section_a, and the Art 74(3) fact VALUE true: `authority_designated_by_the_member_state_under_article_74_3`, BASIS [outside_fact(member_state_designated_..., Attested)], CITATIONS [art_74_3].
8. THE HIGH-RISK TEST and annex_i_section_a: `sectoral_market_surveillance_authority_under_annex_i_section_a`, CITATIONS [art_74_3].
9. Otherwise: `national_market_surveillance_authority`, CITATIONS [art_74_1].

#### (C) provider_material_access

1. Date before 2 August 2026: `not_applicable_on_date`, CITATIONS [art_113].
2. not_high_risk: `not_a_high_risk_ai_system`, CITATIONS [art_74_12, art_74_13].
3. Annex III and the date is before 2 December 2027: `not_applicable_on_date`, CITATIONS [art_113, art_113_c, art_113_c_i].
4. Annex I only and the date is before 2 August 2028: `not_applicable_on_date`, CITATIONS [art_113, art_113_c, art_113_c_ii].
5. ITEM documentation_and_data_sets and access_necessary true: `full_access_to_be_granted_by_the_provider`, CITATIONS [art_74_12].
6. ITEM documentation_and_data_sets: `no_access_right_under_article_74_12`, CITATIONS [art_74_12].
7. Reasoned request, (a) and (b) all true: `source_code_access_to_be_granted`, CITATIONS [art_74_13, art_74_13_a, art_74_13_b].
8. Otherwise: `no_source_code_access_under_article_74_13`, with the same three citations.

#### (D) fundamental_rights_body_access

1. Date before 2 August 2026: `not_applicable_on_date`, CITATIONS [art_113].
2. Body flag false: `not_a_body_under_article_77_1`, CITATIONS [art_77_1].
3. REQUEST information_or_documentation, created/maintained true, and mandate true: `access_to_be_granted_by_the_market_surveillance_authority`, CITATIONS [art_77_1, art_77_1a].
4. REQUEST information_or_documentation: `no_access_right_under_article_77_1`, CITATIONS [art_77_1, art_77_1a].
5. not_high_risk: `not_a_high_risk_ai_system`, CITATIONS [art_77_3].
6. Annex III and the date is before 2 December 2027: `not_applicable_on_date`, CITATIONS [art_113, art_113_c, art_113_c_i].
7. Annex I only and the date is before 2 August 2028: `not_applicable_on_date`, CITATIONS [art_113, art_113_c, art_113_c_ii].
8. Reasoned request and documentation insufficient: `testing_to_be_organised_by_the_market_surveillance_authority`, CITATIONS [art_77_3].
9. Otherwise: `no_testing_duty_under_article_77_3`, CITATIONS [art_77_3].

#### (E) real_world_testing_measure

1. Date before 2 August 2026: `not_applicable_on_date`, CITATIONS [art_113].
2. Serious incident true OR grounds true: `may_suspend_terminate_or_require_modification`, CITATIONS [art_76_3, art_76_3_a, art_76_3_b]. Two head-folded clauses, each guarded so that only one fires.
3. Otherwise: `no_measure_under_article_76_3`, with the same citations.

#### (F) testing_decision_statement

1. Date before 2 August 2026: `not_applicable_on_date`, CITATIONS [art_113].
2. Both true: `meets_article_76_4`.
3. Grounds only: `does_not_indicate_how_to_challenge_it`.
4. Challenge only: `does_not_indicate_the_grounds`.
5. Neither: `indicates_neither_the_grounds_nor_how_to_challenge_it`.

Steps 2 to 5 all cite [art_76_4].

#### (G) confidentiality_duty

1. Date before #article_78_application_date: `not_applicable_on_date`, CITATIONS [art_113, art_113_b].
2. Involved true and obtained true: `bound_to_respect_confidentiality_under_article_78_1`, CITATIONS [art_78_1].
3. Otherwise: `not_bound_by_article_78_1`, CITATIONS [art_78_1].

#### (H) confidential_disclosure_consultation

1. Date before 2 August 2025: `not_applicable_on_date`, CITATIONS [art_113, art_113_b].
2. Annex III and the date is before 2 December 2027: `not_applicable_on_date`, CITATIONS [art_113, art_113_c, art_113_c_i].
3. Exchanged false: `no_prior_consultation_required_under_article_78_3`.
4. Not (Annex III and area in {point_1_used..., point_1_other_use, point_6, point_7}): `no_prior_consultation_required_under_article_78_3`.
5. Used by those authorities true and jeopardise true: `prior_consultation_of_the_originating_authority_and_the_deployer_required`.
6. Otherwise: `no_prior_consultation_required_under_article_78_3`.

Steps 3 to 6 all cite [art_78_3].

### Status rule wiring

Each query is:

1. step (0);
2. then the date step and other steps that are settled without the profile, as the status rule yields;
3. otherwise `kernel_status_rule(QueryKeySpecs, Profile, ladder_closure(Query, Argument, Date), Answer)`.

Completions:

- Each absent key or unsure judgement among the query's keys is completed over its domain.
- The answer is compared as (RESULT, sorted CITATIONS).
- S2 names the first absent non-outside key in decision order that matters and is not behind another.
- S3 names the first absent outside fact that matters.
- S4 names the first unsure judgement that matters, with its referral_row citation.

PAIRS are the present judgement keys among the query's keys, plus `Key-absent` for an S3 outside fact, in root_exports order. Every not-final answer has BASIS [] and CITATIONS []. An optional `provenance(s2 | s3 | s4 | step_N, Cites)` is appended.

The largest completion space is `ai_office_competence`: 2 x 2 x 2 x 3 x 11 x 3 x 3 x 2 = 4752 completions, which is bounded and fine for findall.

### Verdict atoms owned

The slice owns all the RESULT atoms of contracts (A) to (H) above, plus the status compounds. It shares none with any other slice.

### Predicates shared with another slice

None; there is only one slice. Only the kernel floor above is shared, with the facade.

### Checklist requirement/4 (for the #7 justification)

The head is `requirement(StepId, Question, Status, cite(Key))`, with one row per ladder step:

- `met`: the step's TEST is MET;
- `unmet(failed)`: the TEST is FAILED;
- `unknown([Key])`: the TEST reads an absent key or an unsure judgement.

Every row carries its step's lead citation, met rows included.

## Fixtures and test modes (seven; v2 manifest)

**Fixtures** are `powers_and_confidentiality_fixture(Name, Question, ExpectedResult)`. Named cases include:

- `gpai_same_provider_on_general_date`: gives 75_1_a;
- `designated_platform_only`: gives 75_1_b with BASIS;
- `deployer_outside_undertaking`;
- `financial_institution_high_risk_2028`: gives the 75(1)(a)(iii) exception, so the answer is not exclusive;
- `court_of_justice_judicial`;
- `eu_agency_edps`;
- `annex_iii_point_6_on_2027_12_02` and `annex_iii_point_6_on_2027_12_01`: the date boundary;
- `financial_with_article_74_7_identification`;
- `annex_i_section_a_with_article_74_3_designation`;
- `source_code_all_conditions` and `source_code_no_reasoned_request`;
- `fundamental_rights_info_access`;
- `testing_request_not_high_risk`;
- `serious_incident_measure`;
- `decision_grounds_only`;
- `confidentiality_before_2025_08_02`;
- `consultation_annex_iii_point_7_2028`;
- `missing_key_names_first`;
- `absent_platform_fact_referred`;
- `unsure_direct_connection_referred`;
- `duplicate_and_unknown_keys`;
- `invalid_date_2026_02_29`.

**Test modes:**

1. `load`;
2. `unit` (per-step positive and paired negative tests);
3. `fixture` (golden answers);
4. `boundary` (every Art 113 date, on the day and the day before);
5. `status_rule` (S1 to S4, behind, PAIRS order);
6. `input_check` (duplicate, unknown, wrong_type and profile shapes, unbound terms);
7. `property`:
   - totality and determinism (exactly one solution per call, via `findall` + `length`);
   - citation completeness against citation_vocabulary.
