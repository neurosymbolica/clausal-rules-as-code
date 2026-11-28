# SIGNATURE — eu/eprivacy_scope_confidentiality_restrictions

This is the authoring plan for phases P2 onward. THE LIMBS, THE INPUT CHECK and THE RESULT FORM of the order are non-negotiable. This plan restates them; it does not change them.

## 1 Public query surface (summary)

The contract queries are exported under the exact names the order fixes. They are not prefixed, by the order's own interface.

- `services_concerned_status(PROFILE, RESULT, CITATIONS)`
- `communication_confidentiality_status(PROFILE, RESULT, CITATIONS)`
- `article_15_1_restriction_status(PROFILE, RESULT, CITATIONS)`
- `eprivacy_scope_confidentiality_restrictions_input_problems(PROFILE, PROBLEMS)`

The package facade answers the deontic core, the confidentiality question:

- `decide_eprivacy_scope_confidentiality_restrictions(PROFILE, eprivacy_scope_confidentiality_restrictions_verdict(STATUS, CITATIONS))`
- `eprivacy_scope_confidentiality_restrictions_status(PROFILE, STATUS)`

**Determinism.** Every public predicate yields exactly ONE solution for every PROFILE term. There are no duplicates and no choice points left that yield a second answer.

**Totality.**

- Every query answers every term: a final RESULT, `indeterminate/1`, `needs_legal_review/2` or `input_problems/1`.
- The input check never fails and never raises.
- There are no imported statutory figures: this order has no numeric threshold, period or date. `parameters.clausal` declares no `constant_value`.

## 2 Verdict STATUS atoms (replace the scaffold placeholder)

The scaffold placeholder `{ required, permitted, not_applicable }` is REPLACED by the vocabulary below.

- **Services query:** `in_scope`, `out_of_scope`.
- **Confidentiality query, and the facade STATUS:** `prohibited`, `not_prohibited`, `not_applicable`.
- **Restriction query:** `restriction_within_article_15_1`, `restriction_outside_article_15_1`.
- **Eligibility checklist labels (query type #2):** `eligible`, `ineligible`, `undetermined`. The bare atom `indeterminate` is NEVER written.
- **Status compounds** (result constructors, exported, never called as queries): `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

The atoms `true` and `false` are never placed in `verdict_vocabulary` or `root_exports`.

## 3 Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. There are twenty bare-atom keys, listed in `root_exports` and `input_contract` order. The order below is also each query's decision order.

- **Judgement** values are `true`, `false` or `unsure`.
- **Boolean** values are `true` or `false`.
- **Enum** values are the listed atoms.
- No key is numeric or a date, so no unit suffix and no `date(Year, Month, Day)` term is needed.

| # | key | type | query |
|---|---|---|---|
| 1 | `scope_processing_of_personal_data` | judgement | services |
| 2 | `scope_in_connection_with_publicly_available_electronic_communications_service` | judgement | services |
| 3 | `scope_in_public_communications_network` | judgement | services |
| 4 | `scope_network_in_the_community` | boolean | services |
| 5 | `confidentiality_communication_over_public_network_and_service` | judgement | confidentiality |
| 6 | `confidentiality_act_by_user_concerned` | judgement | confidentiality |
| 7 | `confidentiality_consent_of_all_users_concerned` | boolean | confidentiality |
| 8 | `confidentiality_authorised_by_national_legislative_measure` | boolean | confidentiality |
| 9 | `confidentiality_measure_within_article_15_1` | judgement | confidentiality |
| 10 | `confidentiality_act_kind` | enum: `listening`, `tapping`, `recording`, `other_storage`, `other_interception_or_surveillance` | confidentiality |
| 11 | `confidentiality_technical_storage_necessary_for_conveyance` | judgement | confidentiality |
| 12 | `recording_legally_authorised` | judgement | confidentiality |
| 13 | `recording_in_lawful_business_practice_for_evidence` | judgement | confidentiality |
| 14 | `restriction_by_legislative_measure` | boolean | restriction |
| 15 | `restricted_provision` | enum: `article_5`, `article_6`, `article_8_1_to_4`, `article_9`, `other_provision` | restriction |
| 16 | `restriction_objective` | enum: `national_security`, `defence`, `public_security`, `criminal_offences`, `unauthorised_use_of_electronic_communication_system`, `other_objective` | restriction |
| 17 | `restriction_necessary_appropriate_proportionate_in_democratic_society` | judgement | restriction |
| 18 | `restriction_in_accordance_with_general_principles_of_community_law` | judgement | restriction |
| 19 | `restriction_provides_for_data_retention` | boolean | restriction |
| 20 | `retention_for_limited_period_justified_on_these_grounds` | judgement | restriction |

## 4 Citation-key atoms

These are canonical lexicon atoms from `_lexicon/citations.yaml`, declared in `citations.clausal` `citation_vocabulary`. No shortened atom is ever invented.

**Load-bearing** (they appear in CITATIONS):

- `eu_dir_2002_58_art_3` — Art 3, services concerned.
- `eu_dir_2002_58_art_5_1` — Art 5(1), confidentiality.
- `eu_dir_2002_58_art_5_2` — Art 5(2), business recording.
- `eu_dir_2002_58_art_15_1` — Art 15(1), restrictions.

**Definitional** (vocabulary only; never in a query's CITATIONS):

- `eu_dir_2002_58_art_2_a` — user.
- `eu_dir_2002_58_art_2_b` — traffic data.
- `eu_dir_2002_58_art_2_d` — communication.
- `eu_dir_2002_58_art_2_f` — consent.

Deferred units (Art 1(3), Art 15(1a), (1b), (2) and (3)) get NO citation atom; they appear in NOTES.md only.

## 5 Public predicates

### Contract queries

- `services_concerned_status(Profile, Result, Citations)`: Art 3 services query. Result is `in_scope`, `out_of_scope` or a status compound. Citations are `[cite(eu_dir_2002_58_art_3)]` for a final Result, `[]` otherwise. Cites `eu_dir_2002_58_art_3`.
- `communication_confidentiality_status(Profile, Result, Citations)`: Art 5(1) and (2), with the exception of Art 15(1). Result is `prohibited`, `not_prohibited`, `not_applicable` or a status compound.
  - `not_applicable` gives `[cite(eu_dir_2002_58_art_5_1)]`.
  - `prohibited` and `not_prohibited` give `[cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]`.
  - Cites `eu_dir_2002_58_art_5_1`, `eu_dir_2002_58_art_5_2` and `eu_dir_2002_58_art_15_1`.
- `article_15_1_restriction_status(Profile, Result, Citations)`: Art 15(1). Result is `restriction_within_article_15_1`, `restriction_outside_article_15_1` or a status compound. Citations are `[cite(eu_dir_2002_58_art_15_1)]` for a final Result. Cites `eu_dir_2002_58_art_15_1`.
- `eprivacy_scope_confidentiality_restrictions_input_problems(Profile, Problems)`: THE INPUT CHECK. Problems is a bare ordered list:
  - `duplicate_key` or `wrong_type`, per contract key in contract order;
  - then `unknown_key` in order of first occurrence;
  - `[wrong_type(profile)]` for a term that is not an attribute list.

  Cites the input contract (no article).

### Package facade

- `decide_eprivacy_scope_confidentiality_restrictions(Profile, Verdict)`: Verdict is `eprivacy_scope_confidentiality_restrictions_verdict(Status, Citations)`, with Status and Citations exactly as `communication_confidentiality_status/3` gives them. Cites `eu_dir_2002_58_art_5_1`, `eu_dir_2002_58_art_5_2` and `eu_dir_2002_58_art_15_1`.
- `eprivacy_scope_confidentiality_restrictions_status(Profile, Status)`: Status is the Result of `communication_confidentiality_status/3`, a bare atom or a contract status compound. Cites `eu_dir_2002_58_art_5_1`.
- `eprivacy_scope_confidentiality_restrictions_checklist(Profile, Checklist)`: a cited checklist over all three determinations. Checklist is a flat list of `item(RequirementId, Status, cite(Key))`, with Status `met`, `unmet(Reason)` or `unknown(Keys)`. An unsure judgement gives `unknown([Key])`. Cites each item's article.
- `eprivacy_scope_confidentiality_restrictions_what_if(Profile, Key, Value, Verdict)`: the facade verdict with Key overridden to Value. Built with kit `what_if/5` and the closure `decide_eprivacy_scope_confidentiality_restrictions`. Cites as for decide.

### Eligibility (query type #2)

- `eprivacy_scope_confidentiality_restrictions_services_eligibility(Profile, Assessment)`: `assessment(services, Decision, Checklist)` from `assess/6` with `labels(eligible, undetermined, ineligible)` over the four Art 3 requirements. Cites `eu_dir_2002_58_art_3`.
- `eprivacy_scope_confidentiality_restrictions_restriction_eligibility(Profile, Assessment)`: `assessment(restriction, Decision, Checklist)` from `assess/6` with `labels(eligible, undetermined, ineligible)` over the six Art 15(1) requirements. Cites `eu_dir_2002_58_art_15_1`.

### Fixtures

- `eprivacy_scope_confidentiality_restrictions_fixture(Name, Profile, Query, Expected)`: worked cases. Query is one of `services_concerned_status`, `communication_confidentiality_status`, `article_15_1_restriction_status` or `input_problems`. Expected is `answer(Result, Citations)`, or the problem list for `input_problems`. Each fixture cites the article its Query cites.

No public predicate returns a structured record in a scalar position. Assessment and Verdict are declared compound positions.

## 6 Planned reuse (manifest `uses:`)

- **`formalize_lib`:**
  - `profile_get/3`, `profile_has/2` and `profile_lacks/2` for profile access;
  - `check_tri/4` for the judgement requirements;
  - `check_true/4` for the boolean requirements;
  - `check_holds/5` for enum membership via a local member-of-named-set goal;
  - `memberd/2`;
  - `not_defeated/3` for the defeasible Art 5(1) prohibition;
  - `assess/6`, `eval_requirements/4` and `decide_labeled/3` for the eligibility views;
  - the constructors `item/3`, `unmet/1`, `unknown/1`, `labels/3`, `assessment/3` and `attribute/2`.

  The tri-state check is never re-implemented (lint C15), and requirement evaluation is never hand-rolled (lint R1).
- **`kit/query_combinators`:** `what_if/5` for the what-if facade.
- **`validate_props`** (tests only):
  - `run_props/1`;
  - `prop_totality/3` and `prop_determinism/3` over generated profiles, so each answer counts exactly once;
  - `prop_citation_complete/3`, checked against `citation_vocabulary`;
  - `prop_missing_key_coverage/3`.
- **Not used, and why:**
  - `kit/compliance_lib`: its modality lattice cannot express the order's settled / missing / behind / referral precedence, so the deontic answer is authored locally.
  - `currency_vocab`, `vat_category` and `country`: no such data. `scope_network_in_the_community` is a caller boolean, not a country lookup.

## 7 Layout

The layout is kept exactly:

`kernel` -> `citations` -> `parameters` -> `eprivacy_scope_confidentiality_restrictions` -> `queries` -> `fixtures` -> package facade.

- **`kernel.clausal`:** the shared floor.
  - The value-type sets: judgement values `true`, `false`, `unsure`; boolean values `true`, `false`.
  - The domain-neutral resolution engine, used by the slice for all three queries:
    - `completion/4`: enumerates completions over the query's key table;
    - `settled_answer/4`;
    - `key_matters/5`;
    - `key_behind/5`;
    - `first_missing_key/4`;
    - `first_matter_unsure/4`.
  - The engine is parameterised by a closure for the complete-profile outcome rule and by the key table `query_key(Query, Key, Type)`.
  - No domain content lives here.
- **`citations.clausal`:** `citation_vocabulary` with the eight atoms of section 4.
- **`parameters.clausal`:** no `constant_value`. It is documented as empty, because the order has no statutory figure.
- **`queries.clausal`:** the input check, run first, and the three contract queries. Each composes: input check, then the slice's outcome rule through the kernel engine.
- **`fixtures.clausal`:** the worked cases of section 8.4.
- **Package facade:** decide, status, checklist, what_if and the two eligibility views.

## 8 Determination slices

### 8.1 Slice `eprivacy_scope_confidentiality_restrictions.clausal`

This is the ONLY determination slice. It holds all three determinations, each self-contained. They share nothing but the kernel engine.

#### Statutory VALUE facts this slice owns

The slice owns these facts; there are no numeric thresholds or periods.

- **Key tables in decision order.** `query_key(Query, Key, Type)` for the 4 services keys, the 9 confidentiality keys and the 7 restriction keys, with Type `judgement`, `boolean` or `enumeration(EnumName)`.
- **Enum value tables:**
  - `act_kind_value/1`: 5 atoms;
  - `restricted_provision_value/1`: 5 atoms;
  - `restriction_objective_value/1`: 6 atoms.
- **Named sets of Art 15(1):**
  - `provision_named_in_article_15_1/1`: `article_5`, `article_6`, `article_8_1_to_4`, `article_9`;
  - `objective_named_in_article_15_1/1`: `national_security`, `defence`, `public_security`, `criminal_offences`, `unauthorised_use_of_electronic_communication_system`.
- **Fixed citation tables:**
  - `final_citations(Query, Result, Citations)`, per section 4 and NOTES S2;
  - `referral_citation(Query, Key, Citation)`, per THE LIMBS:
    - services: all three judgements cite `eu_dir_2002_58_art_3`;
    - confidentiality: `confidentiality_communication_over_public_network_and_service`, `confidentiality_act_by_user_concerned` and `confidentiality_technical_storage_necessary_for_conveyance` cite `eu_dir_2002_58_art_5_1`; `confidentiality_measure_within_article_15_1` cites `eu_dir_2002_58_art_15_1`; `recording_legally_authorised` and `recording_in_lawful_business_practice_for_evidence` cite `eu_dir_2002_58_art_5_2`;
    - restriction: all three judgements cite `eu_dir_2002_58_art_15_1`.

#### Rules: complete-profile outcome rules

The outcome rules run over a complete assignment, with no unsure value. Ground results are folded into the clause heads, one clause per disjoint route. There is no cut and no if-then-else.

**Services (Art 3).** `services_outcome(Assignment, Result)`.

- (A.1) If any of the four keys is `false`: `out_of_scope`. This is guarded with `once/1` over the four-way disjunction, so it gives one solution.
- (A.2) If all four are `true`: `in_scope`.

**Confidentiality (Art 5(1) and (2), Art 15(1)).** `confidentiality_outcome(Assignment, Result)`. This is defeasible.

- (B.1) If communication over public network and service is `false`: `not_applicable`.
- Otherwise the default rule `prohibition_of_interception` yields `prohibited` when `not_defeated(prohibition_of_interception, Assignment, confidentiality_defeater)` holds.
- It yields `not_prohibited` when `once(confidentiality_defeater(prohibition_of_interception, Assignment))` holds.
- The defeaters are:
  - (B.2) `confidentiality_act_by_user_concerned` is `true`, or `confidentiality_consent_of_all_users_concerned` is `true`;
  - (B.3) the authorising measure is `true` and `confidentiality_measure_within_article_15_1` is `true`;
  - (B.4) the act kind is `other_storage` and technical storage is `true`;
  - (B.5) the act kind is `recording`, `recording_legally_authorised` is `true` and `recording_in_lawful_business_practice_for_evidence` is `true`.
- (B.6) With no defeater: `prohibited`.

**Restriction (Art 15(1)).** `restriction_outcome(Assignment, Result)`.

- (C.1) Not a legislative measure, or provision `other_provision`, or objective `other_objective`: `restriction_outside_article_15_1`.
- (C.2) Otherwise, necessary-appropriate-proportionate `false`, or general principles `false`: `restriction_outside_article_15_1`.
- (C.3) Otherwise, retention `true` and limited period `false`: `restriction_outside_article_15_1`.
- (C.4) Otherwise: `restriction_within_article_15_1`.
- All `restriction_outside_article_15_1` routes are folded under one `once/1`-guarded outside-condition, so the query answers once.

#### Resolution (via the kernel engine; identical for each query)

- **(1) Settled.** `findall` over completions, then sort. A single answer gives the final Result with its fixed Citations.
- **(2) First missing key.** The first absent key, in decision order, that matters and is not behind any other absent key, per the definitions in NOTES S4 item 16. The answer is `indeterminate([Key])` with `[]`.
- **(3) Referral.** The first unsure judgement that matters gives:

  `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])` with `[]`.

  Pairs is every present key of the query, in decision order, as `Key-Value`, unsure values included. An optional `provenance/2` element may follow; it is not scored.

The completion space is small enough for full enumeration:

| Query | Completions at most |
|---|---|
| services | 2^4 = 16 |
| confidentiality | 2^8 x 5 = 1280 |
| restriction | 2^5 x 5 x 6 = 960 |

#### Requirements for the checklist and eligibility views

Every requirement has the form `requirement(RequirementId, Profile, Status, Citation)`, with RequirementId first. Each has three mutually exclusive clauses: met, unmet and unknown.

**Services**, all citing `eu_dir_2002_58_art_3`:

- `processing_of_personal_data`
- `connection_with_publicly_available_service`
- `public_communications_network`
- `network_in_community`

**Confidentiality**, reported as checklist items only:

| Item | Citation |
|---|---|
| `communication_over_public_network_and_service` | `eu_dir_2002_58_art_5_1` |
| `exception_act_by_user_concerned` | `eu_dir_2002_58_art_5_1` |
| `exception_consent_of_all_users_concerned` | `eu_dir_2002_58_art_5_1` |
| `exception_authorised_under_article_15_1` | `eu_dir_2002_58_art_15_1` |
| `exception_technical_storage` | `eu_dir_2002_58_art_5_1` |
| `exception_business_recording` | `eu_dir_2002_58_art_5_2` |

**Restriction**, all citing `eu_dir_2002_58_art_15_1`:

- `by_legislative_measure`
- `provision_named_in_article_15_1`
- `objective_named_in_article_15_1`
- `necessary_appropriate_proportionate`
- `accordance_with_general_principles`
- `retention_limited_and_justified`: met when retention is `false`; otherwise it takes `check_tri` on the limited-period key.

#### Verdict atoms

- `in_scope`, `out_of_scope`
- `prohibited`, `not_prohibited`, `not_applicable`
- `restriction_within_article_15_1`, `restriction_outside_article_15_1`
- Eligibility labels: `eligible`, `ineligible`, `undetermined`

#### Predicates shared with another slice

NONE: this is the only slice. The kernel holds only the domain-neutral value-type sets and the resolution engine. These are shared between this slice and `queries.clausal`, which uses the type sets in the input check.

### 8.2 Input check, authored in `queries.clausal`

1. If Profile is not a proper, fully instantiated list of `attribute(_, _)` terms, the answer is `[wrong_type(profile)]`. This covers an unbound term, a partial list and an unbound element.
2. Otherwise, for each contract key in contract order:
   - if the key occurs more than once: `duplicate_key(Key)`, and its values are not read;
   - else, if it is present with a value outside its type: `wrong_type(Key)`. This includes an unbound value, `unsure` on a boolean and `attested(...)`.
3. Then `unknown_key(Key)` once per key outside the twenty, in order of first occurrence. Keys are compared by `==`, so the same variable counts once and two distinct variables count twice.

The check uses no cut and gives exactly one solution.

### 8.3 Test modes

There are seven test modes, under the v2 manifest:

- per-limb unit tests;
- settled-over-unsure tests;
- first-missing and behind tests;
- referral and PAIRS tests;
- input-check tests;
- totality and determinism tests, counting solutions with `findall` and `length` equal to 1;
- citation-completeness tests against `citation_vocabulary`.

Every negative test is paired with a positive test over the same case.

### 8.4 Fixtures (expected answers computed from THE LIMBS)

In this table, PROFILE omits the `attribute(...)` wrapper for brevity. Each fixture's `Query` argument is the query named in the second column.

| Name | Query | PROFILE | Expected answer |
|---|---|---|---|
| `services_all_four_true` | services | the four services keys, all `true` | `in_scope`, `[cite(eu_dir_2002_58_art_3)]` |
| `services_network_outside_community_settles` | services | `scope_network_in_the_community-false` only | `out_of_scope`, `[cite(eu_dir_2002_58_art_3)]` |
| `services_processing_absent_named_before_unsure` | services | processing absent; connection `unsure`; network `true`; community `true` | `indeterminate([scope_processing_of_personal_data])` |
| `services_processing_unsure_referred` | services | processing `unsure`; the other three `true` | referral below |
| `confidentiality_listening_prohibited` | confidentiality | communication `true`; user `false`; consent `false`; authorised `false`; kind `listening` | `prohibited`, with the three citations |
| `confidentiality_not_public_not_applicable` | confidentiality | communication `false` | `not_applicable`, `[cite(eu_dir_2002_58_art_5_1)]` |
| `confidentiality_empty_profile` | confidentiality | `[]` | `indeterminate([confidentiality_communication_over_public_network_and_service])` |
| `confidentiality_user_and_consent_mutual` | confidentiality | communication `true` only | `indeterminate([confidentiality_act_by_user_concerned])` |
| `confidentiality_storage_behind_act_kind` | confidentiality | communication `true`; user `false`; consent `false`; authorised `false`; kind and later keys absent | `indeterminate([confidentiality_act_kind])` |
| `confidentiality_business_recording_referred` | confidentiality | communication `true`; user `false`; consent `false`; authorised `false`; kind `recording`; legally authorised `true`; business practice `unsure` | referral below |
| `confidentiality_user_and_consent_both_true_once` | confidentiality | communication `true`; user `true`; consent `true` | `not_prohibited`, exactly one solution |
| `restriction_within` | restriction | legislative `true`; `article_5`; `criminal_offences`; necessity `true`; principles `true`; retention `false` | `restriction_within_article_15_1`, `[cite(eu_dir_2002_58_art_15_1)]` |
| `restriction_other_provision_settles` | restriction | `restricted_provision-other_provision` only | `restriction_outside_article_15_1` |
| `restriction_principles_false_settles_over_unsure` | restriction | legislative `true`; `article_9`; `defence`; necessity `unsure`; principles `false` | `restriction_outside_article_15_1` |
| `restriction_retention_named_first` | restriction | legislative `true`; `article_6`; `public_security`; necessity `true`; principles `true`; retention and limited absent | `indeterminate([restriction_provides_for_data_retention])` |
| `restriction_retention_period_referred` | restriction | the first five keys satisfied; retention `true`; limited `unsure` | referral below |
| `input_problems_ordered` | input check | see below | see below |

Referral expected answers, each with CITATIONS `[]`:

- `services_processing_unsure_referred`:

  `needs_legal_review(open_textured(scope_processing_of_personal_data, cite(eu_dir_2002_58_art_3)), [inputs_relied_on([scope_processing_of_personal_data-unsure, scope_in_connection_with_publicly_available_electronic_communications_service-true, scope_in_public_communications_network-true, scope_network_in_the_community-true])])`

- `confidentiality_business_recording_referred`:

  `needs_legal_review(open_textured(recording_in_lawful_business_practice_for_evidence, cite(eu_dir_2002_58_art_5_2)), [inputs_relied_on(Pairs)])`

  Pairs is the seven present keys in decision order.

- `restriction_retention_period_referred`:

  `needs_legal_review(open_textured(retention_for_limited_period_justified_on_these_grounds, cite(eu_dir_2002_58_art_15_1)), [inputs_relied_on(Pairs)])`

  Pairs is the seven keys in decision order.

Input-check fixture `input_problems_ordered`:

- Profile: `[attribute(scope_network_in_the_community, unsure), attribute(colour, red), attribute(scope_processing_of_personal_data, true), attribute(scope_processing_of_personal_data, false)]`.
- Expected Problems: `[duplicate_key(scope_processing_of_personal_data), wrong_type(scope_network_in_the_community), unknown_key(colour)]`.
- Each contract query returns `input_problems(Problems)` with `[]`.
