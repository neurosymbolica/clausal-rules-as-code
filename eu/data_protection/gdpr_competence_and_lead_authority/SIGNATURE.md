# SIGNATURE — eu/data_protection/gdpr_competence_and_lead_authority

Drafter's reading, not a lawyer's. Not lawyer-reviewed. Not legal advice.

The package layout is kept as scaffolded:

`kernel -> citations -> parameters -> gdpr_competence_and_lead_authority -> queries -> fixtures -> package facade`

It has one determination slice, `gdpr_competence_and_lead_authority.clausal`. Predicate prefix: `gdpr_competence_and_lead_authority_`. Shape family: deontic.

## 1. Public query surface (summary)

The contract queries, each yielding exactly ONE solution for every input:

- `lead_authority_check(PROFILE, RESULT, CITATIONS)`
- `case_handling_check(PROFILE, RESULT, CITATIONS)`
- `interlocutor_check(PROFILE, RESULT, CITATIONS)`
- `gdpr_competence_and_lead_authority_input_problems(PROFILE, PROBLEMS)`

RESULT takes one of these forms:

- `competence_result(OUTCOME, AUTHORITY)`, with AUTHORITY either `no_authority_named` or `supervisory_authority_of(MEMBER_STATE)`;
- `indeterminate([KEY])`;
- `needs_legal_review(open_textured(KEY, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on(PAIRS)])`;
- `input_problems(PROBLEMS)`.

CITATIONS is a list of `cite(KEY)`. It is `[]` for every status answer and for `gdpr_does_not_apply`.

The scaffold facade is kept:

- `decide_gdpr_competence_and_lead_authority(PROFILE, gdpr_competence_and_lead_authority_verdict(STATUS, CITATIONS))`
- `gdpr_competence_and_lead_authority_status(PROFILE, STATUS)`
- `gdpr_competence_and_lead_authority_checklist(PROFILE, CHECKLIST)`
- `gdpr_competence_and_lead_authority_what_if(PROFILE, KEY, VALUE, RESULT)`
- the fixtures

The facade is built on `lead_authority_check/3`, which is the status determination.

Totality and determinism: every query has one clause route per disjoint ladder state. There is no cut, no `->` and no `*->`. Ground outcomes are folded into clause heads (C17). There are no imported figures and no `constant_value` declarations, because the order counts no period (Q10).

## 2. Verdict STATUS atoms (replacing `required / permitted / not_applicable`)

STATUS of the facade is the OUTCOME atom of `lead_authority_check`, or the status compound passed through unchanged.

OUTCOME atoms (bare), per query:

- **`lead_authority_check`**:
  - `gdpr_does_not_apply`
  - `article_55_2_applies`
  - `no_lead_processing_not_cross_border`
  - `no_lead_main_or_single_establishment_not_identified`
  - `lead_authority_of_the_main_or_single_establishment`
- **`case_handling_check`**:
  - `gdpr_does_not_apply`
  - `article_55_2_applies`
  - `no_lead_processing_not_cross_border`
  - `no_lead_main_or_single_establishment_not_identified`
  - `seized_authority_is_the_lead`
  - `not_a_local_case_lead_authority_handles`
  - `local_case_handled_by_the_lead_under_article_60`
  - `local_case_handled_by_the_informing_authority`
  - `local_case_awaiting_the_lead_decision`
- **`interlocutor_check`**:
  - `gdpr_does_not_apply`
  - `article_55_2_applies`
  - `no_lead_processing_not_cross_border`
  - `no_lead_main_or_single_establishment_not_identified`
  - `is_the_sole_interlocutor`
  - `is_not_the_sole_interlocutor`

AUTHORITY: `no_authority_named` | `supervisory_authority_of(M)`.

Status compounds (never the bare atom `indeterminate`):

- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on(PAIRS)])`
- `input_problems(PROBLEMS)`

PROBLEMS items: `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`, `wrong_type(profile)`.

Result constructors (exported, never called as queries): `competence_result/2`, `supervisory_authority_of/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

Checklist decision labels for `assess/6`: `labels(lead_authority_named, lead_authority_open, no_lead_authority_named)`.

## 3. Profile keys (root_exports and input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`. Every key is optional. An absent key is never a problem and never defaults.

| # | Key | Type | Values |
|---|---|---|---|
| 1 | `gdpr_applies` | enumeration `scope_answer` | `applies`, `does_not_apply` |
| 2 | `processing_by_body_acting_on_article_6_1_c_or_e` | crisp `boolean` | `true`, `false` |
| 3 | `member_state_concerned` | enumeration `member_state` | 27 Member State atoms |
| 4 | `cross_border_processing` | enumeration `cross_border_answer` | `met`, `not_met` |
| 5 | `main_or_single_establishment_member_state` | enumeration `establishment_state` | 27 atoms + `no_main_or_single_establishment_identified` |
| 6 | `seized_authority_member_state` | enumeration `member_state` | 27 atoms |
| 7 | `subject_matter_relates_only_to_establishment_in_seized_member_state` | `judgement` | `true`, `false`, `unsure` |
| 8 | `substantially_affects_data_subjects_only_in_seized_member_state` | `judgement` | `true`, `false`, `unsure` |
| 9 | `lead_authority_decision` | enumeration `lead_decision` | `decided_to_handle`, `decided_not_to_handle`, `not_yet_decided` |
| 10 | `interlocutor_member_state` | enumeration `member_state` | 27 atoms |

No key is numeric and no key is a date, so there are no unit suffixes or `date(...)` terms.

Member State atoms: austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden.

Keys each query reads:

- lead: 1, 2, 4, 5
- case: 1 to 9
- interlocutor: 1, 2, 4, 5, 10

## 4. Citation-key atoms (canonical lexicon scheme; never shortened)

| Atom | Unit | Load-bearing in |
|---|---|---|
| `eu_reg_2016_679_art_55_1` | 02016R0679-20160504#parag_055.001 | no_lead_processing_not_cross_border (all three queries) |
| `eu_reg_2016_679_art_55_2` | #parag_055.002 | article_55_2_applies |
| `eu_reg_2016_679_art_55_3` | #parag_055.003 | quoted only (deferred; never emitted) |
| `eu_reg_2016_679_art_56_1` | #parag_056.001 | lead outcomes; case no-lead, seized-is-lead and not-local outcomes |
| `eu_reg_2016_679_art_56_2` | #parag_056.002 | local-case outcomes; the referral citation of both judgement keys |
| `eu_reg_2016_679_art_56_3` | #parag_056.003 | all three local-case outcomes |
| `eu_reg_2016_679_art_56_4` | #parag_056.004 | local_case_handled_by_the_lead_under_article_60 |
| `eu_reg_2016_679_art_56_5` | #parag_056.005 | local_case_handled_by_the_informing_authority |
| `eu_reg_2016_679_art_56_6` | #parag_056.006 | every interlocutor_check final answer except gdpr_does_not_apply and article_55_2_applies |

`citations.clausal` holds one `citation(Atom, Instrument, Unit, VerbatimText)` fact per atom, with the pinned text verbatim. CITATIONS lists are set-like: each atom is written once.

## 5. Public predicates (one line each)

- `lead_authority_check(Profile, Result, Citations)`: names the lead supervisory authority, or why none is named. Status determination (#3). Cites Art 56(1), with Art 55(1) and Art 55(2) per OUTCOME.
- `case_handling_check(Profile, Result, Citations)`: names the authority that handles one complaint or possible infringement before the seized authority. Compliance check (#13): may this authority handle this case. Cites Art 55(2) and Arts 56(1) to 56(5) per OUTCOME.
- `interlocutor_check(Profile, Result, Citations)`: says whether the authority of `interlocutor_member_state` is the sole interlocutor. Compliance check (#13). Cites Art 56(6), with Art 55(1) and Art 55(2) per OUTCOME.
- `gdpr_competence_and_lead_authority_input_problems(Profile, Problems)`: the typed input check, total and deterministic. It has no citation (input check).
- `decide_gdpr_competence_and_lead_authority(Profile, Verdict)`: the facade. It gives `gdpr_competence_and_lead_authority_verdict(Status, Citations)`, where Status is the OUTCOME atom of `lead_authority_check` or its status compound, and Citations are its CITATIONS. Cites Art 56(1).
- `gdpr_competence_and_lead_authority_status(Profile, Status)`: projects the Status of the facade verdict. Status determination (#3). Cites Art 56(1).
- `gdpr_competence_and_lead_authority_checklist(Profile, Checklist)`: the justification (#7). It uses `assess/6` over the requirement rows `scope_applies`, `article_55_2_not_engaged`, `processing_is_cross_border` and `main_or_single_establishment_in_member_state`. Each row is `item(Id, Status, cite(...))`, with Status `met`, `unmet(Reason)` or `unknown([Key])`. Met items also carry a cite.
  - `scope_applies`: cite `eu_reg_2016_679_art_55_1`.
  - `article_55_2_not_engaged`: cite `eu_reg_2016_679_art_55_2`.
  - The other two rows: cite `eu_reg_2016_679_art_56_1`.
  - The checklist returns `assessment(Profile, Decision, Items)`, using the labels in section 2.
- `gdpr_competence_and_lead_authority_what_if(Profile, Key, Value, Result)`: a counterfactual. It calls `what_if/5` of `kit/query_combinators` with the Decide closure `gdpr_competence_and_lead_authority_lead_result` (arity 2: Profile, Result; a local wrapper over `lead_authority_check/3` that projects RESULT). Cites per `lead_authority_check`.
- `gdpr_competence_and_lead_authority_fixture(Name, Profile)` and `gdpr_competence_and_lead_authority_fixture_expected(Name, Query, Result, Citations)`: named fixtures, at least one per OUTCOME of each query, plus every status kind. No citation.

## 6. Planned reuse (manifest `uses:`)

- **`formalize_lib`**:
  - `profile_get/3`, `profile_has/2` and `profile_lacks/2` for ladder reads. These are safe only after the input check guarantees a well-formed attribute list with no duplicates.
  - `assess/6`, `item/3`, `unknown/1`, `unmet/1` and `labels/3` for the checklist. No hand-rolled `eval_requirements` (R1).
  - `not_member/2` where unification is safe (ground atoms only).
  - Vocabulary atom `met`.
- **`kit/query_combinators`**: `what_if/5` (and `override_key/4` through it) for the what_if facade.
- **`validate_props`** (tests only):
  - `run_props/1`
  - `prop_totality/3`
  - `prop_determinism/3`
  - `prop_citation_complete/3`
  - `prop_missing_key_coverage/3`
  - `bad_citation/1`
- **Not used, with reasons**:
  - `check_tri/4`: judgements are read in a fixed disjunctive order with first-absent and first-unsure precedence, and that does not fit Kleene `or`. The ladder classifies each judgement value with its own disjoint clauses; no Kleene clone is written (C15).
  - `kit/compliance_lib`: the order allocates competence and states no modality lattice.
  - `kit/deadline_lib` and `library(datetime)`: no period is counted.
  - `country`: it uses alpha-3 atoms, and the contract fixes full names.
  - The other kit modules: no money, no planning, no windows.
- **Identity-based helpers**: `formalize_lib` `memberd/2` unifies, so the input check uses a local helper, `gdpr_competence_and_lead_authority_identical_member(Element, List)`, which compares with `==`. It is needed because keys may be unbound variables. It is noted in NOTES as recurring across orders' input checks.

## 7. Slice — `gdpr_competence_and_lead_authority.clausal`

### 7.1 Value facts owned by this slice

The slice holds no numeric thresholds. The three-week period of Art 56(3) is deliberately not declared, because it is not counted (Q10). Declaring an unread `constant_value` would be dead.

It holds the following vocabulary tables as facts:

- `gdpr_competence_and_lead_authority_member_state(M)`: 27 facts.
- `gdpr_competence_and_lead_authority_contract_key(Key, Type)`: 10 facts, in key order:
  - `scope_answer`
  - `boolean`
  - `member_state`
  - `cross_border_answer`
  - `establishment_state`
  - `member_state`
  - `judgement`
  - `judgement`
  - `lead_decision`
  - `member_state`
- `gdpr_competence_and_lead_authority_type_value(Type, Atom)`, one fact per allowed atom:
  - `scope_answer`: applies, does_not_apply.
  - `boolean`: true, false.
  - `judgement`: true, false, unsure.
  - `cross_border_answer`: met, not_met.
  - `lead_decision`: decided_to_handle, decided_not_to_handle, not_yet_decided.
  - `member_state` and `establishment_state`: derived from the 27 Member State facts; `establishment_state` adds `no_main_or_single_establishment_identified`.
- Final-citation tables `gdpr_competence_and_lead_authority_final_citations(Query, Outcome, Citations)`, one fact per (query, OUTCOME), exactly as THE LIMBS list them:
  - **lead_authority_check**:
    - gdpr_does_not_apply: `[]`
    - article_55_2_applies: `[cite(eu_reg_2016_679_art_55_2)]`
    - no_lead_processing_not_cross_border: `[cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]`
    - no_lead_main_or_single_establishment_not_identified: `[cite(eu_reg_2016_679_art_56_1)]`
    - lead_authority_of_the_main_or_single_establishment: `[cite(eu_reg_2016_679_art_56_1)]`
  - **case_handling_check**:
    - The same first four as lead_authority_check.
    - seized_authority_is_the_lead: `[cite(eu_reg_2016_679_art_56_1)]`
    - not_a_local_case_lead_authority_handles: `[56_1, 56_2]`
    - local_case_handled_by_the_lead_under_article_60: `[56_2, 56_3, 56_4]`
    - local_case_handled_by_the_informing_authority: `[56_2, 56_3, 56_5]`
    - local_case_awaiting_the_lead_decision: `[56_2, 56_3]`
  - **interlocutor_check**:
    - gdpr_does_not_apply: `[]`
    - article_55_2_applies: `[55_2]`
    - no_lead_processing_not_cross_border: `[55_1, 56_6]`
    - no_lead_main_or_single_establishment_not_identified: `[56_6]`
    - is_the_sole_interlocutor: `[56_6]`
    - is_not_the_sole_interlocutor: `[56_6]`
  - Each number is the full `cite(eu_reg_2016_679_art_NN_P)` atom in code.
- The referral citation `gdpr_competence_and_lead_authority_referral_citation(Key, cite(eu_reg_2016_679_art_56_2))` for both judgement keys.

### 7.2 Rules / requirements

**R0 Input check** (`gdpr_competence_and_lead_authority_input_problems/2`). It is total, has exactly one solution, and never raises.

- **(a) Shape.** `attribute_list/1` recursion:
  - Clause `[]`: `nonvar(L), L == []`.
  - Clause cons: `nonvar(L), L = [E|T], nonvar(E), E = attribute(K, _)`, then the key-shape check, then recursion on T.
  - The key-shape check accepts a key that is `var(K)`, or atomic, or a `ground(K)` compound. A non-ground compound key fails the shape.
  - The head of the element is matched only after `nonvar`, so nothing in the input is bound.
- **(b) Shape failure.** `\+ attribute_list(P)` gives `[wrong_type(profile)]`. This route is disjoint from (c) by the same test.
- **(c) Contract keys.** For each contract key in key order, count items with key `==` that atom.
  - Count 0 gives nothing.
  - Count 2 or more gives `duplicate_key(Key)`; values are never read.
  - Count 1: `wrong_type(Key)` unless `ground(V), atom(V)` and V is an allowed atom of its type. `ground` is checked before the table lookup, so no binding happens.
- **(d) Keys outside the contract.** Scan the items in order. A key that is `var`, or not identical to any contract atom, is collected if not already collected (identity by `==`). The result is `unknown_key(K)` with K as given, and its value is never checked.
- **(e) Result.** PROBLEMS is (c) followed by (d). It is `[]` when both are empty.

**Ladder skeleton (shared by all three queries, local to this slice).**

- Route 0: problems non-empty gives `input_problems(P)` and `[]`. Otherwise (problems `[]`) the ladder runs. The two routes are disjoint on `P == []` versus `P \== []`, decided by two clauses.
- Each step predicate classifies the profile into exactly one of `passed(Carry)`, `decides(Outcome, Authority)`, `open_absent(Key)` and `open_judgement(Key)`. It does this with disjoint clauses on `profile_lacks/2` and on the value from `profile_get/3`, with outcome constants in the heads.
- The walk carries `Remembered`: either `none` or `judgement(Key)`.
  - `decides` with `none` gives the final answer, with citations from the table.
  - `decides` with `judgement(K)` gives `needs_legal_review(open_textured(K, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on(Pairs)])` and `[]`.
  - `open_absent(K)` gives `indeterminate([K])` and `[]`.

**R1 Scope step** (all queries; reading (3)): absent opens on `gdpr_applies`; `does_not_apply` decides `gdpr_does_not_apply` with `no_authority_named`; `applies` passes.

**R2 Art 55(2) step** (reading (4)):

- Absent: open on `processing_by_body_acting_on_article_6_1_c_or_e`.
- `false`: passed.
- `true` in lead and interlocutor: decides `article_55_2_applies` with `no_authority_named`.
- `true` in case: reads `member_state_concerned`. Absent opens on it; M decides `article_55_2_applies` with `supervisory_authority_of(M)`.

**R3 Cross-border step** (reading (5)): absent opens on `cross_border_processing`; `not_met` decides `no_lead_processing_not_cross_border` with `no_authority_named`; `met` passes.

**R4 Establishment step** (reading (6)):

- Absent: opens on `main_or_single_establishment_member_state`.
- `no_main_or_single_establishment_identified`: decides `no_lead_main_or_single_establishment_not_identified` with `no_authority_named`.
- A Member State atom: passes, carrying LeadMemberState.

**R5 lead**: decides `lead_authority_of_the_main_or_single_establishment` with `supervisory_authority_of(LeadMemberState)`.

**R5 case** (reading (8)):

- Absent: opens on `seized_authority_member_state`.
- Equal to the lead (`==`): decides `seized_authority_is_the_lead` with the lead.
- Different (`\==`): passes, carrying SeizedMemberState.

**R6 case local-case step** (reading (9)). Write S for the first judgement and E for the second. One step predicate has these disjoint clauses:

1. S true: passed.
2. S not true, E true: passed.
3. Neither true, S absent: open_absent(S).
4. Neither true, S present, E absent: open_absent(E).
5. Both present, neither true, S unsure: open_judgement(S).
6. Both present, neither true, S false, E unsure: open_judgement(E).
7. Both false: decides `not_a_local_case_lead_authority_handles` with the lead.

In these clauses, "not true" means absent, false or unsure.

**R7 case decision step** (reading (10)):

- Absent: opens on `lead_authority_decision`.
- `decided_to_handle`: decides `local_case_handled_by_the_lead_under_article_60` with the lead.
- `decided_not_to_handle`: decides `local_case_handled_by_the_informing_authority` with `supervisory_authority_of(SeizedMemberState)`.
- `not_yet_decided`: decides `local_case_awaiting_the_lead_decision` with `no_authority_named`.

**R5 interlocutor** (reading (11)):

- Absent: opens on `interlocutor_member_state`.
- `==` the lead: decides `is_the_sole_interlocutor`.
- `\==` the lead: decides `is_not_the_sole_interlocutor`.
- In both decided cases AUTHORITY is `supervisory_authority_of(LeadMemberState)`.

**PAIRS** (THE PAIRS RULE): for the query's read-key list, in root_exports order, give `Key-Value` for each PRESENT key. Absent keys give no pair. Only `case_handling_check` can refer.


| Row | Fires on | `inputs` (keys present in every profile where the row fires) |
|---|---|---|
| open_textured S | `subject_matter_relates_only_to_establishment_in_seized_member_state` | `gdpr_applies`, `processing_by_body_acting_on_article_6_1_c_or_e`, `cross_border_processing`, `main_or_single_establishment_member_state`, `seized_authority_member_state`, both judgement keys, `lead_authority_decision` |
| open_textured E | `substantially_affects_data_subjects_only_in_seized_member_state` | the same eight keys |

Both rows cite `eu_reg_2016_679_art_56_2`. `member_state_concerned` is carried in PAIRS when present, but is not a minimum input.

### 7.3 Verdict atoms of this slice

All OUTCOME atoms, AUTHORITY forms, status compounds and checklist labels of section 2. The slice owns all of them; there is no other slice.

### 7.4 Predicates shared with another slice (kernel.clausal)

None. This is the only determination slice, so no domain predicate moves into `kernel.clausal`. The kernel keeps its scaffold floor (module header, the shared `attribute/2` profile convention and the formalize_lib re-imports) unchanged.

The following files have these roles:

- `parameters.clausal` declares no figure, because the order has no numeric statutory value.
- `queries.clausal` holds the facade predicates of section 5.
- `fixtures.clausal` holds the fixtures.

### 7.5 Tests (per rule, seven modes)

Tests use `findall` plus `length(_, 1)` for every query (counting).

**Positive tests per OUTCOME of each query:**

- Interlocutor no-lead outcomes use the Art 56(6) citations.
- seized equal to lead.
- local case through either judgement, with the other absent or unsure.

**Indeterminate tests, for each key in ladder order:**

- A key behind an absent key is not named; for example, with `processing_by_body_acting_on_article_6_1_c_or_e` absent, `member_state_concerned` is never named.

**Referral tests:** S unsure; S false with E unsure; both unsure (refers on S). Each referral test checks the exact PAIRS order.

**Input-check tests:**

- duplicates, equal and unequal, giving no wrong_type for that key.
- wrong_type for each type, including EEA names, `supervisory_authority_of(...)` and status compounds.
- an unbound value.
- unknown keys: number, string, variable, two distinct variables, the same variable twice.
- a compound key holding a variable, which gives `[wrong_type(profile)]`.
- non-list, partial list, unbound profile, unbound element.

Every `fail` test is paired with a positive test over the same case.

**Property runs:** `validate_props` totality, determinism and citation completeness over a generator of profiles.
