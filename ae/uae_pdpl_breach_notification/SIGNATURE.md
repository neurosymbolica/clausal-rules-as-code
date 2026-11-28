# SIGNATURE — ae/uae_pdpl_breach_notification

## Public query surface

The two called-contract queries and the input check are public and are scored exactly as the order states:
- `pdpl_breach_notifications_due(PROFILE, RESULT, CITATIONS)`;
- `pdpl_breach_notice_content(PROFILE, RESULT, CITATIONS)`;
- `uae_pdpl_breach_notification_input_problems(PROFILE, PROBLEMS)`.

Their names are kept from the order. The two query names keep the contract's `pdpl_` names rather than the package prefix; every other public predicate carries the prefix `uae_pdpl_breach_notification_`.

The facade gives an eligibility-style view (query types #2 and #7) of `pdpl_breach_notifications_due/3`:
- `decide_uae_pdpl_breach_notification(PROFILE, uae_pdpl_breach_notification_verdict(STATUS, CITATIONS))`;
- `uae_pdpl_breach_notification_status(PROFILE, STATUS)`;
- a cited checklist;
- a what-if;
- fixtures.

PROFILE is an attribute list `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. Every value is a bare atom. There is no date key and no numeric key.

**Totality and determinism.** Every public predicate yields EXACTLY ONE solution for every ground or non-ground term, and the input check never fails or raises. Exclusivity is by explicit guards, never by `!`, `->` or `*->`.

**Imported figures.** There are none. The order has no statutory number: the period is a named gap, see `parameters.clausal`.

## Verdict STATUS atoms (replace scaffold `required / permitted / not_applicable`)

The facade STATUS is derived one-to-one from the RESULT of `pdpl_breach_notifications_due/3`:

| RESULT of pdpl_breach_notifications_due | facade STATUS | facade CITATIONS |
|---|---|---|
| `notices_due(LIST)` | `notification_required` | the query's CITATIONS |
| `none_required` | `no_notification_required` | the query's CITATIONS |
| `indeterminate([KEY])` | `indeterminate` | `[]` |
| `needs_legal_review(REASON, CONTEXT)` | `needs_legal_review` | `[]` |
| `input_problems(PROBLEMS)` | `input_problems` | `[]` |

The eligibility label triple for kit calls is `labels(notification_required, indeterminate, no_notification_required)`.

The called-contract result atoms and constructors are unchanged:
- `none_required`, `notices_due/1`;
- `complete`, `missing_item/1`;
- `indeterminate/1` (the bare atom `indeterminate` is never a RESULT of the two queries; it appears only as a facade STATUS);
- `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2` (exported constructor, never produced);
- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

The notice atoms are:
- `processor_notifies_controller`;
- `controller_notifies_bureau`;
- `controller_notifies_data_subject`.

The item atoms are:
- `item_a_nature_of_breach`;
- `item_b_data_protection_officer_details`;
- `item_c_effects_of_breach`;
- `item_d_corrective_measures`;
- `item_e_documents_of_violation_and_corrective_actions`;
- `item_f_other_bureau_requirements`.

## Profile keys (root_exports and input_contract order)

| # | key | kind | values | read by |
|---|---|---|---|---|
| 1 | `actor_aware_of_breach` (W) | boolean | `true`, `false` | notifications_due |
| 2 | `breach_or_violation_of_personal_data` (B) | judgement | `true`, `false`, `unsure` | notifications_due |
| 3 | `actor_role` (R) | enum | `controller`, `processor` | notifications_due |
| 4 | `breach_would_prejudice_privacy_confidentiality_and_security_of_data` (PB) | judgement | `true`, `false`, `unsure` | notifications_due |
| 5 | `breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data` (PS) | judgement | `true`, `false`, `unsure` | notifications_due |
| 6 | `notice_describes_nature_form_causes_approximate_number_and_records` (IA) | boolean | `true`, `false` | notice_content |
| 7 | `data_protection_officer_appointed` (DPO) | boolean | `true`, `false` | notice_content |
| 8 | `notice_gives_data_protection_officer_details` (IB) | boolean | `true`, `false` | notice_content |
| 9 | `notice_gives_potential_and_expected_effects` (IC) | boolean | `true`, `false` | notice_content |
| 10 | `notice_gives_corrective_measures_taken_or_suggested` (ID) | boolean | `true`, `false` | notice_content |
| 11 | `notice_attaches_documents_of_violation_and_corrective_actions` (IE) | boolean | `true`, `false` | notice_content |
| 12 | `notice_meets_other_bureau_requirements` (IF) | boolean | `true`, `false` | notice_content |

There are no unit-suffixed numeric keys and no `date(Year, Month, Day)` keys. The order has none (reading (2)).

## Citation-key atoms (canonical lexicon scheme; never shortened)

- `uae_pdpl_art_1_data_breach`: Art 1, definition of Data Breach. It is the referral citation for B.
- `uae_pdpl_art_9_1`: Art 9(1). It supports the Bureau notice and is the referral citation for PB.
- `uae_pdpl_art_9_1_a`: Art 9(1)(a).
- `uae_pdpl_art_9_1_b`: Art 9(1)(b).
- `uae_pdpl_art_9_1_c`: Art 9(1)(c).
- `uae_pdpl_art_9_1_d`: Art 9(1)(d).
- `uae_pdpl_art_9_1_e`: Art 9(1)(e).
- `uae_pdpl_art_9_1_f`: Art 9(1)(f).
- `uae_pdpl_art_9_2`: Art 9(2). It supports the data-subject notice and is the referral citation for PS.
- `uae_pdpl_art_9_3`: Art 9(3). It supports the processor notice only.

The deferred units carry no citation atom in any RESULT. These are: Art 1 lead-in, Office, Personal Data, Data Subject, Controller, Processor, DPO; Art 9 heading; Art 9(4); Art 26; Art 28; Art 31. They are listed in `citations.clausal` only as pinned provenance comments.

## Public predicates

- `pdpl_breach_notifications_due(Profile, Result, Citations)`: the notices one actor owes for one breach. Result is `none_required`, `notices_due(List)`, `indeterminate([Key])`, `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])` or `input_problems(Problems)`. Cites uae_pdpl_art_9_1, uae_pdpl_art_9_2, uae_pdpl_art_9_3, uae_pdpl_art_1_data_breach.
- `pdpl_breach_notice_content(Profile, Result, Citations)`: whether a notice to the Bureau gives items a to f. Result is `complete`, `missing_item(Item)`, `indeterminate([Key])` or `input_problems(Problems)`. Cites uae_pdpl_art_9_1, uae_pdpl_art_9_1_a … uae_pdpl_art_9_1_f.
- `uae_pdpl_breach_notification_input_problems(Profile, Problems)`: the typed input check, as in INTERFACE - THE INPUT CHECK. Problems is `[]` or the ordered problem list. No citation.
- `decide_uae_pdpl_breach_notification(Profile, Verdict)`: Verdict is `uae_pdpl_breach_notification_verdict(Status, Citations)`, with Status from the table above and Citations those of `pdpl_breach_notifications_due/3`. Cites uae_pdpl_art_9_1, uae_pdpl_art_9_2, uae_pdpl_art_9_3.
- `uae_pdpl_breach_notification_status(Profile, Status)`: the Status of the verdict alone. Cites uae_pdpl_art_9_1, uae_pdpl_art_9_2, uae_pdpl_art_9_3.
- `uae_pdpl_breach_notification_checklist(Profile, Checklist)`: a list of kit `item(RequirementId, Status, cite(Key))` terms, each item cited, met items included (query type #7). There are nine items, in a fixed order:
  - the three notices (`processor_notifies_controller`/uae_pdpl_art_9_3, `controller_notifies_bureau`/uae_pdpl_art_9_1, `controller_notifies_data_subject`/uae_pdpl_art_9_2);
  - then the six content items (`item_a_nature_of_breach`/uae_pdpl_art_9_1_a … `item_f_other_bureau_requirements`/uae_pdpl_art_9_1_f).
  Each item's Status is `met`, `unmet(Reason)` or `unknown([Key])`. The Checklist is `[]` when the input check gives problems.
- `uae_pdpl_breach_notification_what_if(Profile, Key, Value, Verdict)`: the verdict of `decide_uae_pdpl_breach_notification/2` on Profile with attribute(Key, Value) set in place of any existing Key. It uses `profile_set/3` and `what_if/5`. Its citations are those of the verdict.
- `uae_pdpl_breach_notification_fixture(Name, Profile)` (fixtures.clausal): named, ground profiles for the tests. Each fixture has a single Profile; fixture names are atoms, see the fixtures list below.

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`;
  - `item/3`, `unmet/1`, `unknown/1`, `labels/3`;
  - `eval_requirements/4`, which builds the six content checklist items from the slice's `requirement/4`; this avoids a hand-rolled findall (R1);
  - `or_status/2`, for item b (DPO false OR IB true);
  - `memberd/2` is NOT used for key matching, because a key match must be by identity.
- `kit/query_combinators`: `what_if/5`, for `uae_pdpl_breach_notification_what_if/4`, with the closure `decide_uae_pdpl_breach_notification`.
- `validate_props` (tests only):
  - `run_props/1`;
  - `prop_totality/3`, `prop_determinism/3`;
  - `prop_citation_complete/3`;
  - `prop_missing_key_coverage/3`;
  - `bad_citation/1`.
- NOT used:
  - `kit/deadline_lib` (no period: named gap);
  - `library(datetime)` (no date key);
  - `check_tri/4` and `check_tri_neg/4`. The judgements are routed by the ladder, not by a Kleene combination, and no requirement row combines tri-values.
  - `assess/6` is not used for the content RESULT. The ladder's first-failing-or-open rule differs from the assess aggregation. Its checklist is explanatory only.

## Module layout (unchanged file and module names)

`kernel` -> `citations` -> `parameters` -> `uae_pdpl_breach_notification` -> `queries` -> `fixtures` -> package facade. Seven test modes and a v2 manifest.

### kernel.clausal (the shared floor)

The kernel holds only what the slice, `queries` and the facade all need.

**Key table.** It holds `uae_pdpl_breach_notification_contract_key(Position, Key, Type)`, with twelve facts in root order and Type one of `judgement`, `role`, `boolean`. It also holds `uae_pdpl_breach_notification_type_value(Type, Value)`:
- `judgement`: true, false, unsure;
- `role`: controller, processor;
- `boolean`: true, false.

**Input check.** `uae_pdpl_breach_notification_input_problems/2` works in four stages.

1. **Proper attribute list.** A recursive guard succeeds only on a proper list, every element nonvar and `attribute(_, _)`. Anything else gives `[wrong_type(profile)]`: an unbound profile, a partial list, an unbound element, or any non-attribute element.
2. **Contract keys.** For each contract key in Position order:
   - count its occurrences by `==` on atom keys;
   - if the count is above 1, give `duplicate_key(Key)` and read no value;
   - if the count is 1, give `wrong_type(Key)` when the value is unbound or not a `type_value` of its Type (compared by `==` after `nonvar`);
   - if the count is 0, give nothing.
3. **Unknown keys.** Then, in first-occurrence order, `unknown_key(Key)` once for each key that is not an atom of the twelve. The test is `\+ atom(Key)`, or an atom outside the table. Deduplication is by `==`: two distinct unbound variables are two keys, and the same variable twice is one key. The values of unknown keys are never inspected.
4. **One answer.** There is one clause per shape (non-list vs list) with disjoint guards, so the predicate never fails and never raises.

**Constructors.** The kernel declares and exports the result constructors listed under STATUS.

### citations.clausal

- `citation_vocabulary(Key)`: the ten atoms above, nothing else.
- Comments give the pinned unit id per atom, for example `uae_pdpl_art_9_1_a` is `ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_a`.

### parameters.clausal

There are no `constant_value/2` statutory figures. The named gaps are recorded as facts, so that they are visible and testable, never as numbers:
- `uae_pdpl_breach_notification_named_gap(notice_period_controller_to_bureau, executive_regulations, uae_pdpl_art_9_1)`;
- `uae_pdpl_breach_notification_named_gap(notice_period_controller_to_data_subject, executive_regulations, uae_pdpl_art_9_2)`;
- `uae_pdpl_breach_notification_named_gap(other_bureau_requirements, bureau_decisions, uae_pdpl_art_9_1_f)`.

No rule reads these facts.

## Determination slice: uae_pdpl_breach_notification.clausal

### Value facts owned here (not in a shared constants file)

**Notice order table.** `notice_rank(processor_notifies_controller, 1)`, `notice_rank(controller_notifies_bureau, 2)`, `notice_rank(controller_notifies_data_subject, 3)`, together with `notice_citation(Notice, CitationKey)`:
- `processor_notifies_controller`: uae_pdpl_art_9_3;
- `controller_notifies_bureau`: uae_pdpl_art_9_1;
- `controller_notifies_data_subject`: uae_pdpl_art_9_2.

**Item table.** `notice_item(Letter, ItemAtom, CitationKey)` in text order:
- `a`: item_a_nature_of_breach, uae_pdpl_art_9_1_a;
- `b`: item_b_data_protection_officer_details, uae_pdpl_art_9_1_b;
- `c`: item_c_effects_of_breach, uae_pdpl_art_9_1_c;
- `d`: item_d_corrective_measures, uae_pdpl_art_9_1_d;
- `e`: item_e_documents_of_violation_and_corrective_actions, uae_pdpl_art_9_1_e;
- `f`: item_f_other_bureau_requirements, uae_pdpl_art_9_1_f.

The item keys are: a: IA; c: IC; d: ID; e: IE; f: IF; b: special (DPO, IB).

**Referral rows (UNION reading).** `referral_row(Judgement, CitationKey)`:
- breach_or_violation_of_personal_data: uae_pdpl_art_1_data_breach;
- breach_would_prejudice_privacy_confidentiality_and_security_of_data: uae_pdpl_art_9_1;
- breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data: uae_pdpl_art_9_2.

`referral_row_inputs(Inputs)` is the five notification keys in root order.

**Fixed citation lists.**
- `none_required`: [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)].
- `complete`: [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a), …, cite(uae_pdpl_art_9_1_f)].

### Rules / requirements — pdpl_breach_notifications_due (ladder; first holding step decides)

Step (0): when the input check is non-empty, the result is `input_problems(Problems)` with `[]`. Every later step is guarded by `Problems == []`.

**Settled none_required (steps 1 to 3).** These are three clauses with disjoint guards, so the answer comes once even when several steps hold:
1. W = false. Result `none_required`, with the none_required citations.
2. B = false and W is not false (W absent or true). Result `none_required`.
3. R = controller, PB = false, PS = false, W not false and B not false. Result `none_required`.

A helper `notifications_settled/1` (or its negation as `\+`) is used by every later step, so that a later step fires only when none of (1) to (3) holds.

**Missing keys (steps 4 to 6).**
4. W absent: `indeterminate([actor_aware_of_breach])`, [].
5. W present (then true), B absent: `indeterminate([breach_or_violation_of_personal_data])`, [].
6. W true, B present (true or unsure), R absent: `indeterminate([actor_role])`, [].

**Processor (step 7).**
- (7a) R processor, B unsure: `needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on(Pairs)])`, []. Pairs are the present keys of the row inputs, in root order. PB and PS are included where given.
- (7b) R processor, B true: `notices_due([processor_notifies_controller])`, [cite(uae_pdpl_art_9_3)].

**Controller (step 8).** Step 3 has already failed, so PB and PS are not both false.
- (8a) PB absent: `indeterminate([breach_would_prejudice_privacy_confidentiality_and_security_of_data])`, [].
- (8b) PB present, PS absent: `indeterminate([breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data])`, [].
- (8c) Both present, B unsure: refer B, citing uae_pdpl_art_1_data_breach. Pairs are all five keys.
- (8d) B true, PB unsure: refer PB, citing uae_pdpl_art_9_1. Pairs are all five keys.
- (8e) B true, PB true or false, PS unsure: refer PS, citing uae_pdpl_art_9_2. Pairs are all five keys.
- (8f) B true, PB and PS each true or false, not both false. This step has three clauses, one per list, folded into the head (C17):
  - PB true, PS false: `notices_due([controller_notifies_bureau])`, [cite(uae_pdpl_art_9_1)];
  - PB false, PS true: `notices_due([controller_notifies_data_subject])`, [cite(uae_pdpl_art_9_2)];
  - PB true, PS true: `notices_due([controller_notifies_bureau, controller_notifies_data_subject])`, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2)].

**Invariants.**
- Exactly one clause fires per profile.
- A non-final result has citations [].
- A final result always has the same citations however it is reached. For example, `none_required` via (1), (2) or (3) has the same list.
- IA to IF are never read here.

### Rules / requirements — pdpl_breach_notice_content (ladder)

Step (0): input problems first, as above.

**Item status.** `item_state(Letter, Profile, State)` gives State `met`, `failing` or `open(Key)`, with three disjoint clauses per item.
- For a, c, d, e, f: the key true gives `met`; false gives `failing`; absent gives `open(Key)`.
- For b, there are four disjoint clauses:
  - DPO false gives `met`, whatever IB is;
  - DPO true or absent with IB true gives `met`;
  - DPO true with IB false gives `failing`;
  - DPO absent with IB not true gives `open(data_protection_officer_appointed)`;
  - DPO true with IB absent gives `open(notice_gives_data_protection_officer_details)`.
  The guards are written so that each profile matches one clause. For example, the `met` clause for 'DPO false' is separate from 'DPO not false and IB true'.

**First item not met.** The walk takes letters a to f. At the first non-met letter:
- `failing` gives `missing_item(ItemAtom)`, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_X)];
- `open(Key)` gives `indeterminate([Key])`, [].

**All met.** `complete`, with the complete citation list.

**Invariants.**
- The content query has no referral: it has no judgement keys.
- W, B, R, PB and PS are never read.
- There is one solution: the walk is a deterministic recursion over the fixed letter list, using disjoint item_state clauses.

### requirement/4 (checklist rows, kit form `requirement(RequirementId, Profile, Status, Citation)`)

The six content rows are `requirement(item_a_nature_of_breach, Profile, Status, cite(uae_pdpl_art_9_1_a))` … `requirement(item_f_other_bureau_requirements, …)`. Each item has three exclusive clauses:
- met: `met`;
- failing: `unmet(item_not_given)`;
- open: `unknown([Key])`.

Item b's met status is the `or_status/2` of `dpo_not_appointed` and `details_given`. These rows are consumed by `eval_requirements/4`. They explain; they never decide the content RESULT.

The three notice rows come from the RESULT of `pdpl_breach_notifications_due/3`:
- `notices_due(L)`: `met` if the notice is a member of L, else `unmet(notice_not_due)`;
- `none_required`: all three `unmet(notice_not_due)`;
- `indeterminate([K])`: all three `unknown([K])`;
- `needs_legal_review(open_textured(K, _), _)`: all three `unknown([K])`.

Each notice row is cited with its notice_citation.

### Verdict atoms of this slice

- Final: `none_required`, `notices_due/1` (four lists only), `complete`, `missing_item/1` (six items only).
- Non-final: `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`.

### Predicates this slice must SHARE (kernel only)

The slice imports from the kernel `uae_pdpl_breach_notification_input_problems/2`, the contract key table and the result constructors. It shares nothing else: there is only one slice.

## queries.clausal

This module re-exports the two called-contract queries and the input check, with the exact arities `/3`, `/3`, `/2`. It adds no logic.

## fixtures.clausal

`uae_pdpl_breach_notification_fixture(Name, Profile)`, with ground profiles for:
- `controller_both_notices`;
- `controller_bureau_only`;
- `controller_data_subject_only`;
- `controller_no_prejudice`;
- `processor_breach`;
- `processor_unsure_breach_with_prejudice_keys`;
- `actor_not_aware`;
- `no_breach`;
- `controller_breach_unsure`;
- `controller_bureau_prejudice_unsure`;
- `controller_data_subject_prejudice_unsure`;
- `missing_role`;
- `notice_complete`;
- `notice_complete_without_officer`;
- `notice_missing_officer_details`;
- `notice_item_c_open_item_e_failing`;
- `duplicate_and_unknown_keys`;
- `wrong_type_role`.

## Package facade

The facade defines `decide_uae_pdpl_breach_notification/2`, `uae_pdpl_breach_notification_status/2`, `uae_pdpl_breach_notification_checklist/2` and `uae_pdpl_breach_notification_what_if/4`.

The verdict is folded into the head, with one clause per RESULT shape: notices_due, none_required, indeterminate, needs_legal_review, input_problems. Each clause calls `pdpl_breach_notifications_due/3` once, so the verdict comes once.

## Seven test modes (plan)

1. **Load.** Every module loads and every export exists.
2. **Per-rule.** One test per ladder step (1) to (8f) and content steps (1a), (1b), (2), each paired with a negative test over the same case.
3. **Checklist.** Nine items, each with `cite(...)`; met items are cited too.
4. **Verdict.** The facade STATUS table, and what-if flips, for example PS false to true gives notification_required.
5. **Input check.** Covers:
   - wrong_type(profile) for an unbound profile, a partial list and a non-attribute element;
   - duplicate_key with equal values, never also wrong_type;
   - wrong_type for unsure on a boolean or on the role;
   - unknown_key ordering, with distinct and same unbound variables;
   - an unknown key with an unbound value.
6. **Properties.** Using `validate_props`:
   - totality and determinism by `findall` + `length(_, 1)`;
   - every citation in citation_vocabulary;
   - missing-key coverage.
7. **Fixtures.** Regression over all fixtures, comparing whole solution lists.
