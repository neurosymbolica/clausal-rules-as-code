# SIGNATURE — ae/uae_pdpl_cross_border_transfer

The package is deontic (permission routes). It has one determination slice, `uae_pdpl_cross_border_transfer.clausal`, over the shared `kernel.clausal`. Layout:

`kernel -> citations -> parameters -> uae_pdpl_cross_border_transfer -> queries -> fixtures -> package facade`

The layout, file names and module names are kept as scaffolded. Only the TODO logic is replaced.

## Public query surface

### Contract predicates

- `pdpl_transfer_route_available(Profile, Result, Citations)`: the called contract.
  - Final Result is one of `routes_open(Routes)`, `none_open` or `not_in_force`.
  - Non-final Result is one of `indeterminate([Key])`, `needs_legal_review(Reason, [inputs_relied_on([Key-Value])])` or `input_problems(Problems)`.
  - Citations is `[]` for every non-final Result.
  - Cites: Art 22, Art 22(1), Art 22(2), Art 23(1)(a)-(f), Art 2(2)(g), Art 31.
- `uae_pdpl_cross_border_transfer_input_problems(Profile, Problems)`: the input check.
  - Problems is `[]` for a well-formed profile. Otherwise it is an ordered list of `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`, or `[wrong_type(profile)]`.
  - It never fails or raises, and gives exactly one solution.
  - It carries no citation (a structural check).

### Facade predicates (scaffold names kept)

- `decide_uae_pdpl_cross_border_transfer(Profile, Verdict)`: Verdict is `uae_pdpl_cross_border_transfer_verdict(Result, Citations)`, with Result and Citations exactly as `pdpl_transfer_route_available/3` gives them. This is the query #2 eligibility verdict. Cites as that predicate.
- `uae_pdpl_cross_border_transfer_status(Profile, Status)`: projects Result onto one STATUS atom (table below). It gives exactly one solution. Cites as above, through decide.
- `uae_pdpl_cross_border_transfer_checklist(Profile, Checklist)`: the query #7 justification.
  - Checklist is a list of `item(RequirementId, ItemStatus, cite(Key))` in a fixed order: `commencement`, `free_zone_exclusion`, then the eight route ids R1 to R8.
  - ItemStatus is `met`, `unmet(Reason)` or `unknown([Keys])`.
  - Every item carries cite(...), met items included.
  - Citations used: `commencement` cites uae_pdpl_art_31, `free_zone_exclusion` cites uae_pdpl_art_2_2_g, and each route cites its item (uae_pdpl_art_22_1, uae_pdpl_art_22_2, uae_pdpl_art_23_1_a ... uae_pdpl_art_23_1_f).
- `uae_pdpl_cross_border_transfer_what_if(Profile, Key, Value, Verdict)`: decides the profile with Key overridden to Value. It is built with `kit/query_combinators:what_if/5` and the closure `decide_uae_pdpl_cross_border_transfer`. Cites as decide.
- `uae_pdpl_cross_border_transfer_fixture(Name, Profile)` and `uae_pdpl_cross_border_transfer_fixture_expected(Name, Result, Citations)`: the named fixtures (in the fixtures module) with their expected answers. Cites per fixture.

### Result constructors

These are exported and never called as queries: `routes_open/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `not_governed_here/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `inputs_relied_on/1`, `provenance/2`, `uae_pdpl_cross_border_transfer_verdict/2`.

### Totality and determinism

Every public query gives exactly ONE solution for every term it is given. The design below carries this:

- the ladder steps have mutually exclusive guards, folded into clause heads (C17);
- route states are computed by a deterministic fold;
- there is no cut, if-then-else or `once/1`.

The tests check it by counting answers: `findall` followed by `length(..., 1)`.

## STATUS atoms (replacing the placeholder `required / permitted / not_applicable`)

The status atoms deliberately differ from the Result functors. This avoids the atom-shadowing trap: no bare `indeterminate` atom sits beside `indeterminate/1`.

| Result | STATUS | Eligibility reading |
|---|---|---|
| `routes_open(_)` | `transfer_route_open` | eligible |
| `none_open` | `no_transfer_route_open` | ineligible |
| `not_in_force` | `decree_law_not_in_force` | ineligible (rule not yet applicable) |
| `indeterminate([_])` | `missing_input` | indeterminate |
| `needs_legal_review(open_textured(_, _), _)` | `referred_for_legal_review` | indeterminate |
| `needs_legal_review(not_governed_here(_), _)` | `not_governed_here_status` | out of this law |
| `input_problems(_)` | `malformed_input` | no verdict |

### Route atoms (Routes list, fixed order)

1. `destination_protection_legislation`
2. `data_protection_agreement`
3. `contract_with_decree_law_measures`
4. `explicit_consent`
5. `judicial_obligations_and_rights`
6. `contract_with_or_for_data_subject`
7. `international_judicial_cooperation`
8. `public_interest`

## Profile keys (16, in root_exports / input_contract order)

PROFILE is `[attribute(Key, Value), ...]`. It is read only with `formalize_lib:profile_get/3`. There are no monetary or numeric keys.

| # | Key | Type | Name in LIMBS |
|---|---|---|---|
| 1 | `transfer_date` | date: ground `date(Year, Month, Day)` of bare integers; Year 1-9999 inclusive; a real Gregorian day | D |
| 2 | `free_zone_company_or_establishment_with_own_data_protection_legislation` | judgement | FZ |
| 3 | `destination_has_personal_data_protection_legislation` | judgement | L1 |
| 4 | `destination_has_authority_imposing_appropriate_measures` | judgement | L2 |
| 5 | `bureau_approved_destination_legislation_case` | crisp (`true`/`false`) | B1 |
| 6 | `state_party_to_data_protection_agreement_with_destination` | judgement | A1 |
| 7 | `bureau_approved_agreement_case` | crisp | B2 |
| 8 | `destination_has_no_data_protection_laws` | judgement | T1 |
| 9 | `contract_obligates_recipient_to_adopt_decree_law_measures` | judgement | T2 |
| 10 | `contract_provides_for_authority_imposed_appropriate_measures` | judgement | T3 |
| 11 | `data_subject_gave_explicit_consent_to_transfer` | judgement | X1 |
| 12 | `transfer_does_not_contradict_public_or_security_interest` | judgement | X2 |
| 13 | `transfer_necessary_for_obligations_and_rights_before_judicial_entities` | judgement | NC |
| 14 | `transfer_necessary_for_contract_with_or_for_data_subject` | judgement | ND |
| 15 | `transfer_necessary_for_international_judicial_cooperation` | judgement | NE |
| 16 | `transfer_necessary_to_protect_public_interest` | judgement | NF |

A judgement is the atom `true`, `false` or `unsure`. All values are bare atoms, never strings.

## Citation-key atoms (canonical `_lexicon/citations.yaml` scheme; never shortened)

### Load-bearing (emitted in Results or Citations)

- `uae_pdpl_art_2_2` (Art 2(2) lead-in)
- `uae_pdpl_art_2_2_g` (Art 2(2)(g))
- `uae_pdpl_art_22` (Art 22 heading and lead-in)
- `uae_pdpl_art_22_1` (Art 22 item 1)
- `uae_pdpl_art_22_2` (Art 22 item 2)
- `uae_pdpl_art_23_1` (Art 23(1) lead-in)
- `uae_pdpl_art_23_1_a`
- `uae_pdpl_art_23_1_b`
- `uae_pdpl_art_23_1_c`
- `uae_pdpl_art_23_1_d`
- `uae_pdpl_art_23_1_e`
- `uae_pdpl_art_23_1_f`
- `uae_pdpl_art_31` (Art 31)

### Deferred (named in citations.clausal as documentation; NEVER emitted)

- `uae_pdpl_art_1`
- `uae_pdpl_art_23`
- `uae_pdpl_art_23_2`
- `uae_pdpl_art_28`
- `uae_pdpl_art_29`
- `uae_pdpl_art_7_4`
- `uae_pdpl_art_8_7`
- `uae_pdpl_art_13_1_g`

Each deferred atom is added only if `citation_vocabulary` already holds it exactly. Otherwise it is omitted rather than invented.

## Planned reuse (manifest `uses:`)

### `formalize_lib`

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`: all key reads (presence first, then value).
- `eval_requirements/4`: builds the checklist from the domain's `requirement/4`, passed as a closure. The kit calls it as `requirement(RequirementId, Profile, Status, Citation)`; RequirementId comes first.
- `and_status/2`: folds the condition statuses of a route into the route item status, after its unsure semantics are confirmed (see below).
- Vocabulary atoms: `item/3`, `unmet/1`, `unknown/1`, and `met`.

The unsure semantics of `check_tri/4` are verified at authoring time:

- If `check_tri` maps `unsure` to an `unknown` status, it is used for the judgement condition checks, and `check_true/4` is used for the crisp B1 and B2.
- If not, a local three-clause met / unmet / unknown check is written. It is not a clone, because its semantics differ, and the difference is recorded in a `% lint:` note.

### Other modules

- `kit/deadline_lib`: `month_last_day/3`, for the real-day validity of `transfer_date` (Gregorian leap rule). No date arithmetic is performed. The commencement boundary is an integer comparison of the date's fields against constants, as the LIMBS require.
- `kit/query_combinators`: `what_if/5`, for `uae_pdpl_cross_border_transfer_what_if/4`.
- `validate_props` (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`.
- `library(datetime)`: not imported in rule logic. The date idiom is honoured by keeping `transfer_date` as the contract's `date(Y, M, D)` term, validated as a real calendar day. `date/3` is not yet registered by the module (only arity 4), so no datetime object is constructed. Integer comparison is all the LIMBS allow.

### Not used

`compliance_lib`, `rolling_window`, `currency_vocab`, `vat_category` and `country`. There are no country lists: the destination is not a key, and no adequacy list is read.

## kernel.clausal (shared floor)

There is only one determination slice, so NO domain predicate is shared, and nothing domain-specific is added to the kernel. The kernel keeps its scaffold floor: re-exports of the `formalize_lib` profile access and the result-constructor declarations. Any helper that only this slice uses lives in the slice.

## Slice: uae_pdpl_cross_border_transfer.clausal

This slice owns `pdpl_transfer_route_available/3`, the input check, `requirement/4` and the checklist rows.

### Statutory VALUE facts owned here (not in a shared constants file)

```
:- constant_value(uae_pdpl_commencement_year, 2022).   % Art 31
:- constant_value(uae_pdpl_commencement_month, 1).     % Art 31
:- constant_value(uae_pdpl_commencement_day, 2).       % Art 31
:- constant_value(transfer_date_minimum_year, 1).      % added check (input contract)
:- constant_value(transfer_date_maximum_year, 9999).   % added check (input contract)
```

### Value tables owned here (facts)

- `contract_key(Position, Key, Type)`: 16 rows.
  - Position runs from 1 to 16.
  - Type is `judgement`, `crisp` or `date`.
- `route(Position, RouteAtom)`: 8 rows, R1 to R8.
- `route_condition_key(RouteAtom, Position, Key)`: 17 rows in all.
  - R1: L1, L2, B1.
  - R2: A1, B2.
  - R3: T1, T2, T3.
  - R4: X1, X2.
  - R5 to R8: one key each (NC, ND, NE, NF).
  - No key belongs to two routes.
- `route_citations(RouteAtom, CitationList)`:
  - R1: `[cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1)]`.
  - R2: `[cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_2)]`.
  - R3 to R8: `[cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_x)]`, with x from a to f.
- `referral_citation(Key, CitationKey)`: 13 rows, one per judgement key (the STATUSES table).
  - FZ: uae_pdpl_art_2_2_g.
  - L1, L2: uae_pdpl_art_22_1.
  - A1: uae_pdpl_art_22_2.
  - T1 to T3: uae_pdpl_art_23_1_a.
  - X1, X2: uae_pdpl_art_23_1_b.
  - NC: uae_pdpl_art_23_1_c.
  - ND: uae_pdpl_art_23_1_d.
  - NE: uae_pdpl_art_23_1_e.
  - NF: uae_pdpl_art_23_1_f.
- `none_open_citations(List)`: the ten cites of step 9, in the order stated in the LIMBS.
- `not_governed_here_citations([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)])`.

### Rules / requirements

**Step 0: the input check.**

1. A total, deterministic walker first classifies the profile, with `var/1` and `is_list` guarded first:
   - unbound, a partial list, or an unbound element gives `[wrong_type(profile)]`;
   - a non-list gives `[wrong_type(profile)]`;
   - any element that is not `attribute(_, _)` gives `[wrong_type(profile)]` alone.
2. For each contract key, in contract order:
   - the key occurs two or more times (identity by `==`): `duplicate_key(Key)`, and no value is read;
   - else the key is present once with a value outside its type (an unbound value included): `wrong_type(Key)`.
3. Then come the unknown keys:
   - a non-atom key, or an atom outside the 16, gives `unknown_key(Key)` at its first occurrence, with identity by `==`;
   - the same variable twice counts as one key, and two distinct variables count as two;
   - an unknown key's value is never checked.
4. Type tests:
   - judgement: `true`, `false` or `unsure`;
   - crisp: `true` or `false`;
   - date: `date(Y, M, D)`, ground, integer fields, Y within the year bounds above, M in 1..12, D in 1..`month_last_day(Y, M)`.

**Step 1: commencement.** `transfer_date` is present and before the commencement date, i.e. Y < 2022, or Y = 2022, M = 1, D = 1, using the `#` constants. Result `not_in_force`, Citations `[cite(uae_pdpl_art_31)]`.

**Step 2: date absent.** Result `indeterminate([transfer_date])`.

**Step 3: free zone excluded.** FZ is true. Result `needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation-true])])`, Citations `[]`.

**Step 4: free zone absent.** Result `indeterminate([free_zone_company_or_establishment_with_own_data_protection_legislation])`.

**Route state.** `route_state(Route, Profile, State)`, with State one of:

- `open`;
- `closed`;
- `pending(FirstAbsentOrNone, FirstUnsureOrNone)`.

It is computed by ONE deterministic left fold over the route's condition keys. The accumulator records three things: seen-false, the first absent key, and the first unsure key. Each key is classified as present-true, present-false, present-unsure or absent, by mutually exclusive clauses. The result is one solution per route.

**Steps 5 to 9.** These run only when FZ is false or unsure, and fold over R1 to R8 in order.

- (5) Some PENDING route has an absent key: Result `indeterminate([K])`, with K the first such key in R1..R8 and key order.
- (6) No absent key, and FZ unsure: Result `needs_legal_review(open_textured(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)), [inputs_relied_on([FZ-unsure])])`.
- (7) FZ false, and some route is PENDING (so it has an unsure key): Result `needs_legal_review(open_textured(K, cite(C)), [inputs_relied_on([K-unsure])])`, with K the first unsure key of a pending route and C its `referral_citation`.
- (8) FZ false, no route PENDING, and at least one route OPEN:
  - Result `routes_open(Routes)`, with the OPEN routes in R1..R8 order;
  - Citations is the union of their `route_citations`, deduplicated in first-seen order. This is deterministic, so the same route set always gives the same list.
- (9) FZ false and every route CLOSED: Result `none_open`, Citations from `none_open_citations`.

**How the steps are dispatched.** Each step is one clause. The constant Result is in the head (C17), and the guards are mutually exclusive:

- a classification term (`input_ok` / `input_bad(Problems)`);
- date presence and validity;
- the FZ value;
- a summary of the route survey, one of: `first_absent(K)`, `no_absent_unsure_pending(K)`, `all_settled(OpenRoutes)`.

The result is exactly one solution.

**`requirement(RequirementId, Profile, Status, Citation)`.** This is the checklist row predicate, with three exclusive clauses per id (met / unmet / unknown):

- `commencement`: met when the date is on or after 2022-01-02; unmet(`before_commencement`) when before; unknown(`[transfer_date]`) when absent.
- `free_zone_exclusion`: met when FZ is false; unmet(`free_zone_own_legislation`) when FZ is true; unknown(`[fz]`) when FZ is absent or unsure.
- One row per route: met when OPEN; unmet(`condition_false(Key)`) when CLOSED, naming the first false key; unknown(Keys) when PENDING, listing the absent and unsure keys.

### Verdict atoms of this slice

- Final: `routes_open/1`, `none_open`, `not_in_force`.
- Statuses: `indeterminate/1`, `needs_legal_review/2` (with `open_textured/2` or `not_governed_here/1`), `input_problems/1`.
- Projected by `uae_pdpl_cross_border_transfer_status/2` onto: `transfer_route_open`, `no_transfer_route_open`, `decree_law_not_in_force`, `missing_input`, `referred_for_legal_review`, `not_governed_here_status`, `malformed_input`.

### Shared with other slices

None. Nothing from this slice goes into kernel.clausal.

## Tests (seven modes, v2 manifest)

1. **Per-rule unit tests.** One per ladder step, and one per route that opens and closes.
2. **Boundary tests.**
   - Dates: 2022-01-01 gives not_in_force; 2022-01-02 is in force.
   - Invalid dates are wrong_type: 2021-02-29, year 0, year 10000.
   - 2024-02-29 is valid.
3. **Missing-key coverage.** Each of the 17 route keys is named only while its route is pending.
4. **Referral tests.** One per judgement key, with its cite.
5. **Input check.** Duplicates, wrong types, unknown keys (variables, numbers, strings), and non-list or partial profiles.
6. **Totality and determinism.** Exactly one solution, counted via `findall` + `length`.
7. **Citation completeness and fixtures / what_if.** Every negative (`fail`) test is paired with a positive test over the same case.
