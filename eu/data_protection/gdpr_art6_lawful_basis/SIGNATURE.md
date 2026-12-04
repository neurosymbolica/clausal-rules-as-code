# SIGNATURE — eu/data_protection/gdpr_art6_lawful_basis

## Public query surface

The order has three called-contract predicates:
- `lawful_basis_status(Profile, Result, Basis, Citations)` for GDPR Art 6(1)
- `purpose_compatibility(Profile, Result, Basis, Citations)` for GDPR Art 6(4)
- `gdpr_art6_lawful_basis_input_problems(Profile, Problems)`

They are wrapped by the scaffold facade:
- `decide_gdpr_art6_lawful_basis(Profile, gdpr_art6_lawful_basis_verdict(Result, Citations))`
- `gdpr_art6_lawful_basis_status(Profile, Result)`
- `gdpr_art6_lawful_basis_checklist(Profile, Checklist)`
- `gdpr_art6_lawful_basis_what_if(Profile, Key, Value, Result)`
- the fixtures

Totality and determinism hold for every query and every term:
- Every query yields EXACTLY ONE solution for every term, and no answer is provable twice.
- The input check never fails and never raises.
- Each step is a separate clause guarded to be disjoint from all earlier steps.

The code uses no cut, no `->` and no `*->`. `once/1` appears only as a guarded defeater check, which is cut-free. The order has no date argument and answers under consolidated text 02016R0679-20160504. It has no numeric statutory figure: there is no `constant_value`, and the Art 8 ages are deferred.

## Verdict STATUS atoms

These replace the placeholders `required`, `permitted` and `not_applicable`.

- `lawful_basis_status/4` final answers: `eligible`, `ineligible`.
- `purpose_compatibility/4` final answers: `purpose_compatible`, `purpose_not_compatible`, `compatibility_test_not_engaged`, `compatibility_not_ascertained`.
- Status compounds, shared by both queries, with result constructors that are never queries:
  - `input_problems(Problems)`, where Problems holds `duplicate_key(Key)`, `wrong_type(Key)` and `unknown_key(Key)` terms.
  - `indeterminate([Key])`, with exactly one bare key. The bare atom `indeterminate` is never written.
  - `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`.
  - `needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on([Key-absent])])`.
- BASIS items: `outside_fact(Key, Attested)` and `flagged(Key, Attested)`.
- CITATIONS items: `cite(CitationAtom)`.
- Other atoms: `not_attempted` and `absent`, the latter as a PAIRS value only.

`true` and `false` are never in verdict_vocabulary or root_exports.

## Profile keys

The profile has twenty keys, in root_exports and input_contract order. The profile is `[attribute(Key, Value), ...]`, read only with `profile_get/3`. No key is numeric and no key is a date.

| # | Key | Kind | Values |
|---|---|---|---|
| 1 | `basis_claimed` | enumeration | `consent`, `contract`, `legal_obligation`, `vital_interests`, `public_interest_task`, `legitimate_interests` |
| 2 | `consent_given_and_conditions_met` | outside fact | `attested(true\|false, attestation(By, At, Reason, Evidence))` |
| 3 | `contract_necessary` | judgement | `true`, `false`, `unsure` |
| 4 | `legal_obligation_necessary` | judgement | `true`, `false`, `unsure` |
| 5 | `legal_obligation_laid_down_by_law` | outside fact | attested |
| 6 | `vital_interests_necessary` | judgement | `true`, `false`, `unsure` |
| 7 | `public_interest_task_necessary` | judgement | `true`, `false`, `unsure` |
| 8 | `public_interest_task_laid_down_by_law` | outside fact | attested |
| 9 | `processing_by_public_authority_in_its_tasks` | crisp | `true`, `false` |
| 10 | `legitimate_interests_pursued` | judgement | `true`, `false`, `unsure` |
| 11 | `interests_overridden` | judgement | `true`, `false`, `unsure` |
| 12 | `child_data_subject` | outside fact (flag only) | attested |
| 13 | `special_category` | outside fact (flag only) | attested |
| 14 | `new_purpose_processing` | crisp | `true`, `false` |
| 15 | `compatible_purpose` | judgement | `true`, `false`, `unsure` |
| 16 | `link_between_purposes_taken_into_account` | crisp, OPTIONAL | `true`, `false` |
| 17 | `collection_context_taken_into_account` | crisp, OPTIONAL | `true`, `false` |
| 18 | `nature_of_data_taken_into_account` | crisp, OPTIONAL | `true`, `false` |
| 19 | `possible_consequences_taken_into_account` | crisp, OPTIONAL | `true`, `false` |
| 20 | `appropriate_safeguards_taken_into_account` | crisp, OPTIONAL | `true`, `false` |

Outside-fact targets:
- `consent_basis_statement`
- `legal_obligation_law_statement`
- `public_interest_task_law_statement`
- `child_data_subject_statement`
- `special_category_statement`

Targets are not citation atoms.

## Citation-key atoms

These follow the canonical lexicon scheme. Shortened atoms are never invented.

Load-bearing citations, which can be emitted:
- `eu_reg_2016_679_art_6_1`
- `eu_reg_2016_679_art_6_1_a`
- `eu_reg_2016_679_art_6_1_b`
- `eu_reg_2016_679_art_6_1_c`
- `eu_reg_2016_679_art_6_1_d`
- `eu_reg_2016_679_art_6_1_e`
- `eu_reg_2016_679_art_6_1_f`
- `eu_reg_2016_679_art_6_1_second_subpara`, kept verbatim from the lexicon with a `% lint:` pragma for the `subpara` segment
- `eu_reg_2016_679_art_6_3`
- `eu_reg_2016_679_art_6_4`
- `eu_reg_2016_679_art_6_4_a`
- `eu_reg_2016_679_art_6_4_b`
- `eu_reg_2016_679_art_6_4_c`
- `eu_reg_2016_679_art_6_4_d`
- `eu_reg_2016_679_art_6_4_e`
- `eu_reg_2016_679_art_9_1`, which is the citation of `special_category` and is never emitted in CITATIONS

Pinned but deferred units are recorded in `citations.clausal` with their unit ids and verbatim text. They are never emitted:
- `eu_reg_2016_679_art_6_2`
- `eu_reg_2016_679_art_6_3_a`
- `eu_reg_2016_679_art_6_3_b`
- `eu_reg_2016_679_art_4_11`
- `eu_reg_2016_679_art_7_1` to `eu_reg_2016_679_art_7_4`
- `eu_reg_2016_679_art_8_1` to `eu_reg_2016_679_art_8_3`

Each is spelled as the lexicon spells it.

## Public predicates

- `lawful_basis_status(Profile, Result, Basis, Citations)`: the Art 6(1) lawful basis, run as steps (0) to (6) of THE LIMBS. Cites GDPR Art 6(1) and (a) to (f), Art 6(3) and the last subparagraph of Art 6(1).
- `purpose_compatibility(Profile, Result, Basis, Citations)`: the Art 6(4) compatibility test, run as steps (0) and (7) to (9). Basis is always `[]`. Cites GDPR Art 6(4) and (a) to (e).
- `gdpr_art6_lawful_basis_input_problems(Profile, Problems)`: the typed input-contract check. It yields one solution and never raises. Cites GDPR Art 6 (the contract).
- `decide_gdpr_art6_lawful_basis(Profile, Verdict)`: Verdict is `gdpr_art6_lawful_basis_verdict(Result, Citations)` from `lawful_basis_status/4`. Cites GDPR Art 6(1).
- `gdpr_art6_lawful_basis_status(Profile, Result)`: the Result of `lawful_basis_status/4` alone, as a classification. Cites GDPR Art 6(1).
- `gdpr_art6_lawful_basis_checklist(Profile, Checklist)`: a justification checklist with one `item(WayId, Status, cite(PointCitation))` per considered way.
  - WayId runs from `way_a` to `way_f`.
  - Status is `met`, `unmet(way_fails)` or `unknown(UnresolvedKeys)`, with keys in root_exports order.
  - On input problems the checklist is `[item(input_check, unmet(input_problems(Problems)), cite(eu_reg_2016_679_art_6_1))]`.
  - Cites GDPR Art 6(1)(a) to (f).
- `gdpr_art6_lawful_basis_what_if(Profile, Key, Value, Result)`: overrides Key with Value, then re-runs `gdpr_art6_lawful_basis_status/2`. Uses the kit `what_if/5` with the closure `gdpr_art6_lawful_basis_status`. Cites GDPR Art 6(1).
- `gdpr_art6_lawful_basis_fixture(Name, Profile)` and `gdpr_art6_lawful_basis_fixture_expected(Name, Query, Result, Basis, Citations)`: the fixture cases.

There is at least one fixture per step, (0) through (9). Coverage includes:
- step (3b) against a missing key of a non-one-step way;
- `basis_claimed` restriction;
- the (f) defeater;
- the child flag in PAIRS and in BASIS;
- the special-category flag;
- unbound keys, values and profile;
- duplicate keys;
- each false factor key;
- absent factor keys.

## Result constructors (exported data terms, never called as queries)

These are the term shapes of the called contract; each is written bare, never wrapped or quoted.

- `provenance(Clause, Citations)`: an optional, unscored item that may follow `inputs_relied_on(Pairs)` in the CONTEXT list of `needs_legal_review/2` (never inside PAIRS); Clause names the deciding step and Citations is a list of `cite(Key)` terms. Cites GDPR Art 6(1) (`eu_reg_2016_679_art_6_1`), or Art 6(4) (`eu_reg_2016_679_art_6_4`) for `purpose_compatibility/4`.
- `url(Url, RetrievedAt)`: one EVIDENCE form a host may supply as the fourth argument of `attestation(By, At, Reason, Evidence)` in an outside fact; copied unchanged into BASIS and never inspected beyond the unbound-variable test. Cites the citation of the outside fact that carries it (for example `eu_reg_2016_679_art_6_1_a` or `eu_reg_2016_679_art_6_3`).
- `document(UploadId, Sha256)`: the other EVIDENCE form a host may supply in `attestation(By, At, Reason, Evidence)`; copied unchanged into BASIS and never inspected beyond the unbound-variable test. Cites the citation of the outside fact that carries it (for example `eu_reg_2016_679_art_6_1_a` or `eu_reg_2016_679_art_6_3`).
- `attested(Value, Attestation)` and `attestation(By, At, Reason, Evidence)`: the wrapper of an outside fact (ruling 2); Value is `true` or `false`. Cites the outside fact's citation.
- `outside_fact(Key, Attested)` and `flagged(Key, Attested)`: BASIS items. Cites GDPR Art 6(1) and, for `flagged(special_category, ...)`, Art 9(1).
- `indeterminate(MissingKeys)`, `needs_legal_review(Reason, Context)`, `open_textured(Key, Citation)`, `cross_reference_unresolved(Citation, Target)`, `resolution(Target, Status)`, `inputs_relied_on(Pairs)`: the not-final statuses of THE STATUSES. Cites GDPR Art 6(1) or Art 6(4).
- `input_problems(Problems)`, `unknown_key(Key)`, `wrong_type(Key)`, `duplicate_key(Key)`: THE INPUT CHECK. Cites GDPR Art 6 (the contract).

## Planned reuse (manifest `uses:`)

- From `formalize_lib`:
  - profile access: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`;
  - defeater and list helpers: `not_defeated/3`, `not_member/2`, `memberd/2`;
  - constructors: `item/3`, `attribute/2`, `unknown/1`, `unmet/1`.

  `check_tri/4` is NOT used, because the statuses here are the contract's own compounds and not the kit's met/unknown statuses. The ways are read by value directly, so it is not reinvented either.
- From `kit/query_combinators`: `what_if/5`, for the facade what-if.
- From `validate_props`, in tests: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- No family-backbone (`_common`) predicate is needed. `assess/6` is not used for the verdict, because THE LIMBS fix a precedence that assess/6 does not express.
- The local attested-type test is noted in NOTES.md as likely to recur.

## Module layout (unchanged)

The layout runs `kernel` -> `citations` -> `parameters` -> `gdpr_art6_lawful_basis` -> `queries` -> `fixtures` -> package facade.

- `kernel.clausal`: the shared floor.
  - `contract_key_order/1` holds the twenty keys in order.
  - `key_kind(Key, Kind)` gives the kind: judgement, crisp, optional_crisp, outside_fact or enumeration.
  - `enumeration_value(basis_claimed, Atom)` lists the six enumeration atoms.
  - The input check `gdpr_art6_lawful_basis_input_problems/2` is here because both queries, the facade checklist and the what-if read it.
- `citations.clausal`: citation atoms, unit ids and verbatim pins, plus `outside_fact_entry(Key, Citation, Target)`.
- `parameters.clausal`: the text pin only, `text_version(eu_reg_2016_679, '02016R0679-20160504')`. It holds no figures.
- `queries.clausal`: re-exports the three called-contract predicates.
- Package facade: the five facade predicates.

## Slice: gdpr_art6_lawful_basis.clausal

### VALUE facts owned here

The slice has no numeric thresholds. It owns these table facts:

- `way_requirement(WayId, Key, NeededValue)`:
  - `way_a`: `consent_given_and_conditions_met` needs `attested_true`.
  - `way_b`: `contract_necessary` needs `true`.
  - `way_c`: `legal_obligation_necessary` needs `true`; `legal_obligation_laid_down_by_law` needs `attested_true`.
  - `way_d`: `vital_interests_necessary` needs `true`.
  - `way_e`: `public_interest_task_necessary` needs `true`; `public_interest_task_laid_down_by_law` needs `attested_true`.
  - `way_f`: `processing_by_public_authority_in_its_tasks` needs `false`; `legitimate_interests_pursued` needs `true`; `interests_overridden` needs `false`.
- `claimed_way(BasisAtom, WayId)`: consent→`way_a`, contract→`way_b`, legal_obligation→`way_c`, vital_interests→`way_d`, public_interest_task→`way_e`, legitimate_interests→`way_f`.
- `way_holds_citations(WayId, List)`:
  - `way_a`: `[cite(eu_reg_2016_679_art_6_1_a)]`
  - `way_b`: `[cite(eu_reg_2016_679_art_6_1_b)]`
  - `way_c`: `[cite(eu_reg_2016_679_art_6_1_c), cite(eu_reg_2016_679_art_6_3)]`
  - `way_d`: `[cite(eu_reg_2016_679_art_6_1_d)]`
  - `way_e`: `[cite(eu_reg_2016_679_art_6_1_e), cite(eu_reg_2016_679_art_6_3)]`
  - `way_f`: `[cite(eu_reg_2016_679_art_6_1_f), cite(eu_reg_2016_679_art_6_1_second_subpara)]`
- `way_fails_base_citation(WayId, Cite)` and `way_fails_extra_citation(WayId, TriggerKey, TriggerValue, Cite)`:
  - `way_c` adds `eu_reg_2016_679_art_6_3` when `legal_obligation_laid_down_by_law` is attested false.
  - `way_e` adds `eu_reg_2016_679_art_6_3` when `public_interest_task_laid_down_by_law` is attested false.
  - `way_f` adds `eu_reg_2016_679_art_6_1_second_subpara` when `processing_by_public_authority_in_its_tasks` is true.
- `open_textured_citation(Key, Citation)`:
  - `contract_necessary` → `_6_1_b`
  - `legal_obligation_necessary` → `_6_1_c`
  - `vital_interests_necessary` → `_6_1_d`
  - `public_interest_task_necessary` → `_6_1_e`
  - `legitimate_interests_pursued` → `_6_1_f`
  - `interests_overridden` → `_6_1_f`
  - `compatible_purpose` → `_6_4`
- `factor_key/1`: the five optional Art 6(4) keys.
- `compatibility_not_ascertained_citations/1`: Art 6(4) and (a) to (e).

### Rules and requirements

1. **Key reading.** `key_state(Profile, Key, State)` takes exactly one State, through disjoint clauses on `profile_has`/`profile_lacks` and the value:
   - `absent`
   - `value(true)`, `value(false)` or `value(unsure)`
   - `attested_true(Attested)` or `attested_false(Attested)`
   - the basis atom
2. **Way classification.** `way_status(Profile, WayId, Status)` gives one of three statuses:
   - `holds`: every requirement is met.
   - `fails`: some requirement has the opposite value.
   - `open(UnresolvedKeys)`: otherwise, where each unresolved key is `absent(Key)` or `unsure(Key)` in root_exports order.

   The Art 6(1) last-subparagraph defeater is `public_authority_defeats(way_f, Profile)`. It is checked through `not_defeated/3` for `holds`, and it gives `fails` with the extra citation.
3. **Considered ways.** `considered_ways(Profile, Ways)` returns the claimed way, or all six ways in order.
4. **Steps (1) to (6).** `lawful_basis_status/4` runs the steps of THE LIMBS, one guarded clause each, with ground results folded into heads.
   - The guards come from `findall`-built lists: Holding, Failing, Open, OneStep (exactly one `absent(Key)`), absent judgement or crisp keys, absent outside facts among CO/LL/PL, and unsure keys.
   - Each list is ordered by `contract_key_order/1` and its head is taken. Ties go to root_exports order.
   - Step (3b) is selected only when no one-step way has a judgement or crisp absent key. This is the ruling.
5. **BASIS and CITATIONS.**
   - `eligible`: `cite(eu_reg_2016_679_art_6_1)` plus the union of holds-citations, each atom once. BASIS holds the outside facts of holding ways in root_exports order, then the child flag (way F considered, way F holds, child attested true), then the special-category flag (attested true).
   - `ineligible`: the base citation plus the fails-citations. BASIS holds the attested-false outside facts of considered ways.
6. **PAIRS for step (6).** These are the present keys among `basis_claimed`, the keys of the considered ways, and `child_data_subject` when way F is considered. They follow root_exports order and keep each value exactly as given.
7. **Steps (7) to (9).** `purpose_compatibility/4` runs steps (7), (7a), (8) and (9).
   - `new_purpose_processing` false or absent decides first.
   - Then any factor key false gives `compatibility_not_ascertained`.
   - Otherwise `compatible_purpose` decides: true, false, absent → `indeterminate([compatible_purpose])`, or unsure → `open_textured` with PAIRS `[new_purpose_processing-true, compatible_purpose-unsure]`.
   - Absent or true factor keys are never read as deciding.
8. **Input problems.** In both queries, step (0) is one clause whose guard is a non-empty Problems list. Every other clause is guarded by `Problems == []`.

### Verdict atoms

The slice uses `eligible`, `ineligible`, `purpose_compatible`, `purpose_not_compatible`, `compatibility_test_not_engaged` and `compatibility_not_ascertained`, plus the status compounds above.

### Shared predicates

The slice takes from `kernel.clausal` only:
- `contract_key_order/1`
- `key_kind/2`
- `gdpr_art6_lawful_basis_input_problems/2`

It takes from `citations.clausal` only `outside_fact_entry/3`. Nothing else is shared, and every way fact and citation table above stays in this slice.

## Tests (seven modes, v2 manifest)

The tests cover seven modes:
1. load
2. per-step unit tests
3. fixtures against expected results
4. totality and determinism (`findall` plus `length` equal to 1, for every fixture and every query)
5. citation completeness (every emitted atom is in citation_vocabulary)
6. missing-key coverage (no outside fact and no factor key is ever in MISSING_KEYS)
7. what-if and monotone checks (adding a key never changes an `eligible` RESULT)

Every `fail` test is paired with a positive test over the same case.
