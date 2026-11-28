# SIGNATURE — eu/data_act_exceptional_need_data_sharing

## Public query surface

The headline call is:

`decide_data_act_exceptional_need_data_sharing(PROFILE, data_act_exceptional_need_data_sharing_verdict(STATUS, CITATIONS))`

The status-only call is:

`data_act_exceptional_need_data_sharing_status(PROFILE, STATUS)`

The facade answers the data holder's duty under Chapter V of Regulation (EU) 2023/2854, the headline determination. STATUS is exactly the RESULT of `data_holder_duty_status/3`:

- one of `data_must_be_made_available`, `request_may_be_declined`, `no_duty`, `not_applicable`;
- or one status compound: `indeterminate([KEY])`, `needs_legal_review(open_textured(KEY, cite(CITE)), CONTEXT)` or `input_problems(PROBLEMS)`.

This replaces the placeholder `{ required, permitted, not_applicable }`.

The eligibility query type (#2) is served by `data_act_exceptional_need_data_sharing_checklist/2`. It returns `assessment(Subject, Decision, Checklist)`:

- Decision is `eligible`, `ineligible` or `indeterminate`, with labels `labels(eligible, indeterminate, ineligible)`.
- Checklist is a list of `item(RequirementId, Status, cite(KEY))`.

The nine contract queries are exported under their contract names, which are non-negotiable and fixed by THE CALLED CONTRACT. The input check carries the domain prefix.

Guarantees:

- **Totality:** every query yields exactly ONE solution for every term PROFILE, including non-lists and unbound terms.
- **Determinism:** answers are counted per solution.

No figure is imported from another domain. The two statutory periods (5 and 30 working days) are declared as constant values in the slice.

## Verdict status atoms (replacing the scaffold placeholders)

| Query | Final RESULT atoms |
|---|---|
| exceptional_need_status | exceptional_need_public_emergency, exceptional_need_other, no_exceptional_need, not_applicable |
| data_request_requirements_status | request_meets_requirements, request_does_not_meet_requirements, not_applicable |
| data_holder_duty_status (= facade STATUS) | data_must_be_made_available, request_may_be_declined, no_duty, not_applicable |
| decline_period_status | decline_in_time, decline_out_of_time |
| personal_data_treatment_status | anonymise, pseudonymise, not_applicable |
| compensation_status | free_of_charge, fair_compensation_due, fair_compensation_due_if_claimed, no_compensation |
| received_data_act_status | use_permitted, use_not_permitted, sharing_permitted_with_notice_to_data_holder, sharing_not_permitted |
| received_data_erasure_status | erasure_and_notice_due, erasure_not_due |
| cross_border_notification_status | prior_notification_required, no_prior_notification_required, not_applicable |
| checklist Decision (eligibility, #2) | eligible, ineligible, indeterminate |

Status compounds and result constructors are exported and never called as queries:

- `indeterminate/1`, always with a one-key list; the bare atom `indeterminate` is never a RESULT.
- `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`.
- `input_problems/1`, `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`.

The atoms `true` and `false` are never listed in verdict_vocabulary or root_exports.

## Profile keys (53, in root_exports / input_contract / decision order)

`PROFILE = [attribute(KEY, VALUE), ...]`, read only with `profile_get/3`, `profile_has/2` and `profile_lacks/2`. There are no money or date keys.

Types:

- **J** = judgement: true / false / unsure.
- **B** = boolean: true / false.
- **N** = non-negative integer.
- **E** = enum.

1. requester_kind (E: public_sector_body, commission, european_central_bank, union_body, other_requester)
2. request_serves_law_enforcement_customs_or_taxation (J)
3. data_holder_is_legal_person_not_public_sector_body (B)
4. need_limited_in_time_and_scope (J)
5. public_emergency_exists (J)
6. data_necessary_to_respond_to_public_emergency (J)
7. data_not_obtainable_by_alternative_means_in_time (J)
8. data_requested_include_personal_data (B)
9. data_holder_is_micro_or_small_enterprise (J)
10. specific_task_and_data_gap_identified (J)
11. purchase_on_market_exhausted (J)
12. task_is_official_statistics (B)
13. purchase_not_allowed_by_national_law (B)
14. other_means_exhausted (J)
15. request_duly_reasoned (J)
16. request_meets_article_17_requirements (J)
17. data_holder_has_control_over_requested_data (J)
18. earlier_similar_request_not_erased (J)
19. request_made_under (E: article_15_1_a, article_15_1_b)
20. request_specifies_data_and_metadata (J)
21. request_demonstrates_exceptional_need (J)
22. request_explains_purpose_use_and_duration (J)
23. request_specifies_expected_erasure_if_possible (J)
24. request_justifies_choice_of_data_holder (J)
25. request_specifies_bodies_and_third_parties_to_share_with (J)
26. request_specifies_personal_data_measures (J)
27. request_states_legal_provision_allocating_task (B)
28. request_specifies_both_deadlines (B)
29. request_makes_best_efforts_against_data_holder_liability (J)
30. request_in_writing_clear_and_plain (J)
31. request_specific_and_within_data_holder_control (J)
32. request_proportionate_and_duly_justified (J)
33. request_respects_data_holder_legitimate_aims (J)
34. non_personal_data_shown_insufficient (J)
35. personal_data_requested_pseudonymised_with_measures (J)
36. request_informs_of_penalties (B)
37. request_transmitted_to_data_coordinator (B)
38. request_made_available_online (J)
39. request_notified_to_supervisory_authority (J)
40. working_days_from_receipt_to_decline (N; unit = working days, already in the name)
41. decline_without_undue_delay (J)
42. disclosure_of_personal_data_required (J)
43. received_data_act_kind (E: own_use, making_available_for_reuse, exchange_with_public_body, making_available_to_delegated_third_party, sharing_for_research, sharing_with_statistical_institute_or_eurostat, sharing_with_other_third_party)
44. act_serves_competing_product (J)
45. use_compatible_with_request_purpose (J)
46. exchange_for_article_15_tasks_and_specified_in_request (J)
47. delegation_by_publicly_available_agreement (B)
48. research_compatible_with_request_purpose (J)
49. research_recipient_not_for_profit_or_public_interest_mission (J)
50. research_recipient_under_significant_commercial_influence (J)
51. data_no_longer_necessary_for_stated_purpose (J)
52. archiving_required_by_public_access_law (B)
53. data_holder_established_in_other_member_state (B)

Count check: 38 J, 11 B, 1 N, 3 E.

## Citation-key atoms (citation_vocabulary; canonical lexicon scheme, never shortened)

Definitions:

- eu_reg_2023_2854_art_2_3, eu_reg_2023_2854_art_2_4, eu_reg_2023_2854_art_2_13, eu_reg_2023_2854_art_2_26, eu_reg_2023_2854_art_2_27, eu_reg_2023_2854_art_2_28, eu_reg_2023_2854_art_2_29

Art 14 to 16:

- eu_reg_2023_2854_art_14_t1
- eu_reg_2023_2854_art_15_1, eu_reg_2023_2854_art_15_1_a, eu_reg_2023_2854_art_15_1_b, eu_reg_2023_2854_art_15_1_b_i, eu_reg_2023_2854_art_15_1_b_ii, eu_reg_2023_2854_art_15_2, eu_reg_2023_2854_art_15_3
- eu_reg_2023_2854_art_16_2

Art 17:

- eu_reg_2023_2854_art_17_1, eu_reg_2023_2854_art_17_1_a, eu_reg_2023_2854_art_17_1_b, eu_reg_2023_2854_art_17_1_c, eu_reg_2023_2854_art_17_1_d, eu_reg_2023_2854_art_17_1_e, eu_reg_2023_2854_art_17_1_f, eu_reg_2023_2854_art_17_1_g, eu_reg_2023_2854_art_17_1_h, eu_reg_2023_2854_art_17_1_i, eu_reg_2023_2854_art_17_1_j
- eu_reg_2023_2854_art_17_2, eu_reg_2023_2854_art_17_2_a, eu_reg_2023_2854_art_17_2_b, eu_reg_2023_2854_art_17_2_c, eu_reg_2023_2854_art_17_2_d, eu_reg_2023_2854_art_17_2_e, eu_reg_2023_2854_art_17_2_f, eu_reg_2023_2854_art_17_2_g, eu_reg_2023_2854_art_17_2_h, eu_reg_2023_2854_art_17_2_i
- eu_reg_2023_2854_art_17_3, eu_reg_2023_2854_art_17_4

Art 18:

- eu_reg_2023_2854_art_18_1
- eu_reg_2023_2854_art_18_2, eu_reg_2023_2854_art_18_2_a, eu_reg_2023_2854_art_18_2_b, eu_reg_2023_2854_art_18_2_c
- eu_reg_2023_2854_art_18_4

Art 19:

- eu_reg_2023_2854_art_19_1, eu_reg_2023_2854_art_19_1_a, eu_reg_2023_2854_art_19_1_c
- eu_reg_2023_2854_art_19_2, eu_reg_2023_2854_art_19_2_a, eu_reg_2023_2854_art_19_2_b

Art 20:

- eu_reg_2023_2854_art_20_1, eu_reg_2023_2854_art_20_2, eu_reg_2023_2854_art_20_3, eu_reg_2023_2854_art_20_4

Art 21 and 22:

- eu_reg_2023_2854_art_21_1, eu_reg_2023_2854_art_21_1_a, eu_reg_2023_2854_art_21_1_b, eu_reg_2023_2854_art_21_2, eu_reg_2023_2854_art_21_5
- eu_reg_2023_2854_art_22_2, eu_reg_2023_2854_art_22_3

The definition, lead-line and point citations not used in any RESULT list are carried by:

- the referral CITATION;
- the checklist items;
- citations.clausal provenance.

## Public predicates

### Contract queries

- `exceptional_need_status(Profile, Result, Citations)`: Art 15, with Art 14 and 16(2). Limbs A.1 to A.5. Cites eu_reg_2023_2854_art_15_1 and the others listed in THE LIMBS.
- `data_request_requirements_status(Profile, Result, Citations)`: Art 17(1) and (2). Limbs B.1 to B.6. Cites eu_reg_2023_2854_art_17_1 and eu_reg_2023_2854_art_17_2.
- `data_holder_duty_status(Profile, Result, Citations)`: Art 14, 15, 16(2), 18(1) and 18(2). Limbs C.1 to C.4. Cites eu_reg_2023_2854_art_14_t1, eu_reg_2023_2854_art_18_1 and eu_reg_2023_2854_art_18_2.
- `decline_period_status(Profile, Result, Citations)`: Art 18(2) time limits. Limbs D.1 to D.4. Cites eu_reg_2023_2854_art_18_2.
- `personal_data_treatment_status(Profile, Result, Citations)`: Art 18(4). Limbs E.1 to E.3. Cites eu_reg_2023_2854_art_18_4.
- `compensation_status(Profile, Result, Citations)`: Art 20(1) to (4). Limbs F.1 to F.4. Cites eu_reg_2023_2854_art_20_1 to eu_reg_2023_2854_art_20_4.
- `received_data_act_status(Profile, Result, Citations)`: Art 17(3), 17(4), 19(1)(a), 19(2), 21(1), 21(2) and 22(2). Limbs G.1 to G.7. Cites eu_reg_2023_2854_art_17_3 and the others listed in THE LIMBS.
- `received_data_erasure_status(Profile, Result, Citations)`: Art 19(1)(c). Limbs H.1 to H.2. Cites eu_reg_2023_2854_art_19_1_c.
- `cross_border_notification_status(Profile, Result, Citations)`: Art 22(3). Limbs I.1 to I.3. Cites eu_reg_2023_2854_art_22_3. It never refers.
- `data_act_exceptional_need_data_sharing_input_problems(Profile, Problems)`: THE INPUT CHECK against the typed input_contract. Problems is a bare ordered list:
  - duplicate_key or wrong_type, in contract key order;
  - then unknown_key, in order of first occurrence;
  - `[wrong_type(profile)]` for a non-attribute-list.

  It never fails and never raises. Citation: the input contract.

### Facade

- `decide_data_act_exceptional_need_data_sharing(Profile, Verdict)`: Verdict is `data_act_exceptional_need_data_sharing_verdict(Status, Citations)` from `data_holder_duty_status/3`. Cites eu_reg_2023_2854_art_14_t1, eu_reg_2023_2854_art_18_1 and eu_reg_2023_2854_art_18_2.
- `data_act_exceptional_need_data_sharing_status(Profile, Status)`: Status alone, from the same call. Same citations.
- `data_act_exceptional_need_data_sharing_checklist(Profile, Assessment)`: the eligibility verdict (#2). It is `assess(Profile, RequirementIds, Profile, requirement, labels(eligible, indeterminate, ineligible), Assessment)` over the requirement ids below. Each item is cited.
- `data_act_exceptional_need_data_sharing_what_if(Profile, Key, Value, Status)`: the facade status after overriding one key. It delegates to kit `what_if/5` with the closure `data_act_exceptional_need_data_sharing_status`.

### Fixtures

- `data_act_exceptional_need_data_sharing_fixture(Name, Profile)`: named example profiles (fixtures.clausal), one per limb of every query plus status-rule cases.
- `data_act_exceptional_need_data_sharing_fixture_expected(Name, Query, Result, Citations)`: the gold answer for a fixture.

## Planned reuse (manifest `uses:`)

From `formalize_lib`:

- profile_get/3, profile_has/2, profile_lacks/2, profile_set/3, profile_keys/2
- check_tri/4, check_tri_neg/4, check_eq/5, check_true/4, check_false/4
- assess/6, not_defeated/3, memberd/2, not_member/2
- vocabulary: item/3, unmet/1, unknown/1, labels/3, assessment/3, attribute/2

From `kit/query_combinators`: what_if/5, override_key/4.

From `validate_props`:

- run_props/1, prop_totality/3, prop_determinism/3, prop_citation_complete/3
- prop_boundary_coverage/2 (working days 5 and 6, 30 and 31)
- prop_missing_key_coverage/3, bad_citation/1

Modules not used, with why:

- deadline_lib and library(datetime): the caller counts working days, and no calendar is pinned.
- currency_vocab and vat_category: no money.
- country: establishment is a caller boolean.
- compliance_lib, rolling_window: not this query family.

Nothing from `_common` is re-defined.

## Kernel (kernel.clausal): only what more than one module shares

kernel.clausal holds only what the slice, queries.clausal, the input check and fixtures all need:

- **Key type facts.** `key_type(Key, Type)` for the 53 keys in contract order. Type is `judgement`, `boolean`, `non_negative_integer` or `enumeration(Atoms)`. Also `key_order/1`.
- **Completion domains.**
  - `type_domain(Type, Values)`: judgement and boolean give [true, false]; an enumeration gives its atoms.
  - The integer domain is supplied by the slice through `integer_representatives/1`, so the periods stay in the slice.
- **The generic status resolver.** `resolve_status(QueryKeys, OutcomeClosure, Referrals, Profile, Result, Citations)` implements THE LIMBS steps (1) to (3):
  - (1) settled;
  - (2) the first missing key that matters and is not BEHIND another;
  - (3) the first unsure judgement that matters, giving `needs_legal_review(open_textured(KEY, CITE), [inputs_relied_on(PAIRS)])`.

  OutcomeClosure is called as `call(Outcome, Assignment, Result, Citations)` on a complete assignment.
- **How the resolver computes.** It uses Shannon expansion over the query's own absent and unsure keys, in decision order, with pruning. A branch is closed as soon as the partial assignment fixes the outcome, tested by evaluating the ordered limbs three-valued (Kleene) and confirming by expansion. MATTERS is computed jointly on the pair of restrictions (K = v1, K = v2), pruning branches where both sides settle equal. This keeps the 24-key query B tractable: any false general point closes the branch at once.
- **PAIRS:** `inputs_relied_on_pairs(QueryKeys, Profile, Pairs)`, the present keys of the query in decision order, unsure ones included.

The resolver is written cut-free:

- disjoint clauses;
- `once/1` around each existence test (guarded defeaters);
- findall only for collecting the answer space.

Note: this is a kit candidate (`status_resolver`), recorded in NOTES.md.

## Determination slice: data_act_exceptional_need_data_sharing.clausal

The one self-contained slice. It owns all value facts, outcome rules, requirements, tests, checklist and verdict for Chapter V.

### Value facts owned (declared here, read with `#Name`)

- `:- constant_value(public_emergency_decline_limit_working_days, 5).` (Art 18(2), point (a) requests)
- `:- constant_value(other_need_decline_limit_working_days, 30).` (Art 18(2), other requests)
- `integer_representatives([PublicEmergencyLimit, OtherNeedLimit, OtherNeedLimitPlusOne])`, computed from the two constants (5, 30, 31). These are exact class representatives for working_days_from_receipt_to_decline.
- `query_keys(Query, Keys)`: nine facts, each key list exactly as in THE LIMBS decision order.
- `referral_citation(Query, Key, cite(CitationKey))`: one fact per referral row of THE LIMBS.
- `result_citations(Query, Result, Citations)`: one fact per final RESULT, giving the fixed lists of THE LIMBS.

### Outcome rules

One `outcome_*` predicate per query, on a COMPLETE assignment. The ground RESULT is folded into the clause head (C17). Each later limb is guarded by `not_defeated(Limb, Assignment, earlier_limb_holds)`, and every earlier-limb test is wrapped in `once/1`. There is no `!`, `->` or `*->`.

- **A.1 to A.5** (exceptional need):
  - not_applicable for other_requester or law enforcement, customs or taxation;
  - no_exceptional_need if the need is not limited in time and scope;
  - exceptional_need_public_emergency if all three point (a) judgements hold;
  - exceptional_need_other if point (b) holds: no personal data, not micro or small, task and data gap identified, purchase exhausted or the Art 15(3) public-sector official-statistics lift, and other means exhausted;
  - else no_exceptional_need.
- **B.1 to B.6** (request requirements):
  - not_applicable for other_requester or law enforcement, customs or taxation;
  - any of the 14 general points false;
  - personal data with missing measures, or article_15_1_b, or non-personal data not shown insufficient, or not pseudonymised;
  - public sector body not transmitted to the data coordinator, or personal data not notified to the supervisory authority;
  - Commission, ECB or Union body not online;
  - else request_meets_requirements.
- **C.1 to C.4** (duty):
  - not_applicable, which adds the data holder not being a legal person outside the public sector;
  - no_duty if the shared need rule `need_outcome/2` (A.2 to A.5) gives no_exceptional_need, or the request is not duly reasoned;
  - request_may_be_declined on any Art 18(2) ground;
  - else data_must_be_made_available.
- **D.1 to D.4** (decline period):
  - out of time if article_15_1_a and days more than `#public_emergency_decline_limit_working_days`;
  - out of time if days more than `#other_need_decline_limit_working_days`;
  - out of time if not without undue delay;
  - else in time.
- **E.1 to E.3** (personal data treatment): not_applicable; pseudonymise; anonymise.
- **F.1 to F.4** (compensation): free_of_charge; fair_compensation_due_if_claimed; no_compensation; fair_compensation_due.
- **G.1 to G.7** (received data act): own use not permitted or permitted; sharing not permitted for a competing product, re-use or an unnamed third party; the exchange, delegation and research conditions; else sharing_permitted_with_notice_to_data_holder.
- **H.1 to H.2** (erasure): erasure_not_due; erasure_and_notice_due.
- **I.1 to I.3** (cross-border notification): not_applicable; no_prior_notification_required; prior_notification_required.

### Queries

Each of the nine queries is:

1. the input check first;
2. then `resolve_status(Keys, outcome_Query, referral_citation(Query), Profile, Result, Citations)`.

There is exactly one clause route per precedence step, so each query yields one solution.

### Eligibility requirements

These are the `requirement(RequirementId, Profile, Status, Citation)` clauses, with RequirementId first. Each has three disjoint clauses (met / unmet / unknown) built on check_tri, check_tri_neg or check_eq. Missing keys give `unknown([Key])`.

| RequirementId | Test | Citation |
|---|---|---|
| requester_named_by_chapter | requester_kind is not other_requester | cite(eu_reg_2023_2854_art_14_t1) |
| chapter_not_excluded_by_article_16_2 | check_tri_neg on request_serves_law_enforcement_customs_or_taxation | cite(eu_reg_2023_2854_art_16_2) |
| data_holder_legal_person_not_public_sector_body | boolean key | cite(eu_reg_2023_2854_art_14_t1) |
| exceptional_need_established | exceptional_need_status gives exceptional_need_public_emergency or exceptional_need_other (met); no_exceptional_need (unmet); a status compound (unknown) | cite(eu_reg_2023_2854_art_15_1) |
| request_duly_reasoned | check_tri | cite(eu_reg_2023_2854_art_14_t1) |
| request_meets_article_17_requirements | check_tri | cite(eu_reg_2023_2854_art_18_2_c) |
| data_holder_has_control_over_requested_data | check_tri | cite(eu_reg_2023_2854_art_18_2_a) |
| no_earlier_similar_request_outstanding | check_tri_neg on earlier_similar_request_not_erased | cite(eu_reg_2023_2854_art_18_2_b) |

The Decision is eligible exactly when the data must be made available. The consistency test checks that, on every complete profile, Decision eligible holds iff data_holder_duty_status gives data_must_be_made_available.

### Verdict atoms

- The nine RESULT vocabularies above.
- The facade STATUS from the duty query.
- The checklist Decision: eligible, ineligible or indeterminate.

### Per-rule tests (seven modes)

1. **Positive:** one test per limb, A.1 to I.3.
2. **Negative:** each paired with a positive test over the same case.
3. **Boundary:** working days 5 and 6 for article_15_1_a; 30 and 31 for article_15_1_b; 0.
4. **Missing key:**
   - indeterminate names the first key that matters;
   - BEHIND cases, for example requester_kind absent with specific need keys;
   - a key that changes only a citation never matters.
5. **Referral:** unsure judgements produce needs_legal_review with the fixed CITATION and PAIRS in decision order. A missing key wins over an unsure judgement.
6. **Input check:**
   - duplicate_key, with values never read;
   - wrong_type, covering attested(...), floats, negative integers, unsure on a boolean and unbound values;
   - unknown_key, covering non-atom keys and distinct or shared variables;
   - `[wrong_type(profile)]`.
7. **Properties:**
   - totality and determinism: `length(Solutions, 1)` over fixtures and random profiles;
   - citation completeness with bad_citation/1;
   - checklist and status consistency.

### Shared with another module (lives in kernel.clausal, nothing else)

- key_type/2 and key_order/1, used by the input check and the resolver;
- resolve_status/6 and inputs_relied_on_pairs/3;
- type_domain/2.

The slice keeps everything else: the periods, the limbs, the citations, the requirements and the checklist.
