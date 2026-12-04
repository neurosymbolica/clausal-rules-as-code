# SIGNATURE — ae/uae_pdpl_controller_processor_duties

## A. Public query surface (summary)

The contract consists of six queries and one input check. Their names and arities are fixed by INTERFACE - THE CALLED CONTRACT:

- `pdpl_dpo_required/3`
- `pdpl_dpia_required/3`
- `pdpl_dpia_content/3`
- `pdpl_controller_record_content/3`
- `pdpl_processor_record_content/3`
- `pdpl_security_measures/3`
- `uae_pdpl_controller_processor_duties_input_problems/2`

Each query is `(Profile, Result, Citations)`. The rules for every call are:

- It gives EXACTLY ONE solution. The COUNTING rule applies: a correct answer yielded twice is a refutation.
- The input check runs first.
- Final results carry the CITATIONS their ladder step states.
- Results that are not final carry `[]`. These are `indeterminate([Key])`, `needs_legal_review(open_textured(Key, cite(C)), [inputs_relied_on(Pairs)])` and `input_problems(Problems)`.

The scaffold facade gives an eligibility-style verdict with a cited checklist (query types #2 and #7):

- `decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(Status, Checklist))`
- `uae_pdpl_controller_processor_duties_status(Profile, Status)`

There are no imported statutory figures. The order has no number, no threshold and no date (readings 2 and 4).

## B. Verdict STATUS atoms (these replace the placeholder `required / permitted / not_applicable`)

The facade status uses five bare atoms, none of which shares a name with a compound:

- `duties_compliant`
- `duties_non_compliant`
- `duties_indeterminate`
- `duties_referred_to_legal_review`
- `duties_input_invalid`

The query RESULT atoms and compounds are fixed by the contract.

Final bare atoms:

- `officer_required`, `officer_not_required`
- `assessment_required`, `assessment_not_required`
- `assessment_content_complete`
- `record_complete`
- `security_measures_met`, `security_standard_not_met`

Final compounds:

- `assessment_missing_item/1`
- `record_missing_item/1`
- `security_missing_measure/1`

Statuses that are not final:

- `indeterminate/1`
- `needs_legal_review/2`, containing `open_textured/2` and `inputs_relied_on/1`
- `input_problems/1`, containing `unknown_key/1`, `wrong_type/1` and `duplicate_key/1`

`provenance/2` is exported as a constructor only and is never produced. The bare atom `indeterminate` is NEVER written.

Item atoms of `assessment_missing_item/1`:

- `item_a_explanation_of_processing_operations_and_purpose`
- `item_b_necessity_and_suitability_of_processing`
- `item_c_risks_to_privacy_and_confidentiality`
- `item_d_measures_to_reduce_risks`

Item atoms of `record_missing_item/1`:

- `record_item_controller_data`
- `record_item_processor_data` (processor's record only)
- `record_item_data_protection_officer_data`
- `record_item_categories_of_personal_data`
- `record_item_persons_authorised_to_access`
- `record_item_processing_times_limits_and_scope`
- `record_item_erasure_modification_and_processing_mechanism`
- `record_item_purpose_of_processing`
- `record_item_cross_border_movement_and_processing_data`
- `record_item_information_security_and_processing_measures`

Item atoms of `security_missing_measure/1`:

- `measure_a_encryption_and_pseudonymisation`
- `measure_b_continuous_confidentiality_safety_accuracy_and_flexibility`
- `measure_c_timely_retrieval_and_access_after_failure`
- `measure_d_testing_and_evaluation_of_effectiveness`

## C. Profile keys (25, in root_exports / input_contract order)

The profile is `[attribute(Key, Value), ...]` and is read ONLY with `profile_get/3`. There is no number, no date and no role key.

| # | Key | Type | Read by |
|---|---|---|---|
| 1 | processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data | judgement | dpo_required |
| 2 | processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data | judgement | dpo_required |
| 3 | processing_on_large_volume_of_sensitive_personal_data | judgement | dpo_required, dpia_required |
| 4 | processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality | judgement | dpia_required |
| 5 | processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects | judgement | dpia_required |
| 6 | assessment_explains_processing_operations_and_purpose | boolean | dpia_content |
| 7 | assessment_evaluates_necessity_and_suitability_for_purpose | boolean | dpia_content |
| 8 | assessment_evaluates_risks_to_privacy_and_confidentiality | boolean | dpia_content |
| 9 | assessment_gives_measures_to_reduce_risks | boolean | dpia_content |
| 10 | record_gives_controller_data | boolean | both records |
| 11 | record_gives_processor_data | boolean | processor record |
| 12 | data_protection_officer_appointed | boolean | both records |
| 13 | record_gives_data_protection_officer_data | boolean | both records |
| 14 | record_describes_categories_of_personal_data | boolean | both records |
| 15 | record_gives_persons_authorised_to_access | boolean | both records |
| 16 | record_gives_processing_times_limits_and_scope | boolean | both records |
| 17 | record_gives_erasure_modification_and_processing_mechanism | boolean | both records |
| 18 | record_gives_purpose_of_processing | boolean | both records |
| 19 | record_gives_cross_border_movement_and_processing_data | boolean | both records |
| 20 | record_gives_information_security_and_processing_measures | boolean | both records |
| 21 | security_measures_ensure_highest_standard_suitable_for_risks | judgement | security |
| 22 | security_measures_include_encryption_and_pseudonymisation | boolean | security |
| 23 | security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility | boolean | security |
| 24 | security_measures_ensure_timely_retrieval_and_access_after_failure | boolean | security |
| 25 | security_measures_ensure_testing_and_evaluation_of_effectiveness | boolean | security |

The judgement type is the atoms `true`, `false` and `unsure`. The boolean type is the atoms `true` and `false`.

## D. Citation-key atoms (CANONICAL lexicon scheme, `_lexicon/citations.yaml`; listed in citation_vocabulary)

Load-bearing keys, the only ones emitted:

- `uae_pdpl_art_10_1`, `uae_pdpl_art_10_1_a`, `uae_pdpl_art_10_1_b`, `uae_pdpl_art_10_1_c`, `uae_pdpl_art_10_3`
- `uae_pdpl_art_21_1`, `uae_pdpl_art_21_2`, `uae_pdpl_art_21_2_a`, `uae_pdpl_art_21_2_b`
- `uae_pdpl_art_21_3`, `uae_pdpl_art_21_3_a`, `uae_pdpl_art_21_3_b`, `uae_pdpl_art_21_3_c`, `uae_pdpl_art_21_3_d`
- `uae_pdpl_art_7_4`
- `uae_pdpl_art_8_7`
- `uae_pdpl_art_20_1`, `uae_pdpl_art_20_1_a`, `uae_pdpl_art_20_1_b`, `uae_pdpl_art_20_1_c`, `uae_pdpl_art_20_1_d`

No shortened atom is ever invented. The deferred units are recorded in `citations.clausal` as provenance rows only. They are never emitted in a RESULT.

## E. Public predicates (one line each)

- `pdpl_dpo_required(Profile, Result, Citations)`: whether the actor must appoint an officer.
  - Ladder: (0) input problems; (1) any case true gives `officer_required`; (2) the first absent case gives `indeterminate`; (3) the first unsure case is referred; (4) otherwise `officer_not_required`.
  - Citation: PDPL Art 10(1) items a to c, with Art 10(3).
- `pdpl_dpia_required(Profile, Result, Citations)`: whether the controller must assess impact before processing.
  - Ladder order: modern technologies, then automated assessment, then large volume.
  - Pairs are in root order: large volume, modern technologies, automated assessment.
  - Citation: PDPL Art 21(1) and Art 21(2)(a) and (b).
- `pdpl_dpia_content(Profile, Result, Citations)`: the first missing item a to d, or `assessment_content_complete`. This query never refers.
  - Citation: PDPL Art 21(3) items a to d.
- `pdpl_controller_record_content(Profile, Result, Citations)`: the first content of nine that is missing or open, or `record_complete`. Final citations are `[cite(uae_pdpl_art_7_4)]`.
  - Citation: PDPL Art 7 item 4.
- `pdpl_processor_record_content(Profile, Result, Citations)`: the same over ten contents. Final citations are `[cite(uae_pdpl_art_8_7)]`.
  - Citation: PDPL Art 8 item 7.
- `pdpl_security_measures(Profile, Result, Citations)`: whether the security measures meet Art 20(1).
  - Ladder: (1) the judgement `false` gives `security_standard_not_met`; (2) an absent judgement gives `indeterminate`; (3) the first measure not taken gives `indeterminate`, `security_missing_measure` or a referral; (4) all taken gives `security_measures_met` or a referral.
  - Citation: PDPL Art 20(1) items a to d.
- `uae_pdpl_controller_processor_duties_input_problems(Profile, Problems)`: the typed input check, which yields exactly one solution for any term.
  - Problems are listed in this order: per contract key in contract order, `duplicate_key` or else `wrong_type`; then `unknown_key` in order of first occurrence. Non-atom keys and unbound keys are unknown keys, identified by term identity.
  - A profile that is not an attribute list gives `[wrong_type(profile)]`.
  - Citation: INTERFACE - THE INPUT CHECK.
- `decide_uae_pdpl_controller_processor_duties(Profile, Verdict)`: the facade verdict `uae_pdpl_controller_processor_duties_verdict(Status, Checklist)`, with one checklist item per query (section F).
  - Citation: each item carries its query's governing `cite(...)`.
- `uae_pdpl_controller_processor_duties_status(Profile, Status)`: the Status projection of the decide predicate.
  - Citation: as for the decide predicate.
- `uae_pdpl_controller_processor_duties_checklist(Profile, Checklist)`: the Checklist projection, with cite provenance on every item, met items included (#7 justification).
  - Citation: as for the decide predicate.
- `uae_pdpl_controller_processor_duties_what_if(Profile, Key, Value, Verdict)`: overrides or adds `attribute(Key, Value)`, then decides.
  - It is a thin wrapper over the kit `what_if/5`, with the closure `decide_uae_pdpl_controller_processor_duties`.
  - Citation: as for the decide predicate.
- `uae_pdpl_controller_processor_duties_fixture(FixtureName, Profile)`: the named fixture profiles in `fixtures.clausal`.
  - There is at least one fixture per ladder step of every query.
  - The fixtures include the input-check edge cases: duplicate key, unbound key, partial list, non-attribute element and unbound value.
- Result constructors are exported and are never called as queries:
  - `assessment_missing_item/1`, `record_missing_item/1`, `security_missing_measure/1`
  - `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`
  - `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`

## F. Facade aggregation (facade only; the six queries govern)

The checklist has six items, one per query, in this order:

1. dpo_required
2. dpia_required
3. dpia_content
4. controller_record
5. processor_record
6. security

Each item has the form `item(QueryId, answer(Result, Citations), GoverningCitations)`. The item uses the kit `item/3` constructor shape, and GoverningCitations is never empty:

| Query | GoverningCitations |
|---|---|
| dpo_required | `[cite(uae_pdpl_art_10_1)]` |
| dpia_required | `[cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]` |
| dpia_content | `[cite(uae_pdpl_art_21_3)]` |
| controller_record | `[cite(uae_pdpl_art_7_4)]` |
| processor_record | `[cite(uae_pdpl_art_8_7)]` |
| security | `[cite(uae_pdpl_art_20_1)]` |

**Which queries are asked.** A query is ASKED when at least one key it reads is present. For the records the rule depends on `record_gives_processor_data`, the caller's own signal. Only the processor's record reads that key. The facade does not decide the legal role (reading 3).

- The processor's record is asked when `record_gives_processor_data` is present.
- The controller's record is asked when any of its keys is present and `record_gives_processor_data` is absent.
- A query that is not asked appears as `item(QueryId, not_asked, GoverningCitations)` and is excluded from the status.

**Status precedence.**

1. `duties_input_invalid` when the input check gives non-empty Problems. Every item then holds `answer(input_problems(Problems), [])`.
2. Otherwise, `duties_non_compliant` when any asked content, record or security item has a failing final result. The failing results are `assessment_missing_item`, `record_missing_item`, `security_standard_not_met` and `security_missing_measure`.
3. Otherwise, `duties_indeterminate` when any asked item is `indeterminate`, or no query is asked.
4. Otherwise, `duties_referred_to_legal_review` when any asked item is `needs_legal_review`.
5. Otherwise, `duties_compliant`.

The trigger queries (dpo_required and dpia_required) are informational. Both of their final answers count as determined, and neither makes the actor non-compliant. The facade does not link `officer_required` to `data_protection_officer_appointed` (reading 14).

**Uniqueness.** The status is computed with mutually exclusive clauses over the collected items, so there is exactly one solution.

## G. Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - `profile_get/3` is the only profile reader. Presence is tested by `profile_get(Profile, Key, Value)`, and absence by its negation.
  - `attribute/2` and `item/3` are the constructor shapes.
  - `memberd/2` is used for the deterministic membership test in the input check.
  - `assess/6` is NOT used for the six ladders. They are first-step-decides and name one key, while `assess` collects every unknown. NOTES S5 records this as a kit gap.
  - `check_tri/4` is not used either. The `unsure` value is the contract's atom, and the referral shape is fixed by the contract.
- **kit.query_combinators**: `what_if/5` for the what_if facade.
- **validate_props** (in tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3` (exactly one solution), `prop_citation_complete/3`, `prop_missing_key_coverage/3` and `bad_citation/1`.
- **Not used**:
  - currency_vocab, vat_category and country: no money, VAT or country.
  - deadline_lib, date_time and rolling_window: no date.
  - compliance_lib: the modality lattice is not needed, because each query is a single-norm ladder.
- **Family backbone (`_common`)**: none needed beyond formalize_lib.

## H. Layout (unchanged)

The layout is kernel -> citations -> parameters -> uae_pdpl_controller_processor_duties -> queries -> fixtures -> package facade.

- **kernel.clausal** is the shared floor. It is used by the slice, the queries and the facade.
  - `uae_pdpl_controller_processor_duties_contract_key(Key, Type)`: 25 facts in root order. Type is `judgement` or `boolean`.
  - `uae_pdpl_controller_processor_duties_value_has_type(Type, Value)`: a judgement accepts `true`, `false` or `unsure`; a boolean accepts `true` or `false`. An unbound value fails the check.
  - `uae_pdpl_controller_processor_duties_input_problems/2`: the full check.
  - `uae_pdpl_controller_processor_duties_key_absent(Profile, Key)`.
  - `uae_pdpl_controller_processor_duties_present_pairs(Profile, Keys, Pairs)`: recursion with two exclusive clauses (present or absent), giving `Key-Value` pairs.
- **citations.clausal** holds `citation_vocabulary` with the atoms of section D, plus provenance rows for the pinned units.
- **parameters.clausal** holds NO `constant_value`, because the order has no statutory figure (readings 4 and 10). It keeps a comment recording the NAMED GAPs: Art 10(4), Art 21(6), Art 26, Art 28 and the best international practices of Art 20(1).
- **queries.clausal** re-exports the six queries and the input check.
- **fixtures.clausal** holds the fixture profiles.
- **The package facade** holds section F.

## I. Slice — uae_pdpl_controller_processor_duties.clausal

### I.1 Statutory VALUE facts owned here

There are no numeric values. The slice owns only ordered tables taken from the text.

**Officer cases table** (Key, referral citation):

- high-level risk key: `uae_pdpl_art_10_1_a`
- systematic assessment key: `uae_pdpl_art_10_1_b`
- large-volume key: `uae_pdpl_art_10_1_c`

**Assessment cases table** (ladder order):

- modern technologies key: `uae_pdpl_art_21_1`
- automated assessment key: `uae_pdpl_art_21_2_a`
- large-volume key: `uae_pdpl_art_21_2_b`

The referral row inputs (root order) are large volume, modern technologies, automated assessment.

**Assessment items table** (Key, Item atom, citation), in the order a to d:

- key 6: `item_a_...`, `uae_pdpl_art_21_3_a`
- key 7: `item_b_...`, `uae_pdpl_art_21_3_b`
- key 8: `item_c_...`, `uae_pdpl_art_21_3_c`
- key 9: `item_d_...`, `uae_pdpl_art_21_3_d`

**Controller record contents table** (9 rows, in the order of section B without `record_item_processor_data`):

- Each row is `plain(Key)` or `officer`.
- The row for `record_item_data_protection_officer_data` is the composite officer content.

**Processor record contents table** (10 rows):

- `record_item_processor_data` (key 11) sits second.

**Security measures table** (Key, Item atom, citation), in the order a to d:

- keys 22 to 25: `measure_a..d`, `uae_pdpl_art_20_1_a..d`

### I.2 Rules / requirements

**Content-state helper.** `uae_pdpl_controller_processor_duties_content_state(Profile, Content, State)`, where State is `met`, `failing` or `open(Key)`. There are three exclusive clauses for `plain(Key)`: true, false and absent. There are six for the officer content:

1. DPO false gives met.
2. DPO true and RO true gives met.
3. DPO absent and RO true gives met.
4. DPO true and RO false gives failing.
5. DPO absent and RO false or absent gives `open(data_protection_officer_appointed)`.
6. DPO true and RO absent gives `open(record_gives_data_protection_officer_data)`.

The input check guarantees there are no duplicates and no other values, so exactly one clause fires.

**First-not-met walker.** `uae_pdpl_controller_processor_duties_first_not_met(Profile, Rows, Outcome)` returns `all_met`, `failing(ItemAtom, Citation)` or `open(Key)`. It recurses: on `met` it moves to the next row, and it stops on `failing` or `open`. The clauses are exclusive on the state.

**Officer ladder** (`pdpl_dpo_required`). Each clause carries its ground result in the head (C17), and the guards are mutually exclusive:

1. Some case is true.
2. No case is true, and the first absent key is named.
3. No case is true or absent, and the first unsure case is referred. Pairs come from `present_pairs` over the row inputs.
4. All three are false.

**Assessment ladder** (`pdpl_dpia_required`). It has the same shape over the assessment cases table.

**Assessment content** (`pdpl_dpia_content`). The walker runs over the assessment items. `failing(Item, Citation)` gives `assessment_missing_item(Item)` with `[cite(uae_pdpl_art_21_3), Citation]`. `open(Key)` gives `indeterminate([Key])`. `all_met` gives the complete answer with its five citations.

**Records** (`pdpl_controller_record_content` and `pdpl_processor_record_content`). The walker runs over the matching record table. `failing` gives `record_missing_item(Item)` with the single article citation. `open` gives `indeterminate`. `all_met` gives `record_complete`.

**Security** (`pdpl_security_measures`).

1. The judgement `false` gives `security_standard_not_met` with `[cite(uae_pdpl_art_20_1)]`.
2. An absent judgement gives `indeterminate`.
3. With the judgement true or unsure, the walker runs over the measures.
   - (3a) `open(Key)` gives `indeterminate([Key])`.
   - (3b) `failing` with the judgement true gives `security_missing_measure(Item)` with `[cite(uae_pdpl_art_20_1), Citation]`.
   - (3c) `failing` with the judgement unsure is referred on the judgement. Pairs are the present keys among keys 21 to 25.
4. When the walk ends in `all_met`:
   - (4a) the judgement true gives `security_measures_met` with its five citations;
   - (4b) the judgement unsure is referred, with all five pairs.

**Step (0).** Every query first calls the kernel input check.

- If Problems is not `[]`, the query gives `input_problems(Problems)` with `[]`.
- If Problems is `[]`, the ladder runs.

These two cases are exclusive, so there is no cut and no if-then-else.

### I.3 Verdict atoms of this slice

The slice uses all the RESULT atoms and compounds of section B except the facade `duties_*` atoms, which live in the package facade.

### I.4 Predicates SHARED with other files (and so in kernel.clausal)

- `contract_key/2`, `value_has_type/2`, `input_problems/2`, `key_absent/2` and `present_pairs/3`. Each carries the `uae_pdpl_controller_processor_duties_` prefix.
- Nothing else is shared. The tables, the walker and the ladders stay in the slice.

### I.5 Tests (seven modes, v2 manifest)

1. **unit / per-rule**: every ladder step of every query, with exact RESULT and CITATIONS.
2. **counting**: `findall` plus `length(Solutions, 1)` for every fixture and query.
3. **negative**: each paired with a positive test over the same case.
4. **input-check edge cases**: the scored order, unbound keys and values, partial lists and duplicates.
5. **missing-key precedence**: exactly one key named.
6. **independence**: a key a query does not read never changes its answer. Each query is run with the other queries' keys flipped.
7. **properties**: through validate_props, covering totality, determinism, citation completeness, every cite in citation_vocabulary, and the facade checklist.
