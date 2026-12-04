# SIGNATURE — eu/data_protection/gdpr_special_categories

Shape family: deontic (prohibition with exceptions).

Package layout (unchanged): `kernel -> citations -> parameters -> processing_permitted -> permitted_bases -> queries -> fixtures -> package facade`.

Predicate prefix: `gdpr_special_categories_`. The relation names fixed by THE RELATIONS interface are kept exactly as given.

## Verdict STATUS atoms (replacing the scaffold placeholders)

The verdict term is `special_category_verdict(STATUS, BASES, CONDITIONS, CITATIONS)`. STATUS is exactly one of:

- `eligible` (bare atom).
- `ineligible` (bare atom).
- `indeterminate(MISSING_KEYS)`. MISSING_KEYS is a non-empty list of bare key atoms in root_exports order. The bare atom `indeterminate` is never written.
- `needs_legal_review(REASON, CONTEXT)`. REASON is one of:
  - `cross_reference_unresolved(cite(CITATION), cite(TARGET))`, with CONTEXT `[resolution(cite(TARGET), not_attempted|attested_not_modelled), inputs_relied_on(PAIRS)]`;
  - `open_textured(INPUT, cite(CITATION))`, with CONTEXT `[inputs_relied_on(PAIRS)]`.
  - CONTEXT may end with an optional unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)`. PROBLEMS is a list of `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`, or exactly `[wrong_type(profile)]`.

BASES vocabulary:

- `art9_2_a` … `art9_2_j`
- `art10_official_authority`
- `art10_authorised_by_law`
- `not_special_category_data`

CONDITIONS vocabulary:

- `explicit_consent`, `specified_purposes`, `consent_definition`, `no_legal_bar`
- `necessity`, `employment_social_security_field`, `authorising_law`, `appropriate_safeguards`
- `vital_interest`, `incapacity`
- `not_for_profit_body`, `legitimate_activities`, `members_only`, `no_external_disclosure`
- `manifestly_made_public`, `legal_claims_purpose`, `substantial_public_interest`
- `proportionate_law`, `suitable_measures`
- `health_care_purpose`, `law_or_contract`, `professional_secrecy`
- `public_health_interest`, `archiving_research_statistics_purpose`, `article_89_1`
- `no_further_conditions`, `official_authority`

Resolution statuses: `not_attempted`, `attested_not_modelled`.

Internal limb outcomes (not exported):

- `met`
- `unmet`
- `open(absence, Keys)`
- `open(cross_reference, OutsideFactKey)`
- `open(judgement, Keys)`
- `not_applicable`

## Profile keys (46, exactly; attribute list read only via `profile_get/3`)

No key is numeric and no key is a date. The attestation `AT` is copied through and never read.

### Contract key order (`input_contract`; used for PROBLEMS)

1. `exception_claimed`: one of `art9_2_a`, `art9_2_b`, `art9_2_c`, `art9_2_d`, `art9_2_e`, `art9_2_f`, `art9_2_g`, `art9_2_h`, `art9_2_i`, `art9_2_j`, or absent.
2. Crisp flags (21), each the atom `true` or `false`, in this order:
   - `genetic_data_present`
   - `biometric_data_present`
   - `biometric_used_for_unique_identification`
   - `criminal_offence_data_present`
   - `explicit_consent_given`
   - `consent_purposes_specified`
   - `employment_social_security_or_social_protection_field`
   - `vital_interest_at_stake`
   - `data_subject_incapable_of_giving_consent`
   - `not_for_profit_body_with_specified_aim`
   - `processing_in_course_of_legitimate_activities`
   - `processing_relates_solely_to_members_or_regular_contacts`
   - `data_not_disclosed_outside_body_without_consent`
   - `processing_limited_to_data_made_public_by_the_data_subject` (cut-only)
   - `purpose_is_legal_claims_or_judicial_capacity`
   - `purpose_is_health_or_social_care`
   - `processed_under_professional_secrecy`
   - `pursuant_to_contract_with_health_professional`
   - `purpose_is_archiving_research_or_statistics`
   - `processing_under_official_authority_control`
   - `comprehensive_register_of_criminal_convictions` (defeater)
3. Judgements (16), each `true`, `false` or `unsure`, in this order:
   - `reveals_racial_or_ethnic_origin`
   - `reveals_political_opinions`
   - `reveals_religious_or_philosophical_beliefs`
   - `reveals_trade_union_membership`
   - `concerns_health`
   - `concerns_sex_life_or_sexual_orientation`
   - `consent_satisfies_definition`
   - `processing_necessary`
   - `manifestly_made_public_by_data_subject`
   - `appropriate_safeguards`
   - `substantial_public_interest`
   - `public_health_public_interest`
   - `authorising_law_proportionate_and_respects_essence`
   - `suitable_and_specific_measures`
   - `accordance_with_article_89_1`
   - `criminal_data_law_safeguards_appropriate`
4. Outside facts (8), each `attested(true|false, attestation(BY, AT, REASON, EVIDENCE))` with all four ground, or absent. They are listed in `outside_facts:` block order below.

### `outside_facts:` block

| Order | Key | Polarity | CITATION = TARGET | Fetcher |
|---|---|---|---|---|
| 1 | `prohibition_lifting_barred_by_law` | blocking | `eu_reg_2016_679_art_9_2_a` | none |
| 2 | `employment_law_or_collective_agreement_authorises` | enabling | `eu_reg_2016_679_art_9_2_b` | none |
| 3 | `substantial_public_interest_law_exists` | enabling | `eu_reg_2016_679_art_9_2_g` | none |
| 4 | `health_care_law_basis_exists` | enabling | `eu_reg_2016_679_art_9_2_h` | none |
| 5 | `public_health_law_basis_exists` | enabling | `eu_reg_2016_679_art_9_2_i` | none |
| 6 | `research_archiving_statistics_law_basis_exists` | enabling | `eu_reg_2016_679_art_9_2_j` | none |
| 7 | `criminal_data_authorising_law_exists` | enabling | `eu_reg_2016_679_art_10` | none |
| 8 | `member_state_further_conditions_exist` | blocking | CITATION `eu_reg_2016_679_art_9_1`, TARGET `eu_reg_2016_679_art_9_4` | none |

- Kinds in precedence order: `attested`, then `fetched`. Only `attested` is read today.
- Any other term is `wrong_type(KEY)`; it is never read as absent.

### root_exports order (standard order of atoms; used for MISSING_KEYS and PAIRS)

1. `accordance_with_article_89_1`
2. `appropriate_safeguards`
3. `authorising_law_proportionate_and_respects_essence`
4. `biometric_data_present`
5. `biometric_used_for_unique_identification`
6. `comprehensive_register_of_criminal_convictions`
7. `concerns_health`
8. `concerns_sex_life_or_sexual_orientation`
9. `consent_purposes_specified`
10. `consent_satisfies_definition`
11. `criminal_data_authorising_law_exists`
12. `criminal_data_law_safeguards_appropriate`
13. `criminal_offence_data_present`
14. `data_not_disclosed_outside_body_without_consent`
15. `data_subject_incapable_of_giving_consent`
16. `employment_law_or_collective_agreement_authorises`
17. `employment_social_security_or_social_protection_field`
18. `exception_claimed`
19. `explicit_consent_given`
20. `genetic_data_present`
21. `health_care_law_basis_exists`
22. `manifestly_made_public_by_data_subject`
23. `member_state_further_conditions_exist`
24. `not_for_profit_body_with_specified_aim`
25. `processed_under_professional_secrecy`
26. `processing_in_course_of_legitimate_activities`
27. `processing_limited_to_data_made_public_by_the_data_subject`
28. `processing_necessary`
29. `processing_relates_solely_to_members_or_regular_contacts`
30. `processing_under_official_authority_control`
31. `prohibition_lifting_barred_by_law`
32. `public_health_law_basis_exists`
33. `public_health_public_interest`
34. `purpose_is_archiving_research_or_statistics`
35. `purpose_is_health_or_social_care`
36. `purpose_is_legal_claims_or_judicial_capacity`
37. `pursuant_to_contract_with_health_professional`
38. `research_archiving_statistics_law_basis_exists`
39. `reveals_political_opinions`
40. `reveals_racial_or_ethnic_origin`
41. `reveals_religious_or_philosophical_beliefs`
42. `reveals_trade_union_membership`
43. `substantial_public_interest`
44. `substantial_public_interest_law_exists`
45. `suitable_and_specific_measures`
46. `vital_interest_at_stake`

## Citation-key atoms (`citations.clausal`, each mapped to its pinned unit and verbatim text)

| Citation atom | Pinned unit |
|---|---|
| `eu_reg_2016_679_art_9_1` | 02016R0679-20160504#parag_009.001 |
| `eu_reg_2016_679_art_9_2_a` … `eu_reg_2016_679_art_9_2_j` | 02016R0679-20160504#point_009.002_a … point_009.002_j (chapeau text 02016R0679-20160504#parag_009.002 is carried with each) |
| `eu_reg_2016_679_art_9_3` | 02016R0679-20160504#parag_009.003 |
| `eu_reg_2016_679_art_9_4` | 02016R0679-20160504#parag_009.004 |
| `eu_reg_2016_679_art_10` | 02016R0679-20160504#art_010 |
| `eu_reg_2016_679_art_4_11` | 02016R0679-20160504#point_004_11 (referral citation only) |
| `eu_reg_2016_679_art_4_13` | 02016R0679-20160504#point_004_13 (reasoning only) |
| `eu_reg_2016_679_art_4_14` | 02016R0679-20160504#point_004_14 (reasoning only) |
| `eu_reg_2016_679_art_4_15` | 02016R0679-20160504#point_004_15 (referral citation only) |

No other citation atom exists, and none is shortened. Every citation is written `cite(KEY)`.

## Public predicates

Contract relations (names fixed by the interface):

- `decide_special_category_processing(Profile, Verdict)`: the whole `special_category_verdict/4` by VERDICT steps 0 and (i)–(v). Cites Art 9(1), 9(2)(a)–(j), 9(3), 9(4), Art 10.
- `processing_permitted(Profile, Decision)`: the STATUS field of the verdict (query #13, compliance check: is this processing permitted). Cites Art 9(1), Art 10.
- `permitted_bases(Profile, Bases)`: the BASES field when `eligible`, else `[]`. Cites Art 9(2)(a)–(j), Art 10.
- `special_category_scope(Profile, Scope)`: the Art 9(1) determination alone, independent of `exception_claimed`. Scope is either the true category list in category order, or the `indeterminate(...)` / `needs_legal_review(open_textured(...), ...)` the scope gives, or `input_problems(...)`. Cites Art 9(1), Art 4(15).
- `special_category_outside_facts(Profile, OutsideFacts)`: `[outside_fact(KEY, attested(...)|absent)]` for the eight keys in block order, or `input_problems(...)`. Cites Art 9(2), 9(4), Art 10.
- `gdpr_special_categories_input_problems(Profile, Problems)`: the input check (INPUT CONTRACT); `[]` when well-formed. No provision.

Scaffold facade names (kept):

- `decide_processing_permitted(Profile, Verdict)`: same as `decide_special_category_processing/2` (query #3, status determination). Cites Art 9, Art 10.
- `processing_permitted_status(Profile, Status)`: same as `processing_permitted/2`. Cites Art 9(1), Art 10.
- `processing_permitted_checklist(Profile, Checklist)`: the justification checklist (query #7). It lists `item(RequirementId, Status, cite(KEY))` for:
  - the scope (`art_9_scope`);
  - each condition of the claimed point, in limb order;
  - `art_9_4_further_conditions` when reached;
  - `art_10_scope`;
  - the Art 10 route conditions.
  - Status is `met`, `unmet(Reason)` or `unknown(Keys)`.
  - Every item, met items included, carries `cite(...)`. Inside the checklist only, the definitions Art 4(11) and 4(15) may appear on the consent and health items.
- `decide_permitted_bases(Profile, Result)`: `permitted_bases_verdict(Status, Bases, Citations)`, where Status is the verdict STATUS, Bases is the `permitted_bases/2` value, and Citations is the verdict CITATIONS. Cites Art 9(2), Art 10.
- `permitted_bases_status(Profile, Status)`: the verdict STATUS as seen by the bases slice; identical to `processing_permitted_status/2`. Cites Art 9(2), Art 10.
- `permitted_bases_checklist(Profile, Checklist)`: `item(Base, met, cite(KEY))` for each base in BASES, in BASES order, with that base's point citation. It is `[]` unless `eligible`. Cites Art 9(2)(a)–(j), Art 10.
- `gdpr_special_categories_what_if(Profile, Key, Value, Verdict)`: the verdict after setting `Key` to `Value` with `profile_set/3`. This is a counterfactual over one key; for example, 'what if the Art 9(4) fact were attested false'. Cites the same provisions as the verdict.
- `fixtures`: `gdpr_special_categories_fixture(Name, Profile)` and `gdpr_special_categories_fixture_expected(Name, Verdict)`. The planned fixture names are:
  - `not_special_category`
  - `health_explicit_consent_eligible`
  - `health_consent_further_conditions_attested`
  - `political_no_claim_ineligible`
  - `public_data_but_not_limited_ineligible`
  - `employment_law_absent_referral`
  - `scope_sex_life_unsure_referral`
  - `criminal_register_route_b_ineligible`
  - `criminal_official_authority_eligible`
  - `research_missing_keys_indeterminate`
  - `duplicate_and_unknown_key_problems`

Result constructors (exported, never called as queries):

- `special_category_verdict/4`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`
- `resolution/2`, `inputs_relied_on/1`, `provenance/2`, `outside_fact/2`
- `attested/2`, `attestation/4`, `url/2`, `document/2`

### Totality and determinism

- Every public query is total on any term and yields exactly ONE solution (COUNTING).
- Input problems come first.
- CITATIONS is the only order-free list. PROBLEMS, MISSING_KEYS, BASES, CONDITIONS, PAIRS, CONTEXT, scope and outside-fact lists are exact and ordered as stated.

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - Profile access and input check: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`, `profile_set/3`.
  - List helpers: `memberd/2`, `not_member/2`.
  - Defeaters: `not_defeated/3`, used for the defeaters (route B register, (e) limited-data cut, (a) legal bar), each guarded by `once/1` over ground input.
  - Checklist: `eval_requirements/4`, with the closure `gdpr_special_categories_requirement`, called as `(RequirementId, Profile, Status, Citation)`.
  - Constructors: `item/3`, `unmet/1`, `unknown/1`, `attribute/2`.
  - `check_true/4` and `check_false/4` are used where their status shape fits a crisp flag. `check_tri/4` is used for a judgement only if its third state accepts the atom `unsure`; otherwise the kernel judgement reader maps the states, with a note for the C15 lint.
- `validate_props` (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- Not used, with reasons:
  - `kit/compliance_lib`: its deny-overrides modality lattice has no ranked OPEN kinds and no referral statuses.
  - `kit/query_combinators` `what_if/5`: its `override_key/4` is dict-shaped, while the profile is an attribute list, so `profile_set/3` is used instead.
  - `date_time`, `deadline_lib`, `rolling_window`, `country`, currency and VAT vocabularies: no dates, money or countries are computed.
- Family backbone (`_common`, deontic): none required.

## kernel.clausal (shared floor: only what both slices and the queries need)

These predicates are shared:

- `gdpr_special_categories_input_problems/2`, with its private tables:
  - `gdpr_special_categories_contract_key(Key, Type)` in contract key order; Type is one of `claim`, `crisp`, `judgement`, `outside_fact(enabling|blocking)`;
  - the attribute-list well-formedness check (unbound KEY gives `unknown_key(Var)`; a non-ground compound KEY gives `[wrong_type(profile)]`);
  - duplicate detection, which reads no values;
  - per-type value checks, where any unbound part gives `wrong_type`.
- `gdpr_special_categories_root_order(Keys, Sorted)`: root_exports order by `@<`, without duplicates.
- Key readers, each returning a limb outcome. All read via `profile_get/3` and never by traversing the list.
  - `gdpr_special_categories_read_crisp(Profile, Key, Outcome)`: true gives met, false gives unmet, absent gives `open(absence, [Key])`.
  - `gdpr_special_categories_read_judgement(Profile, Key, Outcome)`: true gives met, false gives unmet, unsure gives `open(judgement, [Key])`, absent gives `open(absence, [Key])`.
  - `gdpr_special_categories_read_enabling_fact(Profile, Key, Outcome)`: attested true gives met, attested false gives unmet, absent gives `open(cross_reference, Key)`.
  - `gdpr_special_categories_read_blocking_fact(Profile, Key, Outcome)`: attested false gives met, absent gives met, attested true gives unmet.
- Strong Kleene combinators over the ranked outcome lattice:
  - `gdpr_special_categories_all_of(Outcomes, Outcome)`: unmet dominates; all met gives met; otherwise the highest-ranked open kind, merging the absent keys of all conjuncts still open.
  - `gdpr_special_categories_any_of(Outcomes, Outcome)`: any met gives met and names nothing; all unmet gives unmet; otherwise the highest-ranked open kind.
- `gdpr_special_categories_pairs(Profile, RowInputs, ExtraAbsentKey, Pairs)`: THE PAIRS RULE.

## Slice: processing_permitted.clausal

### Value facts owned (closed tables, in this file)

- **`gdpr_special_categories_category(Category, Kind, Keys)`**, in category order:
  - `racial_or_ethnic_origin`, `political_opinions`, `religious_or_philosophical_beliefs` and `trade_union_membership` are judgements over their `reveals_*` keys;
  - `genetic_data` is crisp over `genetic_data_present`;
  - `biometric_data` is a crisp pair over the two biometric flags;
  - `health_data` is a judgement over `concerns_health`;
  - `sex_life_or_sexual_orientation` is a judgement over `concerns_sex_life_or_sexual_orientation`.
- **`gdpr_special_categories_point(Exception, PointCitation, Conditions)`**, the closed condition lists:
  - `art9_2_a`: `[explicit_consent, specified_purposes, consent_definition, no_legal_bar]`
  - `art9_2_b`: `[necessity, employment_social_security_field, authorising_law, appropriate_safeguards]`
  - `art9_2_c`: `[necessity, vital_interest, incapacity]`
  - `art9_2_d`: `[not_for_profit_body, legitimate_activities, members_only, no_external_disclosure, appropriate_safeguards]`
  - `art9_2_e`: `[manifestly_made_public]`
  - `art9_2_f`: `[necessity, legal_claims_purpose]`
  - `art9_2_g`: `[necessity, substantial_public_interest, authorising_law, proportionate_law, suitable_measures]`
  - `art9_2_h`: `[necessity, health_care_purpose, law_or_contract, professional_secrecy]`
  - `art9_2_i`: `[necessity, public_health_interest, authorising_law, suitable_measures]`
  - `art9_2_j`: `[necessity, archiving_research_statistics_purpose, article_89_1, authorising_law, proportionate_law, suitable_measures]`
- **`gdpr_special_categories_condition_reads(Exception, Condition, Reader, Key)`**: each condition atom mapped to the key it reads and that key's type. Special readings:
  - `no_legal_bar` uses the blocking fact `prohibition_lifting_barred_by_law`.
  - `law_or_contract` is `any_of` over the enabling `health_care_law_basis_exists` and the crisp `pursuant_to_contract_with_health_professional`.
  - `professional_secrecy` reads `processed_under_professional_secrecy` and adds `eu_reg_2016_679_art_9_3`.
  - The (e) cut: `processing_limited_to_data_made_public_by_the_data_subject` false gives unmet; true or absent gives met. It adds no condition atom.
- **`gdpr_special_categories_referral_row(RowId, Input, Inputs, Citation)`**:
  - Scope rows: `scope_reveals_racial_or_ethnic_origin`, `scope_reveals_political_opinions`, `scope_reveals_religious_or_philosophical_beliefs` and `scope_reveals_trade_union_membership` cite Art 9(1). `scope_concerns_health` cites Art 4(15). `scope_concerns_sex_life_or_sexual_orientation` cites Art 9(1). Inputs are the six scope judgements.
  - `exception_a_consent_satisfies_definition` cites Art 4(11).
  - `exception_P_processing_necessary`, for P in b, c, f, g, h, i, j, cites that point.
  - `exception_b_appropriate_safeguards` and `exception_d_appropriate_safeguards`.
  - `exception_e_manifestly_made_public_by_data_subject`.
  - `exception_g_substantial_public_interest`, `exception_g_authorising_law_proportionate_and_respects_essence`, `exception_g_suitable_and_specific_measures`.
  - `exception_i_public_health_public_interest`, `exception_i_suitable_and_specific_measures`.
  - `exception_j_accordance_with_article_89_1`, `exception_j_authorising_law_proportionate_and_respects_essence`, `exception_j_suitable_and_specific_measures`.
  - Exception rows cite their point; their Inputs are every judgement key the point's limb reads.
  - `art_10_criminal_data_law_safeguards_appropriate` cites Art 10.
  - `art_9_4_applicability_health_unsure` cites Art 4(15), with Inputs `[concerns_health]`.
  - Six cross-reference rows (`cross_reference_art_9_2_b`, `_g`, `_h`, `_i`, `_j`, `cross_reference_art_10`) have Inputs `[]`.
- **Art 10 route table**:
  - `art10_official_authority` gives `[official_authority]`;
  - `art10_authorised_by_law` gives `[authorising_law, appropriate_safeguards]`.

### Rules / requirements

1. **Input check first** (kernel).
2. **Art 9 scope.** Kleene OR over the categories; produces IN, OUT, `open(absence, Keys)` or `open(judgement, Keys)`.
   - An absent crisp scope flag counts only when it matters.
   - A category true stops all scope keys from being read.
3. **Art 9 part.** NA when the scope is OUT.
   - With the scope IN or OPEN and no claim:
     - scope IN gives a missing claim, which is ineligible;
     - scope OPEN gives the scope's open outcome.
   - Otherwise the claimed point's limb is `all_of` its condition outcomes. The defeaters run first: the (a) legal bar attested true, and the (e) limited-data key false.
   - A limb already MET or UNMET names no keys.
   - With the scope OPEN, the part takes the scope's open kind, except that the limb's absence outranks the scope's judgement. Absent keys of an open limb join MISSING_KEYS.
4. **Art 9(4)**, only when the Art 9 part is MET. It is applied per reading (5) and THE LIMBS:
   - append `no_further_conditions` plus the Art 9(4) citation;
   - or stand;
   - or `open(absence, AbsentAmongThree)`;
   - or the Form 2 referral;
   - or the `art_9_4_applicability_health_unsure` referral.
5. **Art 10 part.** NA unless `criminal_offence_data_present` is true; open by absence if that flag is absent.
   - Route A is crisp.
   - Route B is `all_of` the enabling `criminal_data_authorising_law_exists` and the judgement `criminal_data_law_safeguards_appropriate`.
   - The register defeater (true only) makes route B unmet.
   - The part is `any_of` the two routes.
6. **Combination.**
   - (i) `ineligible` if any part is UNMET, or if a claim is missing. CITATIONS are those of the UNMET or claimless parts.
   - (ii) Otherwise `indeterminate(all absent keys of still-open parts, root order)`.
   - (iii) Otherwise a cross-reference referral. The first part decides, in the order Art 9 limb, Art 10, Art 9(4).
   - (iv) Otherwise an open-textured referral, on the first unsure judgement read, in root order.
   - (v) Otherwise `eligible`, with BASES, CONDITIONS and CITATIONS per VERDICT (v).
7. `special_category_scope/2` and `special_category_outside_facts/2`, as specified in THE RELATIONS.

### Verdict atoms

`eligible`, `ineligible`, `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`, all within `special_category_verdict/4`.

### Shared with another slice

Nothing beyond the kernel. This slice exports `decide_special_category_processing/2`, which `permitted_bases.clausal` reads downstream in the layer order.

### Per-rule tests (seven modes)

1. Positive per point (a)–(j), and for Art 10 routes A and B.
2. Each condition false gives ineligible, paired with a positive case.
3. Each required key absent gives an exact MISSING_KEYS.
4. Each enabling fact absent gives a Form 1 referral with an exact PAIRS.
5. Each judgement unsure gives an open-textured referral with an exact PAIRS, including the worked scope example.
6. Art 9(4): every cell of the reading (5) table, including Form 2.
7. Input problems (duplicate, wrong type, unknown key including an unbound key, unbound value) and COUNTING: exactly one solution per query, checked with `findall` and `length` of 1.

## Slice: permitted_bases.clausal

### Value facts owned

`gdpr_special_categories_base(Base, Citation)`:

| Base | Citation |
|---|---|
| `art9_2_a` … `art9_2_j` | the matching `eu_reg_2016_679_art_9_2_*` (with `eu_reg_2016_679_art_9_3` also for `art9_2_h`) |
| `art10_official_authority` | `eu_reg_2016_679_art_10` |
| `art10_authorised_by_law` | `eu_reg_2016_679_art_10` |
| `not_special_category_data` | `eu_reg_2016_679_art_9_1` and `eu_reg_2016_679_art_10` |

There are no numeric figures.

### Rules / requirements

1. `permitted_bases/2`: BASES when the STATUS is `eligible`, else `[]`.
2. `decide_permitted_bases/2`, `permitted_bases_status/2` and `permitted_bases_checklist/2`, as listed above. Each checklist item is `item(Base, met, cite(KEY))` from the base table.
3. Input problems give `permitted_bases/2` = `[]`, `permitted_bases_status/2` = `input_problems(PROBLEMS)`, and `permitted_bases_checklist/2` = `[]`.

### Verdict atoms

The verdict STATUS atoms (re-exposed), and the base atoms listed above.

### Shared with another slice

None beyond the kernel. It consumes `decide_special_category_processing/2` from `processing_permitted.clausal`, which is upstream in the layer order.

### Per-rule tests

- BASES order: Art 9 base, then Art 10 base.
- `[not_special_category_data]` when both parts are NA.
- `[]` on each non-eligible status.
- The checklist cites every base.
- One solution per call.

## queries / fixtures / facade

- `queries.clausal` re-exposes the contract relations and the scaffold facade names listed above, plus `gdpr_special_categories_what_if/4`.
- `fixtures.clausal` holds the eleven named fixtures with their expected verdicts.
- The package facade re-exports all public predicates and result constructors.
- `parameters.clausal` stays without `constant_value/2`, because this domain has no statutory figures.
