# SIGNATURE — eu/dora_ctpp_designation

This is the authoring plan for the later phases.

## Package layout

The layout is kept as scaffolded:

`kernel -> citations -> parameters -> dora_ctpp_designation -> queries -> fixtures -> package facade`

- **The only determination slice is `dora_ctpp_designation.clausal`.** It owns:
  - every statutory value fact of the domain;
  - the input check;
  - the 'step 1' arithmetic;
  - the four contract queries;
  - the missing-key picker;
  - the checklist requirements.
- **`kernel.clausal`** holds only the shared structural floor (listed below).
- **`citations.clausal`** holds `citation_vocabulary`.
- **`parameters.clausal`** stays the scaffold's thin layer and declares NO threshold.
- **`queries.clausal`** re-exports the contract predicates.
- **`fixtures.clausal`** holds named profiles and their expected answers.
- **The facade** exposes the scaffold names.

## Public query surface

The facade is:

```
decide_dora_ctpp_designation(Profile, dora_ctpp_designation_verdict(Status, Citations))
dora_ctpp_designation_status(Profile, Status)
```

- **Status** is exactly the RESULT of `ctpp_designation_criteria_status/3`.
- **Citations** is that query's CITATIONS.
- **Totality and determinism:** every public predicate yields EXACTLY ONE solution for every term. This holds for unbound or ill-formed profiles too. There is no cut, no if-then-else, and no once/1. Every route is a separate clause with mutually exclusive guards, and the ground verdict is folded into the head (C17).
- **Figures** are caller-stated integers. No figure is imported. Every statutory threshold is a `constant_value` in the slice.

## Verdict STATUS atoms

These replace the placeholders `eligible` and `ineligible`.

**Eligibility mapping for query type #2** (`ctpp_designation_criteria_status`, and therefore the facade Status):

- **Positive (eligible for step 2):** `step_1_sub_criteria_fulfilled`.
- **Negative (ineligible), each final:**
  - `step_1_sub_criteria_not_fulfilled`
  - `designation_not_applicable(Ground)`, where Ground is one of `financial_entity`, `article_127_2_tfeu_oversight_framework`, `ict_intra_group_service_provider`, `single_member_state_provider`
  - `not_an_ict_third_party_service_provider`
- **Indeterminate:** `indeterminate([Key])`, with exactly one bare key atom. The bare atom `indeterminate` is NEVER written.
- **Refused:** `input_problems(Problems)`.

**Other final RESULTs:**

- `ctpp_step_1_indicators`: `step_1_indicators(Met)`. Met holds, in this order and each at most once:
  - `sub_criteria_1_1_and_1_2(Categories)`
  - `sub_criterion_2_1`
  - `sub_criterion_2_2`
  - `sub_criterion_4_1(Categories)`
  - `sub_criterion_4_2(Categories)`
  - Each Categories list is non-empty and in SHARED TYPE SET order. Met may be `[]`.
- `ctpp_lead_overseer`: `lead_overseer(Esa)` with Esa one of `eba`, `eiopa`, `esma`; or `lead_overseer_tied(Esas)` with two or three ESAs in the order eba, eiopa, esma.
- `ctpp_designated_provider_duties`: `not_designated_as_critical`, or `required(Duties)`. Duties is a non-empty list, in this order, of:
  - `designate_coordination_point`
  - `notify_financial_entities_of_designation`
  - `notify_lead_overseer_of_subsidiary_management_changes`

**Problem constructors:** `duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)`, plus `wrong_type(profile)`.

**Result constructors** (exported, never called as queries): `designation_not_applicable/1`, `step_1_indicators/1`, `sub_criteria_1_1_and_1_2/1`, `sub_criterion_4_1/1`, `sub_criterion_4_2/1`, `lead_overseer/1`, `lead_overseer_tied/1`, `required/1`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

**verdict_vocabulary** pins the result atoms and functors above. It never pins `true` or `false`.

## Profile keys

PROFILE is `[attribute(Key, Value), ...]`. Keys are bare atoms. Queries read keys ONLY through `formalize_lib`: presence first (`profile_has/2`, `profile_lacks/2`), then value (`profile_get/3`).

The key spellings are fixed by the order's contract, so the amount keys carry no unit suffix. **Their unit is WHOLE EURO integers.**

The seventeen keys, in root_exports and input_contract order:

1. `dora_entity_type`: enumeration. One of the 27 atoms of THE SHARED TYPE SET, or `none_of_the_listed_types`.
2. `provider_subject_to_article_127_2_tfeu_oversight_framework`: crisp, `true` or `false`.
3. `provider_is_ict_intra_group_service_provider`: crisp.
4. `provider_provides_ict_services_solely_in_one_member_state`: crisp.
5. `financial_entities_served_are_active_only_in_that_member_state`: crisp.
6. `systemic_impact_figures`: a list of `category_share_figures(Category, EntitiesServed, EntitiesTotal, AssetsServed, AssetsTotal)`. The asset figures are in whole euro.
7. `g_sii_served_count`: a non-negative integer.
8. `o_sii_scores_of_o_siis_served`: a list of non-negative integers.
9. `systemic_infrastructure_entities_served_count`: a non-negative integer.
10. `systemic_other_entities_served_count`: a non-negative integer.
11. `substitutability_figures`: a list of `category_substitutability_figures(Category, EntitiesWithoutAlternative, EntitiesHighlyDifficultToMigrate, EntitiesTotal)`.
12. `total_assets_of_users_within_eba_responsibility`: a non-negative integer, in whole euro.
13. `total_assets_of_users_within_eiopa_responsibility`: a non-negative integer, in whole euro.
14. `total_assets_of_users_within_esma_responsibility`: a non-negative integer, in whole euro.
15. `provider_designated_as_critical`: crisp.
16. `provider_is_part_of_a_group`: crisp.
17. `provider_established_in_third_country`: crisp.

No date key is used. There is no judgement key and no `unsure` atom. There is no attested wrapper.

## Atoms

**THE SHARED TYPE SET**, 27 atoms, in this order:

`credit_institution`, `payment_institution`, `exempted_payment_institution`, `account_information_service_provider`, `electronic_money_institution`, `exempted_electronic_money_institution`, `investment_firm`, `crypto_asset_service_provider`, `issuer_of_asset_referenced_tokens`, `central_securities_depository`, `central_counterparty`, `trading_venue`, `trade_repository`, `manager_of_alternative_investment_funds`, `management_company`, `data_reporting_service_provider`, `insurance_undertaking`, `reinsurance_undertaking`, `insurance_intermediary`, `reinsurance_intermediary`, `ancillary_insurance_intermediary`, `institution_for_occupational_retirement_provision`, `credit_rating_agency`, `administrator_of_critical_benchmarks`, `crowdfunding_service_provider`, `securitisation_repository`, `ict_third_party_service_provider`.

The atom `none_of_the_listed_types` lies outside the set.

- **Financial-entity atoms (26):** the set less `ict_third_party_service_provider`.
- **Category atoms (24):** the financial-entity atoms less the two synonyms.
- **Synonyms:** `exempted_payment_institution` of `payment_institution`, and `exempted_electronic_money_institution` of `electronic_money_institution`.
- **Not a value:** `institution_exempted_pursuant_to_directive_2013_36`.

## Citation-key atoms

These live in `citations.clausal` as `citation_vocabulary`, in the canonical lexicon spelling. No shortened atom is ever invented.

**Regulation (EU) 2022/2554:**

- `eu_reg_2022_2554_art_31_1_a`
- `eu_reg_2022_2554_art_31_1_b`
- `eu_reg_2022_2554_art_31_2`
- `eu_reg_2022_2554_art_31_3`
- `eu_reg_2022_2554_art_31_4`
- `eu_reg_2022_2554_art_31_5`
- `eu_reg_2022_2554_art_31_8`
- `eu_reg_2022_2554_art_31_8_i`
- `eu_reg_2022_2554_art_31_8_ii`
- `eu_reg_2022_2554_art_31_8_iii`
- `eu_reg_2022_2554_art_31_8_iv`
- `eu_reg_2022_2554_art_31_13`

**Delegated Regulation (EU) 2024/1502:**

- `eu_reg_2024_1502_art_1_1`
- `eu_reg_2024_1502_art_1_2`
- `eu_reg_2024_1502_art_2_1`
- `eu_reg_2024_1502_art_2_2`
- `eu_reg_2024_1502_art_2_3`
- `eu_reg_2024_1502_art_2_4`
- `eu_reg_2024_1502_art_3_1`
- `eu_reg_2024_1502_art_3_2`
- `eu_reg_2024_1502_art_3_3`
- `eu_reg_2024_1502_art_5_1`
- `eu_reg_2024_1502_art_5_2`
- `eu_reg_2024_1502_art_5_3`
- `eu_reg_2024_1502_art_5_4`

Answers write them as `cite(Key)`. The order of CITATIONS is not scored, and each key appears once.

## Public predicates (one line each)

- `ctpp_designation_criteria_status(Profile, Result, Citations)`: limbs A0 to A9. Exclusions of Art 31(8) in printed order, then STEP 1 IS MET. It cites the fixed lists of limbs A2, A3, A4, A6 and A9 (the A9 list for both step 1 answers, see SIGNATURE slice), and `[]` for every status compound.
- `ctpp_step_1_indicators(Profile, Result, Citations)`: limbs B0 to B2. It reads the six figure keys only. It cites art_31_2, art_31_3 and 1502 art 1_1, 2_1, 2_2, 2_3, 2_4, 3_1, 3_2, 3_3, 5_1, 5_2, 5_3 and 5_4.
- `ctpp_lead_overseer(Profile, Result, Citations)`: limbs C0 to C2. Strict largest sum, or a tie list. It cites `[cite(eu_reg_2022_2554_art_31_1_b)]`.
- `ctpp_designated_provider_duties(Profile, Result, Citations)`: limbs D0 to D5. It cites art_31_4, art_31_5 and art_31_13, one per duty listed. `not_designated_as_critical` cites art_31_1_a.
- `dora_ctpp_designation_input_problems(Profile, Problems)`: THE INPUT CHECK. It always yields exactly one solution, never fails and never raises. It cites none.
- `decide_dora_ctpp_designation(Profile, Verdict)`: Verdict is `dora_ctpp_designation_verdict(Status, Citations)`, both taken from `ctpp_designation_criteria_status/3`. This is query type #2 plus #7.
- `dora_ctpp_designation_status(Profile, Status)`: the Result of `ctpp_designation_criteria_status/3` alone.
- `dora_ctpp_designation_checklist(Profile, Checklist)`: the justification for query type #7. It is a list of `item(RequirementId, Status, cite(Key))` built with `formalize_lib:eval_requirements/4` over the slice's `dora_ctpp_designation_requirement/4` closure. Status is `met`, `unmet(Reason)` or `unknown(Keys)`. The list is `[]` when the input check reports problems. See the slice section for the items.
- `dora_ctpp_designation_what_if(Profile, Key, Value, Status)`: builds the profile with `attribute(Key, Value)` replacing Key, using `formalize_lib:profile_set/3`, and returns `dora_ctpp_designation_status/2` of it. An ill-formed edit is reported by the input check of the edited profile.
- **Fixtures:**
  - `dora_ctpp_designation_fixture(FixtureName, Profile)`
  - `dora_ctpp_designation_fixture_expected(FixtureName, QueryName, Result, Citations)`

## Planned reuse (manifest `uses:`)

### `formalize_lib`

- **Profile access:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`.
- **Integer helpers:** `sum_list/2`, `int_max/3`.
- **List and item helpers:** `memberd/2`, `not_member/2`, `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`.
- **Atoms:** `met` and `attribute/2`.
- **Not used:**
  - The kit status-label engine `assess/6` and `decide_labeled/3` is NOT used for the status. Its Indet label would force a bare indeterminate-like atom, and the status follows THE LIMBS instead. `assess/6` stays available for the checklist only if R1 requires it.
  - `ratio_bps/4` and `check_ratio_gte/6` are not used, because reading (7) forbids division. The share test is the multiplication 10 x numerator >= denominator, written once in `dora_ctpp_designation_share_reaches_threshold/2`. It is not a bps clone (C14).

### `validate_props`

- **Imported:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`.
- **Used in tests:** totality, determinism, citation completeness against `citation_vocabulary`, the 10 % and 3000 boundaries, and missing-key coverage.

### `kit/query_combinators`

- **Imported:** `override_key/4` or `what_if/5`, only if their Profile shape is the attribute list. Otherwise `profile_set/3` is used.

### Not used

`currency_vocab`, `country`, `date_time`, `deadline_lib`, `rolling_window`, the planner, optimization and compliance libraries: no date is read, and money is a caller integer.

### Local helpers proposed for the kit (noted in NOTES.md)

- The completion-based missing-key picker.
- The identity-based attribute walk.

## kernel.clausal (the shared floor only)

The only slice is `dora_ctpp_designation`. Kernel holds structural predicates that the slice, queries and fixtures all reach. It holds NO statutory figure.

- `dora_ctpp_designation_crisp_value(Value)`: holds for `true` and for `false`, and for nothing else.
- `dora_ctpp_designation_non_negative_integer(Value)`: `integer(Value)` and `Value >= 0`. A float, `1.0` included, never passes.
- `dora_ctpp_designation_proper_ground_list(Term)`: a proper list whose spine and elements are bound. It rejects partial lists and unbound elements.
- `dora_ctpp_designation_attribute_list(Profile)`: a proper list with every element `attribute(_, _)` and none unbound.
- `dora_ctpp_designation_key_occurrence_count(Profile, Key, Count)`: counts elements whose key is `==` Key.
- `dora_ctpp_designation_value_by_identity(Profile, Key, Value)`: the value of the element whose key is `==` Key. It never unifies a variable key.

The last two are used only by the input check. Once Problems is `[]` there is no variable or duplicate key, so the queries use `profile_get/3` safely.

## SLICE: dora_ctpp_designation.clausal

### Value facts owned by this slice

Each is declared once and read with `#Name`:

- `:- constant_value(share_threshold_multiplier, 10).` (Articles 2(4) and 5(4): 'at least 10 %'. The test is multiplier x numerator >= denominator.)
- `:- constant_value(minimum_g_sii_served_count, 1).` (Article 3(2), point (a))
- `:- constant_value(minimum_o_sii_served_count, 3).` (Article 3(2), point (b))
- `:- constant_value(o_sii_score_strictly_above, 3000).` (Article 3(2), point (c). Strict: Score > #o_sii_score_strictly_above.)
- `:- constant_value(minimum_systemic_infrastructure_entities_served_count, 1).` (Article 3(3), point (a))
- `:- constant_value(minimum_systemic_other_entities_served_count, 3).` (Article 3(3), point (b))

**Tables (facts):**

- `dora_ctpp_designation_type_atom(Position, Atom)`: the 27 atoms in order.
- `dora_ctpp_designation_financial_entity_atom/1`.
- `dora_ctpp_designation_category_atom(Position, Atom)`: the 24 atoms, in shared order.
- `dora_ctpp_designation_category_synonym(Synonym, MainAtom)`: two rows.
- `dora_ctpp_designation_exclusion_ground(Point, Ground, CitationKey)`: rows i to iv.
- `dora_ctpp_designation_esa(Position, Esa)`: eba, eiopa, esma.
- `dora_ctpp_designation_duty(Position, Duty, CitationKey)`.
- Fixed citation lists, one fact per final RESULT:
  - `dora_ctpp_designation_step_1_citations/1`: the A9 list of 12.
  - `dora_ctpp_designation_indicator_citations/1`: the B2 list of 14.

### Rules and requirements

**R1. THE INPUT CHECK** (`dora_ctpp_designation_input_problems/2`):

- (a) If the profile is not an attribute list (unbound, partial, an unbound element, or a non-attribute element), Problems is `[wrong_type(profile)]`.
- (b) Otherwise, for each contract key in input_contract order:
  - `duplicate_key(Key)` if it occurs twice or more, without reading its values;
  - else `wrong_type(Key)` if its single value fails its type;
  - absent keys give nothing.
- (c) Then `unknown_key(Key)` for each distinct key, by `==`, not among the seventeen, in first-occurrence order. Variables and non-atoms are reported as given.
- **Type tests:**
  - Enumeration: the 28 atoms.
  - Crisp keys: `true` or `false`.
  - Counts and amounts: non-negative integers.
  - Score list: a proper ground list of non-negative integers.
- **Record lists:**
  - A proper ground list of the right record.
  - Category is a financial-entity atom.
  - Integer arguments are non-negative.
  - Each total is at least 1.
  - Each numerator is at most its total.
  - No atom appears as Category twice. A main atom beside its synonym is allowed.

**R2. POOLING** (`dora_ctpp_designation_category_figures(List, NamedCategory, Figures)`). For each category atom in shared order:

- Select the records naming it or its synonym.
- If none, there is no row.
- If a record names the main atom, NamedCategory is the main atom. Otherwise it is the synonym.
- Figures are the argument-wise sums, using `sum_list/2`.
- The result is deterministic, one solution per category, generated from the ordered category table so that the output order is shared order.

**R3. SHARE TEST** (`dora_ctpp_designation_share_reaches_threshold(Numerator, Denominator)`): `#share_threshold_multiplier * Numerator >= Denominator`.

**R4. Sub-criterion parts, each a three-way classifier** over a possibly absent key, giving `holds`, `fails` or `open`:

- `systemic_impact_holds`: some pooled category has both shares reaching the threshold.
- `sub_criterion_2_1_holds`: g count >= 1, or the list has length >= 3, or some score > 3000.
- `sub_criterion_2_2_holds`: infrastructure count >= 1 or other count >= 3.
- `substitutability_holds`: some category has share 4.1 reaching the threshold, or some category has share 4.2 reaching it.
- `point_iv_applies`: both crisp facts true.

**R5. OUTCOME functions over a full assignment of the step's keys:**

- **(A8):** `single_member_state_provider` if point (iv) applies; otherwise `fulfilled` if impact, 2.1, 2.2 and substitutability all hold; otherwise `not_fulfilled`.
- **(B1):** Met, built in the fixed item order. Each Categories list is the ordered list of NamedCategory passing the test, and an item with an empty list is dropped.

**R6. MISSING-KEY PICKER** (`dora_ctpp_designation_missing_key(StepKeys, Profile, OutcomePredicate, Key)`):

- **COMPLETIONS** assign each absent step key a value from its finite REPRESENTATIVE DOMAIN. Present keys keep their values.
  - Crisp: `true`, `false`.
  - `g_sii_served_count`: 0, 1.
  - `o_sii_scores_of_o_siis_served`: `[]`, `[3001]`.
  - `systemic_infrastructure_entities_served_count`: 0, 1.
  - `systemic_other_entities_served_count`: 0, 3.
  - `systemic_impact_figures`: `[]`, `[category_share_figures(credit_institution, 1, 1, 1, 1)]`.
  - `substitutability_figures`: `[]`, `[category_substitutability_figures(credit_institution, 1, 0, 1)]`, `[category_substitutability_figures(credit_institution, 0, 1, 1)]`.
- **Why the domains are exact:**
  - The (A8) outcome depends on each key only through one boolean feature, and each domain realises both feature values.
  - In (B1) the items are independent per key group. Each domain realises a change of that key's own item. A universal check over the other keys' domains shows variation exactly when their group is unsettled.
- **The tests:**
  - SETTLED: all completions give the same outcome.
  - CAN STILL CHANGE: some pair of completions differing only in the key gives different outcomes.
  - DECIDES ALONE: some representative value fixes the outcome over all completions.
  - BEHIND: X is behind Y when Y decides alone and X does not.
- **The choice:** Key is the first, in root_exports order, of the absent keys that can change and are not behind another.
- **Implementation:** findall over the finite domains, `\+` for the universal tests, and selection of the first by the position table. It is deterministic, with one solution.

**R7. THE LIMBS as clauses.** Each step is one clause, with mutually exclusive guards built from presence and value, and the RESULT and CITATIONS ground in the head.

- **A0** applies when Problems is non-empty. Every later clause requires Problems = `[]`.
- **A1 to A7** are guarded in order, each guard including the negation of the earlier steps' conditions.
- **A8** gives `indeterminate([Key])` when the step is not settled.
- **A9** has three clauses, one per settled outcome.
- **B0, B1, B2** follow the same pattern.
- **C0, C1** pick the first absent sum in order; **C2** gives either a strict maximum (three clauses, one per ESA) or a tie (the ESAs equal to the `int_max/3` maximum, in order).
- **D0 to D5** follow in order. D5's Duties and Citations are built from the duty table filtered by the two crisp keys.

**R8. CHECKLIST requirements** (`dora_ctpp_designation_requirement(RequirementId, Profile, Status, Citation)`). RequirementId comes first. Each requirement has three exclusive clauses: `met`, `unmet(Reason)`, `unknown(Keys)`.

| RequirementId | Met when | Unmet when | Unknown when | Citation |
|---|---|---|---|---|
| `not_a_financial_entity` | type is `ict_third_party_service_provider` | `unmet(financial_entity)` for a financial-entity atom; `unmet(not_an_ict_third_party_service_provider)` for `none_of_the_listed_types` | type absent | `cite(eu_reg_2022_2554_art_31_8_i)` |
| `not_subject_to_article_127_2_tfeu_oversight_framework` | key is `false` | `unmet(article_127_2_tfeu_oversight_framework)` | absent | `cite(eu_reg_2022_2554_art_31_8_ii)` |
| `not_an_ict_intra_group_service_provider` | key is `false` | `unmet(ict_intra_group_service_provider)` | absent | `cite(eu_reg_2022_2554_art_31_8_iii)` |
| `not_a_single_member_state_provider` | either fact is `false` | `unmet(single_member_state_provider)` when both are `true` | `unknown(Keys)`: the absent facts not made irrelevant | `cite(eu_reg_2022_2554_art_31_8_iv)` |
| `sub_criteria_1_1_and_1_2` | impact holds | fails | `unknown([systemic_impact_figures])` | `cite(eu_reg_2024_1502_art_2_4)` |
| `sub_criterion_2_1` | holds | fails | `unknown(Keys)`: the absent keys of 2.1 not made irrelevant | `cite(eu_reg_2024_1502_art_3_2)` |
| `sub_criterion_2_2` | holds | fails | `unknown(Keys)`: the absent keys of 2.2 not made irrelevant | `cite(eu_reg_2024_1502_art_3_3)` |
| `sub_criteria_4_1_and_4_2` | substitutability holds | fails | `unknown([substitutability_figures])` | `cite(eu_reg_2024_1502_art_5_4)` |

The checklist explains; THE LIMBS alone decide the status.

### Verdict atoms of this slice

All the RESULT forms of the verdict section above.

### Predicates shared with another slice

None beyond the kernel floor listed above. There is only one slice.

## Tests plan (seven modes, tests/)

1. **Load.**
2. **Unit per limb.**
   - A0 to A9, B0 to B2, C0 to C2, D0 to D5.
   - Each positive test is paired with a negative test on the same case.
3. **Boundary.**
   - Shares at exactly 10 % pass; one unit below fails.
   - An O-SII score of 3000 fails; 3001 passes.
   - Two and three O-SIIs; other-systemic counts of 2 and 3.
   - Lead Overseer ties of two and of three.
4. **Missing-key choice.**
   - With all eight A8 keys absent, the named key is `provider_provides_ict_services_solely_in_one_member_state`.
   - With solely false, an empty impact list settles `not_fulfilled`.
   - With 2.1 settled by g = 1, `o_sii_scores_of_o_siis_served` is never named.
   - In B1, the first figure key that can change is named.
5. **Input check.**
   - Duplicates, floats, `unsure`, the excluded 2013/36 atom, a non-attribute element, a partial list.
   - Variable keys: two distinct vs one repeated.
   - Record rules: numerator above total, zero total, repeated category, main atom with synonym allowed.
   - Problem order.
6. **Determinism and totality.** Every query yields exactly one solution, checked by `findall` plus `length` and by `validate_props`.
7. **Citation completeness and fixtures.**
   - Every cite key appears in `citation_vocabulary`.
   - The citation lists are fixed per RESULT.
   - Fixtures cover the synonym pooling cases: pooled under the main atom, and synonym-only named by the synonym.
