# SIGNATURE — eu/data_protection/gdpr_churches_and_religious_associations

## Public query surface

Three core predicates, each with one input and exactly one solution for every term it is given:
- `church_rules_continuation(PROFILE, RESULT, BASIS, CITATIONS)` — Art 91(1).
- `church_supervision(PROFILE, RESULT, BASIS, CITATIONS)` — Art 91(2), read after Art 91(1).
- `gdpr_churches_and_religious_associations_input_problems(PROFILE, PROBLEMS)`.

The package facade wraps the continuation query:
- `decide_gdpr_churches_and_religious_associations(PROFILE, gdpr_churches_and_religious_associations_verdict(STATUS, CITATIONS))`
- `gdpr_churches_and_religious_associations_status(PROFILE, STATUS)`

In both, STATUS is the RESULT of `church_rules_continuation`, unchanged.

Totality and determinism:
- Each predicate gives exactly one solution, with no cut, no if-then-else and no `once/1`.
- Claimed by the counting tests (`findall` + `length(_, 1)`) and by `validate_props` `prop_totality` and `prop_determinism` over the fixture generator.

Imported figures: none. The order has no threshold, period, amount or date. Article 99 and Chapter VI are excluded, and no statutory figure is declared anywhere.

## Verdict STATUS atoms (replace scaffold placeholders required / permitted / not_applicable)

Final atoms of `church_rules_continuation`:
- `church_rules_may_continue_to_apply`
- `church_rules_not_covered_by_article_91_1`

Final atoms of `church_supervision`:
- `article_91_2_not_engaged`
- `subject_to_independent_supervisory_authority`
- `specific_supervisory_authority_permitted`
- `specific_supervisory_authority_not_permitted`

Status compounds (never wrapped; the bare atom `indeterminate` is never written):
- `input_problems(PROBLEMS)` — PROBLEMS a non-empty list of `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`.
- `indeterminate([KEY])` — exactly one bare key atom.
- `needs_legal_review(open_textured(KEY, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on(PAIRS)])`
- `needs_legal_review(cross_reference_unresolved(cite(CITATION_KEY), cite(TARGET)), [resolution(cite(TARGET), not_attempted), inputs_relied_on(PAIRS)])`

Eligibility classes (query type #2; facade only, derived from STATUS):
- `eligible` — `church_rules_may_continue_to_apply`
- `ineligible` — `church_rules_not_covered_by_article_91_1`
- `indeterminate` — any status compound

The class atom lives in its own predicate, never beside an `indeterminate/1` compound in the same argument.

## Profile keys

An attribute list `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. Seven keys, in root_exports / input_contract order:

1. `body_is_church_or_religious_association_or_community` — crisp: `true` | `false`
2. `rules_applied_in_a_member_state` — crisp: `true` | `false`
3. `comprehensive_rules_relating_to_protection_with_regard_to_processing` — judgement: `true` | `false` | `unsure`
4. `rules_applied_at_entry_into_force_of_the_regulation` — outside fact: `attested(true|false, attestation(BY, AT, REASON, EVIDENCE))`
5. `rules_brought_into_line_with_the_regulation` — judgement: `true` | `false` | `unsure`
6. `supervisory_authority_is_specific` — crisp: `true` | `false`
7. `specific_authority_fulfils_chapter_vi_conditions` — outside fact: `attested(true|false, attestation(BY, AT, REASON, EVIDENCE))`

No numeric keys, no dates, no money. EVIDENCE is `url(URL, RETRIEVED_AT)`, `document(UPLOAD_ID, SHA256)` or `none`; it is never inspected beyond groundness. An absent key means not established.

## Citation-key atoms (canonical lexicon `_lexicon/citations.yaml`, from citation_vocabulary)

Provisions:
- `eu_reg_2016_679_art_91_1` — Regulation (EU) 2016/679 Art 91(1), unit `02016R0679-20160504#parag_091.001`
- `eu_reg_2016_679_art_91_2` — Regulation (EU) 2016/679 Art 91(2), unit `02016R0679-20160504#parag_091.002`

Outside-fact targets (entries of `outside_facts:`, used only inside `cite(TARGET)` of a `cross_reference_unresolved` referral):
- `rules_applied_at_entry_into_force_statement` — key `rules_applied_at_entry_into_force_of_the_regulation`, citation `eu_reg_2016_679_art_91_1`.
- `chapter_vi_conditions_statement` — key `specific_authority_fulfils_chapter_vi_conditions`, citation `eu_reg_2016_679_art_91_2`.

The article unit `art_091` (heading) is in the deferred set and gets no citation atom. No shortened citation atom is ever invented.

## Public predicates

- `church_rules_continuation(Profile, Result, Basis, Citations)`: THE LIMBS steps 0–5 for Art 91(1). Final answers cite `[cite(eu_reg_2016_679_art_91_1)]`. The positive answer's Basis is `[outside_fact(rules_applied_at_entry_into_force_of_the_regulation, Attested)]`. — Art 91(1)
- `church_supervision(Profile, Result, Basis, Citations)`: THE LIMBS steps 0–9. Final answers cite `[cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]`; Basis per steps 7/8/9; not engaged has `[]`. — Art 91(1), Art 91(2)
- `gdpr_churches_and_religious_associations_input_problems(Profile, Problems)`: the typed input check, one solution for every term. — input contract (no provision)
- `decide_gdpr_churches_and_religious_associations(Profile, Verdict)`: Verdict is `gdpr_churches_and_religious_associations_verdict(Status, Citations)`, with Status and Citations from `church_rules_continuation/4`. — Art 91(1)
- `gdpr_churches_and_religious_associations_status(Profile, Status)`: the Status alone, from `church_rules_continuation/4`. — Art 91(1)
- `gdpr_churches_and_religious_associations_eligibility(Profile, Eligibility)`: `eligible` | `ineligible` | `indeterminate`, derived from Status. — Art 91(1)
- `gdpr_churches_and_religious_associations_checklist(Profile, Checklist)`: five `item(RequirementId, Status, cite(eu_reg_2016_679_art_91_1))` items, one per Art 91(1) condition, in condition order. A malformed profile gives `[]`. Status is one of:
  - `met`
  - `unmet(stated_false)`
  - `unknown([Key])` — absent or unsure
  - `unmet(attested_false)` and `unknown([Key])` for the outside fact
  The checklist justifies; the verdict comes from the limbs. — Art 91(1)
- `gdpr_churches_and_religious_associations_what_if(Profile, Key, Value, Status)`: Status of the profile with `attribute(Key, Value)` set via `profile_set/3`. — Art 91(1)
- `gdpr_churches_and_religious_associations_supervision_what_if(Profile, Key, Value, Result)`: the same, through `church_supervision/4`. — Art 91(2)
- `gdpr_churches_and_religious_associations_fixture(FixtureId, Profile)`: named fixture profiles (fixtures.clausal).
- `gdpr_churches_and_religious_associations_fixture_expectation(FixtureId, Query, Result, Basis, Citations)`: expected answers per fixture. — Art 91(1)/(2)

Result constructors are exported, never called as queries:
`indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `resolution/2`, `inputs_relied_on/1`, `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Planned reuse (manifest `uses:`)

`formalize_lib`:
- `profile_get/3` and `profile_has/2` — the only profile reads after the input check.
- `profile_set/3` — what-if.
- `memberd/2` and `not_member/2` — deterministic membership over the value vector.
- `check_tri/4` — checklist items of crisp and judgement keys. P2 verifies that it maps `unsure` to `unknown`; if it does not, a local three-clause check replaces it for the judgement items.
- `eval_requirements/4` with closure `gdpr_churches_and_religious_associations_requirement` — checklist; no hand-rolled findall clone (R1).
- `item/3`, `unmet/1`, `unknown/1`, `attribute/2` — constructors.

`validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.

Not used, and why:
- `kit.query_combinators` `what_if/5`: its `override_key/4` works on dicts, not attribute lists; `profile_set/3` is used instead.
- `kit.compliance_lib`: the answers are dictated by THE LIMBS, not a modality lattice.
- `kit.deadline_lib`, `date_time`, `kit.rolling_window`, `country`, `currency_vocab`, `vat_category`: no dates, plans, countries or money.

The family backbone (`_common`) is not needed beyond `formalize_lib`.

## Layout across the package (unchanged file and module names)

- **kernel.clausal** — The shared floor. There is only one determination slice, so no domain predicate is shared and the kernel keeps only the scaffold floor (module header, constructor exports). The TODO placeholder is removed; no domain logic is added.
- **citations.clausal** — The citation_vocabulary facts for the two provision atoms and the two target atoms, each with its unit id and gloss.
- **parameters.clausal** — No statutory figure exists. The placeholder parameter is removed and the file records that no `constant_value` is declared (Art 99 and Chapter VI are excluded).
- **gdpr_churches_and_religious_associations.clausal** — The slice. See below.
- **queries.clausal** — Re-exports `church_rules_continuation/4`, `church_supervision/4` and `gdpr_churches_and_religious_associations_input_problems/2` from the slice. No logic.
- **fixtures.clausal** — Fixture profiles and expectations.
- **package facade** — The decide/status/eligibility/checklist/what_if wrappers listed above.

## Slice: gdpr_churches_and_religious_associations.clausal

### Statutory VALUE facts owned here (no thresholds, periods or tables exist)

Key-order facts:
- `gdpr_churches_and_religious_associations_contract_key(Position, Key)` — seven facts, positions 1–7 in root_exports order.
- `gdpr_churches_and_religious_associations_key_type(Key, Type)`, with Type one of `crisp`, `judgement`, `outside_fact`.
  - crisp: keys 1, 2, 6
  - judgement: keys 3, 5
  - outside_fact: keys 4, 7
- `gdpr_churches_and_religious_associations_outside_fact_entry(Key, CitationKey, Target)`:
  - `(rules_applied_at_entry_into_force_of_the_regulation, eu_reg_2016_679_art_91_1, rules_applied_at_entry_into_force_statement)`
  - `(specific_authority_fulfils_chapter_vi_conditions, eu_reg_2016_679_art_91_2, chapter_vi_conditions_statement)`

List facts:
- `gdpr_churches_and_religious_associations_article_91_1_conditions(Keys)` — the five keys 1, 2, 3, 4, 5, in that order.
- `gdpr_churches_and_religious_associations_self_stated_conditions(Keys)` — keys 1, 2, 3, 5, in that order.
- `gdpr_churches_and_religious_associations_judgement_keys(Keys)` — keys 3, 5, in that order.

Value-set facts:
- `gdpr_churches_and_religious_associations_crisp_value(true)`, `gdpr_churches_and_religious_associations_crisp_value(false)`.
- `gdpr_churches_and_religious_associations_judgement_value(V)` for `true`, `false`, `unsure`.

### Rules / requirements

**R0 — input check** (`gdpr_churches_and_religious_associations_input_problems/2`)
- Total and deterministic.
- Profile shape: a proper list of non-variable `attribute(_, _)` elements. Otherwise the result is `[wrong_type(profile)]`; an unbound profile, partial list, unbound element or foreign element gives the same.
- For each contract key in order, counted by term identity (`==`), never unification:
  - two or more occurrences give `duplicate_key(Key)`, and no value is read;
  - otherwise, if the value is not of its type, `wrong_type(Key)`.
- Type tests:
  - crisp: in `{true, false}`;
  - judgement: in `{true, false, unsure}`;
  - outside fact: `attested(V, attestation(B, A, R, E))` with V in `{true, false}` and B, A, R, E each ground.
  - An unbound value is `wrong_type`.
- Then `unknown_key(Key)` for each key not identical to a contract key. Keys are deduplicated by identity in first-occurrence order; this covers non-atoms and unbound variables, with the same variable counted once.

**R1 — value normalisation**, run only after PROBLEMS is `[]`
- `gdpr_churches_and_religious_associations_condition_value(Profile, Key, Normal)`, one solution.
- Normal is the value itself for crisp and judgement keys.
- Normal is V for `attested(V, _)`.
- Normal is `absent` when the key is not present, via `profile_has/2` negation-free clauses over the read.
- `gdpr_churches_and_religious_associations_condition_vector(Profile, Vector)` builds the five Art 91(1) values in order.

**R2 — a false condition decides** (Art 91(1)): `memberd(false, Vector)`.

**R3 — first absent self-stated key**
- `gdpr_churches_and_religious_associations_first_absent(Pairs, Key)` over the four self-stated keys.
- Mutually exclusive clauses: the head key is `absent`, or it is present and recursion continues.
- Guarded by `not_member(false, Vector)`.

**R4 — PAIRS builder**
- `gdpr_churches_and_religious_associations_pairs(Profile, AbsentOutsideFacts, Pairs)`.
- Takes the present judgement keys and the named absent outside fact(s), merged in root_exports order.

**R5 — continuation limbs, steps 0–5**
- One clause per step. Each final status is folded into the head (C17).
- Each clause is guarded so that exactly one step applies:
  - step 0: problems non-empty;
  - step 1: problems `[]` and a false condition;
  - step 2: no false, first absent self-stated key;
  - step 3: no false, none absent, entry-into-force fact `absent`;
  - step 4: entry-into-force fact true, first unsure judgement;
  - step 5: all five true.

**R6 — supervision limbs, steps 0–9**
- Steps 0, 1 and 2 as in continuation.
- Step 3: `supervisory_authority_is_specific` absent.
- Step 4: entry-into-force fact absent.
- Step 5: specific is true and the Chapter VI fact is absent.
- Step 6: the first unsure judgement.
- Steps 7/8/9: specific false; specific true with Chapter VI attested true; specific true with Chapter VI attested false.
- The Chapter VI fact is read only in steps 5, 8 and 9.

**R7 — checklist requirement**
- `gdpr_churches_and_religious_associations_requirement(RequirementId, Profile, Status, Citation)`, RequirementId first.
- Three exclusive clauses per condition: met / unmet / unknown.
- Every item carries `cite(eu_reg_2016_679_art_91_1)`.
- Evaluated through `eval_requirements/4`.

### Verdict atoms of this slice

All of them, listed above.

### Predicates shared with another slice

None. This is the only slice, so nothing moves to kernel.clausal.

### Per-rule tests (seven modes; v2 manifest)

1. **Unit per limb.** One fixture per step of each query:
   - continuation: 6 steps;
   - supervision: 10 steps.
   - Includes a false outside fact giving BASIS `[]`, and steps 7/8/9 with exact BASIS copies.
2. **Input check.**
   - Well-formed profile gives `[]`.
   - Each `wrong_type`: crisp `unsure`, judgement `maybe`, outside fact with an unbound attestation argument, and an unbound value.
   - `duplicate_key` with equal values; no `wrong_type` alongside it.
   - `unknown_key` for an atom, a number, the same variable twice (one problem), and two different variables (two problems).
   - Profile shapes: non-list, partial list, unbound element.
3. **Counting.** `findall` over every query and every fixture, with `length(_, 1)`. Includes profiles with several false conditions.
4. **Precedence.**
   - A false condition beats an absent or unsure key.
   - `supervisory_authority_is_specific` is named before the entry-into-force referral.
   - An absent outside fact is referred before an unsure judgement.
   - The entry-into-force referral comes before the Chapter VI referral.
5. **Irrelevance.**
   - Keys 6 and 7, absent or present and well formed, never change continuation.
   - Key 7 never changes supervision while key 6 is absent or false.
6. **Citations.** Exact sets per final answer; `[]` for statuses; `prop_citation_complete/3`; `bad_citation/1` finds nothing.
7. **Facade.**
   - decide/status/eligibility agree.
   - The checklist has five cited items.
   - what_if flips between `church_rules_not_covered_by_article_91_1` and `church_rules_may_continue_to_apply` by setting `rules_brought_into_line_with_the_regulation`.
   - Every negative test is paired with a positive test over the same case.
