# SIGNATURE — eu/data_protection/gdpr_chapter_v_transfers

The public query surface answers one question: may this transfer take place under GDPR Chapter V, and on which basis?

- The main relation is `decide_transfer(Profile, Verdict)`.
- Every other public predicate is a projection of the single cascade outcome `gdpr_chapter_v_transfers_outcome(Profile, outcome(Requirement, Verdict, Basis))` (kernel).
- **Totality**: every predicate gives exactly ONE solution for EVERY term given as Profile. Unbound variables, partial lists and malformed elements are answered through the input check, never by failure or exception.
- **Determinism**: one solution per call, never the same answer twice.
- No figure is imported or declared: the order reads no statutory number.

## 1. Verdict status atoms (replacing the scaffold placeholders)

`{ required, permitted, not_applicable }` is REPLACED by:

| Status | Form | Meaning |
|---|---|---|
| eligible | bare atom | the transfer may take place under Chapter V; the basis is given by `transfer_basis/2` |
| ineligible | bare atom | the cascade gives no basis; the basis is `none` |
| indeterminate(MissingKeys) | compound, result constructor | MissingKeys is a non-empty list of bare key atoms, in root_exports order, no duplicates, compared in any order |
| needs_legal_review(Reason, Context) | compound, result constructor | Reason is `open_textured(Input, cite(Key))` or `cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3))` |
| input_problems(Problems) | compound, result constructor | Problems are `duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)` or `wrong_type(profile)` |

The bare atom `indeterminate` is NEVER written: it would shadow the arity-1 compound of the same name.

**Basis atoms**: `art45_adequacy`, `art46_safeguards`, `art49_derogation`, `none`.

**Requirement ids** (cascade order): `art45_adequacy`, `art46_safeguards`, `art49_derogation`. `none` is used only with input problems.

**Result constructors** (exported, never queried): `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `resolution/2`, `inputs_relied_on/1`, `provenance/2` (declared, not emitted), `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`.

**Context shapes:**

- cross reference: `[resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on(Pairs)]`
- open textured: `[inputs_relied_on(Pairs)]`

**Pairs** are compared in order:

1. `derogation_claimed-Claim`, only when that key is present;
2. then, in root_exports order, the Key-Value pair of every present judgement key the ending stage read;
3. and `adequacy_decision_in_force-absent` when that fact is absent.

The four further outside facts are never pairs.

**Facade-only checklist statuses** (used by `transfer_basis_checklist/2`, D-P5):

- `met`
- `unmet(Reason)`, with Reason one of: `adequacy_decision_attested_false`, `safeguard_judged_false`, `no_derogation_claimed`, `derogation_not_made_out`, `public_authority_public_powers`, `point_made_out_second_subparagraph_excluded`
- `not_supplied`
- `open(Verdict)`, wrapping the non-final verdict exactly as `decide_transfer/2` gives it.

## 2. Profile keys (nineteen, exactly; root_exports order = input_contract order)

Profile is `[attribute(Key, Value), ...]`, read only with formalize_lib `profile_get/3`, presence first. There are no numeric keys and no dates. The attestation At argument is host-supplied and never inspected.

| # | Key | Kind | Values |
|---|---|---|---|
| 1 | adequacy_decision_in_force | outside fact (enabling, A2) | attested(true or false, attestation(By, At, Reason, Evidence)); absent = fail-closed absent |
| 2 | derogation_claimed | selector | art49_1_a, art49_1_b, art49_1_c, art49_1_d, art49_1_e, art49_1_f, art49_1_g, art49_1_second_subpara; absent = no claim |
| 3 | public_authority_public_powers | crisp, defeater | true, false |
| 4 | explicit_consent_obtained | crisp | true, false |
| 5 | register_public_by_law | crisp | true, false |
| 6 | register_consultation_conditions_fulfilled | crisp | true, false |
| 7 | register_not_entire | crisp | true, false |
| 8 | register_requester_condition_met | crisp (only false defeats) | true, false |
| 9 | safeguard_in_place | judgement | true, false, unsure |
| 10 | contract_necessity | judgement | true, false, unsure |
| 11 | data_subject_interest_contract_necessity | judgement | true, false, unsure |
| 12 | important_public_interest | judgement | true, false, unsure |
| 13 | legal_claims_necessity | judgement | true, false, unsure |
| 14 | vital_interests_necessity | judgement | true, false, unsure |
| 15 | legitimate_interests_derogation | judgement | true, false, unsure |
| 16 | transfer_is_onward_transfer | outside fact, recorded only | attested(true or false, attestation(...)) |
| 17 | binding_corporate_rules_approved | outside fact, read by stage two | attested(true or false, attestation(...)) |
| 18 | third_country_judgment_or_decision_requires_transfer | outside fact, recorded only | attested(true or false, attestation(...)) |
| 19 | international_agreement_basis_for_judgment_or_decision | outside fact, recorded only | attested(true or false, attestation(...)) |

If the existing manifest root_exports order differs, the manifest governs (NOTES D-P11).

**Evidence values**: `url(Url, RetrievedAt)`, `document(UploadId, Sha256)` or `none`. Evidence is copied and never read.

**manifest `outside_facts:`** declares all five outside facts with:

- `fetcher: none`
- `precedence: [attested, fetched]`
- `absent: fail_closed`
- `enabling: true` only for `adequacy_decision_in_force`

## 3. Citation-key atoms (canonical lexicon scheme, fixed by the order; D-P12)

| Citation key | Pinned unit | Used by |
|---|---|---|
| eu_reg_2016_679_art_44 | 02016R0679-20160504#art_044 | `outside_facts:` declaration of transfer_is_onward_transfer; never in an answer |
| eu_reg_2016_679_art_45 | article 45 | cross_reference_unresolved first argument |
| eu_reg_2016_679_art_45_1 | #parag_045.001 | facade checklist stage-one item |
| eu_reg_2016_679_art_45_3 | #parag_045.003 | cross_reference_unresolved target and resolution/2 |
| eu_reg_2016_679_art_46 | article 46 | referral row: safeguard_in_place |
| eu_reg_2016_679_art_46_1 | #parag_046.001 | facade checklist stage-two item (safeguard route) |
| eu_reg_2016_679_art_46_2_b | #point_046.002_b | facade checklist stage-two item (binding corporate rules route) |
| eu_reg_2016_679_art_47_1 | #parag_047.001 | `outside_facts:` declaration of binding_corporate_rules_approved |
| eu_reg_2016_679_art_48 | #art_048 | `outside_facts:` declarations of the two Art 48 facts; never in an answer |
| eu_reg_2016_679_art_49_1 | #parag_049.001 | facade checklist item when no derogation is claimed |
| eu_reg_2016_679_art_49_1_a | #point_049.001_a | facade checklist (point (a)) |
| eu_reg_2016_679_art_49_1_b | #point_049.001_b | referral row: contract_necessity |
| eu_reg_2016_679_art_49_1_c | #point_049.001_c | referral row: data_subject_interest_contract_necessity |
| eu_reg_2016_679_art_49_1_d | #point_049.001_d | referral row: important_public_interest |
| eu_reg_2016_679_art_49_1_e | #point_049.001_e | referral row: legal_claims_necessity |
| eu_reg_2016_679_art_49_1_f | #point_049.001_f | referral row: vital_interests_necessity |
| eu_reg_2016_679_art_49_1_g | #point_049.001_g | facade checklist (point (g)) |
| eu_reg_2016_679_art_49_1_second_subpara | #parag_049.001 second subparagraph | referral row: legitimate_interests_derogation |
| eu_reg_2016_679_art_49_2 | #parag_049.002 | registry: gloss of the point (g) register flags |
| eu_reg_2016_679_art_49_3 | #parag_049.003 | facade checklist item when the defeater fires |
| eu_reg_2016_679_art_49_4 | #parag_049.004 | registry: gloss of important_public_interest |

No citation stands for Art 96 (reading 8), for Art 45(8) (fetcher none) or for Art 46(2) points other than (b).

## 4. Public predicates (one line each)

**Order interface** (names and arities fixed):

- `decide_transfer(Profile, Verdict)`: the cascade verdict, from eligible, ineligible, indeterminate(MissingKeys), needs_legal_review(Reason, Context) or input_problems(Problems) — GDPR Arts 44, 45(1), 46(1), 49(1).
- `transfer_basis(Profile, Basis)`: art45_adequacy, art46_safeguards or art49_derogation when the verdict is eligible, else none — GDPR Arts 45(1), 46(1)/(2)(b), 49(1).
- `transfer_outside_facts(Profile, OutsideFacts)`: the list is built as follows, or `input_problems(Problems)` with input problems — GDPR Arts 44, 45(3), 47(1), 48.
  - It starts with `[outside_fact(adequacy_decision_in_force, AttestedOrAbsent)]`.
  - Then, in root_exports order, comes `outside_fact(Key, Attested)` for each of the four further facts that is PRESENT.
- `gdpr_chapter_v_transfers_input_problems(Profile, Problems)`: the input check (INPUT CONTRACT); `[]` when well-formed. It never fails or raises — no article (contract).
- `transfer_permitted(Profile, Permitted)`: compliance check (#13). Permitted is `true` for eligible, `false` for ineligible, else the non-final status compound — GDPR Art 44.
- `transfer_verdict(Profile, Verdict, Basis)`: decide_transfer/2 and transfer_basis/2 together, one solution — GDPR Arts 45, 46, 49.
- `transfer_checklist(Profile, Items)`: `[Basis]` when eligible, else `[]` (input problems included) — GDPR Arts 45, 46, 49.
- `transfer_requirement(Profile, Requirement, Verdict, Basis)`: the requirement id of the ending stage, with the verdict and basis — GDPR Arts 45, 46, 49.
  - With input problems it gives `none, input_problems(Problems), none`.
- `transfer_requirement_ids(Ids)`: the constant `[art45_adequacy, art46_safeguards, art49_derogation]`. It has no input check — GDPR Arts 45, 46, 49.

**Scaffold facade** (kept names, D-P6):

- `transfer_status(Profile, Status)`: status determination (#3); Status is exactly the Verdict of decide_transfer/2 — GDPR Art 44.
- `decide_transfer_basis(Profile, Basis)`: exactly transfer_basis/2 — GDPR Arts 45, 46, 49.
- `transfer_basis_status(Profile, Requirement)`: the Requirement of transfer_requirement/4 (none with input problems) — GDPR Arts 45, 46, 49.
- `transfer_basis_checklist(Profile, Items)`: eligibility (#2) and justification (#7). It gives one `item(StageId, Status, cite(Key))` per stage reached, in cascade order, and `[]` with input problems — GDPR Arts 45(1), 46(1), 46(2)(b), 49(1), 49(3).
- `gdpr_chapter_v_transfers_what_if(Profile, Key, Value, Verdict)`: the decide_transfer/2 verdict of Profile with `attribute(Key, Value)` set by profile_set/3 — GDPR Arts 44–49.
- **fixtures**: `gdpr_chapter_v_transfers_fixture(Name, Profile)` and `gdpr_chapter_v_transfers_fixture_expected(Name, Verdict, Basis)`, one solution per Name — the cases of section 9.

## 5. kernel.clausal (the shared floor: ONLY what both slices share; NOTES D-P1)

**Value facts**:

- `gdpr_chapter_v_transfers_contract_key(Position, Key, Kind)`: the nineteen rows; Kind is one of outside_fact, selector, crisp, judgement.
- `gdpr_chapter_v_transfers_derogation_atom(Claim)`: the eight claims.
- `gdpr_chapter_v_transfers_referral_row(Input, CitationKey)`: the seven rows of the ANSWER FORM.
- `gdpr_chapter_v_transfers_carve_out_point(Claim)`: art49_1_a, art49_1_b, art49_1_c, art49_1_second_subpara (Art 49(3)).

**Shared predicates** (each gives one solution):

- `gdpr_chapter_v_transfers_input_problems/2`. Algorithm:
  1. Check that the term is a proper list with no unbound element, all elements `attribute(_, _)`; otherwise `[wrong_type(profile)]`.
  2. For each contract key in contract order: if it occurs twice or more, `duplicate_key(Key)`; else if it is present with a value outside its type, `wrong_type(Key)`.
  3. Then `unknown_key(Key)` for each non-contract key, by first occurrence, deduplicated with `==`.
  4. Values are guarded with nonvar/ground; an attestation must be `attestation/4` with each argument ground.
- `gdpr_chapter_v_transfers_outside_fact_state(Profile, Key, State)`: State is `true`, `false` or `absent`, read from `attested(Value, _)`.
- `gdpr_chapter_v_transfers_judgement_limb(Profile, Key, Result)` and `gdpr_chapter_v_transfers_crisp_limb(Profile, Key, Result)`: Result is `met`, `unmet` or `open(MissingKeys, UnsureKeys)`.
- `gdpr_chapter_v_transfers_conjunction(Results, Result)` and `gdpr_chapter_v_transfers_negation(Result, Negated)`: strong Kleene (NOTES S4.2). Keys are merged in root_exports order.
- `gdpr_chapter_v_transfers_defeated(Claim, Profile)`: the Art 49(3) defeater. It holds only on a present `public_authority_public_powers` = `true` and a carve-out claim, checked with a guarded `once/1`.
- `gdpr_chapter_v_transfers_point(Profile, Claim, Result)`: evaluates one Art 49(1) point:
  - (a)–(c): the defeater, then the key;
  - (d)–(f): the judgement;
  - (g): three required flags conjoined; `register_requester_condition_met` is unmet only on a present `false`;
  - second subparagraph: the defeater, then `legitimate_interests_derogation` conjoined with the negation of each point (a)–(g).
- `gdpr_chapter_v_transfers_read_judgements(Profile, Claim, Keys)`: the judgement keys stage three reads for a claim. For the second subparagraph these are the (b)–(f) judgements plus `legitimate_interests_derogation`.
- `gdpr_chapter_v_transfers_pairs(Profile, Keys, Pairs)`: the PAIRS rule.
- `gdpr_chapter_v_transfers_outcome(Profile, outcome(Requirement, Verdict, Basis))`: the cascade (NOTES S4.3). It has disjoint clauses, one per route, with ground verdicts in the head (C17), and no cut or if-then-else.

## 6. Slice: transfer.clausal (the Chapter V verdict)

**Value facts owned**:

- `transfer_requirement_ids/1`: the constant cascade order.
- The status-to-permitted table:
  - `eligible` gives `true`;
  - `ineligible` gives `false`;
  - a non-final status passes through.

There are no thresholds, periods or tables. parameters.clausal stays empty of figures (the Art 45(3) four-year review is not read).

**Rules / requirements**:

- The verdict projections: decide_transfer/2, transfer_status/2, transfer_permitted/2, transfer_verdict/3, transfer_checklist/2, transfer_requirement/4, transfer_requirement_ids/1.
- transfer_outside_facts/2: built from the profile and the input check, not from the outcome; it records the facts whatever the status.
- The requirement rows:
  - art45_adequacy: stage one, Art 45(1);
  - art46_safeguards: stage two, Arts 46(1), 46(2)(b), 47(1);
  - art49_derogation: stage three, Art 49(1)–(4).

**Verdict atoms**: eligible, ineligible, indeterminate/1, needs_legal_review/2, input_problems/1; permitted values true, false.

**Shares from kernel**: gdpr_chapter_v_transfers_outcome/2, gdpr_chapter_v_transfers_input_problems/2, gdpr_chapter_v_transfers_outside_fact_state/3.

**Per-rule tests** (tests/test_transfer.clausal):

- Each route of NOTES S4.3 gets a positive test, paired with a negative test over the same case.
- Readings 1–7 and Q1–Q12 are pinned as current behaviour.
- `length(Answers, 1)` holds for every predicate over every fixture and over malformed terms: an unbound variable, a partial list, `[_]`, `[foo]`, an attribute with an unbound key or value.
- MISSING_KEYS and PROBLEMS are compared after sorting. PAIRS and the outside-fact list are compared in order.

**Checklist and verdict**: transfer_checklist/2 gives `[Basis]` or `[]`.

## 7. Slice: transfer_basis.clausal (the basis and its justification)

**Value facts owned**:

- `transfer_basis_stage_citation(StageId, Route, CitationKey)`:
  - art45_adequacy, decision: eu_reg_2016_679_art_45_1
  - art46_safeguards, binding_corporate_rules: eu_reg_2016_679_art_46_2_b
  - art46_safeguards, safeguard: eu_reg_2016_679_art_46_1
  - art46_safeguards, cross_reference: eu_reg_2016_679_art_45_3
  - art49_derogation, no_claim: eu_reg_2016_679_art_49_1
  - art49_derogation, each claim: the point citation (art_49_1_a … art_49_1_g, art_49_1_second_subpara)
  - art49_derogation, defeated: eu_reg_2016_679_art_49_3

**Rules / requirements**: transfer_basis/2, decide_transfer_basis/2, transfer_basis_status/2, transfer_basis_checklist/2.

**Checklist items** of transfer_basis_checklist/2 (in cascade order, stopping at the ending stage):

- Stage one: `met`, `unmet(adequacy_decision_attested_false)` or `not_supplied`.
- Stage two (if reached): `met`, `unmet(safeguard_judged_false)` or `open(Verdict)`.
- Stage three (if reached):
  - `met`;
  - `unmet(no_derogation_claimed)`;
  - `unmet(public_authority_public_powers)`;
  - `unmet(point_made_out_second_subparagraph_excluded)`;
  - `unmet(derogation_not_made_out)`;
  - `open(Verdict)`.

Every item carries `cite(Key)`.

**Verdict atoms**: basis atoms art45_adequacy, art46_safeguards, art49_derogation, none; checklist statuses per section 1.

**Shares from kernel**: gdpr_chapter_v_transfers_outcome/2, gdpr_chapter_v_transfers_point/3, gdpr_chapter_v_transfers_defeated/2, gdpr_chapter_v_transfers_outside_fact_state/3, gdpr_chapter_v_transfers_input_problems/2.

**Per-rule tests** (tests/test_transfer_basis.clausal):

- the basis is none for every non-final status;
- every checklist item is cited (validate_props prop_citation_complete);
- the defeater item cites Art 49(3);
- binding corporate rules MET cites Art 46(2)(b);
- one solution per call.

## 8. Other modules

- **citations.clausal**: `gdpr_chapter_v_transfers_citation(Key, Instrument, Unit, Gloss)` for every key of section 3. It owns no rule.
- **parameters.clausal**: the version pin of 02016R0679-20160504 and its in-force date. No `constant_value` is declared, because the order reads no figure.
- **queries.clausal**:
  - gdpr_chapter_v_transfers_what_if/4;
  - the query-type registrations: #13 transfer_permitted/2, #3 transfer_status/2, #2 decide_transfer/2 with transfer_basis_checklist/2, #7 transfer_basis_checklist/2.
- **fixtures.clausal**: the section 9 cases.
- **package facade**: re-exports every predicate of section 4 and the result constructors, and nothing else.

## 9. Fixtures (Name: expected Verdict, Basis)

A = `attestation(fixture_host, fixture_time, fixture_reason, none)`.

| Name | Profile | Expected verdict | Basis |
|---|---|---|---|
| adequacy_true | adequacy attested(true, A) | eligible | art45_adequacy |
| binding_corporate_rules_over_false_safeguard | adequacy false, binding corporate rules true, safeguard_in_place false | eligible | art46_safeguards |
| binding_corporate_rules_adequacy_absent_safeguard_unsure | adequacy absent, binding corporate rules true, safeguard_in_place unsure | eligible | art46_safeguards |
| safeguard_true_adequacy_absent | adequacy absent, safeguard_in_place true | eligible | art46_safeguards (outside facts: `[outside_fact(adequacy_decision_in_force, absent)]`) |
| adequacy_absent_safeguard_false_claim_a | adequacy absent, safeguard_in_place false, derogation_claimed art49_1_a | needs_legal_review(cross_reference_unresolved(...), [resolution(...), inputs_relied_on([derogation_claimed-art49_1_a, adequacy_decision_in_force-absent, safeguard_in_place-false])]) | none |
| adequacy_absent_safeguard_absent | adequacy absent, safeguard_in_place absent | cross-reference referral with inputs_relied_on([adequacy_decision_in_force-absent]) | none |
| adequacy_false_safeguard_absent | adequacy false, safeguard_in_place absent | indeterminate([safeguard_in_place]) | none |
| adequacy_false_safeguard_unsure_claim_b_absent | adequacy false, safeguard_in_place unsure, claim art49_1_b, contract_necessity absent | indeterminate([contract_necessity]) | none |
| adequacy_false_safeguard_unsure_claim_b_true | adequacy false, safeguard_in_place unsure, claim art49_1_b, contract_necessity true | needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), [inputs_relied_on([derogation_claimed-art49_1_b, safeguard_in_place-unsure])]) | none |
| no_claim | adequacy false, safeguard_in_place false, no claim | ineligible | none |
| consent_made_out | adequacy false, safeguard_in_place false, claim art49_1_a, consent true | eligible | art49_derogation |
| consent_public_powers | as consent_made_out, with public_authority_public_powers true | ineligible | none |
| public_interest_public_powers | claim art49_1_d, public_authority_public_powers true, important_public_interest true | eligible | art49_derogation |
| legal_claims_unsure | claim art49_1_e, legal_claims_necessity unsure | needs_legal_review(open_textured(legal_claims_necessity, cite(eu_reg_2016_679_art_49_1_e)), [inputs_relied_on([derogation_claimed-art49_1_e, legal_claims_necessity-unsure])]) | none |
| register_requester_absent | claim art49_1_g, three register flags true, register_requester_condition_met absent | eligible | art49_derogation |
| register_requester_false | claim art49_1_g, register_requester_condition_met false | ineligible | none |
| register_flags_absent | claim art49_1_g, only register_consultation_conditions_fulfilled true | indeterminate([register_public_by_law, register_not_entire]) | none |
| register_public_false | claim art49_1_g, register_public_by_law false, the other flags absent | ineligible | none |
| second_subparagraph_point_met | claim art49_1_second_subpara, consent true, legitimate_interests_derogation true | ineligible | none |
| second_subparagraph_made_out | claim art49_1_second_subpara; consent, the five point judgements and register_public_by_law false; legitimate_interests_derogation true | eligible | art49_derogation |
| second_subparagraph_contract_unsure | as second_subparagraph_made_out, with contract_necessity unsure | needs_legal_review(open_textured(contract_necessity, cite(eu_reg_2016_679_art_49_1_b)), [inputs_relied_on([derogation_claimed-art49_1_second_subpara, contract_necessity-unsure, data_subject_interest_contract_necessity-false, important_public_interest-false, legal_claims_necessity-false, vital_interests_necessity-false, legitimate_interests_derogation-true])]) | none |
| malformed | unknown key, crisp key given unsure, duplicated key | input_problems([duplicate_key(...), wrong_type(explicit_consent_obtained), unknown_key(...)]) | none |
| onward_and_article_48_recorded | adequacy true plus the three recorded facts | eligible | art45_adequacy (outside facts list all four in root_exports order) |
| binding_corporate_rules_false_inert | as no_claim, with binding corporate rules attested false | ineligible | none |

## 10. Planned reuse (manifest `uses:`)

**formalize_lib:**

- profile_get/3, profile_has/2, profile_lacks/2: all profile reads;
- profile_set/3: what-if;
- memberd/2, not_member/2: guarded membership;
- not_defeated/3: the Art 49(3) defeater gate, with DefeatPred `gdpr_chapter_v_transfers_defeated`;
- item/3, unmet/1: facade checklist items;
- attribute/2.

**validate_props** (tests): run_props/1, prop_totality/3, prop_determinism/3, prop_citation_complete/3, prop_missing_key_coverage/3, bad_citation/1.

**Not used, with reason** (NOTES D-P9, D-P10):

- assess/6, eval_requirements/4, check_tri/4, and_status/2: the cascade is ordered, and limbs need a separate OPEN BY JUDGEMENT state;
- kit/compliance_lib: a subsidiarity cascade, not a modality lattice;
- kit/query_combinators what_if/5: it overrides a dict; the profile is an attribute list;
- deadline_lib, date_time, rolling_window: no dates and no plans;
- currency_vocab, vat_category, country: no such keys.

**Family backbone (`_common`)**: none planned. The deontic `_common` predicates will be adopted at P2 if they offer an attested-outside-fact reader. Otherwise the kernel reader stays local, and is noted as a kit candidate (NOTES S4.6).
