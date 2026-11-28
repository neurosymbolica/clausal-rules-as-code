# SIGNATURE — eu/dora_oversight_information_and_investigations

## 1. Public query surface

The package layout is unchanged:

`kernel -> citations -> parameters -> dora_oversight_information_and_investigations -> queries -> fixtures -> package facade`

### 1.1 Scored predicates (THE CALLED CONTRACT)

Each takes `PROFILE` and returns exactly ONE solution. `CITATIONS` is a set of `cite(KEY)` terms, and is `[]` for every status compound.

- `ctpp_oversight_powers(Profile, Result, Citations)`: powers of the Lead Overseer in respect of THE PROVIDER, in the Union or on third-country premises. Cites Art 36(1), 36(1)(a), (b), (i) to (iv), 37(1), 38(1), 38(2)(a) to (e), 39(1), 39(2)(a), (b).
- `ctpp_oversight_act_content_status(Profile, Result, Citations)`: whether one act addressed to THE PROVIDER contains every element its paragraph requires. Cites Art 37(2) with (a) to (e), 37(3) with (a) to (f), 38(3), 38(4), 39(2), 39(6).
- `ctpp_oversight_duties_required(Profile, Result, Citations)`: the duties of THE PROVIDER. Cites Art 37(2)(e), 37(4), 38(4), 39(6).
- `ctpp_information_decision_time_limit_status(Profile, Result, Citations)`: the time-limit status of one decision to supply information. Cites Art 37(3)(d), (e). Deadline query type #15.
- `ctpp_lead_overseer_duties_to_provider(Profile, Result, Citations)`: the duties the Lead Overseer owes THE PROVIDER. Cites Art 39(5), 39(7), 40(4).
- `ctpp_recommendation_period_status(Profile, Result, Citations)`: the three-month period for recommendations. Cites Art 40(3). Deadline query type #15.
- `dora_oversight_information_and_investigations_input_problems(Profile, Problems)`: THE INPUT CHECK. Never fails, never raises, yields exactly one solution.

### 1.2 Facade predicates (scaffold names kept)

- `decide_dora_oversight_information_and_investigations(Profile, Verdict)`: eligibility verdict (query type #2), built on the powers determination.
  - Shape: `Verdict = dora_oversight_information_and_investigations_verdict(Status, Citations)`.
  - `Status` is one of the facade atoms of section 2.2.
  - `Citations` are those of `ctpp_oversight_powers`.
- `dora_oversight_information_and_investigations_status(Profile, Status)`: projects `Status` from the verdict.
- `dora_oversight_information_and_investigations_checklist(Profile, Checklist)`: justification (query type #7).
  - The checklist is `assessment(provider, Decision, Items)`, built with formalize_lib `assess/6`.
  - Each item is `item(RequirementId, met | unmet(Reason) | unknown([Key]), cite(...))`.
  - Every item carries a `cite(...)`, met items included.
- `dora_oversight_information_and_investigations_what_if(Profile, Key, Value, Status)`: overrides one key with `query_combinators:what_if/5`, passing the closure `decide_status`, and re-decides.
- `dora_oversight_information_and_investigations_fixture(Name, Profile)`: named fixture profiles (fixtures module).
- `dora_oversight_information_and_investigations_fixture_expected(Name, Query, Result, Citations)`: the expected answer for each fixture.

### 1.3 Totality and determinism

Every predicate above is total over all terms, and yields exactly one solution. Routes are disjoint clause heads, with ground results folded into heads (C17). There is no `!`, no `->`, no `*->`, and no `once/1`.

## 2. Verdict STATUS atoms (replacing required/permitted/not_applicable)

### 2.1 Final RESULT atoms and constructors (scored)

**Final atoms:**
- `not_designated_as_critical`
- `third_country_powers_not_available`
- `content_complete`
- `no_duty_under_articles_37_to_39`
- `information_supplied_within_time_limit`
- `information_incomplete`
- `information_not_supplied_within_time_limit`
- `no_lead_overseer_duty_to_provider`

**Final compounds (arity 1):**
- `powers(Powers)`
- `content_lacking(Elements)`
- `required(Duties)`
- `time_limit_running(LastDay)`
- `lead_overseer_duties(Duties)`
- `recommendation_period_running(LastDay)`
- `recommendation_period_ended(LastDay)`
- `recommendation_period_not_started(LastDay)`

**Status compounds:**
- `indeterminate([Key])`. The bare atom `indeterminate` is never written.
- `input_problems(Problems)`, with problem terms `duplicate_key(Key)`, `wrong_type(Key)` and `unknown_key(Key)`.

**Element lists, in scored order:**
- **Power atoms:** `request_information_by_simple_request`, `require_information_by_decision`, `examine_records`, `take_certified_copies_or_extracts`, `summon_representatives_for_explanations`, `interview_consenting_persons`, `request_telephone_and_data_traffic_records`, `conduct_on_site_inspections`, `conduct_off_site_inspections`, `enter_business_premises`, `seal_premises_books_or_records`.
- **Element atoms:** `refer_to_article_37_as_legal_basis`, `state_purpose`, `specify_information_required`, `set_time_limit`, `inform_no_obligation_to_provide_information`, `specify_subject_matter_and_purpose`, `fix_inspection_start_date`, `indicate_periodic_penalty_payments`, `indicate_right_of_appeal_and_court_review`, `indicate_legal_remedies_and_court_review`.
- **Provider duty atoms:** `provide_no_incorrect_or_misleading_information`, `supply_requested_information`, `submit_to_investigation`, `submit_to_on_site_inspection`.
- **Lead Overseer duty atoms:** `give_reasonable_notice_of_on_site_inspection`, `inform_of_consequences_of_opposition`, `communicate_recommendations_immediately`.

### 2.2 Facade STATUS atoms (decide/status/what_if)

They are mapped from the `ctpp_oversight_powers` RESULT:

| Facade status | Powers RESULT | Eligibility sense |
|---|---|---|
| `oversight_powers_available` | `powers(_)` | eligible |
| `oversight_powers_unavailable` | `third_country_powers_not_available` | ineligible |
| `provider_not_designated` | `not_designated_as_critical` | ineligible |
| `oversight_undetermined` | `indeterminate(_)` | indeterminate |
| `oversight_input_rejected` | `input_problems(_)` | rejected |

The `assess/6` labels are `labels(oversight_powers_available, oversight_undetermined, oversight_powers_unavailable)`.

The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## 3. Profile keys (35, in input_contract and root_exports order)

Crisp means the atom `true` or `false`. A date is a ground `date(Year, Month, Day)` term of integers that is a real Gregorian day, with Year 1900 to 2199.

| # | Key | Type |
|---|---|---|
| 1 | `provider_designated_as_critical` | crisp |
| 2 | `oversight_activity` | `information_request` \| `general_investigation` \| `inspection` |
| 3 | `exercise_location` | `union` \| `third_country` |
| 4 | `oversight_objectives_not_attainable_in_union` | crisp |
| 5 | `third_country_premises_serve_union_financial_entities` | crisp |
| 6 | `lead_overseer_deems_third_country_inspection_necessary` | crisp |
| 7 | `third_country_inspection_directly_related_to_union_services` | crisp |
| 8 | `provider_consents_to_third_country_inspection` | crisp |
| 9 | `third_country_authority_notified_and_not_objecting` | crisp |
| 10 | `oversight_act` | `simple_information_request` \| `information_decision` \| `investigation_authorisation` \| `investigation_decision` \| `inspection_authorisation` \| `inspection_decision` |
| 11 | `act_refers_to_article_37_as_legal_basis` | crisp |
| 12 | `act_states_purpose` | crisp |
| 13 | `act_specifies_information_required` | crisp |
| 14 | `act_sets_time_limit` | crisp |
| 15 | `act_informs_no_obligation_to_provide_information` | crisp |
| 16 | `act_specifies_subject_matter_and_purpose` | crisp |
| 17 | `act_fixes_inspection_start_date` | crisp |
| 18 | `act_indicates_periodic_penalty_payments` | crisp |
| 19 | `act_indicates_right_of_appeal_and_court_review` | crisp |
| 20 | `act_indicates_legal_remedies_and_court_review` | crisp |
| 21 | `simple_request_for_information_received` | crisp |
| 22 | `voluntary_reply_given` | crisp |
| 23 | `decision_to_supply_information_received` | crisp |
| 24 | `investigation_decision_received` | crisp |
| 25 | `on_site_inspection_decision_received` | crisp |
| 26 | `information_time_limit_last_day` | date |
| 27 | `information_supply` | `complete` \| `incomplete` \| `not_supplied` |
| 28 | `information_supplied_on` | date |
| 29 | `on_site_inspection_planned` | crisp |
| 30 | `notice_impossible_due_to_emergency_or_crisis` | crisp |
| 31 | `notice_would_make_inspection_ineffective` | crisp |
| 32 | `provider_opposes_ordered_inspection` | crisp |
| 33 | `recommendations_adopted` | crisp |
| 34 | `investigation_or_inspection_completed_on` | date |
| 35 | `assessment_date` | date |

There are no money or numeric keys, no judgement keys, and no `attested(...)` wrapper. There is no `unsure` atom; `unsure` given to a crisp key is `wrong_type`.

## 4. Citation-key atoms (canonical lexicon, `_lexicon/citations.yaml`)

All atoms are used exactly as spelled. No shortened atom is ever invented. The segments `reg` and `art` are the lexicon's canonical scheme; the citations module carries `% lint: allow C6 canonical citation lexicon`.

- **Article 36:** `eu_reg_2022_2554_art_36_1`, `eu_reg_2022_2554_art_36_1_a`, `eu_reg_2022_2554_art_36_1_b`, `eu_reg_2022_2554_art_36_1_i`, `eu_reg_2022_2554_art_36_1_ii`, `eu_reg_2022_2554_art_36_1_iii`, `eu_reg_2022_2554_art_36_1_iv`.
- **Article 37:**
  - `eu_reg_2022_2554_art_37_1`;
  - `eu_reg_2022_2554_art_37_2`, `eu_reg_2022_2554_art_37_2_a`, `eu_reg_2022_2554_art_37_2_b`, `eu_reg_2022_2554_art_37_2_c`, `eu_reg_2022_2554_art_37_2_d`, `eu_reg_2022_2554_art_37_2_e`;
  - `eu_reg_2022_2554_art_37_3`, `eu_reg_2022_2554_art_37_3_a`, `eu_reg_2022_2554_art_37_3_b`, `eu_reg_2022_2554_art_37_3_c`, `eu_reg_2022_2554_art_37_3_d`, `eu_reg_2022_2554_art_37_3_e`, `eu_reg_2022_2554_art_37_3_f`;
  - `eu_reg_2022_2554_art_37_4`.
- **Article 38:** `eu_reg_2022_2554_art_38_1`, `eu_reg_2022_2554_art_38_2_a`, `eu_reg_2022_2554_art_38_2_b`, `eu_reg_2022_2554_art_38_2_c`, `eu_reg_2022_2554_art_38_2_d`, `eu_reg_2022_2554_art_38_2_e`, `eu_reg_2022_2554_art_38_3`, `eu_reg_2022_2554_art_38_4`.
- **Article 39:** `eu_reg_2022_2554_art_39_1`, `eu_reg_2022_2554_art_39_2`, `eu_reg_2022_2554_art_39_2_a`, `eu_reg_2022_2554_art_39_2_b`, `eu_reg_2022_2554_art_39_5`, `eu_reg_2022_2554_art_39_6`, `eu_reg_2022_2554_art_39_7`.
- **Article 40:** `eu_reg_2022_2554_art_40_3`, `eu_reg_2022_2554_art_40_4`.

No unit of Article 35 is ever cited.

## 5. Planned reuse (manifest `uses:`)

- **formalize_lib:**
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`: all profile reads, by presence first and then by value;
  - `assess/6`, `item/3`, `labels/3`, `assessment/3`, `unknown/1`, `unmet/1`: the facade checklist, with the requirement closure `dora_oversight_information_and_investigations_requirement`;
  - `memberd/2`, `not_member/2`: the input check's key bookkeeping, under term identity.
- **kit/deadline_lib:** `month_last_day/3`, for the clamped three-month addition. `deadline_months_after/3` is deliberately NOT used: it counts from the day after the anchor, which is not reading (9).
- **library(datetime) (native datetime):**
  - `date/4` constructs a real date object from a validated `date(Y, M, D)` input. Note that `date/3` is not registered yet, so it is never called.
  - `days_between/3` and `ordinal/2` give every calendar comparison (on or before / after), on bound inputs only (forward-only).
  - Output dates are returned as the bare `date(Y, M, D)` term.
- **kit/query_combinators:** `what_if/5`, for the facade what-if.
- **validate_props (tests):**
  - `run_props/1`, `prop_totality/3`, `prop_determinism/3`;
  - `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`;
  - `declare_vacuous/1`, for `prop_monotone`: there is no numeric axis.
- **Not used:** currency_vocab, vat_category and country (no money, VAT or country codes); compliance_lib and rolling_window (not needed by this deontic determination).

## 6. Kernel (`kernel.clausal`): ONLY what is shared

- `dora_oversight_information_and_investigations_contract_key(Key, Type)`: the 35 rows in contract order. Type is one of:
  - `crisp`;
  - `date`;
  - `enumeration([Atom, ...])`.
- `dora_oversight_information_and_investigations_valid_input_date(Term)`: Term is a ground `date(Y, M, D)` of integers with 1900 =< Y =< 2199, 1 =< M =< 12, and 1 =< D =< LastDay, where LastDay comes from `month_last_day/3`.
- `dora_oversight_information_and_investigations_date_ordinal(DateTerm, Ordinal)`: converts a valid `date(Y, M, D)` into its native date object (`date/4`) and its `ordinal/2`. All comparisons go through Ordinal (`=<`, `<`), never through the `msort` of compound dates.
- `dora_oversight_information_and_investigations_input_problems(Profile, Problems)`: THE INPUT CHECK.
  - **Not a list:** a profile that is not a proper list of `attribute/2` terms (an unbound profile, a partial list, an unbound element, or any non-attribute element) gives `[wrong_type(profile)]`.
  - **Contract keys:** for each contract key in contract order, give `duplicate_key(Key)` if it occurs more than once (its values are not read). Otherwise give `wrong_type(Key)` if its value is unbound, not ground, or outside its type.
  - **Unknown keys:** then give `unknown_key(Key)` once per distinct non-contract key, by term identity (`==`), in first-occurrence order. This includes variables, numbers, strings and compounds, each reported as given.
- **Shared by:** the slice and the queries module (the guard of step 0 of every query).

No statutory value lives in the kernel. Parameters (`parameters.clausal`) hold only the input-year bounds:
- `:- constant_value(input_year_minimum, 1900).`
- `:- constant_value(input_year_maximum, 2199).`

## 7. Slice: `dora_oversight_information_and_investigations.clausal`

This is self-contained for the oversight determination. It holds all value facts, all derived arithmetic, the per-rule tests, the checklist rows and the verdict. Every query's clause 0 is `input_problems(P)` with P non-empty, giving `input_problems(P)` and `[]`. The remaining clauses guard on P = [], and so are disjoint.

### 7.1 Value facts owned here

- `:- constant_value(recommendation_period_months, 3).` (Art 40(3))
- `third_country_condition(Order, Key)`: six rows, in the order of section 3, keys 4 to 9.
- `union_power(Activity, Power)` and `third_country_power(Activity, Power)`: ordered rows from readings (2) and (3).
- `activity_citation(Activity, Cite)`: `information_request` cites 37_1, `general_investigation` cites 38_1, `inspection` cites 39_1.
- `power_citation(Power, Cite)`: as in limb (A8).
- `third_country_point_citation(Activity, Cite)`: `information_request` cites 36_1_a; the others cite 36_1_b.
- `element_key(Element, Key)`: ten rows in the order of THE ELEMENTS.
- `act_element(Act, Element)`: the per-act rows of reading (5).
- `act_citation(Act, Cite)` and `act_point_citation(Act, Element, Cite)`: the point citations, for `simple_information_request` and `information_decision` only.
- `provider_duty_citation/2`, `lead_overseer_duty_citation/2`.
- `not_designated_citations(Query, CiteList)`: the six fixed lists of reading (13).

### 7.2 Derived arithmetic

`date_plus_months(date(Y, M, D), Months, date(Y2, M2, D2))` computes:

- the month index `MonthIndex is Y*12 + (M-1) + #recommendation_period_months`;
- the target year and month, `Y2 is MonthIndex // 12` and `M2 is MonthIndex mod 12 + 1`;
- the target day, `D2 is min(D, LastDay)`, where `month_last_day(Y2, M2, LastDay)`.

The result may exceed 2199. Comparisons go through `date_ordinal/2`.

### 7.3 Rules (limbs; first applicable wins; disjoint guards)

Step 1 of every query is the same: if `provider_designated_as_critical` is false, the answer is `not_designated_as_critical` with the fixed list; if it is absent, the answer is `indeterminate([provider_designated_as_critical])`. Each section below continues from step 2.

**A. `ctpp_oversight_powers`**

- **A3:** location `third_country` and some condition false give `third_country_powers_not_available`, citing [36_1].
- **A4:** location absent and some condition false give `indeterminate([exercise_location])`.
- **A5:** location `third_country`, no condition false, and some condition absent give `indeterminate([FirstAbsent])`.
- **A6:** no condition false and activity absent give `indeterminate([oversight_activity])`.
- **A7:** location absent gives `indeterminate([exercise_location])`.
- **A8:** location `union` gives `powers(UnionPowers)`, citing the activity citation plus the power citations.
- **A9:** location `third_country` with all six conditions true gives `powers(ThirdCountryPowers)`, citing 36_1, the point (a or b), 36_1_i to 36_1_iv, the activity citation and the power citations.

**B. `ctpp_oversight_act_content_status`**

- **B3:** act absent gives `indeterminate([oversight_act])`.
- **B4:** the first absent element key of the act, in element order, gives `indeterminate([Key])`.
- **B5:** if no key is false, the answer is `content_complete`, citing [ActCite]. Otherwise it is `content_lacking(FalseElements)`, citing ActCite plus the point citations (for the two Art 37 acts only).

**C. `ctpp_oversight_duties_required`**

- **C3:** simple request absent, and reply not false, give `indeterminate([simple_request_for_information_received])`.
- **C4:** simple request true and reply absent give `indeterminate([voluntary_reply_given])`.
- **C5:** the first absent key among keys 23 to 25.
- **C6:** the duties list, in order. Empty gives `no_duty_under_articles_37_to_39`, with the four citations. Otherwise `required(Duties)`, with one citation per duty.

**D. `ctpp_information_decision_time_limit_status`**

- **D3:** last day absent.
- **D4:** supply absent.
- **D5:** `complete` and supplied-on absent.
- **D6:** `complete`. Supplied-on ordinal =< last-day ordinal gives `information_supplied_within_time_limit`, citing [37_3_d]. Greater gives `information_not_supplied_within_time_limit`, citing [37_3_d, 37_3_e].
- **D7:** assessment date absent.
- **D8:** assessment =< last day gives `time_limit_running(LastDay)`, citing [37_3_d]. Greater gives `information_incomplete` (for `incomplete`) or `information_not_supplied_within_time_limit` (for `not_supplied`), citing [37_3_d, 37_3_e].

**E. `ctpp_lead_overseer_duties_to_provider`**

- **Settled notice item:** the item is settled when `planned` is false, or either exception is true.
- **E3:** the item is not settled and the first notice fact is absent.
- **E4:** the first absent of `provider_opposes_ordered_inspection` and `recommendations_adopted`.
- **E5:** the duties list. Empty gives `no_lead_overseer_duty_to_provider`, with [39_5, 39_7, 40_4]. Otherwise `lead_overseer_duties(Duties)`, with one citation per duty.

**F. `ctpp_recommendation_period_status`**

Every final answer cites [40_3].

- **F2:** the first absent of the completion date and `assessment_date`.
- **F3:** LastDay is the completion date plus 3 months. Assessment < completion gives `recommendation_period_not_started(LastDay)`. Completion =< assessment =< LastDay gives `recommendation_period_running(LastDay)`. Assessment > LastDay gives `recommendation_period_ended(LastDay)`.

### 7.4 Checklist requirements (facade #2/#7)

Requirement ids are passed to `assess/6` through the closure `dora_oversight_information_and_investigations_requirement(RequirementId, Profile, Status, Citation)`. Each has three disjoint clauses: met, unmet and unknown.

| Requirement id | Basis | Citation |
|---|---|---|
| `provider_designated` | key 1 | `cite(eu_reg_2022_2554_art_36_1)` |
| `oversight_activity_stated` | — | activity citation |
| `exercise_location_stated` | — | `cite(eu_reg_2022_2554_art_36_1)` |
| `objectives_not_attainable_in_union` | third country only, else met | `cite(eu_reg_2022_2554_art_36_1)` |
| `premises_serve_union_financial_entities` | third country only, else met | `cite(eu_reg_2022_2554_art_36_1)` |
| `inspection_deemed_necessary` | third country only, else met | `cite(eu_reg_2022_2554_art_36_1_i)` |
| `directly_related_to_union_services` | third country only, else met | `cite(eu_reg_2022_2554_art_36_1_ii)` |
| `provider_consents` | third country only, else met | `cite(eu_reg_2022_2554_art_36_1_iii)` |
| `authority_notified_and_not_objecting` | third country only, else met | `cite(eu_reg_2022_2554_art_36_1_iv)` |

The facade STATUS itself is taken from `ctpp_oversight_powers`, so the the first-missing-key rule precedence governs. The checklist is justification only.

### 7.5 Verdict atoms of this slice

The slice uses all the atoms of 2.1, and the facade atoms of 2.2.

### 7.6 Shared with other slices

There are no other slices. The slice shares only the kernel predicates of section 6: `contract_key/2`, `valid_input_date/1`, `date_ordinal/2` and `input_problems/2`.

## 8. Tests (seven modes, v2 manifest)

1. **unit:** per limb, at least one positive case and a paired negative case.
2. **boundary:**
   - the last day of the time limit (on it, and the day after);
   - LAST_DAY clamping: 30 Nov to Feb 28/29; 31 Aug to 30 Nov; 31 Mar to 30 Jun;
   - the year-end rollover;
   - an assessment the day before completion;
   - LAST_DAY after 2199.
3. **missing_key:** each `indeterminate([Key])` route, including A4 against A6, and C3 suppressed when the reply is false.
4. **input_check:** duplicates, wrong types (floats, strings, `unsure`, 29 Feb in a non-leap year, year 1899/2200), unknown keys (variables, distinct variables, the same variable twice), a partial list and an unbound profile.
5. **determinism:** `findall` length 1 for every query, over the fixtures.
6. **citation_complete:** every final citation is in the vocabulary, and every status citation is `[]`.
7. **facade/what_if:** the status mapping, the checklist items carrying a `cite`, and a what-if flipping `provider_consents_to_third_country_inspection`.
