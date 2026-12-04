# SIGNATURE — eu/data_protection/gdpr_competence_and_lead_authority

Drafter's reading. Not lawyer-reviewed. Not legal advice.

## 0. Public query surface (summary)

### Contract queries

The called contract is non-negotiable. Each query takes PROFILE first.

- `lead_authority_check(Profile, Result, Citations)`
- `case_handling_check(Profile, Result, Citations)`
- `interlocutor_check(Profile, Result, Citations)`
- `gdpr_competence_and_lead_authority_input_problems(Profile, Problems)`

### Scaffold facade

The scaffold names are kept. They wrap `lead_authority_check/3`.

- `decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(Status, Citations))`
- `gdpr_competence_and_lead_authority_status(Profile, Status)`
- `gdpr_competence_and_lead_authority_checklist(Profile, Checklist)`
- `gdpr_competence_and_lead_authority_what_if(Profile, Key, Value, Verdict)`
- the fixtures

### Totality and determinism

Every public predicate yields EXACTLY ONE solution for every ground or non-ground term it is given. It never fails and never raises; a solution yielded twice is a refutation.

### Imported figures

The order has no numeric statutory figure. The three-week period of Art 56(3) is deliberately not declared, because it is never counted (Q10). Values from other orders arrive as stated keys and are never recomputed:

- `gdpr_applies` comes from `gdpr-territorial-material-scope`.
- `cross_border_processing` and the main-establishment Member State come from `gdpr-common-definitions-roles-and-establishments`.

## 1. Verdict STATUS atoms (replacing `required / permitted / not_applicable`)

### OUTCOME atoms (first argument of `competence_result/2`)

**`lead_authority_check`:**

- `gdpr_does_not_apply`
- `article_55_2_applies`
- `no_lead_processing_not_cross_border`
- `no_lead_main_or_single_establishment_not_identified`
- `lead_authority_of_the_main_or_single_establishment`

**`case_handling_check`:**

- `gdpr_does_not_apply`
- `article_55_2_applies`
- `no_lead_processing_not_cross_border`
- `no_lead_main_or_single_establishment_not_identified`
- `seized_authority_is_the_lead`
- `not_a_local_case_lead_authority_handles`
- `local_case_handled_by_the_lead_under_article_60`
- `local_case_handled_by_the_informing_authority`
- `local_case_awaiting_the_lead_decision`

**`interlocutor_check`:**

- `gdpr_does_not_apply`
- `article_55_2_applies`
- `no_lead_processing_not_cross_border`
- `no_lead_main_or_single_establishment_not_identified`
- `is_the_sole_interlocutor`
- `is_not_the_sole_interlocutor`

### AUTHORITY

- `no_authority_named`, or
- `supervisory_authority_of(MemberState)`.

### Status compounds

These are the RESULT when the answer is not final. CITATIONS are always `[]` with a status compound. The bare atom `indeterminate` is NEVER written.

- `indeterminate([Key])` names exactly one key.
- `needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on(Pairs)])`. Only `case_handling_check` produces it.
- `input_problems(Problems)`, where Problems is non-empty and drawn from `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`.

### Facade STATUS

The facade STATUS is one of:

- the lead OUTCOME atom, when the lead answer is final;
- otherwise the status compound itself (`indeterminate([Key])` or `input_problems(Problems)`).

The facade verdict carries the same CITATIONS as `lead_authority_check/3`.

### Result constructors

These are exported and never called as queries:

`competence_result/2`, `supervisory_authority_of/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 2. Profile keys (root_exports / input_contract order)

PROFILE is `[attribute(Key, Value), ...]`, read with `profile_get/3`. Every key is optional, and absent is never read as false. There are no numeric keys and no date keys.

| # | Key | Type | Values |
|---|---|---|---|
| 1 | `gdpr_applies` | `scope_answer` (enumeration) | `applies`, `does_not_apply` |
| 2 | `processing_by_body_acting_on_article_6_1_c_or_e` | `boolean` (crisp) | `true`, `false` |
| 3 | `member_state_concerned` | `member_state` (enumeration) | the 27 Member State atoms |
| 4 | `cross_border_processing` | `cross_border_answer` (enumeration) | `met`, `not_met` |
| 5 | `main_or_single_establishment_member_state` | `establishment_state` (enumeration) | the 27 Member State atoms + `no_main_or_single_establishment_identified` |
| 6 | `seized_authority_member_state` | `member_state` | the 27 Member State atoms |
| 7 | `subject_matter_relates_only_to_establishment_in_seized_member_state` | `judgement` | `true`, `false`, `unsure` |
| 8 | `substantially_affects_data_subjects_only_in_seized_member_state` | `judgement` | `true`, `false`, `unsure` |
| 9 | `lead_authority_decision` | `lead_decision` (enumeration) | `decided_to_handle`, `decided_not_to_handle`, `not_yet_decided` |
| 10 | `interlocutor_member_state` | `member_state` | the 27 Member State atoms |

The 27 Member State atoms are: austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden.

### Fixed read lists (THE PAIRS RULE)

| Query | Keys read |
|---|---|
| `lead_authority_check` | 1, 2, 4, 5 |
| `case_handling_check` | 1 to 9 |
| `interlocutor_check` | 1, 2, 4, 5, 10 |

## 3. Citation-key atoms (`citations.clausal`, canonical lexicon scheme)

| Citation atom | Provision |
|---|---|
| `eu_reg_2016_679_art_55_1` | Art 55(1) |
| `eu_reg_2016_679_art_55_2` | Art 55(2) |
| `eu_reg_2016_679_art_56_1` | Art 56(1) |
| `eu_reg_2016_679_art_56_2` | Art 56(2); also the referral citation of both judgement keys |
| `eu_reg_2016_679_art_56_3` | Art 56(3) |
| `eu_reg_2016_679_art_56_4` | Art 56(4) |
| `eu_reg_2016_679_art_56_5` | Art 56(5) |
| `eu_reg_2016_679_art_56_6` | Art 56(6) |

Art 55(3) is deferred. It is recorded in `citations.clausal` as a source unit for NOTES only, and is never emitted in any CITATIONS list. No shortened atom is ever invented.

## 4. Public predicates (one line each)

- `lead_authority_check(Profile, Result, Citations)`: names the lead supervisory authority, or why none is named; the lead ladder of §6 — Art 56(1) with Art 55(1), 55(2).
- `case_handling_check(Profile, Result, Citations)`: names the authority that handles one complaint or possible infringement before the seized authority; it covers the local case and the lead's decision (compliance check #13) — Art 56(2) to (5) with Art 55(2), 56(1).
- `interlocutor_check(Profile, Result, Citations)`: says whether the authority of `interlocutor_member_state` is the sole interlocutor (compliance check #13) — Art 56(6), with Arts 55(1), 55(2).
- `gdpr_competence_and_lead_authority_input_problems(Profile, Problems)`: the typed input check; `[]` or the problem list; total and single-solution — no provision (input contract).
- `decide_gdpr_competence_and_lead_authority(Profile, Verdict)`: `Verdict = gdpr_competence_and_lead_authority_verdict(Status, Citations)` built from `lead_authority_check/3` (status determination #3) — Art 56(1).
- `gdpr_competence_and_lead_authority_status(Profile, Status)`: the Status of the verdict above; the classification predicate (#3) — Art 56(1).
- `gdpr_competence_and_lead_authority_checklist(Profile, Checklist)`: justification (#7) for the lead ladder (details below) — Arts 55(1), 55(2), 56(1).
- `gdpr_competence_and_lead_authority_what_if(Profile, Key, Value, Verdict)`: replaces or adds `attribute(Key, Value)` with `profile_set/3`, then calls `decide_gdpr_competence_and_lead_authority/2` on the new profile; one solution — Art 56(1).
- `gdpr_competence_and_lead_authority_fixture(Name, Profile)` and `gdpr_competence_and_lead_authority_fixture_expected(Name, Query, Result, Citations)`: the fixtures (§8) — per OUTCOME.

### Checklist details

The checklist is a list of `item(StepId, Status, cite(Key))` rows. Status is `met`, `unmet(Reason)` or `unknown([Key])`. Every row carries `cite(...)`, met rows included. The rows are:

| StepId | Key read | Cite |
|---|---|---|
| `regulation_applies` | `gdpr_applies` | `eu_reg_2016_679_art_55_1` (justification only; the query's FINAL CITATIONS for `gdpr_does_not_apply` stay `[]`) |
| `article_55_2_does_not_apply` | `processing_by_body_acting_on_article_6_1_c_or_e`; `false` is met | `eu_reg_2016_679_art_55_2` |
| `processing_is_cross_border` | `cross_border_processing` | `eu_reg_2016_679_art_56_1` |
| `main_or_single_establishment_identified` | `main_or_single_establishment_member_state` | `eu_reg_2016_679_art_56_1` |

Rows are built by `assess/6`, through the injected `gdpr_competence_and_lead_authority_requirement(RequirementId, Profile, Status, Citation)`, with `labels(lead_named, indeterminate, no_lead_named)`. A malformed profile gives the single row `item(input_check, unmet(input_problems(Problems)), cite(eu_reg_2016_679_art_56_1))`.

## 5. Planned reuse (manifest `uses:`)

### `formalize_lib`

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`
- `attribute/2`, `item/3`, `unmet/1`, `unknown/1`, `labels/3`
- `assess/6` (checklist engine; requirement injected as a closure named `gdpr_competence_and_lead_authority_requirement`, RequirementId first)
- `check_eq/5` (rows on enumeration keys), `check_false/4` (the Art 55(2) row)
- `memberd/2` (deterministic membership in the vocabulary lists), `not_member/2`

No `check_tri` clone is written. The judgement keys are not checklist rows: step 6 of `case_handling_check` classifies their three atoms by head-indexed facts.

### `validate_props` (tests only)

- `run_props/1`, `prop_totality/3`, `prop_determinism/3`
- `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`

### Not used, with reason

| Module | Why not |
|---|---|
| `country:eu_member_state/1` | ISO alpha-3 atoms, while the contract fixes full-word atoms (reading (15)). |
| `kit/deadline_lib`, `library(datetime)` | No date is compared and no period is counted (Q7, Q10). |
| `kit/compliance_lib` | The compliance answer is an allocation, not a modality lattice. |
| `kit/query_combinators` | `what_if/5` would need a dict; the attribute list is overridden with `profile_set/3` instead. |

### `_common` family-backbone

None beyond `formalize_lib`.

## 6. Determination slice: `gdpr_competence_and_lead_authority.clausal`

This is the only slice. It is self-contained for the whole order.

### 6.1 Value facts owned here

There are no thresholds, periods or tables of numbers. The slice owns these vocabulary facts:

- `gdpr_competence_and_lead_authority_member_state/1`: 27 facts.
- `gdpr_competence_and_lead_authority_contract_key(Position, Key, Type)`: 10 facts, in the order of §2.
- `gdpr_competence_and_lead_authority_type_atom(Type, Atom)`. The judgement type holds true, false and unsure. The member_state type is the 27 atoms. The establishment_state type is the 27 atoms plus `no_main_or_single_establishment_identified`.
- `gdpr_competence_and_lead_authority_reads(Query, Position)`, the fixed read lists:
  - lead: 1, 2, 4, 5;
  - case: 1 to 9;
  - interlocutor: 1, 2, 4, 5, 10.
- `gdpr_competence_and_lead_authority_final_citations(Query, Outcome, Citations)`: one fact per (query, outcome), exactly the lists below.
- `gdpr_competence_and_lead_authority_referral_citation(Key, cite(eu_reg_2016_679_art_56_2))`: one fact for each judgement key.

**FINAL CITATIONS — lead:**

| Outcome | Citations |
|---|---|
| `gdpr_does_not_apply` | `[]` |
| `article_55_2_applies` | `[cite(eu_reg_2016_679_art_55_2)]` |
| `no_lead_processing_not_cross_border` | `[cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]` |
| `no_lead_main_or_single_establishment_not_identified` | `[cite(eu_reg_2016_679_art_56_1)]` |
| `lead_authority_of_the_main_or_single_establishment` | `[cite(eu_reg_2016_679_art_56_1)]` |

**FINAL CITATIONS — case.** The first four outcomes are as for lead. Then:

| Outcome | Citations |
|---|---|
| `seized_authority_is_the_lead` | `[cite(eu_reg_2016_679_art_56_1)]` |
| `not_a_local_case_lead_authority_handles` | `[cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)]` |
| `local_case_handled_by_the_lead_under_article_60` | `[cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)]` |
| `local_case_handled_by_the_informing_authority` | `[cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]` |
| `local_case_awaiting_the_lead_decision` | `[cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)]` |

**FINAL CITATIONS — interlocutor:**

| Outcome | Citations |
|---|---|
| `gdpr_does_not_apply` | `[]` |
| `article_55_2_applies` | `[cite(eu_reg_2016_679_art_55_2)]` |
| `no_lead_processing_not_cross_border` | `[cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_6)]` |
| `no_lead_main_or_single_establishment_not_identified` | `[cite(eu_reg_2016_679_art_56_6)]` |
| `is_the_sole_interlocutor` | `[cite(eu_reg_2016_679_art_56_6)]` |
| `is_not_the_sole_interlocutor` | `[cite(eu_reg_2016_679_art_56_6)]` |

### 6.2 Rules / requirements

#### (a) Input check: `gdpr_competence_and_lead_authority_input_problems/2`

The check is total and gives one solution. It uses no cut and no if-then-else; it is built from disjoint clauses with negation-as-failure guards.

1. **Shape.** The profile must be a proper list: not a variable and not a partial list. Every element must be non-variable and of the form `attribute(Key, Value)`. No Key may be a compound holding a variable.
   - If the shape fails, Problems is `[wrong_type(profile)]` alone.
   - A Key that is a variable, an atom, a number, a string or a ground compound is well-shaped.
2. **Contract keys.** For each contract key, in position order:
   - If the key occurs two or more times, comparing with `==`, the problem is `duplicate_key(Key)` and no value is read.
   - If it occurs once and its Value is a variable, holds a variable, or is not a type atom, the problem is `wrong_type(Key)`.
   - The crisp key rejects `unsure`.
   - `gdpr_applies` and `cross_border_processing` reject `true`, `false` and compounds.
   - The three plain `member_state` keys reject `no_main_or_single_establishment_identified`.
   - All four Member State keys reject other countries and `supervisory_authority_of(...)`.
3. **Unknown keys.** For each Key that is not a contract atom, in first-occurrence order, deduplicated by `==`, the problem is `unknown_key(Key)`, given as is. Two distinct variables are two keys. The value of an unknown key is never checked.
4. **No cross-key check.** Absence is never a problem.

#### (b) Ladder reader (HOW A LADDER IS READ)

The walk is `gdpr_competence_and_lead_authority_walk(Query, Profile, Remembered, Result, Citations)` over the step facts of each query. Each step is classified, by mutually exclusive clauses on the value read with `profile_get/3` or found absent with `profile_lacks/2`, as one of:

- `passed(Bindings)`, which carries THE LEAD'S MEMBER STATE and THE SEIZED MEMBER STATE forward;
- `decides(Outcome, Authority)`;
- `open_by_absence(Key)`;
- `open_by_judgement(Key)`.

The walk applies these rules:

- A passed step goes on to the next step.
- A step that decides gives `competence_result(Outcome, Authority)` with the FINAL CITATIONS when Remembered is `none`. When Remembered is `judgement(Key)`, it gives instead `needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on(Pairs)])` with CITATIONS `[]`.
- An open-by-absence step gives `indeterminate([Key])` with `[]`, whatever Remembered is.
- An open-by-judgement step sets Remembered only if it is still `none`, then continues as passed.

**Pairs.** For each position in the query's fixed read list, in ascending order, one `Key-Value` pair if the key is present.

#### (c) `lead_authority_check` steps

| Step | Key | absent | values |
|---|---|---|---|
| (0) | input check | — | non-empty problems give `input_problems(Problems)`, `[]` |
| (1) | `gdpr_applies` | open | `does_not_apply` decides `gdpr_does_not_apply` / `no_authority_named`; `applies` passed |
| (2) | `processing_by_body_acting_on_article_6_1_c_or_e` | open | `true` decides `article_55_2_applies` / `no_authority_named`; `false` passed |
| (3) | `cross_border_processing` | open | `not_met` decides `no_lead_processing_not_cross_border` / `no_authority_named`; `met` passed |
| (4) | `main_or_single_establishment_member_state` | open | `no_main_or_single_establishment_identified` decides `no_lead_main_or_single_establishment_not_identified` / `no_authority_named`; a Member State is passed and becomes Lead |
| (5) | — | — | decides `lead_authority_of_the_main_or_single_establishment` / `supervisory_authority_of(Lead)` |

#### (d) `case_handling_check` steps

**Steps (0) and (1)** are as in the lead query.

**Step (2)** reads the Art 55(2) key:

- absent: open on that key;
- `false`: passed;
- `true`: read `member_state_concerned`:
  - absent: open on `member_state_concerned`;
  - Member State `Concerned`: decides `article_55_2_applies` / `supervisory_authority_of(Concerned)`.

**Steps (3) and (4)** are as in the lead query; step (4) gives Lead.

**Step (5)** reads `seized_authority_member_state`:

- absent: open;
- equal to Lead: decides `seized_authority_is_the_lead` / `supervisory_authority_of(Lead)`;
- other: passed, and becomes Seized.

**Step (6)** reads the two judgement keys, J1 then J2.

- If J1 or J2 is `true`, the step is passed.
- Otherwise:
  - the first absent key opens by absence;
  - failing that, the first `unsure` key opens by judgement;
  - failing that, with both `false`, it decides `not_a_local_case_lead_authority_handles` / `supervisory_authority_of(Lead)`.

The step is written as disjoint clauses over the 4x4 value grid, with absent as a fourth value.

**Step (7)** reads `lead_authority_decision`:

| Value | Decides | AUTHORITY |
|---|---|---|
| absent | open | — |
| `decided_to_handle` | `local_case_handled_by_the_lead_under_article_60` | `supervisory_authority_of(Lead)` |
| `decided_not_to_handle` | `local_case_handled_by_the_informing_authority` | `supervisory_authority_of(Seized)` |
| `not_yet_decided` | `local_case_awaiting_the_lead_decision` | `no_authority_named` |

#### (e) `interlocutor_check` steps

**Steps (0) to (4)** are as in the lead query.

**Step (5)** reads `interlocutor_member_state`:

- absent: open;
- equal to Lead: decides `is_the_sole_interlocutor`;
- otherwise: decides `is_not_the_sole_interlocutor`.

In both decisions AUTHORITY is `supervisory_authority_of(Lead)`.

### 6.3 Verdict atoms of this slice

All the OUTCOME atoms of §1, and the status compounds of §1.

### 6.4 Shared predicates (kernel.clausal)

None are owned by this slice for sharing: it is the only slice. `kernel.clausal` stays the shared floor. It re-exports the `formalize_lib` imports and the result constructors only; no domain value lives there. `parameters.clausal` declares no `constant_value` (no numeric figure). It carries a comment that the three-week period is deliberately not declared.

### 6.5 Per-rule tests (seven modes)

**Unit.** One positive test per OUTCOME per query, plus:

- one `indeterminate` test per absent key per step;
- the judgement grid of step 6 (all 16 combinations);
- `needs_legal_review` with the correct Pairs, including a present `member_state_concerned` while the Art 55(2) key is `false`;

**Negative.** Each `test(..., fail)` is paired with a positive test over the same case.

**Counting.** `findall` with `length(_, 1)` on every query.

**Input-check.** Covers:

- duplicates, with equal and unequal values;
- unbound value;
- unbound key, and two distinct unbound keys;
- compound key holding a variable, which gives `[wrong_type(profile)]`;
- ground compound key `f(a)` and number key;
- partial list;
- EEA names (`norway`, `iceland`, `liechtenstein`);
- `supervisory_authority_of(france)` as a value.

**Properties.** Totality and determinism via `validate_props`, and citation completeness against the §3 atoms.

**Fixtures.** Each fixture's expected Result and Citations.

**What-if.** Changing `gdpr_applies` to `does_not_apply` gives `gdpr_does_not_apply` with `[]`.

## 7. Queries module (`queries.clausal`)

It hosts the facade-level queries: status, checklist and what_if. It calls only the slice's exported predicates and declares no domain facts.

## 8. Fixtures (`fixtures.clausal`)

One named profile per OUTCOME and per status form:

- **`lead_in_ireland`:** applies, false, met, ireland. Lead query gives `competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland))`.
- **`public_task_processing`:** applies, true, `member_state_concerned` france. Case query gives `article_55_2_applies` / `supervisory_authority_of(france)`; lead query gives `no_authority_named`.
- **`not_cross_border`**
- **`no_main_establishment`**
- **`scope_not_met`:** `does_not_apply`, which gives `[]`.
- **`seized_is_lead`**
- **`not_local`**
- **`local_lead_handles`**
- **`local_informing_handles`**
- **`local_awaiting`**
- **`sole_interlocutor_yes`** and **`sole_interlocutor_no`**
- **`judgement_unsure`:** J1 `unsure`, J2 `false`, decision `decided_to_handle`. Gives `needs_legal_review` on J1.
- **`missing_scope`:** gives `indeterminate([gdpr_applies])`.
- **`malformed`:** an unknown key plus a duplicate key.
