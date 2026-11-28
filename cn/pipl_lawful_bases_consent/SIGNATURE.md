# SIGNATURE — cn/pipl_lawful_bases_consent

## Public query surface (summary)

The ten contract queries of the order are the CALLED CONTRACT. They are exported by the slice `pipl_lawful_bases_consent.clausal`, added to manifest `public_interface`, and re-exported by the regenerated `__init__.clausal` (auto/pkginit.py, never hand-edited).

Every query and the input check:

- yields EXACTLY ONE solution for every input;
- uses no cut, no `->`, no `*->` and no `once/1`;
- puts the ground verdict in the clause head (C17).

On top of the contract sits the scaffold facade:

- `decide_pipl_lawful_bases_consent(case(Profile, Item), pipl_lawful_bases_consent_verdict(Status, Citations))`;
- its projections `pipl_lawful_bases_consent_status/2` and `pipl_lawful_bases_consent_checklist/2`;
- `pipl_lawful_bases_consent_what_if/4` (queries.clausal);
- the fixtures.

The facade is a cited checklist roll-up for query types #2 (eligibility) and #7 (justification). It is NOT an answer on whether the processing is lawful overall: the order gives none.

No figures are imported or declared. The order has no numeric threshold, period or date limit (ruling 6 has nothing to act on).

## Verdict STATUS atoms (replace the placeholder `[required, permitted, not_applicable]`)

```
pipl_lawful_bases_consent_status_values([checklist_satisfied, checklist_breached, checklist_open, input_rejected, pinned_text_not_applicable]).
```

| Status | Meaning |
|---|---|
| `checklist_satisfied` | Every one of the ten rows has a final answer that is not adverse. |
| `checklist_breached` | At least one row has an adverse final answer. |
| `checklist_open` | No row is adverse, and at least one row is non-final (indeterminate or needs_legal_review). |
| `input_rejected` | The input check, or the item check, reports problems. |
| `pinned_text_not_applicable` | `pinned_text_in_force_at_processing` is false. |

- Adverse final answers: `basis_not_met`, `consent_not_valid`, `renewed_consent_required`, `requirement_not_met`, `refusal_prohibited`, `conditions_not_met`.
- Not adverse: positive or neutral answers such as `not_required` and `notice_after_emergency_ends`.
- `pinned_text_in_force_at_processing` absent gives `checklist_open`, because every row is then `indeterminate([pinned_text_in_force_at_processing])`.
- The bare atoms `indeterminate` and `input_problems` are NEVER statuses: same-name compounds exist, which is the atom-shadowing trap.

Facade Citations by status:

- `checklist_satisfied` and `checklist_breached`: the sorted set union of the rows' query CITATIONS.
- Every other status: [].

### Contract RESULT atoms (per query, exactly as the order pins them)

- **Final atoms:**
  - `pinned_text_not_applicable`;
  - `basis_met`, `basis_not_met`;
  - `not_required`;
  - `consent_valid`, `consent_not_valid`, `renewed_consent_required`;
  - `requirement_met`, `requirement_not_met`;
  - `no_refusal`, `refusal_permitted`, `refusal_prohibited`;
  - `notice_not_required`, `notice_after_emergency_ends`;
  - `not_sensitive`, `conditions_met`, `conditions_not_met`.
- **Status compounds (CITATIONS always []):**
  - `indeterminate([Key])`, exactly one key;
  - `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`;
  - `input_problems(Problems)`.
- **Problem terms:** `wrong_type(Key)`, `wrong_type(profile)`, `wrong_type(item)`, `unknown_key(Key)`, `duplicate_key(Key)`.
- **Item atoms (ITEM argument):** `consent`, `contract_or_human_resources`, `statutory_duty_or_obligation`, `public_health_or_emergency_protection`, `public_interest_news_reporting`, `disclosed_information`, `other_law_or_administrative_regulation`.
- **Judgement value atoms:** `true`, `false`, `unsure`.

## Profile keys (thirty-seven; attribute list `[attribute(Key, Value), ...]`; this order = root_exports order = input_contract order)

No key is numeric or a date, so there are no unit suffixes. The 14-year age is the crisp key `individual_under_fourteen`. Article 74 is the crisp key `pinned_text_in_force_at_processing`.

| # | Key | Type |
|---|---|---|
| 1 | pinned_text_in_force_at_processing | crisp |
| 2 | consent_obtained | crisp |
| 3 | necessary_for_contract_or_human_resources | judgement |
| 4 | necessary_for_statutory_duty_or_obligation | judgement |
| 5 | necessary_for_public_health_or_emergency_protection | judgement |
| 6 | news_reporting_within_reasonable_scope | judgement |
| 7 | information_disclosed_by_individual_or_lawfully | crisp |
| 8 | disclosed_information_within_reasonable_scope | judgement |
| 9 | other_case_prescribed_by_law | crisp |
| 10 | consent_fully_informed | judgement |
| 11 | consent_voluntary | judgement |
| 12 | consent_explicit | judgement |
| 13 | purposes_methods_or_categories_changed | crisp |
| 14 | consent_obtained_again_after_change | crisp |
| 15 | convenient_withdrawal_method_provided | judgement |
| 16 | service_refused_over_consent | crisp |
| 17 | processing_necessary_for_service | judgement |
| 18 | confidentiality_or_no_notice_prescribed_by_law | crisp |
| 19 | emergency_prevents_timely_notice | crisp |
| 20 | notice_given_before_processing | crisp |
| 21 | notice_covers_listed_matters | judgement |
| 22 | notice_prominent_clear_and_truthful | judgement |
| 23 | notified_matters_changed | crisp |
| 24 | changes_notified | crisp |
| 25 | notice_given_by_processing_rules | crisp |
| 26 | processing_rules_public_and_easy_to_consult | judgement |
| 27 | individual_under_fourteen | crisp |
| 28 | sensitive_personal_information | judgement |
| 29 | specific_purpose_for_sensitive_information | judgement |
| 30 | sufficient_necessity_for_sensitive_information | judgement |
| 31 | strict_protection_measures_taken | judgement |
| 32 | separate_consent_obtained | judgement |
| 33 | written_consent_prescribed_by_law | crisp |
| 34 | written_consent_obtained | crisp |
| 35 | necessity_and_impact_notified | judgement |
| 36 | guardian_consent_obtained | crisp |
| 37 | dedicated_processing_rules_adopted | crisp |

The input check is already written in kernel.clausal and matches this contract. It is kept unchanged.

## Citation-key atoms (canonical lexicon scheme, _lexicon/citations.yaml; never shortened)

- **Art 13:**
  - `cn_pipl_art_13_p1`;
  - `cn_pipl_art_13_p1_i1`, `cn_pipl_art_13_p1_i2`, `cn_pipl_art_13_p1_i3`, `cn_pipl_art_13_p1_i4`, `cn_pipl_art_13_p1_i5`, `cn_pipl_art_13_p1_i6`, `cn_pipl_art_13_p1_i7`;
  - `cn_pipl_art_13_p2`.
- **Arts 14 to 16:** `cn_pipl_art_14_p1`, `cn_pipl_art_14_p2`, `cn_pipl_art_15_p1`, `cn_pipl_art_16_p1`.
- **Art 17:**
  - `cn_pipl_art_17_p1`;
  - `cn_pipl_art_17_p1_i1`, `cn_pipl_art_17_p1_i2`, `cn_pipl_art_17_p1_i3`, `cn_pipl_art_17_p1_i4`;
  - `cn_pipl_art_17_p2`, `cn_pipl_art_17_p3`.
- **Art 18:** `cn_pipl_art_18_p1`, `cn_pipl_art_18_p2`.
- **Arts 28 to 31:** `cn_pipl_art_28_p1`, `cn_pipl_art_28_p2`, `cn_pipl_art_29_p1`, `cn_pipl_art_30_p1`, `cn_pipl_art_31_p1`, `cn_pipl_art_31_p2`.
- **Art 74:** `cn_pipl_art_74_p1`. This key is for provenance (`implements/1`) on the gate step only; it never appears in a CITATIONS list.

**Where the keys are recorded**

- Each key gets a `citation(Key, [label-'PIPL Art N para P item (I)', ref-'cn-pipl-2021#art_N_pP_iI'])` record in citations.clausal.
- The verbatim pair is omitted while the key's entry in citations-sources.yaml is `status: unverified`. Adding the verbatim pair requires the pinned Chinese unit text as an exact substring.
- citations.clausal also defines `implements(Key) :- citation(Key, _).` and exports `implements/1`.
- `cn_todo_primary_source` is deleted, together with its test in tests/test_load.clausal.
- citations-sources.yaml gets one entry per key above. The url is the npc.gov.cn page per the pin label, and the note names the load-bearing words, e.g. 方可, 单独同意, 不满十四周岁.

## Public predicates (one line each)

**Contract queries (slice `pipl_lawful_bases_consent.clausal`)**

- `lawful_basis(Profile, Item, Result, Citations)`: whether the Art 13(1) item relied on is met; basis_met / basis_not_met. Cites cn_pipl_art_13_p1 and cn_pipl_art_13_p1_i1..i7.
- `consent_validity(Profile, Item, Result, Citations)`: Art 14 validity of the consent relied on; not_required / consent_valid / consent_not_valid / renewed_consent_required. Cites cn_pipl_art_14_p1, cn_pipl_art_14_p2.
- `withdrawal_method(Profile, Item, Result, Citations)`: Art 15(1) convenient withdrawal; not_required / requirement_met / requirement_not_met. Cites cn_pipl_art_15_p1.
- `refusal_of_service(Profile, Result, Citations)`: Art 16 bar on refusal over consent; no_refusal / refusal_permitted / refusal_prohibited. Cites cn_pipl_art_16_p1.
- `notice_duty(Profile, Result, Citations)`: Arts 17 and 18 notice; notice_not_required / notice_after_emergency_ends / requirement_met / requirement_not_met. Cites cn_pipl_art_18_p1, cn_pipl_art_18_p2, and cn_pipl_art_17_p1, p1_i1..i4, p2, p3.
- `sensitive_processing_conditions(Profile, Result, Citations)`: Art 28 conditions; not_sensitive / conditions_met / conditions_not_met. Cites cn_pipl_art_28_p1, cn_pipl_art_28_p2.
- `separate_consent(Profile, Item, Result, Citations)`: Art 29 with Art 13(2); not_required / requirement_met / requirement_not_met. Cites cn_pipl_art_13_p2, cn_pipl_art_28_p1, cn_pipl_art_29_p1.
- `sensitive_information_notice(Profile, Result, Citations)`: Art 30 added notice; not_required / requirement_met / requirement_not_met. Cites cn_pipl_art_18_p1, cn_pipl_art_28_p1, cn_pipl_art_30_p1.
- `guardian_consent(Profile, Item, Result, Citations)`: Art 31(1) with Art 13(2); not_required / requirement_met / requirement_not_met. Cites cn_pipl_art_13_p2, cn_pipl_art_31_p1.
- `minor_processing_rules(Profile, Result, Citations)`: Art 31(2) dedicated rules; not_required / requirement_met / requirement_not_met. Cites cn_pipl_art_31_p2.

**Input check (kernel.clausal, already written, unchanged)**

- `pipl_lawful_bases_consent_input_problems(Profile, Problems)`: the typed input check per INTERFACE - THE INPUT CHECK. It always yields one solution.

**Facade (slice file)**

- `decide_pipl_lawful_bases_consent(Case, Verdict)`:
  - Case = `case(Profile, Item)`;
  - Verdict = `pipl_lawful_bases_consent_verdict(Status, Citations)`, a roll-up of the ten rows (#2).
  - Citations are the union of the row citations, per the STATUS table.
- `pipl_lawful_bases_consent_status(Case, Status)`: projection of Status only.
- `pipl_lawful_bases_consent_checklist(Case, Checklist)`:
  - the ten rows `item(RowId, RowStatus, RowCitations)` in query order (#7);
  - RowStatus is `met`, `unmet(Result)` or `unknown([Key])`;
  - RowCitations is the query's CITATIONS when non-empty, else `[cite(RowAnchor)]`.
- `pipl_lawful_bases_consent_decision_resolvable(Case)`: decide yields a verdict. It always holds, by totality.
- `pipl_lawful_bases_consent_status_values(Values)`: the pinned STATUS table above.

**queries.clausal**

- `pipl_lawful_bases_consent_profile_keys(Keys)`: the thirty-seven keys in contract order.
- `pipl_lawful_bases_consent_what_if(Case, Key, Value, Verdict)`: re-decides `case(Profile2, Item)`, where Profile2 = Profile with `attribute(Key, Value)` replacing any existing entry. It uses `profile_set/3`, never appending a duplicate, which would trip duplicate_key.

**fixtures.clausal**

- `pipl_lawful_bases_consent_subject(Subject)`: the subject registry.
- `pipl_lawful_bases_consent_profile_for(Subject, Profile)`: the subject's attribute list.
- `pipl_lawful_bases_consent_assess(Subject, Verdict)`: builds `case(Profile, Item)` from a LOCAL, unexported fact `fixture_item(Subject, Item)`, then decides.

The five ITEM queries and the facade go in manifest `public_interface`. Then regenerate `__init__.clausal`.

## Planned reuse (manifest `uses:`)

**formalize_lib**

- Key reading: `profile_get/3`, `profile_has/2`, `profile_lacks/2`. Presence first, then value, in the four-valued key reading.
- what_if: `profile_set/3`.
- Facade checklist:
  - `eval_requirements/4`, with closure `facade_requirement`, called as `facade_requirement(RowId, Case, Status, Citation)`, RowId first;
  - `decide_labeled/3` with `labels(checklist_satisfied, checklist_open, checklist_breached)`;
  - `has_unmet/1`, `has_unknown/1`.
- Vocabulary terms `item/3`, `unmet/1`, `unknown/1` and atom `met`. No hand-rolled findall over item builders (R1).

**library(reif)**

- `memberd_t/3`: already used by the kernel. The slice uses it for the item-atom check, guarded by `var/1` and `nonvar/1` first so an unbound ITEM is never bound.

**validate_props (tests/test_properties.clausal)**

- Collector predicates: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- Generators: every item × the key-state combinations of each query's ladder keys.

**Not used (deliberately)**

- kit.deadline_lib and library(datetime): there is no date arithmetic, because Art 74 is read through a caller key.
- kit.compliance_lib: its deny-overrides lattice is not the order's ladders.
- kit.query_combinators: `what_if/5` expects a dict profile, and this order uses attribute lists with a case wrapper.
- currency_vocab, vat_category and country: no such vocabulary.

## Determination slices

### Slice `pipl_lawful_bases_consent.clausal` (the only slice; self-contained)

**Imports**

- `:- use_module(cn/pipl_lawful_bases_consent/kernel, [pipl_lawful_bases_consent_input_problems/2]).`
- `:- use_module(cn/pipl_lawful_bases_consent/citations, [implements/1]).`
- formalize_lib: `[profile_get/3, profile_has/2, profile_lacks/2, eval_requirements/4, decide_labeled/3]`.
- `library(reif)`: `[memberd_t/3]`.

**Statutory VALUE facts owned here** (ground tables with ready-made cite terms; no numeric constants exist, so no `constant_value/2`):

- `item_atom(Item)`: the seven Art 13(1) items in order (1) to (7).
- `item_ground_keys(Item, Keys, cite(ItemKey))`: the keys of each item and its citation.
  - consent: [consent_obtained], i1.
  - contract_or_human_resources: [necessary_for_contract_or_human_resources], i2.
  - statutory_duty_or_obligation: [necessary_for_statutory_duty_or_obligation], i3.
  - public_health_or_emergency_protection: [necessary_for_public_health_or_emergency_protection], i4.
  - public_interest_news_reporting: [news_reporting_within_reasonable_scope], i5.
  - disclosed_information: [information_disclosed_by_individual_or_lawfully, disclosed_information_within_reasonable_scope], i6.
  - other_law_or_administrative_regulation: [other_case_prescribed_by_law], i7.
- `article_13_2_item(Item)`: the six items (2) to (7).
- `final_citations(Query, Result, Citations)`: one fixed list per final RESULT, exactly as THE LIMBS state (Q21).
  - lawful_basis basis_met / basis_not_met: 13_p1 and i1..i7.
  - consent_validity:
    - not_required: 14_p1, 14_p2;
    - consent_not_valid: 14_p1;
    - renewed_consent_required: 14_p2;
    - consent_valid: 14_p1, 14_p2.
  - withdrawal_method: all finals 15_p1.
  - refusal_of_service: all finals 16_p1.
  - notice_duty:
    - notice_not_required: 18_p1;
    - notice_after_emergency_ends: 18_p2;
    - requirement_met / requirement_not_met: 17_p1, 17_p1_i1..i4, 17_p2, 17_p3.
  - sensitive_processing_conditions:
    - not_sensitive: 28_p1;
    - conditions_met / conditions_not_met: 28_p1, 28_p2.
  - separate_consent:
    - not_required: 13_p2, 28_p1, 29_p1;
    - requirement_met / requirement_not_met: 29_p1.
  - sensitive_information_notice:
    - not_required: 18_p1, 28_p1, 30_p1;
    - met / not_met: 30_p1.
  - guardian_consent:
    - not_required: 13_p2, 31_p1;
    - met / not_met: 31_p1.
  - minor_processing_rules: all finals 31_p2.
- `pairs_list(Query, JudgementKeys)`: the PAIRS LISTS of THE STATUSES, in root_exports order; minor_processing_rules has [].
- `open_textured_citation(Query, Key, cite(CitationKey))`: the citation in each needs_legal_review step, exactly as THE LIMBS state.
- `row_anchor(RowId, cite(Key))`: the facade's anchor per row.
  - checklist_lawful_basis: 13_p1.
  - checklist_consent_validity: 14_p1.
  - checklist_withdrawal_method: 15_p1.
  - checklist_refusal_of_service: 16_p1.
  - checklist_notice_duty: 17_p1.
  - checklist_sensitive_processing_conditions: 28_p2.
  - checklist_separate_consent: 29_p1.
  - checklist_sensitive_information_notice: 30_p1.
  - checklist_guardian_consent: 31_p1.
  - checklist_minor_processing_rules: 31_p2.
- `adverse_result(Result)`: basis_not_met, consent_not_valid, renewed_consent_required, requirement_not_met, refusal_prohibited, conditions_not_met.
- `pipl_lawful_bases_consent_status_values/1`: the STATUS table.

**Rules / requirements (execution plan)**

1. **Step (0), input.** `pipl_lawful_bases_consent_input_problems/2`.
   - The five ITEM queries append `wrong_type(item)` when ITEM is unbound or not an item atom.
   - The check is reified: `item_problems_t`, with `var/1` and `nonvar/1` guards before `memberd_t`.
   - A non-empty list gives `input_problems(Problems)`, [].
2. **Key reading.** `key_state(Profile, Key, State)`, State in absent / true / false / unsure.
   - One clause per state, using `profile_lacks/2`, or `profile_has/2` plus `profile_get/3`.
   - This is only called after step (0), so keys are unique and typed.
3. **Named conditions as three-valued reified predicates (met / failed / open):**
   - `relied_ground(Item, Profile, State)`;
   - `article_13_2_exception(Item, Profile, State)`: holds / fails / open;
   - `information_sensitivity(Profile, State)`: sensitive / not_sensitive / open;
   - `notice_falls_short(Profile, State)`: short / not_short / open.

   Each is exactly as INTERFACE - THE LIMBS defines it, and each pair is never both true.
4. **Ladders.** For each query, `QUERY_step_t(StepNumber, Profile, Item, T)` gives T true/false for each numbered step of THE LIMBS, written as written; 'not true' and 'not false' follow the LIMBS' definitions. `QUERY_step_answer(StepNumber, Profile, Item, Result, Citations)` holds the step's ground RESULT in its head.
   - A walker `QUERY_walk(StepNumber, Profile, Item, T, Result, Citations)` answers at the first step with T = true, else recurses to StepNumber + 1.
   - The final 'otherwise' step is always true.
   - This gives exactly one solution and keeps the LIMBS step numbering 1:1, so tests can name steps.
   - Steps per query: lawful_basis 1-17, consent_validity 1-14, withdrawal_method 1-7, refusal_of_service 1-8, notice_duty 1-20, sensitive_processing_conditions 1-14, separate_consent 1-26, sensitive_information_notice 1-12, guardian_consent 1-20, minor_processing_rules 1-7.
   - Ladders that end without an 'otherwise' step: lawful_basis, refusal_of_service, sensitive_processing_conditions, separate_consent, sensitive_information_notice, guardian_consent, minor_processing_rules. Their steps are exhaustive once input is valid; a property test asserts this.
5. **PAIRS.** `inputs_relied_on(Pairs)` holds the `Key-Value` terms of the query's `pairs_list` keys PRESENT in the profile (unsure included), in that order.
6. **Provenance.** Every step-condition and answer clause that decides a statutory condition opens with `implements(Key)` for THAT provision:
   - the gate steps: `cn_pipl_art_74_p1`;
   - the item tests: the item key;
   - the 13(2) exception: `cn_pipl_art_13_p2`;
   - sensitivity: `cn_pipl_art_28_p1`;
   - and so on.
7. **Facade.** Disjoint route clauses with the ground status in the head:
   - input problems give `input_rejected`;
   - the gate false gives `pinned_text_not_applicable`;
   - otherwise `eval_requirements/4` over the ten row ids (closure `facade_requirement`) and `decide_labeled/3` give the status.

**Verdict atoms:** the contract RESULT atoms per query, plus the facade STATUS atoms listed above.

**Shared with another slice:** NONE. This is the only slice. `kernel.clausal` keeps only the scaffold's input check, which this slice imports.

## Test plan (seven modes)

- **test_load:** the status table equals the new STATUS atoms, and every citation key is recorded.
- **test_input_mode:** every problem shape, plus `wrong_type(item)` ordering after the profile problems.
- **test_output_mode:** every numbered step of every ladder reached, with its RESULT and CITATIONS.
- **test_negative_controls:** each `test(..., fail)` paired with a positive test over the same case.
- **test_public_interface:** export lists, plus the arity and the single solution of each query.
- **test_queries:** facade, checklist and what_if.
- **test_robustness:** the unread-key invariance of Q16, and unbound / garbage terms never raise.

**Fixtures:** one subject per final answer, each with a one-key near-miss control. For example: a consent-relied minor with guardian consent vs. without it; item (2) met vs. unsure.
