# SIGNATURE — eu/ai_act/powers_and_confidentiality

## 1 Public query surface

Shape family: deontic.

**Layout (unchanged):** kernel.clausal -> citations.clausal -> parameters.clausal -> powers_and_confidentiality.clausal (the one determination slice) -> queries.clausal -> fixtures.clausal -> package facade. Every file name and module name of the scaffold is kept. The prefix is powers_and_confidentiality_.

**Called contract.** The eight queries of the contract are exported from the slice and re-exported by the facade. Each yields exactly ONE solution, cut-free, with no if-then-else. They are listed with their arguments in section 5.

**Facade request term.** The scaffold facade names are kept. They wrap the eight queries through one request term:

- `request(QueryName, Profile, Arguments)`
- QueryName is one of: ai_office_competence, market_surveillance_authority, provider_material_access, fundamental_rights_body_access, real_world_testing_measure, testing_decision_statement, confidentiality_duty, confidential_disclosure_consultation.
- Arguments is [AssessmentDate], or [Item, AssessmentDate], or [Request, AssessmentDate].

**Totality and determinism.** Every query and the input check yield exactly one solution for every term they are given, and never raise.

**Imported figures.** No figure is imported from a sibling domain. The application dates are value facts of the slice. Citation keys live in citations.clausal (canonical lexicon _lexicon/citations.yaml) and are never shortened.

## 2 Verdict STATUS atoms (replace the placeholder `{ required, permitted, not_applicable }`)

**Final atoms, by query:**

- **ai_office_competence**:
  - not_applicable_on_date
  - ai_office_not_competent_for_this_deployer
  - ai_office_exclusively_competent_under_article_75_1_a
  - ai_office_exclusively_competent_under_article_75_1_b
  - ai_office_not_exclusively_competent
- **market_surveillance_authority**:
  - not_applicable_on_date
  - no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity
  - european_data_protection_supervisor
  - data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680
  - authority_identified_by_the_member_state_under_article_74_7
  - national_financial_supervisory_authority
  - authority_designated_by_the_member_state_under_article_74_3
  - sectoral_market_surveillance_authority_under_annex_i_section_a
  - national_market_surveillance_authority
- **provider_material_access**:
  - not_applicable_on_date
  - not_a_high_risk_ai_system
  - full_access_to_be_granted_by_the_provider
  - no_access_right_under_article_74_12
  - source_code_access_to_be_granted
  - no_source_code_access_under_article_74_13
- **fundamental_rights_body_access**:
  - not_applicable_on_date
  - not_a_body_under_article_77_1
  - access_to_be_granted_by_the_market_surveillance_authority
  - no_access_right_under_article_77_1
  - not_a_high_risk_ai_system
  - testing_to_be_organised_by_the_market_surveillance_authority
  - no_testing_duty_under_article_77_3
- **real_world_testing_measure**:
  - not_applicable_on_date
  - may_suspend_terminate_or_require_modification
  - no_measure_under_article_76_3
- **testing_decision_statement**:
  - not_applicable_on_date
  - meets_article_76_4
  - does_not_indicate_how_to_challenge_it
  - does_not_indicate_the_grounds
  - indicates_neither_the_grounds_nor_how_to_challenge_it
- **confidentiality_duty**:
  - not_applicable_on_date
  - bound_to_respect_confidentiality_under_article_78_1
  - not_bound_by_article_78_1
- **confidential_disclosure_consultation**:
  - not_applicable_on_date
  - no_prior_consultation_required_under_article_78_3
  - prior_consultation_of_the_originating_authority_and_the_deployer_required

**Not-final status compounds** (the term ITSELF, never wrapped in a list):

- `indeterminate([Key])`. The bare atom indeterminate is never written.
- `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`
- `needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on(Pairs)])`
- `input_problems(Problems)`

An optional trailing provenance(Clause, Citations) element may follow inputs_relied_on. It is unscored.

**Result constructors** (exported, never queried): date/3, outside_fact/2, attested/2, attestation/4, url/2, document/2, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1.

## 3 Profile keys

PROFILE is `[attribute(Key, Value), ...]`, read only with formalize_lib profile_get/3. Keys are bare atoms. The thirty keys below are in root_exports / input_contract order.

| # | Key | Type and values |
|---|---|---|
| 1 | union_institution_status | enumeration: not_a_union_institution_body_office_or_agency, union_institution_body_office_or_agency, court_of_justice_acting_in_its_judicial_capacity |
| 2 | supervised_operator_is_the_provider_or_in_the_providers_undertaking | crisp: true, false |
| 3 | based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking | crisp: true, false |
| 4 | part_of_a_designated_very_large_online_platform_or_search_engine | outside fact: attested(true or false, attestation(By, At, Reason, Evidence)) |
| 5 | high_risk_classification | enumeration: high_risk_under_annex_iii, high_risk_under_annex_i_only, not_high_risk |
| 6 | annex_iii_area | enumeration (eleven atoms): annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_1_other_use, annex_iii_point_2, annex_iii_point_3, annex_iii_point_4, annex_iii_point_5, annex_iii_point_6, annex_iii_point_7, annex_iii_point_8_administration_of_justice, annex_iii_point_8_other_part, not_referred_to_in_annex_iii |
| 7 | annex_i_product | enumeration: annex_i_section_a, annex_i_section_b, not_related_to_an_annex_i_product |
| 8 | provider_category | enumeration: law_enforcement_or_border_management_authority, regulated_financial_institution, other_provider |
| 9 | placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution | crisp |
| 10 | in_direct_connection_with_the_provision_of_financial_services | judgement: true, false, unsure |
| 11 | member_state_designated_another_authority_under_article_74_3 | outside fact |
| 12 | member_state_identified_another_authority_under_article_74_7 | outside fact |
| 13 | access_necessary_to_fulfil_the_tasks | judgement |
| 14 | reasoned_request_for_source_code_made | crisp |
| 15 | source_code_access_necessary_to_assess_conformity | judgement |
| 16 | verification_on_data_and_documentation_exhausted_or_insufficient | judgement |
| 17 | body_supervises_or_enforces_union_law_protecting_fundamental_rights | crisp |
| 18 | information_created_or_maintained_under_this_regulation | crisp |
| 19 | access_necessary_for_the_mandate_within_the_jurisdiction | judgement |
| 20 | reasoned_request_for_testing_made | crisp |
| 21 | documentation_insufficient_to_ascertain_an_infringement | judgement |
| 22 | informed_of_a_serious_incident | crisp |
| 23 | grounds_that_the_testing_conditions_are_not_met | judgement |
| 24 | decision_indicates_the_grounds | crisp |
| 25 | decision_indicates_how_to_challenge_it | crisp |
| 26 | involved_in_the_application_of_this_regulation | crisp |
| 27 | obtained_in_carrying_out_its_tasks_and_activities | crisp |
| 28 | exchanged_on_a_confidential_basis_between_competent_authorities | crisp |
| 29 | used_by_law_enforcement_border_control_immigration_or_asylum_authorities | crisp |
| 30 | disclosure_would_jeopardise_public_and_national_security_interests | judgement |

**Arguments that are not profile keys:**

- **AssessmentDate** is a `date(Year, Month, Day)` term of integers: a real calendar day, Year from 1 to 9999.
- **Item** is one of: documentation_and_data_sets, source_code.
- **Request** is one of: information_or_documentation, testing_of_the_high_risk_ai_system.

No value is numeric, so no unit suffix applies. Booleans are the atoms true and false.

## 4 Citation-key atoms (citations.clausal; canonical lexicon)

**Art 74:**

- eu_reg_2024_1689_art_74_1
- eu_reg_2024_1689_art_74_3
- eu_reg_2024_1689_art_74_6
- eu_reg_2024_1689_art_74_7
- eu_reg_2024_1689_art_74_8
- eu_reg_2024_1689_art_74_9
- eu_reg_2024_1689_art_74_12
- eu_reg_2024_1689_art_74_13
- eu_reg_2024_1689_art_74_13_a
- eu_reg_2024_1689_art_74_13_b

**Art 75:**

- eu_reg_2024_1689_art_75_1
- eu_reg_2024_1689_art_75_1_a
- eu_reg_2024_1689_art_75_1_a_i
- eu_reg_2024_1689_art_75_1_a_ii
- eu_reg_2024_1689_art_75_1_a_iii
- eu_reg_2024_1689_art_75_1_a_iv
- eu_reg_2024_1689_art_75_1_b

**Art 76:**

- eu_reg_2024_1689_art_76_3
- eu_reg_2024_1689_art_76_3_a
- eu_reg_2024_1689_art_76_3_b
- eu_reg_2024_1689_art_76_4

**Art 77:**

- eu_reg_2024_1689_art_77_1
- eu_reg_2024_1689_art_77_1a
- eu_reg_2024_1689_art_77_3

**Art 78:**

- eu_reg_2024_1689_art_78_1
- eu_reg_2024_1689_art_78_3

**Art 113:**

- eu_reg_2024_1689_art_113
- eu_reg_2024_1689_art_113_b
- eu_reg_2024_1689_art_113_c
- eu_reg_2024_1689_art_113_c_i
- eu_reg_2024_1689_art_113_c_ii

**Outside-fact targets** (used only in cross_reference_unresolved):

- designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065
- member_state_designation_of_a_market_surveillance_authority_under_article_74_3
- member_state_identification_of_a_market_surveillance_authority_under_article_74_7

**outside_facts: block**

| Key | Citation | Target |
|---|---|---|
| part_of_a_designated_very_large_online_platform_or_search_engine | eu_reg_2024_1689_art_75_1_b | designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065 |
| member_state_designated_another_authority_under_article_74_3 | eu_reg_2024_1689_art_74_3 | member_state_designation_of_a_market_surveillance_authority_under_article_74_3 |
| member_state_identified_another_authority_under_article_74_7 | eu_reg_2024_1689_art_74_7 | member_state_identification_of_a_market_surveillance_authority_under_article_74_7 |

**referrals: block** (open_textured citation per judgement and query; inputs as in THE PAIRS RULE)

| Judgement | Query | Citation |
|---|---|---|
| in_direct_connection_with_the_provision_of_financial_services | ai_office_competence | eu_reg_2024_1689_art_75_1_a_iii |
| in_direct_connection_with_the_provision_of_financial_services | market_surveillance_authority | eu_reg_2024_1689_art_74_6 |
| access_necessary_to_fulfil_the_tasks | provider_material_access | eu_reg_2024_1689_art_74_12 |
| source_code_access_necessary_to_assess_conformity | provider_material_access | eu_reg_2024_1689_art_74_13_a |
| verification_on_data_and_documentation_exhausted_or_insufficient | provider_material_access | eu_reg_2024_1689_art_74_13_b |
| access_necessary_for_the_mandate_within_the_jurisdiction | fundamental_rights_body_access | eu_reg_2024_1689_art_77_1 |
| documentation_insufficient_to_ascertain_an_infringement | fundamental_rights_body_access | eu_reg_2024_1689_art_77_3 |
| grounds_that_the_testing_conditions_are_not_met | real_world_testing_measure | eu_reg_2024_1689_art_76_3 |
| disclosure_would_jeopardise_public_and_national_security_interests | confidential_disclosure_consultation | eu_reg_2024_1689_art_78_3 |

## 5 Public predicates

**The eight queries and the input check:**

- `ai_office_competence(Profile, AssessmentDate, Result, Basis, Citations)`: whether the AI Office is exclusively competent for this provider or deployer. Ladder steps (0) to (5). Cites Art 75(1), (1)(a), (a)(i) to (iv), (1)(b) and Art 113.
- `market_surveillance_authority(Profile, AssessmentDate, Result, Basis, Citations)`: which authority is the market surveillance authority. Ladder steps (0) to (9). Cites Art 74(1), (3), (6), (7), (8), (9) and Art 113.
- `provider_material_access(Profile, Item, AssessmentDate, Result, Citations)`: the provider's duty to grant access to documentation and data sets, or to source code. Steps (0) to (8). Cites Art 74(12), (13)(a), (13)(b) and Art 113(c)(i), (c)(ii).
- `fundamental_rights_body_access(Profile, Request, AssessmentDate, Result, Citations)`: the body's access to information, or testing organised for it. Steps (0) to (9). Cites Art 77(1), (1a), (3) and Art 113(c).
- `real_world_testing_measure(Profile, AssessmentDate, Result, Citations)`: whether the authority may suspend, terminate or require modification of the testing. Steps (0) to (3). Cites Art 76(3)(a), (3)(b) and Art 113.
- `testing_decision_statement(Profile, AssessmentDate, Result, Citations)`: whether a decision or objection states its grounds and how to challenge it. Steps (0) to (5). Cites Art 76(4) and Art 113.
- `confidentiality_duty(Profile, AssessmentDate, Result, Citations)`: whether the person is bound by confidentiality. Steps (0) to (3). Cites Art 78(1) and Art 113(b).
- `confidential_disclosure_consultation(Profile, AssessmentDate, Result, Citations)`: whether disclosure needs prior consultation. Steps (0) to (6). Cites Art 78(3) and Art 113(b), (c)(i).
- `powers_and_confidentiality_input_problems(Profile, Problems)`: THE INPUT CHECK. Problems is the bare flat list, ordered as follows:
  1. per contract key in order: duplicate_key, else wrong_type;
  2. then unknown_key, by first occurrence;
  3. [wrong_type(profile)] alone for a non-attribute-list.

  It never fails and never raises. It is the input contract of the order and has no citation.

**Scaffold facade names (kept):**

- `decide_powers_and_confidentiality(Request, Verdict)`: `Verdict = powers_and_confidentiality_verdict(Status, Citations)`. Status is the query's Result, including status compounds; Citations as the query gives them. Basis is reachable through checklist and what-if.
- `powers_and_confidentiality_status(Request, Status)`: status determination (query type #3). The Result only.
- `powers_and_confidentiality_checklist(Request, Checklist)`: justification (query type #7). One item(StepIdentifier, Status, cite(Key)) per ladder step tried, up to and including the deciding step, as `met`, `unmet(Reason)` or `unknown([Key])`. Every item carries cite(...), met items included.
- `powers_and_confidentiality_what_if(Request, Key, Value, Verdict)`: re-decides with Key set to Value, via query_combinators what_if/5 over profile_set/3.

**Lookups:**

- `powers_and_confidentiality_obligation(Request, Obligation)`: obligation surfacing (query type #14). It maps the duty-bearing final atoms to an obligation term.
  - Rule: obligation(Bearer, Action, cite(Key)).
  - Mappings:
    - full_access_to_be_granted_by_the_provider maps to obligation(provider, grant_full_access_to_documentation_and_data_sets, cite(eu_reg_2024_1689_art_74_12)).
    - source_code_access_to_be_granted maps to Art 74(13).
    - access_to_be_granted_by_the_market_surveillance_authority maps to Art 77(1a).
    - testing_to_be_organised_by_the_market_surveillance_authority maps to Art 77(3).
    - bound_to_respect_confidentiality_under_article_78_1 maps to Art 78(1).
    - prior_consultation_of_the_originating_authority_and_the_deployer_required maps to Art 78(3).
  - Results:
    - Permissions give permission(market_surveillance_authority, suspend_terminate_or_require_modification, cite(eu_reg_2024_1689_art_76_3)).
    - Every other atom gives no_obligation.
    - A status compound is passed through unchanged.
- `powers_and_confidentiality_application_date(Provision, Date, Citations)`: deadline/timing (query type #15). Provision is one of: articles_74_to_77, article_78, high_risk_classification_under_annex_iii, high_risk_classification_under_annex_i.
  - It gives the first day on which the provision applies, with its Art 113 citation.
  - Consequence: before that day the query answers not_applicable_on_date.
  - No statutory deadline or period is formalised (NOTES S3).
- `powers_and_confidentiality_provision(CitationKey, Gloss)`: factual lookup (query type #1). It returns the plain-English gloss atom of each in-scope provision, from citations.clausal.

**Fixtures (fixtures.clausal):**

- `powers_and_confidentiality_fixture(Name, Request, ExpectedResult, ExpectedBasis, ExpectedCitations)`
- Coverage:
  - every ladder step;
  - every date boundary, the day before and the day itself: 2025-08-01/02, 2026-08-01/02, 2027-12-01/02, 2028-08-01/02;
  - S1 to S4 for each query, including the BEHIND and two-absent-outside-fact cases;
  - every input-problem shape, including unbound keys, values and profiles.

## 6 Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - profile access: profile_get/3, profile_has/2, profile_lacks/2, profile_set/3, profile_keys/2;
  - helpers: memberd/2, not_member/2;
  - checklist terms: item/3, unmet/1, unknown/1, attribute/2;
  - assess/6 with labels/3 for the facade checklist, the requirement closure being called as requirement(RequirementId, Profile, Status, Citation);
  - not_defeated/3 for the defeater guard.
- **kit/deadline_lib**:
  - date_before/2 for every strict 'before' literal on date(Y, M, D);
  - month_last_day/3 for the real-calendar check of AssessmentDate.
  - No date arithmetic is done.
- **kit/query_combinators**: what_if/5 for powers_and_confidentiality_what_if/4.
- **validate_props** (tests): run_props/1, prop_totality/3, prop_determinism/3, prop_citation_complete/3, prop_boundary_coverage/2, prop_missing_key_coverage/3.
- **Not used:**
  - currency_vocab, vat_category, country: no money, VAT or country keys.
  - kit/compliance_lib: the ladders are ordered first-match steps, not a deny-overrides lattice.
  - library(datetime): the date/4 object is not the contract's date/3 term.
- **Local in kernel.clausal** (kit gap, noted in NOTES): the status-rule engine.

## 7 Determination slice — powers_and_confidentiality.clausal

This is the only slice. It is self-contained for the eight questions.

**Value facts it owns** (dates are terms, not arithmetic, so they are facts rather than constant_value):

- application_date(articles_74_to_77, date(2026, 8, 2), [cite(eu_reg_2024_1689_art_113)])
- application_date(article_78, date(2025, 8, 2), [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)])
- application_date(high_risk_classification_under_annex_iii, date(2027, 12, 2), [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)])
- application_date(high_risk_classification_under_annex_i, date(2028, 8, 2), [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)])

**Vocabulary it owns:**

- the five enumeration lists of section 3;
- query_keys(Query, Keys) for the eight decision orders of THE STATUSES;
- key_kind(Key, Kind), with Kind one of enumeration, crisp, judgement, outside_fact;
- the outside_facts: rows and the referrals: rows of section 4.

**Rules (each a ladder step):**

- Each step is a clause `ladder_step(Query, StepNumber, Arguments, CompleteProfile, Result, Basis, Citations)`. Ground results and citations are folded into the head (C17), one clause per step.
- Defeasible selection, cut-free: the answer of a complete profile is `once(ladder_answer(...))` over the steps enumerated in ascending StepNumber. The once/1 is guarded: it is applied only to the ordered step enumeration of a ground complete profile, so the first MET test wins and later steps are defeated. No negation of earlier tests is restated in later bodies, and there is no `!`, `->` or `*->`.
- Tests:
  - key literals through profile_get/3;
  - date literals through kernel date_strictly_before/2;
  - the high-risk test through kernel high_risk_test_met/2.
- Steps per query: (A) 1 to 5, (B) 1 to 9, (C) 1 to 8, (D) 1 to 9, (E) 1 to 3, (F) 1 to 5, (G) 1 to 3, (H) 1 to 6, exactly as INTERFACE - THE LIMBS states.
- BASIS, per reading 26:
  - step (A)(4) puts outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Attested) with the supplied term;
  - steps (B)(5) and (B)(7) put their outside fact likewise;
  - every other answer has [].
- Public queries:
  1. Step (0) first: input problems, then wrong_type(item) or wrong_type(request), then wrong_type(assessment_date).
  2. Then kernel status_rule/6 over query_keys(Query, Keys), with the ladder as the decide closure.

**Verdict atoms:** as listed in section 2, per query.

## 8 What kernel.clausal shares (and only that)

kernel.clausal is consumed by the slice, queries.clausal and the facade. It holds:

- **Dates:**
  - real_calendar_date(Term): date(Y, M, D) of integers, 1 =< Y =< 9999, 1 =< M =< 12, 1 =< D =< LastDay from month_last_day/3. The deadline_lib leap-year rule must match: divisible by 4 and not by 100, or divisible by 400.
  - date_strictly_before(Date, Limit), wrapping date_before/2.
- **High-risk test:** high_risk_test_met(Profile, AssessmentDate) and its FAILED counterpart, as in reading 3.
- **Input check machinery:**
  - attribute_list(Profile), safe on unbound, partial and non-attribute elements;
  - value_has_type(Kind, Values, Value);
  - ground_attestation(Term);
  - counting of key occurrences for duplicate_key;
  - first-occurrence collection of unknown keys, with variable keys compared by identity (==).
  - completions(Profile, Keys, Completion);
  - answer comparison on Result plus the Citations set;
  - matters(Key, ...) and witnesses(Key, ...);
  - behind(KeyK, KeyL, ...), with the enumeration reading 29;
  - status_rule(Query, Keys, Decide, Profile, Arguments, Answer), applying S1, then S2 (first absent non-outside key that matters and is not behind another such key), then S3 (first absent outside fact that matters, in decision order), then S4 (first unsure judgement that matters).
  - Completion counts are small: at most 3 x 11 x 3 x 3 x 2^4 = 4752 per query (market_surveillance_authority).
- **PAIRS:** pairs(QueryKeys, Profile, ReferredOutsideFact, Pairs). This takes present judgement keys only, with values as given, merges in Key-absent for the referred outside fact at its place, and keeps root_exports order.
