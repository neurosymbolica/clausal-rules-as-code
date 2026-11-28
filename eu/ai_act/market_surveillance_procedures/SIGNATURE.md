# SIGNATURE — eu/ai_act/market_surveillance_procedures

Shape family: **deontic**. Predicate prefix: `market_surveillance_procedures_`.

Layout (kept as scaffolded): kernel -> citations -> parameters -> market_surveillance_procedures -> queries -> fixtures -> package facade. There is one determination slice, `market_surveillance_procedures.clausal`. It is self-contained for its legal concepts and owns its own:
- statutory value facts;
- ladders;
- per-rule tests;
- checklist;
- verdict.

There are seven test modes and a v2 manifest.

## 1. Public query surface

The called contract is non-negotiable. Every query yields exactly ONE solution. The single-solution guarantee comes from a guarded `once/1` around the status-rule engine. There is no cut and no if-then-else.

```
risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations)
classification_procedure_status(Profile, AssessmentDate, Result, Basis, Citations)
classification_fine_status(Profile, AssessmentDate, Result, Basis, Citations)
compliant_risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations)
formal_non_compliance_status(Profile, AssessmentDate, Result, Basis, Citations)
provisional_measure_status(Profile, PeriodEnd, AssessmentDate, Result, Basis, Citations)
safeguard_time_limit(Profile, Period, AssessmentDate, Result, Citations)
market_surveillance_procedures_input_problems(Profile, Problems)
```

### One line per public predicate

- `risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations)`: status and obligation under the national procedure for AI systems presenting a risk. Cites eu_reg_2024_1689_art_79_1, _79_2, _79_4, _79_5 and _113.
- `classification_procedure_status(Profile, AssessmentDate, Result, Basis, Citations)`: authority and provider duties for an Art 6(3) non-high-risk classification. Cites eu_reg_2024_1689_art_80_1, _80_2, _80_4, _80_5, _80_6, _79_5, _113, _113_c and _113_c_i.
- `classification_fine_status(Profile, AssessmentDate, Result, Basis, Citations)`: whether the provider is subject to Art 99 fines under Art 80(4) second sentence and/or Art 80(7). Cites eu_reg_2024_1689_art_80_4, _80_7, _113, _113_c and _113_c_i.
- `compliant_risk_procedure_status(Profile, AssessmentDate, Result, Basis, Citations)`: duty to remove the risk of a compliant high-risk system. Cites eu_reg_2024_1689_art_82_1, _82_2, _113, _113_c, _113_c_i and _113_c_ii.
- `formal_non_compliance_status(Profile, AssessmentDate, Result, Basis, Citations)`: formal non-compliance and what follows. Cites eu_reg_2024_1689_art_83_1, _83_1_a .. _83_1_g, _83_2, _113, _113_c, _113_c_i and _113_c_ii.
- `provisional_measure_status(Profile, PeriodEnd, AssessmentDate, Result, Basis, Citations)`: whether a notified provisional measure is deemed justified, its objection period is still running, or the Union safeguard procedure starts. This is query type #15, deadline consequence. Cites eu_reg_2024_1689_art_79_8, _81_1 and _113.
- `safeguard_time_limit(Profile, Period, AssessmentDate, Result, Citations)`: the length of the objection period or of the Commission decision period. This is query type #15, deadline, and #1, factual lookup. Cites eu_reg_2024_1689_art_79_8, _81_1 and _113.
- `market_surveillance_procedures_input_problems(Profile, Problems)`: the total input check. Problems is a bare flat list. No citation (it is the input contract).

### Facade predicates (scaffold names kept)

- `decide_market_surveillance_procedures(Request, Verdict)`: the top-level decision (query type #3, status determination).
  - Request is `request(QueryName, Profile, Arguments)`.
  - QueryName is one of `risk_procedure`, `classification_procedure`, `classification_fine`, `compliant_risk_procedure`, `formal_non_compliance`, `provisional_measure`, `safeguard_time_limit`.
  - Arguments is `[AssessmentDate]`, or `[PeriodEnd, AssessmentDate]` for provisional_measure, or `[Period, AssessmentDate]` for safeguard_time_limit.
  - Verdict is `market_surveillance_procedures_verdict(Result, Basis, Citations)`. Basis is [] for safeguard_time_limit.
  - It delegates to the query of the same name. Citations come from the answering step.
- `market_surveillance_procedures_status(Request, Status)`: projects Result only (query type #3).
- `market_surveillance_procedures_checklist(Request, Checklist)`: query type #7, justification.
  - The checklist is a list of `item(StepIdentifier, Status, cite(CitationKey))`, one per ladder step reached, in step order.
  - Status is `met`, `unmet(Reason)` or `unknown([Key])`.
  - Every item carries `cite(...)`, met items included.
  - For formal_non_compliance it also lists the seven Art 83(1) point requirements, built with formalize_lib `eval_requirements/4` over `requirement/4` (RequirementId first).
- `market_surveillance_procedures_what_if(Request, Key, Value, Verdict)`: re-decides with Key overridden to Value via `profile_set/3`, for query type #14, obligation surfacing (what the authority, provider or operator must do if a fact changes).
- `market_surveillance_procedures_obligation(Request, Bearer, Duty, Citations)`: query type #14, obligation surfacing.
  - It maps a final Result to the bearer and duty atom.
  - Bearers are `market_surveillance_authority`, `relevant_operator`, `provider`.
  - Duty atoms are the result atoms themselves (no new vocabulary).
  - It fails for not-final results and `not_applicable_on_date`.
- `market_surveillance_procedures_rule(CitationKey, Gloss)`: query type #1, factual lookup. It gives a one-atom gloss of each load-bearing citation, for example `eu_reg_2024_1689_art_79_8` with `provisional_measure_deemed_justified_without_objection_within_period`.
- `fixtures` (fixtures.clausal): `market_surveillance_procedures_fixture(Name, Request, ExpectedVerdict)`, covering every ladder step, every status kind (S1-S4) and every input problem kind.

## 2. Verdict STATUS atoms (replace the scaffold placeholders required / permitted / not_applicable)

### Final RESULT atoms per query

| Query | Final RESULT atoms |
| --- | --- |
| A risk_procedure_status | `not_applicable_on_date`, `no_duty_under_article_79`, `evaluation_required`, `relevant_operator_must_take_corrective_action`, `provisional_measures_required` |
| B classification_procedure_status | `not_applicable_on_date`, `no_duty_under_article_80`, `classification_evaluation_required`, `provider_must_bring_the_system_into_compliance`, `article_79_5_to_9_apply` |
| C classification_fine_status | `not_applicable_on_date`, `not_subject_to_fines_under_article_80`, `subject_to_fines_under_article_80_4_and_article_80_7`, `subject_to_fines_under_article_80_7`, `subject_to_fines_under_article_80_4` |
| D compliant_risk_procedure_status | `not_applicable_on_date`, `no_duty_under_article_82`, `relevant_operator_must_remove_the_risk` |
| E formal_non_compliance_status | `not_applicable_on_date`, `no_formal_non_compliance`, `provider_must_end_the_non_compliance`, `restrictive_measures_required` |
| F provisional_measure_status | `not_applicable_on_date`, `union_safeguard_procedure`, `measure_deemed_justified`, `objection_period_running` |
| G safeguard_time_limit | `not_applicable_on_date`, `thirty_days_from_receipt_of_the_notification`, `three_months_from_receipt_of_the_notification`, `sixty_days_from_the_notification`, `six_months_from_the_notification` |

### Not-final status compounds

There is never a bare `indeterminate` atom and never a list wrapper.
- `indeterminate([Key])`
- `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`
- `needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on(Pairs)])`
- `input_problems(Problems)`

An optional trailing `provenance(Clause, Citations)` is allowed. It is unscored. Clause is an atom such as `step_4`, `s2`, `s3`, `s4`.

### Problem terms

- `unknown_key(Key)`
- `wrong_type(Key)`, where Key also includes `profile`, `period`, `period_end` and `assessment_date`
- `duplicate_key(Key)`

### Result constructors (exported, never called)

date/3, outside_fact/2, attested/2, attestation/4, url/2, document/2, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1.

## 3. Profile keys

The profile is `[attribute(Key, Value), ...]`, read only with formalize_lib `profile_get/3`, by presence first, then by value. There are twenty keys. They are listed here in root_exports / input_contract order, which is also the decision order and the PAIRS order.

| # | Key | Kind | Values |
| --- | --- | --- | --- |
| 1 | authority_has_sufficient_reason_to_consider_a_risk | outside fact | attested(true/false, attestation(By, At, Reason, Evidence)) |
| 2 | authority_found_non_compliance | outside fact | attested |
| 3 | corrective_action_under_article_79_adequate_and_in_time | judgement | true, false, unsure |
| 4 | classified_by_the_provider_as_non_high_risk_under_article_6_3 | crisp | true, false |
| 5 | authority_has_sufficient_reason_to_consider_the_system_high_risk | outside fact | attested |
| 6 | authority_found_the_system_high_risk | outside fact | attested |
| 7 | corrective_action_under_article_80_adequate_and_in_time | judgement | true, false, unsure |
| 8 | brought_into_compliance_within_the_article_80_period | judgement | true, false, unsure |
| 9 | authority_established_misclassification_to_circumvent | outside fact | attested |
| 10 | high_risk_classification | enumeration | classified_under_annex_iii, classified_under_annex_i_only |
| 11 | authority_found_that_the_compliant_system_presents_a_risk | outside fact | attested |
| 12 | ce_marking_state | enumeration | affixed_in_accordance_with_article_48, affixed_in_violation_of_article_48, not_affixed |
| 13 | eu_declaration_of_conformity_state | enumeration | drawn_up_correctly, drawn_up_incorrectly, not_drawn_up |
| 14 | registration_in_the_eu_database_carried_out | crisp | true, false |
| 15 | authorised_representative_required | crisp | true, false |
| 16 | authorised_representative_appointed | crisp | true, false |
| 17 | technical_documentation_available | crisp | true, false |
| 18 | non_compliance_persists_after_the_period | crisp | true, false |
| 19 | objection_raised_within_the_period | outside fact | attested |
| 20 | non_compliance_with_the_article_5_prohibition | crisp | true, false |

### Non-profile arguments

- `AssessmentDate` and `PeriodEnd` are `date(Year, Month, Day)` with integers, a real calendar day, Year from 1 to 9999.
- `Period` is `objection_period` or `commission_decision_period`.

There are no money or numeric keys, so no unit-suffixed keys are needed.

Evidence is `url(Url, RetrievedAt)`, `document(UploadIdentifier, Sha256)` or `none`. Its four attestation fields are never read. Each must be ground.

## 4. Citation-key atoms (canonical lexicon, _lexicon/citations.yaml; never shortened)

- eu_reg_2024_1689_art_79_1
- eu_reg_2024_1689_art_79_2
- eu_reg_2024_1689_art_79_4
- eu_reg_2024_1689_art_79_5
- eu_reg_2024_1689_art_79_8
- eu_reg_2024_1689_art_80_1
- eu_reg_2024_1689_art_80_2
- eu_reg_2024_1689_art_80_4
- eu_reg_2024_1689_art_80_5
- eu_reg_2024_1689_art_80_6
- eu_reg_2024_1689_art_80_7
- eu_reg_2024_1689_art_81_1
- eu_reg_2024_1689_art_82_1
- eu_reg_2024_1689_art_82_2
- eu_reg_2024_1689_art_83_1
- eu_reg_2024_1689_art_83_1_a
- eu_reg_2024_1689_art_83_1_b
- eu_reg_2024_1689_art_83_1_c
- eu_reg_2024_1689_art_83_1_d
- eu_reg_2024_1689_art_83_1_e
- eu_reg_2024_1689_art_83_1_f
- eu_reg_2024_1689_art_83_1_g
- eu_reg_2024_1689_art_83_2
- eu_reg_2024_1689_art_113
- eu_reg_2024_1689_art_113_c
- eu_reg_2024_1689_art_113_c_i
- eu_reg_2024_1689_art_113_c_ii

`citations.clausal` declares exactly this `citation_vocabulary`. The Art 3 definitions are glossary only and are cited by no step.

## 5. Planned reuse (manifest `uses:`)

### formalize_lib

Imported predicates:
- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `profile_keys/2`
- `not_defeated/3`: defeasible ladder steps, with earlier steps as defeaters behind guarded `once/1`, cut-free
- `item/3`, `eval_requirements/4`: Art 83(1) points checklist
- `memberd/2`, `not_member/2`

Vocabulary atoms used: `met`, `unmet/1`, `unknown/1`.

### kit/deadline_lib

- `date_before/2`, `date_after/2`: the strict DATE LITERALs.
- `month_last_day/3`: real-calendar-day validation in step (0).

No period arithmetic is used: the order counts no days.

### kit/query_combinators

- `what_if/5` behind `market_surveillance_procedures_what_if/4`, with closure `decide_market_surveillance_procedures_on(Request)`.
- `override_key/4` is NOT used, because the profile is an attribute list. `profile_set/3` is used instead.

### validate_props (tests)

- `run_props/1`
- `prop_totality/3`, `prop_determinism/3` (exactly one solution)
- `prop_citation_complete/3` (every final answer has non-empty citations from the vocabulary; `bad_citation/1`)
- `prop_boundary_coverage/2`, for these boundaries:
  - 2026-08-01 / 2026-08-02
  - 2027-12-01 / 2027-12-02
  - 2028-08-01 / 2028-08-02
  - PeriodEnd and PeriodEnd+1
- `prop_missing_key_coverage/3`

### Local, not in the kit (noted in NOTES S3 as likely to recur)

- the status-rule engine;
- the attested outside-fact type check.

Not used: compliance_lib, rolling_window, currency_vocab, vat_category, country, date_time. No date arithmetic is needed. Dates stay plain `date(Y, M, D)` argument terms compared by integers through deadline_lib.

## 6. kernel.clausal — the shared floor (only what must be shared)

There is a single slice, so the kernel holds only domain-neutral machinery that the slice and the queries layer both call.

- `market_surveillance_procedures_valid_date(Term)`: ground `date(Y, M, D)` of integers. Uses 1 =< Y =< 9999, 1 =< M =< 12 and 1 =< D =< `month_last_day(Y, M, Last)`.
- `market_surveillance_procedures_strictly_before(DateA, DateB)` and `market_surveillance_procedures_strictly_after(DateA, DateB)`: thin wrappers over deadline_lib `date_before/2` and `date_after/2`.
- `market_surveillance_procedures_value_of(Profile, Key, Value)`: reads through `profile_get/3`. For an outside fact it yields VALUE from `attested(VALUE, _)`. Absence is `absent`.
- **The status-rule engine:**
  - `market_surveillance_procedures_completions(Profile, QueryKeys, Completions)`
  - `market_surveillance_procedures_matters(Key, ...)`
  - `market_surveillance_procedures_behind(Key, OtherKey, ...)`
  - `market_surveillance_procedures_resolve(LadderClosure, Profile, QueryKeys, Result, Basis, Citations)`

  It implements S1-S4 exactly as stated in INTERFACE - THE STATUSES:
  - completions over the absent keys and unsure judgements among the query's keys;
  - matters = a witness pair differing only in that key, with a different RESULT or a different CITATIONS set;
  - behind per the behind test;
  - first in decision order.

  Synthetic values given to absent outside facts in completions are tagged so that they never reach BASIS. In every ladder an absent outside fact that is in a candidate BASIS also matters, so S1 never returns a synthetic term. The largest completion space is query E: 2 x 3 x 3 x 2^5 = 576.
- `market_surveillance_procedures_pairs(Profile, QueryKeys, ReferredOutsideFact, Pairs)`: the PAIRS RULE. Gives the present judgement keys as given, plus `Key-absent` for the referred outside fact, in root_exports order.

### parameters.clausal (kept, non-statutory)

It holds the typed input_contract table:
- `market_surveillance_procedures_contract_key(Position, Key, Kind)`, where Kind is `crisp`, `judgement`, `outside_fact` or `enumeration(Atoms)`, for the twenty keys in order;
- `market_surveillance_procedures_period_atom/1` (objection_period, commission_decision_period).

It also holds `market_surveillance_procedures_input_problems/2`, which is total, never fails or raises, and yields one solution. Its ordering is:
- `[wrong_type(profile)]` for a non-list, a partial list, an unbound term, an unbound element or a non-attribute element;
- otherwise, for each contract key in order, `duplicate_key` else `wrong_type`;
- then `unknown_key(Key)` per non-contract key (non-atom and unbound keys included, as given) by first occurrence, once each.

## 7. Slice: market_surveillance_procedures.clausal

### Statutory VALUE facts owned here (as `:- constant_value(Name, Value).`)

- `general_application_date`: date(2026, 8, 2). Art 113, second paragraph.
- `annex_iii_classification_application_date`: date(2027, 12, 2). Art 113, third paragraph, (c)(i).
- `annex_i_classification_application_date`: date(2028, 8, 2). Art 113, third paragraph, (c)(ii).
- `objection_period_months`: 3. Art 79(8), first sentence.
- `objection_period_prohibited_practice_days`: 30. Art 79(8), third sentence.
- `commission_decision_period_months`: 6. Art 81(1).
- `commission_decision_period_prohibited_practice_days`: 60. Art 81(1).

The four period constants back `market_surveillance_procedures_rule/2` and the result-atom table. They are used for no arithmetic.

### Outside-fact table (`outside_facts:`)

Each row is `market_surveillance_procedures_outside_fact(Key, Citation, Target)`:

| Key | Citation | Target |
| --- | --- | --- |
| authority_has_sufficient_reason_to_consider_a_risk | eu_reg_2024_1689_art_79_2 | market_surveillance_authority_consideration_of_a_risk |
| authority_found_non_compliance | eu_reg_2024_1689_art_79_2 | market_surveillance_authority_finding_of_non_compliance |
| authority_has_sufficient_reason_to_consider_the_system_high_risk | eu_reg_2024_1689_art_80_1 | market_surveillance_authority_consideration_of_a_high_risk_classification |
| authority_found_the_system_high_risk | eu_reg_2024_1689_art_80_2 | market_surveillance_authority_finding_of_a_high_risk_classification |
| authority_established_misclassification_to_circumvent | eu_reg_2024_1689_art_80_7 | market_surveillance_authority_finding_of_a_misclassification_to_circumvent |
| authority_found_that_the_compliant_system_presents_a_risk | eu_reg_2024_1689_art_82_1 | market_surveillance_authority_finding_of_a_risk_from_a_compliant_system |
| objection_raised_within_the_period | eu_reg_2024_1689_art_79_8 | objection_to_a_provisional_measure |

Kinds, in precedence order: attested, fetched. The fetcher is none.

### Referral rows (`referrals:`)

Each row is `market_surveillance_procedures_referral(Query, JudgementKey, Citation)`. Inputs follow the PAIRS RULE.

| Query | Judgement key | Citation |
| --- | --- | --- |
| risk_procedure | corrective_action_under_article_79_adequate_and_in_time | eu_reg_2024_1689_art_79_2 |
| classification_procedure | corrective_action_under_article_80_adequate_and_in_time | eu_reg_2024_1689_art_80_2 |
| classification_fine | brought_into_compliance_within_the_article_80_period | eu_reg_2024_1689_art_80_4 |

### Query keys (decision order)

- **A**: authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance, corrective_action_under_article_79_adequate_and_in_time.
- **B**: classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk, corrective_action_under_article_80_adequate_and_in_time.
- **C**: classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_found_the_system_high_risk, brought_into_compliance_within_the_article_80_period, authority_established_misclassification_to_circumvent.
- **D**: high_risk_classification, authority_found_that_the_compliant_system_presents_a_risk.
- **E**: high_risk_classification, ce_marking_state, eu_declaration_of_conformity_state, registration_in_the_eu_database_carried_out, authorised_representative_required, authorised_representative_appointed, technical_documentation_available, non_compliance_persists_after_the_period.
- **F**: objection_raised_within_the_period.
- **G**: non_compliance_with_the_article_5_prohibition.

### Rules / requirements: the ladders over a COMPLETE profile

One clause per disjoint route. Ground outputs are folded into the head (C17).

Each step is written as a defeasible rule `market_surveillance_procedures_step(Query, StepNumber, Profile, Arguments, Result, Basis, Citations)`. It is guarded by `not_defeated/3` against the earlier steps of the same query, with guarded `once/1`. There is no cut, no `->` and no `*->`.

In every query, step (0) (input problems and argument types) precedes step (1).

**A. risk_procedure_status**

1. AssessmentDate before general_application_date: `not_applicable_on_date`. Basis []. Cites [art_113].
2. Sufficient reason to consider a risk is false: `no_duty_under_article_79`. Basis []. Cites [79_1, 79_2].
3. Non-compliance found is false: `evaluation_required`. Basis [risk-reason fact]. Cites [79_1, 79_2].
4. Art 79 corrective action is true: `relevant_operator_must_take_corrective_action`. Basis [risk-reason fact, non-compliance fact]. Cites [79_2, 79_4].
5. Otherwise: `provisional_measures_required`. Same Basis as step 4. Cites [79_2, 79_5].

**B. classification_procedure_status**

1. AssessmentDate before annex_iii_classification_application_date: `not_applicable_on_date`. Cites [113, 113_c, 113_c_i].
2. Art 6(3) classification is false: `no_duty_under_article_80`. Cites [80_1].
3. Sufficient reason to consider the system high-risk is false: `no_duty_under_article_80`. Cites [80_1].
4. Finding that the system is high-risk is false: `classification_evaluation_required`. Basis [high-risk-reason fact]. Cites [80_1].
5. Art 80 corrective action is true: `provider_must_bring_the_system_into_compliance`. Basis [high-risk-reason fact, high-risk finding]. Cites [80_2, 80_4, 80_5].
6. Otherwise: `article_79_5_to_9_apply`. Same Basis as step 5. Cites [80_2, 80_6, 79_5].

**C. classification_fine_status**

1. Before annex_iii_classification_application_date: `not_applicable_on_date`. Cites [113, 113_c, 113_c_i].
2. Art 6(3) classification is false: `not_subject_to_fines_under_article_80`. Basis []. Cites [80_4, 80_7].
3. High-risk finding is false: same answer as step 2.
4. Misclassification is true and brought into compliance is false: `subject_to_fines_under_article_80_4_and_article_80_7`. Basis [high-risk finding, misclassification]. Cites [80_4, 80_7].
5. Misclassification is true: `subject_to_fines_under_article_80_7`. Same Basis as step 4. Cites [80_7].
6. Brought into compliance is false: `subject_to_fines_under_article_80_4`. Basis [high-risk finding]. Cites [80_4].
7. Otherwise: `not_subject_to_fines_under_article_80`. Basis []. Cites [80_4, 80_7].

**D. compliant_risk_procedure_status**

1. Before annex_iii_classification_application_date: `not_applicable_on_date`. Cites [113, 113_c, 113_c_i].
2. Classified under Annex I only, and before annex_i_classification_application_date: `not_applicable_on_date`. Cites [113, 113_c, 113_c_ii].
3. Compliant-risk finding is false: `no_duty_under_article_82`. Cites [82_1].
4. Otherwise: `relevant_operator_must_remove_the_risk`. Basis [compliant-risk finding]. Cites [82_1, 82_2].

**E. formal_non_compliance_status**

1. Not applicable on date, as in D step 1.
2. Not applicable on date, as in D step 2.
3. No formal non-compliance holds when all of these hold:
   - CE marking is affixed in accordance with Art 48;
   - the declaration is drawn up correctly;
   - the registration is true;
   - it is not the case that an authorised representative is required and not appointed;
   - the technical documentation is true.

   Result: `no_formal_non_compliance`. Cites [83_1, 83_1_a .. 83_1_g].
4. Persists is false: `provider_must_end_the_non_compliance`. Cites as in step 3.
5. Otherwise: `restrictive_measures_required`. Cites as in step 3, plus 83_2.

Basis is always [] in E.

The seven points are also requirement rows `requirement(RequirementId, Profile, Status, Citation)`, with RequirementId running from `article_83_1_a` to `article_83_1_g`. Each has three mutually exclusive clauses: met, unmet, unknown. They feed the checklist through `eval_requirements/4`.

**F. provisional_measure_status**

1. Before general_application_date: `not_applicable_on_date`. Cites [113].
2. Objection is true: `union_safeguard_procedure`. Basis [objection fact]. Cites [79_8, 81_1].
3. AssessmentDate after PeriodEnd: `measure_deemed_justified`. Basis [objection fact]. Cites [79_8].
4. Otherwise: `objection_period_running`. Basis [objection fact]. Cites [79_8].

**G. safeguard_time_limit**

1. Before general_application_date: `not_applicable_on_date`. Cites [113].
2. objection_period and Art 5 is true: `thirty_days_from_receipt_of_the_notification`. Cites [79_8].
3. objection_period: `three_months_from_receipt_of_the_notification`. Cites [79_8].
4. Art 5 is true: `sixty_days_from_the_notification`. Cites [81_1].
5. Otherwise: `six_months_from_the_notification`. Cites [81_1].

### Verdict and incomplete profiles

The complete-profile ladders are handed as a closure to the kernel `market_surveillance_procedures_resolve/6`. It applies:
- S1: settled;
- S2: `indeterminate([Key])`;
- S3: `cross_reference_unresolved`, with the citation and target from the outside-fact table;
- S4: `open_textured`, with the citation from the referral row.

The resolved answer is then exposed through the seven public queries in queries.clausal.

### Verdict atoms of this slice

All final atoms of section 2, plus the four status compounds.

### Per-rule tests owned by the slice

- one positive test per ladder step per query, each paired with a negative test over the same case;
- date boundaries, on the day and the day before;
- the PeriodEnd boundary;
- each Art 83(1) point alone;
- Annex III together with Annex I;
- the BASIS order, and ATTESTED copied verbatim;
- S2 behind cases, for example query B with the Art 6(3) classification absent and the high-risk reason absent, which names the classification;
- S3 before S4;
- PAIRS with `Key-absent` merged.

### Shared with another slice

None. The only shared predicates are the kernel ones in section 6.

## 8. Totality and determinism claims

- Every public query and the input check yield exactly one solution for every term, including unbound and ill-typed arguments.
- No query raises.
- No query reads a key outside its query keys.
- Citations are set-like lists drawn only from section 4.
- Basis is in root_exports order with ATTESTED verbatim.
- Not-final answers carry Basis [] and Citations [].
- Imported figures: none. All statutory figures are declared once in the slice and read with `constant/1`.
