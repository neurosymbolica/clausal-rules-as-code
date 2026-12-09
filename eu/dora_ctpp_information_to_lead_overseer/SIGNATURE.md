# SIGNATURE — eu/dora_ctpp_information_to_lead_overseer

The package is a deontic-family domain in this layout:

`kernel -> citations -> parameters -> dora_ctpp_information_to_lead_overseer -> queries -> fixtures -> package facade`

The six contract queries and the input check are the CALLED CONTRACT. The scaffold facade predicates wrap `submission_compliance`, which is the only deontic verdict. Every public predicate yields EXACTLY ONE solution for every input:

- no cut, no if-then-else;
- disjoint clause guards;
- deterministic first-argument-indexed scans.

No number is compared or computed. No date is read. No figure is imported, and there is no `constant_value`. The parameters module holds no dated parameters; it is a documented empty layer.

## 1. Verdict and result atoms (replacing the placeholder `{ required, permitted, not_applicable }`)

### Deontic verdict of `submission_compliance` and the facade

- `compliant`
- `not_compliant`
- `no_submission_duty_in_this_regulation`

The last atom is also a result of `submission_duties`.

### Status compounds

A status compound always has CITATIONS `[]`.

- `indeterminate([KEY])` — exactly one key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])` — optionally followed by an unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)` — PROBLEMS holds terms `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

### Qualifier atoms

These are results of `document_content_requirement` and the second argument of `item/2`:

- `required`
- `required_where_applicable`
- `required_where_available`
- `required_on_request`
- `not_named_for_this_document` (a result only; never a qualifier inside `item/2`)

### Other result atoms and constructors

- `items(LIST)` and `minimum_items(LIST)`, each holding `item(CONTENT_ITEM, QUALIFIER)` terms;
- `category(CATEGORY)` and `not_a_template_item`;
- `duties(LIST)`;
- `ict_services_of_the_group_as_a_whole` and `ict_services_of_the_provider`.

### Category atoms (Annex order)

1. `general_information`
2. `overview_of_subcontracting_arrangements`
3. `subcontractors_information`
4. `description_of_services_provided_by_subcontractors`
5. `subcontracting_governance_and_oversight`
6. `risk_management_and_compliance`
7. `business_continuity_and_contingency_planning`
8. `reporting`
9. `remediation_and_incident_management`
10. `certifications_and_audits`

### Duty atoms (DUTY ORDER)

1. `use_dedicated_secure_electronic_channel_indicated_in_request`
2. `use_form_set_out_by_lead_overseer`
3. `follow_structure_indicated_in_information_request`
4. `clearly_locate_relevant_information`
5. `use_language_customary_in_international_finance`
6. `be_consistent_with_timeline_set_by_lead_overseer`
7. `use_annex_template`

### Document atoms (in order)

1. `designation_application`
2. `information_on_request`
3. `remediation_plan_report`
4. `interim_progress_report`
5. `final_report`
6. `subcontracting_template`

### Content item atoms

There are 84 content item atoms, exactly as in INTERFACE - THE CONTENT TABLE, in ITEM ORDER (1) to (84). They are authored verbatim in the slice. The atoms `true`, `false` and `unsure` are never pinned in `verdict_vocabulary` or `root_exports`.

## 2. Profile keys (KEY ORDER; all optional; no numeric or date keys)

| # | Key | Kind | Values | Source |
|---|-----|------|--------|--------|
| 1 | `provider_belongs_to_a_group` | fact | true / false | Art 1(2) |
| 2 | `provided_through_channel_indicated_in_request` | fact | true / false | Art 4(1) |
| 3 | `provided_in_form_set_out_by_lead_overseer` | fact | true / false | Art 4(1) |
| 4 | `follows_structure_indicated_in_request` | fact | true / false | Art 4(2)(a) |
| 5 | `relevant_information_clearly_located` | judgement | true / false / unsure | Art 4(2)(b) |
| 6 | `in_language_customary_in_international_finance` | judgement | true / false / unsure | Art 4(3) |
| 7 | `consistent_with_timeline_set_by_lead_overseer` | fact | true / false | Art 3(1), second sentence |
| 8 | `provided_according_to_annex_template` | fact | true / false | Art 5 |

The profile is read ONLY with `profile_get/3`, presence first. Absence is never a problem. The value `unsure` is `wrong_type` for a fact key.

The input contract types are:

- `judgement` = `one_of(boolean, unsure)`;
- `fact` = `boolean`, where boolean means the atoms `true` and `false`;
- `document` = enumeration of 6 atoms;
- `content_item` = enumeration of 84 atoms.

## 3. Citation-key atoms (canonical lexicon scheme; never shortened)

### Article 1

- `eu_reg_2025_295_art_1_1`
- `eu_reg_2025_295_art_1_1_a`, `eu_reg_2025_295_art_1_1_b`, `eu_reg_2025_295_art_1_1_c`, `eu_reg_2025_295_art_1_1_d`
- `eu_reg_2025_295_art_1_1_e`, `eu_reg_2025_295_art_1_1_e_i`, `eu_reg_2025_295_art_1_1_e_ii`, `eu_reg_2025_295_art_1_1_e_iii`
- `eu_reg_2025_295_art_1_1_f`
- `eu_reg_2025_295_art_1_1_g`, `eu_reg_2025_295_art_1_1_g_i`, `eu_reg_2025_295_art_1_1_g_ii`, `eu_reg_2025_295_art_1_1_g_iii`
- `eu_reg_2025_295_art_1_1_h`, `eu_reg_2025_295_art_1_1_h_i`, `eu_reg_2025_295_art_1_1_h_ii`, `eu_reg_2025_295_art_1_1_h_iii`, `eu_reg_2025_295_art_1_1_h_iv`
- `eu_reg_2025_295_art_1_1_i`
- `eu_reg_2025_295_art_1_1_j`, `eu_reg_2025_295_art_1_1_j_i`, `eu_reg_2025_295_art_1_1_j_ii`
- `eu_reg_2025_295_art_1_1_k`, `eu_reg_2025_295_art_1_1_l`, `eu_reg_2025_295_art_1_1_m`
- `eu_reg_2025_295_art_1_2`

### Article 2

- `eu_reg_2025_295_art_2_1`
- `eu_reg_2025_295_art_2_2`
- `eu_reg_2025_295_art_2_2_a`, `eu_reg_2025_295_art_2_2_a_i`, `eu_reg_2025_295_art_2_2_a_ii`
- `eu_reg_2025_295_art_2_2_b`
- `eu_reg_2025_295_art_2_2_c`, `eu_reg_2025_295_art_2_2_c_i`, `eu_reg_2025_295_art_2_2_c_ii`, `eu_reg_2025_295_art_2_2_c_iii`
- `eu_reg_2025_295_art_2_2_d` to `eu_reg_2025_295_art_2_2_x`, one key per letter d, e, f, g, h, i, j, k, l, m, n, o, p, q, r, s, t, u, v, w, x

### Articles 3 to 5 and the Annex

- `eu_reg_2025_295_art_3_1`
- `eu_reg_2025_295_art_3_2`, `eu_reg_2025_295_art_3_2_a`, `eu_reg_2025_295_art_3_2_b`
- `eu_reg_2025_295_art_4_1`
- `eu_reg_2025_295_art_4_2`, `eu_reg_2025_295_art_4_2_a`, `eu_reg_2025_295_art_4_2_b`
- `eu_reg_2025_295_art_4_3`
- `eu_reg_2025_295_art_5`
- `eu_reg_2025_295_annex`

The `citations.clausal` module registers each key once, with its pinned unit id (for example `eu_reg_2025_295_annex` -> `32025R0295#division_annex_1`). No key is cited for Art 6, Art 7 or the Article headings.

## 4. Public predicates

### Contract queries (module `queries`, re-exported by the facade)

- `document_content_requirement(Document, ContentItem, Result, Citations)` — the qualifier, or `not_named_for_this_document`, under THE CELL RULE (steps A0–A2). Cites the lead keys, plus the item keys when the item is named. Source: Arts 1(1), 2(1)–(2), 3(1)–(2), 5 and the Annex.
- `document_content_items(Document, Result, Citations)` — `items(List)`, or `minimum_items(List)` for `information_on_request`, in ITEM ORDER (steps B0–B1). Citations are the union of the A1 citations. Same sources.
- `template_information_category(ContentItem, Result, Citations)` — `category(Category)` or `not_a_template_item` (steps C0–C2). Cites `[eu_reg_2025_295_art_5, eu_reg_2025_295_annex]`.
- `application_information_scope(Profile, Result, Citations)` — `ict_services_of_the_group_as_a_whole`, `ict_services_of_the_provider` or `indeterminate([provider_belongs_to_a_group])` (steps D0–D3). Cites `eu_reg_2025_295_art_1_1` and `eu_reg_2025_295_art_1_2`.
- `submission_duties(Document, Result, Citations)` — `duties(List)` in DUTY ORDER, or `no_submission_duty_in_this_regulation` with `[cite(eu_reg_2025_295_art_4_1)]` (steps E0–E2). Source: Art 4, Art 3(1) second sentence, Art 5.
- `submission_compliance(Document, Profile, Result, Citations)` — `compliant`, `not_compliant`, `no_submission_duty_in_this_regulation` or a status (steps F0–F5). Cites the duty citations of the document. Same sources.
- `dora_ctpp_information_to_lead_overseer_input_problems(Profile, Problems)` — the bare problem list, in the order fixed by THE INPUT CHECK. Never fails and never raises.

### Scaffold facade (`dora_ctpp_information_to_lead_overseer.clausal` facade module)

The Request is `submission(Document, Profile)`.

- `decide_dora_ctpp_information_to_lead_overseer(Request, Verdict)` — Verdict is `dora_ctpp_information_to_lead_overseer_verdict(Result, Citations)`, with Result and Citations exactly as from `submission_compliance/4`. Query type #3, status determination. Source: Art 4, Art 3(1), Art 5.
- `dora_ctpp_information_to_lead_overseer_status(Request, Status)` — the Result alone. Query type #3.
- `dora_ctpp_information_to_lead_overseer_checklist(Request, Checklist)` — one `item(DutyAtom, Status, cite(Key))` per duty of the document, in DUTY ORDER, built by `formalize_lib:eval_requirements/4` over `duty_requirement/4`. Status is `met`, `unmet(false_stated)` or `unknown([Key])`; an `unsure` judgement gives `unknown([Key])`, marked as an open-textured referral. Every item carries a cite, met items included. A `designation_application` request gives `[]`. Query type #7, justification. Each Key is the duty's last citation key.
- `dora_ctpp_information_to_lead_overseer_what_if(Request, Key, Value, Result)` — the compliance Result after overriding Key to Value, via `query_combinators:what_if/5` with the closure `compliance_result_of(Document)`.
- `dora_ctpp_information_to_lead_overseer_obligations(Document, Result, Citations)` — an alias of `submission_duties/3`, exposed for query type #14, obligation surfacing.
- `dora_ctpp_information_to_lead_overseer_lookup(Document, ContentItem, Result, Citations)` — an alias of `document_content_requirement/4`, for query type #1, factual lookup.
- `dora_ctpp_information_to_lead_overseer_fixture(Name, Request, ExpectedResult)` — the named fixtures in section 7.

### Result constructors (exported, never called as queries)

`items/1`, `minimum_items/1`, `item/2`, `category/1`, `duties/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 5. Planned reuse (manifest `uses:`)

- **`formalize_lib`**:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2` — all profile access;
  - `eval_requirements/4` — the facade checklist; a hand-rolled findall-over-row-helper is avoided (R1);
  - `has_unmet/1`, `has_unknown/1`;
  - `attribute/2`, `item/3`, `unknown/1`, `unmet/1` — term shapes;
  - `not_member/2`.

  `check_tri/4` is NOT used for compliance, because the contract maps `unsure` to a referral with PAIRS, not to `unknown`. The checklist uses it only for the judgement duties, if its met/unmet/unknown statuses fit.
- **`kit.query_combinators`**: `what_if/5` and `override_key/4` for the what-if facade.
- **`validate_props`**:
  - `run_props/1`;
  - `prop_totality/3`, `prop_determinism/3` — exactly one solution per query;
  - `prop_citation_complete/3`, `bad_citation/1` — every cite key is registered;
  - `prop_missing_key_coverage/3` — every key of each document can be named missing.
- **Not used, deliberately**:
  - `kit.deadline_lib`, `kit.rolling_window`, `date_time` — no dates;
  - `currency_vocab`, `vat_category`, `country` — no money, VAT or countries;

## 6. Kernel (`kernel.clausal`) — the shared floor only

- `profile_contract_key(Key, Type)` — the 8 keys in KEY ORDER, each with type `fact` or `judgement`.
- `dora_ctpp_information_to_lead_overseer_input_problems/2`:
  - check the attribute-list shape first; otherwise `[wrong_type(profile)]`;
  - then, per contract key in KEY ORDER, `duplicate_key` or else `wrong_type`;
  - then `unknown_key` in first-occurrence order, with key identity by `==` (variables, numbers, compounds and strings included);
  - values of unknown keys are never checked.

  It is deterministic, never fails, and uses only first-argument-indexed scans and `==` / `\==`.
- `value_has_type(Type, Value)` — `fact` accepts `true` and `false`; `judgement` accepts `true`, `false` and `unsure`. A nonvar guard comes first.

Nothing else belongs in the kernel: the domain has one determination slice, and every table lives in it.

## 7. Determination slice — `dora_ctpp_information_to_lead_overseer.clausal`

The slice is self-contained. It owns all statutory VALUE facts (tables), the derived rules, the per-rule tests, the checklist rows and the verdict.

### Value facts owned (tables; no thresholds, periods or numbers)

- **`document_atom(Document)`** — 6 facts, in document order.
- **`document_lead_keys(Document, LeadKeys)`**:
  - `designation_application` -> `[eu_reg_2025_295_art_1_1]`
  - `information_on_request` -> `[eu_reg_2025_295_art_2_1, eu_reg_2025_295_art_2_2]`
  - `remediation_plan_report` -> `[eu_reg_2025_295_art_3_1]`
  - `interim_progress_report` -> `[eu_reg_2025_295_art_3_2]`
  - `final_report` -> `[eu_reg_2025_295_art_3_2]`
  - `subcontracting_template` -> `[eu_reg_2025_295_art_5]`
- **`content_item_atom(ContentItem)`** — 84 facts in ITEM ORDER.
- **`content_cell(Document, ContentItem, Qualifier, ItemKeys)`** — 85 facts, in ITEM ORDER within each document, exactly as THE CONTENT TABLE gives them:
  - `related_supporting_documents` appears under both `interim_progress_report` (keys `[eu_reg_2025_295_art_3_2_a]`) and `final_report` (keys `[eu_reg_2025_295_art_3_2_b]`);
  - `remediation_plan` has ItemKeys `[]`;
  - each Annex item has `[eu_reg_2025_295_annex]`;
  - a sub-point carries `[PointKey, SubPointKey]`.
- **`content_list_form(Document, Form)`** — `minimum` for `information_on_request`, `closed` for the other five documents.
- **`template_category(ContentItem, Category)`** — 26 facts, in Annex order:

| Category | Items |
|----------|-------|
| `general_information` | 59–62 |
| `overview_of_subcontracting_arrangements` | 63–64 |
| `subcontractors_information` | 65–67 |
| `description_of_services_provided_by_subcontractors` | 68–71 |
| `subcontracting_governance_and_oversight` | 72–74 |
| `risk_management_and_compliance` | 75–77 |
| `business_continuity_and_contingency_planning` | 78–80 |
| `reporting` | 81 |
| `remediation_and_incident_management` | 82 |
| `certifications_and_audits` | 83–84 |

- **`duty_row(Duty, ProfileKey, KeyKind, CitationKeys)`** — 7 facts in DUTY ORDER:

| Duty | Profile key | Kind | Citation keys |
|------|-------------|------|---------------|
| `use_dedicated_secure_electronic_channel_indicated_in_request` | `provided_through_channel_indicated_in_request` | fact | `[eu_reg_2025_295_art_4_1]` |
| `use_form_set_out_by_lead_overseer` | `provided_in_form_set_out_by_lead_overseer` | fact | `[eu_reg_2025_295_art_4_1]` |
| `follow_structure_indicated_in_information_request` | `follows_structure_indicated_in_request` | fact | `[eu_reg_2025_295_art_4_2, eu_reg_2025_295_art_4_2_a]` |
| `clearly_locate_relevant_information` | `relevant_information_clearly_located` | judgement | `[eu_reg_2025_295_art_4_2, eu_reg_2025_295_art_4_2_b]` |
| `use_language_customary_in_international_finance` | `in_language_customary_in_international_finance` | judgement | `[eu_reg_2025_295_art_4_3]` |
| `be_consistent_with_timeline_set_by_lead_overseer` | `consistent_with_timeline_set_by_lead_overseer` | fact | `[eu_reg_2025_295_art_3_1]` |
| `use_annex_template` | `provided_according_to_annex_template` | fact | `[eu_reg_2025_295_art_5]` |

- **`document_duties(Document, Duties)`** — the duty list of each document in DUTY ORDER, exactly as THE DUTY TABLE gives it. The list for `designation_application` is `[]`.
- **`document_duty_citation_keys(Document, Keys)`** — precomputed, each key once, in the order THE DUTY TABLE lists them.
- **`referral_row(JudgementKey, CitationKey)`**:
  - `relevant_information_clearly_located` -> `eu_reg_2025_295_art_4_2_b`
  - `in_language_customary_in_international_finance` -> `eu_reg_2025_295_art_4_3`

  The referral `inputs` are the keys 2 to 8.

### Rules and requirements

1. **Content cell (A).**
   - A0: argument check — `wrong_type(document)`, then `wrong_type(content_item)`.
   - A1: when the cell is listed — the qualifier; citations are the lead keys plus the ItemKeys, deduplicated in order.
   - A2: when it is not — `not_named_for_this_document`; citations are the lead keys only.

   Disjointness of A1 and A2 comes from a deterministic lookup, `cell_or_absent(Document, ContentItem, Outcome)`, which scans the document's ordered cell list. There is no negation-as-failure duplication.
2. **Content list (B).** Collect the cells of the document in ITEM ORDER into `item/2` terms. Wrap them by `content_list_form`. Citations are the ordered union of lead keys and item keys.
3. **Template category (C).** C1 gives `category/1`; C2 gives `not_a_template_item`. Both cite Art 5 and the Annex.
4. **Application scope (D).**
   - D0: input problems;
   - D1: key absent;
   - D2: true;
   - D3: false.

   It reads only `provider_belongs_to_a_group`.
5. **Duties (E).**
   - E0: argument check;
   - E1: `designation_application`;
   - E2: `duties(List)` with the duty citation keys.
6. **Compliance (F).**
   - F0: profile problems, then `wrong_type(document)`.
   - F1: `designation_application`.
   - Otherwise build `DocumentValues` = `[Key-Observed, ...]` in duty order, where Observed is `value(V)` or `absent`. Then classify deterministically:
     - F2: a `value(false)` anywhere -> `not_compliant`;
     - F3: else the first `absent` -> `indeterminate([Key])`;
     - F4: else the first `value(unsure)` -> `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`, where Pairs are all the document's keys with their values, in KEY ORDER;
     - F5: else `compliant`.

     F2 and F5 cite the duty citation keys; statuses cite `[]`. Keys that are not keys of the document are never read and never enter Pairs.
7. **`duty_requirement(Duty, Profile, Status, Citation)`** — RequirementId comes first, for `eval_requirements/4`. It has three mutually exclusive clauses (met / unmet / unknown) and feeds only the facade checklist.

### Verdict atoms of this slice

`compliant`, `not_compliant`, `no_submission_duty_in_this_regulation`, plus every result atom and constructor of section 1.

### Predicates shared with another slice

None. The input check and `profile_contract_key/2` live in the kernel, because the facade and the queries module call them as well as this slice.

### Per-rule tests (the seven test modes of the scaffold)

- **Unit tests:**
  - every one of the 85 listed cells;
  - a sample of `not_named_for_this_document` cells across all six documents, each with its citations;
  - `related_supporting_documents` under both reports;
  - `remediation_plan` cites the lead key only.
- **List tests:**
  - exact `items` and `minimum_items` lists and their ordering;
  - counts of 25, 29, 1, 2, 2 and 26 items.
- **Category tests:** all 26 elements map to their category; `ict_security` and `remediation_plan` give `not_a_template_item`; a category atom is `wrong_type(content_item)`.
- **Duty tests:** the exact `duties` list per document, and its citation sets.
- **Compliance tests** for each document:
  - all true -> `compliant`;
  - one false with others absent or unsure -> `not_compliant`;
  - the first absent key in duty order is named;
  - absent before unsure;
  - the first unsure is referred, with exact PAIRS;
  - irrelevant keys (for example `provider_belongs_to_a_group`, or `provided_according_to_annex_template` for `final_report`) change nothing;
  - `designation_application` with any well-formed profile gives `no_submission_duty_in_this_regulation`.
- **Input-check tests:**
  - `duplicate_key` with equal and with unequal values;
  - `unsure` on a fact key is `wrong_type`;
  - an unbound value is `wrong_type`;
  - unknown keys as an atom, a number, distinct variables and the same variable twice;
  - a non-list, a partial list or a bad element gives `[wrong_type(profile)]`;
  - problem ordering;
  - a `submission_compliance` profile problem followed by `wrong_type(document)`.
- **Counting and property tests:** `findall` length = 1 for every query across generated inputs (`prop_determinism/3`, `prop_totality/3`); citation completeness; B-list equals the non-`not_named` A cells.

Every negative test is paired with a positive test over the same case.

### Fixtures (`fixtures.clausal`)

| Fixture | Request | Expected result |
|---------|---------|-----------------|
| `fixture_template_all_met` | `subcontracting_template`, keys 2–6 and 8 true | `compliant` |
| `fixture_template_off_annex` | `subcontracting_template`, `provided_according_to_annex_template` false | `not_compliant` |
| `fixture_remediation_timeline_missing` | `remediation_plan_report`, keys 5 and 6 true | `indeterminate([consistent_with_timeline_set_by_lead_overseer])` |
| `fixture_request_language_unsure` | `information_on_request`, keys 2–5 true and key 6 unsure | referral on `in_language_customary_in_international_finance` |
| `fixture_final_report_channel_false_language_unsure` | `final_report` | `not_compliant` |
| `fixture_application_no_duty` | `designation_application` with any keys | `no_submission_duty_in_this_regulation` |
| `fixture_interim_absent_before_unsure` | `interim_progress_report`, `relevant_information_clearly_located` unsure and `provided_through_channel_indicated_in_request` absent | `indeterminate([provided_through_channel_indicated_in_request])` |
| `fixture_bad_profile` | `[attribute(provider_belongs_to_a_group, unsure)]` | `input_problems([wrong_type(provider_belongs_to_a_group)])` |
