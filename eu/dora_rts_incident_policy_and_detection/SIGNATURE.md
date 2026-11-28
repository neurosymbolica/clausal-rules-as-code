# SIGNATURE — eu/dora_rts_incident_policy_and_detection

Shape family: **deontic**.

Layout: `kernel -> citations -> parameters -> dora_rts_incident_policy_and_detection -> queries -> fixtures -> package facade`. Seven test modes, v2 manifest. File and module names stay as scaffolded.

## 0. Public query surface

Every public predicate:

- takes `Profile`, an attribute list `[attribute(Key, Value), ...]` read ONLY through `profile_get/3`;
- yields EXACTLY ONE solution;
- runs the input check first.

The contract names `rts_incident_policy_and_detection_duties_*` are fixed by the order's INTERFACE. They are kept verbatim even though they do not carry the `dora_` prefix. Every other public and internal predicate uses the prefix `dora_rts_incident_policy_and_detection_`.

**Totality.** Each query is total over all terms: well-formed, ill-formed and partly unbound profiles all get an answer.

**Determinism.** Each query gives one solution, and no query ever fails or raises.

**Figures.** There are none to import. The order has no threshold, period or amount, so `parameters.clausal` declares no `constant_value/2`. Its stub is reduced to a comment that records this.

## 1. Verdict STATUS atoms

These replace the scaffold placeholders `{ required, permitted, not_applicable }`.

**Final answers:**

| Atom or compound | Returned by |
|---|---|
| `required(Duties)` (arity 1) | `_required` |
| `complete` | `_complete` |
| `incomplete` | `_complete` |
| `none_outstanding` | `_outstanding` |
| `outstanding(Duties)` (arity 1) | `_outstanding` |
| `simplified_framework_entity` | all three queries |

**Statuses (non-final; their CITATIONS are always `[]`):**

- `indeterminate([Key])`: exactly one bare key. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`: optionally followed by one unscored `provenance(Clause, Citations)`.
- `input_problems(Problems)`: `Problems` lists `duplicate_key(Key)`, `wrong_type(Key)` (including `wrong_type(profile)`) and `unknown_key(Key)` terms.

**Checklist and eligibility labels** (query type #2):

- `labels(complete, unsettled, incomplete)`.
- `unsettled` replaces `indeterminate` so that no bare atom shadows the arity-1 `indeterminate/1`.

**Compliance modalities** (query type #13): `obligatory`, `permitted`, `forbidden`.

**verdict_vocabulary:**

```
complete, incomplete, none_outstanding, simplified_framework_entity,
required, outstanding, indeterminate, needs_legal_review, input_problems,
unsettled
```

`true` and `false` are never pinned in verdict_vocabulary or root_exports.

**Result constructors** (exported, never called as queries):

```
required/1, outstanding/1, indeterminate/1, needs_legal_review/2,
open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1,
unknown_key/1, wrong_type/1, duplicate_key/1
```

**Duty atoms** (result atoms only, never profile keys), in DUTY ORDER:

1. `ict_related_incident_policy`
2. `documentation_of_incident_management_process`
3. `list_of_relevant_contacts`
4. `incident_management_mechanisms`
5. `retention_of_incident_evidence`
6. `analysis_of_significant_or_recurring_incidents`
7. `secure_retention_of_incident_evidence`
8. `detection_and_response_roles_and_responsibilities`
9. `collection_monitoring_and_analysis`
10. `identification_of_anomalies_and_alerting_tools`
11. `prioritisation_of_alerts`
12. `recording_and_evaluation_of_anomalous_activities`
13. `automated_alerts_on_data_source_and_log_integrity`
14. `protection_of_records_of_anomalous_activities`
15. `logging_of_detected_anomalous_activities`
16. `consideration_of_incident_detection_criteria`
17. `consideration_of_criticality_of_affected_services`

## 2. Profile keys

There are eighteen keys, in this order. This is the order of root_exports and of input_contract.

The order has no numeric or date key, so no unit suffix and no `date(Y, M, D)` term is needed. Values are the atoms `true`, `false` and `unsure` only, never Python booleans or strings.

| # | Key | Type |
|---|---|---|
| 1 | `financial_entity_is_article_16_1_entity` | fact: `boolean` = `true` or `false` (`unsure` gives `wrong_type`) |
| 2 | `ict_related_incident_policy_developed_documented_and_implemented` | judgement |
| 3 | `ict_related_incident_management_process_documented` | judgement |
| 4 | `list_of_relevant_internal_and_external_contacts_established` | judgement |
| 5 | `technical_organisational_and_operational_incident_management_mechanisms_operated` | judgement |
| 6 | `incident_evidence_retained_for_a_period_no_longer_than_necessary` | judgement |
| 7 | `mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented` | judgement |
| 8 | `incident_evidence_retained_in_a_secure_manner` | judgement |
| 9 | `clear_roles_and_responsibilities_for_detection_and_response_set` | judgement |
| 10 | `factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed` | judgement |
| 11 | `anomalous_activities_identified_and_alerting_tools_implemented` | judgement |
| 12 | `alerts_prioritised_within_expected_resolution_time` | judgement |
| 13 | `information_on_anomalous_activities_recorded_analysed_and_evaluated` | judgement |
| 14 | `alerting_tools_include_automated_alerts_on_data_source_and_log_integrity` | judgement |
| 15 | `records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access` | judgement |
| 16 | `information_on_each_detected_anomalous_activity_logged` | judgement |
| 17 | `criteria_triggering_incident_detection_and_response_considered` | judgement |
| 18 | `criticality_of_affected_services_considered` | judgement |

**Judgement type.** `one_of boolean or unsure`, i.e. `true`, `false` or `unsure`.

## 3. Citation-key atoms

These use the canonical scheme of `_lexicon/citations.yaml` and form the citation_vocabulary. Short forms are never invented.

| Citation key | Provision |
|---|---|
| `eu_reg_2022_2554_art_16_1` | DORA Art 16(1), first subparagraph (gate) |
| `eu_reg_2024_1774_art_22` | RTS Art 22, lead words and second subparagraph (duties 1, 7) |
| `eu_reg_2024_1774_art_22_a` | RTS Art 22(a) |
| `eu_reg_2024_1774_art_22_b` | RTS Art 22(b), points (i)–(iii) |
| `eu_reg_2024_1774_art_22_c` | RTS Art 22(c) |
| `eu_reg_2024_1774_art_22_d` | RTS Art 22(d) |
| `eu_reg_2024_1774_art_22_e` | RTS Art 22(e) |
| `eu_reg_2024_1774_art_23_1` | RTS Art 23(1) |
| `eu_reg_2024_1774_art_23_2` | RTS Art 23(2), second subparagraph (duty 13); also the fixed-citation paragraph key |
| `eu_reg_2024_1774_art_23_2_a` | RTS Art 23(2)(a), points (i)–(iii) |
| `eu_reg_2024_1774_art_23_2_b` | RTS Art 23(2)(b) |
| `eu_reg_2024_1774_art_23_2_c` | RTS Art 23(2)(c) |
| `eu_reg_2024_1774_art_23_2_d` | RTS Art 23(2)(d) |
| `eu_reg_2024_1774_art_23_3` | RTS Art 23(3) |
| `eu_reg_2024_1774_art_23_4` | RTS Art 23(4), points (a)–(c) |
| `eu_reg_2024_1774_art_23_5` | RTS Art 23(5), points (a)–(d) |
| `eu_reg_2024_1774_art_23_6` | RTS Art 23(6) |

**THE FIXED CITATIONS:**

```
[cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1),
 cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3),
 cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5),
 cite(eu_reg_2024_1774_art_23_6)]
```

`citations.clausal` holds one `citation(Key, Instrument, Unit, Gloss)` fact per key, with the pinned unit ids (`32024R1774#art_022`, …, `32022R2554#parag_016.001`).

## 4. Public predicates

Each line gives a description and a citation.

**Contract queries (the called contract):**

- `rts_incident_policy_and_detection_duties_required(Profile, Result, Citations)`: `required(AllSeventeenDuties)` with THE FIXED CITATIONS, or `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`, or `indeterminate([financial_entity_is_article_16_1_entity])`, or `input_problems(P)`. It reads the gate only and never refers. Steps R0, R-G1, R-G2, R1. Cites RTS Arts 22, 23(1)–(6) and DORA Art 16(1).
- `rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations)`: steps in this order:
  - S0: input problems.
  - S-G1: gate true gives `simplified_framework_entity`.
  - S-G2: gate absent gives `indeterminate([gate])`.
  - S1: any duty key false gives `incomplete` with the fixed citations.
  - S2: first absent duty key gives `indeterminate([Key])`.
  - S3: first unsure duty key gives `needs_legal_review(open_textured(Key, cite(C)), [inputs_relied_on(Pairs)])`.
  - S4: otherwise `complete` with the fixed citations.
  
  Cites RTS Arts 22 and 23 and DORA Art 16(1).
- `rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations)`: steps in this order:
  - M0: input problems.
  - M-G1: gate true gives `simplified_framework_entity`.
  - M-G2: gate absent gives `indeterminate([gate])`.
  - M1: first absent duty key gives `indeterminate([Key])` (a false key does not stop the walk).
  - M2: first unsure duty key gives `needs_legal_review(...)`.
  - M3: if no duty fails, `none_outstanding` with the fixed citations; otherwise `outstanding(FailingDutiesInDutyOrder)` with each failing duty's citation, set-deduplicated.
  
  Cites RTS Arts 22 and 23 and DORA Art 16(1).
- `dora_rts_incident_policy_and_detection_input_problems(Profile, Problems)`: the input check of THE INPUT CHECK. It runs over the input_contract key order:
  - first, per contract key, `duplicate_key(K)` (values not read), else `wrong_type(K)`;
  - then `unknown_key(K)` per non-contract key, in first-occurrence order, compared by `==`.
  
  A non-attribute-list profile (unbound, partial, or with an unbound or non-`attribute/2` element) gives `[wrong_type(profile)]`. A well-formed profile gives `[]`. It never fails, never raises and never binds caller variables. Cites the input contract.

**Package facade (scaffold names kept):**

- `decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(Status, Citations))`: the headline verdict. `Status` and `Citations` are exactly the Result and Citations of `rts_incident_policy_and_detection_duties_complete/3`. Cites RTS Arts 22 and 23 and DORA Art 16(1).
- `dora_rts_incident_policy_and_detection_status(Profile, Status)`: the Status of the decide predicate only, with one solution. Same citations.
- `dora_rts_incident_policy_and_detection_checklist(Profile, Checklist)`: query types #2 eligibility and #7 justification.
  - It returns `assessment(Profile, Decision, Items)` built by `assess/6` over the seventeen duty ids, with the requirement closure `dora_rts_incident_policy_and_detection_requirement` and `labels(complete, unsettled, incomplete)`.
  - Each item is `item(DutyAtom, Status, cite(CitationKey))`, with Status `met`, `unmet(duty_not_performed(Key))` or `unknown([Key])`. `unsure` maps to `unknown([Key])` through `check_tri/4`.
  - Every item carries its `cite(...)` provenance, met items included.
  - When the gate is true, every requirement is DEFEATED. The checklist is then the single item `item(article_16_1_exemption, met, cite(eu_reg_2022_2554_art_16_1))` and Decision is `simplified_framework_entity`.
  - When the gate is absent, the checklist is `item(article_16_1_exemption, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))` and Decision is `unsettled`.
  - Input problems give Decision `input_problems(P)` and items `[]`.
  - Cites the per-duty RTS units.
- `dora_rts_incident_policy_and_detection_what_if(Profile, Key, Value, Result)`: the counterfactual. It uses `what_if/5` from kit/query_combinators with the closure `decide_dora_rts_incident_policy_and_detection`. It replaces or adds `attribute(Key, Value)` and re-decides. Result is the new `dora_rts_incident_policy_and_detection_verdict(Status, Citations)`. Cites as decide.
- `dora_rts_incident_policy_and_detection_compliance_check(Profile, Action, Verdict)`: query type #13. `Action` is `omit(DutyAtom)` or `perform(DutyAtom)`.
  - The norm table is `nm(DutyAtom, obligatory)` for each duty, applying iff the gate is false and not defeated.
  - It is evaluated through `compliance_check/7` of kit/compliance_lib (deny-overrides, closed world on the gate only).
  - Verdict is one of:
    - `compliance(Action, Modality, Citations)`;
    - `input_problems(P)`;
    - `indeterminate([financial_entity_is_article_16_1_entity])`;
    - `unknown_duty(Action)` for an unknown duty atom.
  - Gate false: `omit(D)` is `forbidden` and `perform(D)` is `obligatory`, citing the duty's own citation.
  - Gate true: `compliance(Action, permitted, [cite(eu_reg_2022_2554_art_16_1)])`. Under these articles the act is not owed; the simplified framework is not formalised.
  - It reads no judgement key: it answers 'is this act allowed or required now', not 'was it done'.
  - Cites the per-duty RTS units and DORA Art 16(1).
- `dora_rts_incident_policy_and_detection_fixture(Name, Profile)` and `dora_rts_incident_policy_and_detection_expected(Name, Query, Result, Citations)`: the fixtures (Section 7).

## 5. Planned reuse (manifest `uses:`)

- **formalize_lib:**
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`: the only profile access.
  - `check_tri/4`: the tri-state duty check, so it is not re-implemented (C15).
  - `assess/6`, `eval_requirements/4`, `decide_labeled/3`: the checklist engine (no hand-rolled findall row helper, R1).
  - `not_defeated/3`: the defeasible applicability of each duty against the Art 16(1) defeater.
  - `memberd/2`, `not_member/2`: deterministic membership.
  - The constructors `attribute/2`, `item/3`, `unknown/1`, `unmet/1`, `labels/3`, `assessment/3`.
  - The vocabulary atoms `met`, `applicable`, `inapplicable`.
- **kit.query_combinators:** `what_if/5` (the what-if facade), `failing_ids/4` (to cross-check the `outstanding` list in tests only), `override_key/4`.
- **kit.compliance_lib:** `nm/2`, `compliance_check/7`, `verdict/5` (the compliance facade).
- **validate_props:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`, `declare_vacuous/1`. `prop_boundary_coverage` is declared vacuous because there is no numeric boundary.
- **Not used:**
  - deadline_lib, rolling_window, date_time: no date is read.
  - currency_vocab, vat_category: no money is involved.
  - country.
- **Family backbone (`_common`, deontic):** the shared result-constructor declarations and the status-precedence documentation only. All logic is local to the slice.

## 6. Slice: `dora_rts_incident_policy_and_detection.clausal`

This is the single self-contained determination slice. It covers the duties of RTS Arts 22–23 under the DORA Art 16(1) gate.

### 6.1 Value facts owned (live in this file only)

There are NO numeric figures, periods or thresholds, so there is no `constant_value/2`. The statutory 'values' are tables.

- **Contract key order.** `dora_rts_incident_policy_and_detection_contract_key(Position, Key, Type)`: eighteen rows, positions 1–18, with Type `fact` for the gate and `judgement` for the rest.
- **Duty table.** `dora_rts_incident_policy_and_detection_duty(Position, DutyAtom, ProfileKey, CitationKey)`: seventeen rows in DUTY ORDER, exactly as the table in NOTES S1.
- **Ordered list.** `dora_rts_incident_policy_and_detection_duty_order(Duties)`: the seventeen atoms as one ordered list, used for `required/1` and for walking.
- **Fixed citations.** `dora_rts_incident_policy_and_detection_fixed_citations(Citations)`: THE FIXED CITATIONS list.
- **Gate.** `dora_rts_incident_policy_and_detection_gate_key(financial_entity_is_article_16_1_entity)` and `dora_rts_incident_policy_and_detection_gate_citation(eu_reg_2022_2554_art_16_1)`.
- **Referral rows.** `dora_rts_incident_policy_and_detection_referral(JudgementKey, CitationKey, Inputs)`: one row per judgement key. Its citation is the duty's citation key. Its Inputs are all eighteen keys in root_exports order.

### 6.2 Rules and requirements

1. **Value types.**
   - `type_ok(fact, V)` holds iff V is `true` or `false`.
   - `type_ok(judgement, V)` holds iff V is `true`, `false` or `unsure`.
   - An unbound V is never type-ok. This is tested with `nonvar/1` first, so V is never bound.
2. **Input check.** `dora_rts_incident_policy_and_detection_input_problems/2` works in two stages.
   - Shape guard (cut-free, mutually exclusive clauses):
     - unbound: `[wrong_type(profile)]`;
     - `[]`: proceed;
     - `[E|T]`: E must be nonvar and `attribute(_, _)`, and T a proper list (checked without binding).
     - Any failure of the guard gives `[wrong_type(profile)]`.
   - Per contract key in position order:
     - count the occurrences with `==` on the key;
     - more than one gives `duplicate_key(K)`;
     - exactly one with a value that fails `type_ok` gives `wrong_type(K)`;
     - zero or one valid occurrence gives nothing.
   - Then unknown keys: the keys not `==` to any contract key, deduplicated by `==`, in first-occurrence order, each as `unknown_key(K)`. Unbound and compound keys stay as given.
3. **Defeasible applicability.**
   - `duty_applies(Duty, Profile)` holds when the duty is in the table, the gate is present with value `false`, and `not_defeated(Duty, Profile, article_16_1_defeater)` succeeds.
   - Defeater: `article_16_1_defeater(_, Profile)` holds when `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))` succeeds. This is the guarded `once/1` defeater, cut-free (DORA Art 16(1)).
4. **Gate routing.** Three disjoint head-folded clauses, keyed on whether the gate is true, absent or false:
   - `gate_route(Profile, simplified)`;
   - `gate_route(Profile, missing)`;
   - `gate_route(Profile, open)`.
5. **Duty status.** `duty_value(Profile, Duty, State)`, with State `performed`, `failed`, `unsure` or `absent`. It has four mutually exclusive clauses: present with true, present with false, present with unsure, and absent (`profile_lacks/2`). Each clause folds its constant into the head (C17).
6. **Walks over the ordered duty list.** Each is a recursive walk with disjoint clauses, so it has one solution, with no `!`, `->` or `*->`:
   - `any_failed(Profile)`: a guarded `once/1` over the walk;
   - `first_absent(Profile, Key)`;
   - `first_unsure(Profile, Key)`;
   - `no_absent(Profile)` and `no_unsure(Profile)`;
   - `failing_duties(Profile, Duties)`: in duty order.
7. **Citations of outstanding.** `outstanding_citations(Duties, Citations)` maps each duty to `cite(Key)` and deduplicates in first-occurrence order. Duties 1 and 7 both give `eu_reg_2024_1774_art_22`, and duties 13 and the paragraph key `_23_2` are distinct atoms.
8. **Pairs.** `inputs_relied_on_pairs(Profile, Pairs)`: every present contract key as `Key-Value`, in root_exports order, with the value exactly as given.
9. **Requirement closure** for `assess/6`. `dora_rts_incident_policy_and_detection_requirement(DutyAtom, Profile, Status, cite(CitationKey))`, with RequirementId FIRST. It uses `check_tri/4` on the duty's key: met when true, unmet when false, unknown when unsure or absent. It has three exclusive clauses and is independent per duty.
10. **The three contract queries.** Each is built as one disjunction of mutually exclusive, head-folded step clauses (R0–R1, S0–S4, M0–M3). Each later step's guard negates the earlier steps' guards, so exactly one clause fires.

### 6.3 Verdict atoms of this slice

- `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`.
- The statuses `indeterminate/1`, `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`, and `input_problems/1`.
- The checklist label `unsettled`.
- The compliance modalities `obligatory`, `permitted`, `forbidden`.

### 6.4 Shared with other slices (kernel.clausal)

There is no other determination slice, so nothing is shared, and `kernel.clausal` keeps the scaffold floor only:

- the module header;
- the formalize_lib re-imports;
- the generic `cite/1` constructor declaration.

The duty table, gate, input check and walks are domain-specific and stay in the slice.

### 6.5 Per-rule tests (seven test modes)

1. **load:** the modules load and the exports resolve.
2. **unit:** one positive and one paired negative test per duty and per step. Examples:
   - Each duty false, with all others true, gives `incomplete` and `outstanding([D])` with `[cite(C)]`.
   - Each duty unsure, with all others true, gives a referral with that duty's citation.
3. **status precedence:**
   - Gate true with garbage-free duty keys gives `simplified_framework_entity`.
   - Gate absent with one false duty gives `indeterminate([gate])` in all three queries.
   - One false duty plus one absent duty gives `incomplete` (complete) but `indeterminate([absent])` (outstanding).
   - One absent duty plus one unsure duty gives `indeterminate` before the referral.
   - Two absent duties: the first in root_exports order is named.
4. **input check:**
   - duplicate with equal values gives only `duplicate_key`;
   - gate `unsure` gives `wrong_type`;
   - a value of `1`, `1.0`, a string or an unbound variable gives `wrong_type`;
   - an unknown key with an unbound value gives only `unknown_key`;
   - two distinct unbound keys give two `unknown_key` terms; the same unbound key twice gives one;
   - `7` and `7.0` give two keys;
   - an unbound profile, a partial list or a non-attribute element gives `[wrong_type(profile)]`;
   - the problem order is checked.
5. **counting / determinism:** `findall` over every query and fixture has length 1 (`prop_determinism`).
6. **citations:**
   - every cite atom is in citation_vocabulary (`bad_citation/1`);
   - final answers carry the fixed sets;
   - duties 1 and 7 both failing give `art_22` once;
   - statuses carry `[]`.
7. **properties and facades:**
   - `prop_totality`;
   - `prop_missing_key_coverage` over the eighteen keys;
   - the checklist items each carry a `cite(...)`;
   - `what_if` flips one false duty to true, from `incomplete` to `complete`;
   - `compliance_check` gives `omit(D)` as `forbidden` when the gate is false and `permitted` when it is true.

## 7. Fixtures (fixtures.clausal)

| Fixture | Profile | Expected answers |
|---|---|---|
| `simplified_framework_entity_case` | gate true | `simplified_framework_entity` in all queries, citing `eu_reg_2022_2554_art_16_1` |
| `gate_absent_case` | all duties true, gate absent | `indeterminate([financial_entity_is_article_16_1_entity])` |
| `fully_performed_case` | gate false, all seventeen true | `required(All)` / `complete` / `none_outstanding`, each with the fixed citations |
| `two_duties_failed_case` | duties 5 and 16 false | `incomplete`; `outstanding([retention_of_incident_evidence, consideration_of_incident_detection_criteria])` with `[cite(eu_reg_2024_1774_art_22_d), cite(eu_reg_2024_1774_art_23_5)]` |
| `policy_and_secure_retention_failed_case` | duties 1 and 7 false | `outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence])` with `[cite(eu_reg_2024_1774_art_22)]` |
| `false_and_absent_case` | duty 3 false, duty 12 absent | complete: `incomplete`; outstanding: `indeterminate([information_on_anomalous_activities_recorded_analysed_and_evaluated])` |
| `absent_before_unsure_case` | duty 11 unsure, duty 14 absent | `indeterminate([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity])` in both duty queries |
| `unsure_referral_case` | gate false, others true, duty 11 unsure | `needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(AllEighteenPairs)])` |
| `ill_formed_case` | gate `unsure`, duty 2 given twice, key `microenterprise` | `input_problems([wrong_type(financial_entity_is_article_16_1_entity), duplicate_key(ict_related_incident_policy_developed_documented_and_implemented), unknown_key(microenterprise)])` with `[]` |
