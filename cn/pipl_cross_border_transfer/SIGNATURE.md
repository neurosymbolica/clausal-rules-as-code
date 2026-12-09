# SIGNATURE — cn/pipl_cross_border_transfer

## 1. Public query surface

### Contract queries

The seven contract queries each have the shape `QUERY(PROFILE, RESULT, CITATIONS)`:

- `pipl_cross_border_scope/3`
- `transfer_condition/3`
- `localisation_duty/3`
- `notice_and_separate_consent/3`
- `recipient_protection_measures/3`
- `foreign_authority_provision/3`
- `restriction_list_status/3`

The input check is `pipl_cross_border_transfer_input_problems/2`.

The seven query names are NON-NEGOTIABLE contract names. They are kept without the package prefix. No query name is also a result atom or a key.

### Facade predicates (scaffold names kept)

- `decide_pipl_cross_border_transfer(PROFILE, pipl_cross_border_transfer_verdict(STATUS, CHECKLIST))`. The second argument of the verdict is the cited checklist: a list of `item(ItemId, ItemStatus, CitationList)`. Every item carries `cite(...)` terms.
- `pipl_cross_border_transfer_status/2`
- `pipl_cross_border_transfer_checklist/2`
- `pipl_cross_border_transfer_what_if/4`
- `pipl_cross_border_transfer_referrals/2`
- the fixtures

### Determinism and totality

Every public predicate yields EXACTLY ONE solution for every ground or non-ground PROFILE term. This is one solution, not one distinct answer. It holds by construction: mutually exclusive clauses, and ladder steps guarded by negation of every earlier step. There is no `!`, `->`, `*->`, `once/1` or dedup trick.

The input check never fails and never raises.

There are no statutory numeric figures. Nothing is imported from or re-declared over a parameters table.

## 2. STATUS atoms (replace the scaffold placeholders `required / permitted / not_applicable`)

### Per-query RESULT atoms (final)

- `pipl_cross_border_scope`: `pinned_text_not_applicable`, `out_of_scope`, `in_scope`
- `transfer_condition`: `pinned_text_not_applicable`, `condition_met`, `security_assessment_required`, `no_condition_met`
- `localisation_duty`: `pinned_text_not_applicable`, `store_in_china`, `not_required`
- `notice_and_separate_consent`: `pinned_text_not_applicable`, `requirement_not_met`, `requirement_met`
- `recipient_protection_measures`: `pinned_text_not_applicable`, `requirement_not_met`, `requirement_met`
- `foreign_authority_provision`: `pinned_text_not_applicable`, `approval_not_required`, `approval_obtained`, `provision_prohibited`
- `restriction_list_status`: `pinned_text_not_applicable`, `listed_recipient`, `not_listed`

### Status compounds (non-final; CITATIONS always [])

- `input_problems(PROBLEMS)`
- `indeterminate([KEY])` — exactly one bare key atom. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`

### Facade STATUS atoms (verdict)

The verdict is `pipl_cross_border_transfer_verdict(STATUS, CHECKLIST)`. STATUS is one of:

- `input_invalid`
- `pinned_text_not_applicable`
- `out_of_scope`
- `eligible`
- `ineligible`
- `undetermined`

`undetermined` is the facade's 'indeterminate' verdict, renamed to avoid the atom-shadowing trap (NOTES F2).

### Checklist item ids

- `scope_reached`
- `provision_condition`
- `notice_and_consent`
- `recipient_standard`
- `foreign_authority_approval`
- `restriction_list`

Item statuses come from formalize_lib vocabulary: `met`, `unmet(ANSWER)`, `unknown([KEY])`.

### Result constructors

These are exported and never called as queries:

- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`
- `inputs_relied_on/1`
- `provenance/2`

## 3. Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`. It is read ONLY with `profile_get/3`, by presence first and then by value. Keys are bare atoms.

There are no numeric or date keys. Hence there are no unit suffixes and no `date(...)` terms.

The order below is the order of root_exports, of input_contract and of PAIRS.

| # | key | type |
|---|-----|------|
| 1 | pinned_text_in_force_at_provision | crisp |
| 2 | decides_purposes_and_means | judgement |
| 3 | processing_in_china | crisp |
| 4 | personal_information_of_individuals_in_china | crisp |
| 5 | offers_products_or_services_to_individuals_in_china | judgement |
| 6 | analyses_or_evaluates_individuals_in_china | judgement |
| 7 | other_case_prescribed_by_law | crisp |
| 8 | collected_or_generated_in_china | crisp |
| 9 | critical_information_infrastructure_operator | crisp |
| 10 | reaches_prescribed_quantity | crisp |
| 11 | security_assessment_passed | crisp |
| 12 | security_assessment_dispensed_with | crisp |
| 13 | protection_certification_obtained | crisp |
| 14 | standard_contract_concluded | crisp |
| 15 | other_prescribed_condition_met | crisp |
| 16 | treaty_conditions_followed | crisp |
| 17 | individuals_informed_of_transfer_matters | judgement |
| 18 | separate_consent_obtained | judgement |
| 19 | necessary_measures_taken | judgement |
| 20 | recipient_is_foreign_judicial_or_enforcement_body | crisp |
| 21 | stored_in_china | crisp |
| 22 | competent_authority_approved | crisp |
| 23 | recipient_on_restriction_list | crisp |

Value types:

- **judgement:** the atom `true`, `false` or `unsure`.
- **crisp:** the atom `true` or `false`.

There are no `attested(...)` envelopes and no outside facts.

## 4. Citation-key atoms

These are the canonical lexicon keys from `_lexicon/citations.yaml`, declared once in citations.clausal as `citation_vocabulary`. Never shorten one.

| citation key | pinned unit | load-bearing for |
|---|---|---|
| cn_pipl_art_3_p1 | cn-pipl-2021#art_3_p1 | scope (territory) |
| cn_pipl_art_3_p2_i1 | cn-pipl-2021#art_3_p2_i1 | scope (products or services) |
| cn_pipl_art_3_p2_i2 | cn-pipl-2021#art_3_p2_i2 | scope (analysis or evaluation) |
| cn_pipl_art_3_p2_i3 | cn-pipl-2021#art_3_p2_i3 | scope (other cases) |
| cn_pipl_art_73_p1_i1 | cn-pipl-2021#art_73_p1_i1 | handler definition |
| cn_pipl_art_38_p1 | cn-pipl-2021#art_38_p1 | condition chapeau |
| cn_pipl_art_38_p1_i1 | cn-pipl-2021#art_38_p1_i1 | security assessment |
| cn_pipl_art_38_p1_i2 | cn-pipl-2021#art_38_p1_i2 | certification |
| cn_pipl_art_38_p1_i3 | cn-pipl-2021#art_38_p1_i3 | standard contract |
| cn_pipl_art_38_p1_i4 | cn-pipl-2021#art_38_p1_i4 | other prescribed condition |
| cn_pipl_art_38_p2 | cn-pipl-2021#art_38_p2 | treaty route |
| cn_pipl_art_38_p3 | cn-pipl-2021#art_38_p3 | recipient protection standard |
| cn_pipl_art_39_p1 | cn-pipl-2021#art_39_p1 | notice and separate consent |
| cn_pipl_art_40_p1 | cn-pipl-2021#art_40_p1 | storage; Article 40 assessment |
| cn_pipl_art_41_p1 | cn-pipl-2021#art_41_p1 | foreign judicial or enforcement bodies |
| cn_pipl_art_42_p1 | cn-pipl-2021#art_42_p1 | restriction list |

The container units are carried as provenance only, never cited: `art_3`, `art_3_p2`, `art_38`, `art_39`, `art_40`, `art_41`, `art_42`, `art_43`, `art_43_p1`, `art_73`, `art_73_p1`, `art_73_p1_i2`, `art_73_p1_i3` and `art_73_p1_i4`.

The segments `p1`/`p2`/`i1` are lexicon-scheme segments, not abbreviations of words. If the C6 lint flags them, each such fact carries a `% lint: ...` pragma pointing at the canonical lexicon. They are never renamed.

## 5. Public predicates

### Contract queries and the input check

- `pipl_cross_border_scope(Profile, Result, Citations)`: does the pinned text reach the caller as handler and its processing territorially. Cites cn_pipl_art_3_p1, cn_pipl_art_3_p2_i1, cn_pipl_art_3_p2_i2, cn_pipl_art_3_p2_i3, cn_pipl_art_73_p1_i1.
- `transfer_condition(Profile, Result, Citations)`: is a condition for the provision met (Art 38(1) items (1)-(4), Art 38(2), the Art 40 case). Cites cn_pipl_art_38_p1, cn_pipl_art_38_p1_i1, cn_pipl_art_38_p1_i2, cn_pipl_art_38_p1_i3, cn_pipl_art_38_p1_i4, cn_pipl_art_38_p2, cn_pipl_art_40_p1.
- `localisation_duty(Profile, Result, Citations)`: does the Art 40 storage duty apply. Cites cn_pipl_art_40_p1.
- `notice_and_separate_consent(Profile, Result, Citations)`: Art 39 notice and separate consent. Cites cn_pipl_art_39_p1.
- `recipient_protection_measures(Profile, Result, Citations)`: Art 38(3) necessary measures. Cites cn_pipl_art_38_p3.
- `foreign_authority_provision(Profile, Result, Citations)`: Art 41 approval for provision to foreign judicial or law-enforcement bodies. Cites cn_pipl_art_41_p1.
- `restriction_list_status(Profile, Result, Citations)`: Art 42 restriction or prohibition list. Cites cn_pipl_art_42_p1.
- `pipl_cross_border_transfer_input_problems(Profile, Problems)`: the input check against the typed input_contract. Never fails, never raises, one solution. No citation (input layer).

### Facade

- `decide_pipl_cross_border_transfer(Profile, Verdict)`: `Verdict = pipl_cross_border_transfer_verdict(Status, Checklist)` with the gated combination of NOTES F1-F6. Cites per item, as in §8.
- `pipl_cross_border_transfer_status(Profile, Status)`: the STATUS of the verdict. Citations are carried in the checklist.
- `pipl_cross_border_transfer_checklist(Profile, Checklist)`: the cited checklist of the verdict (query type #7). Each item is `item(ItemId, ItemStatus, [cite(KEY), ...])`.
- `pipl_cross_border_transfer_what_if(Profile, Key, Value, Verdict)`: the verdict after `profile_set(Profile, attribute(Key, Value), Changed)`. Citations as for decide.
- `pipl_cross_border_transfer_referrals(Profile, Referrals)`.
  - What it returns: the `needs_legal_review(...)` terms the seven queries give, in query order, each once. [] when there are none.
  - Purpose: it hands every open-textured judgement to the user.
  - Citations: inside each `open_textured/2` term.

### Fixtures

- `pipl_cross_border_transfer_fixture(FixtureName, Profile)`: named profiles (§9).
- `pipl_cross_border_transfer_fixture_expectation(FixtureName, QueryName, Result, Citations)`: the expected answer of each contract query for each fixture.

## 6. Planned reuse (manifest `uses:`)

### formalize_lib

- `profile_get/3`: the ONLY profile reader.
- `profile_set/3`: what_if.
- `assess/6`: the duty items, with the closure `pipl_cross_border_transfer_requirement` and `labels(eligible, undetermined, ineligible)`. Head order: `pipl_cross_border_transfer_requirement(RequirementId, Profile, Status, Citation)`.
- `labels/3`, `assessment/3`, `item/3`, `unmet/1`, `unknown/1`: vocabulary.
- `memberd/2`, `not_member/2`: input check and pairs.
- `decide_labeled/3`: via assess.

The kit vocabulary atom `met` is used without import.

The P2 check before relying on assess: confirm that `classify_labeled/4` ranks unmet over unknown. If it does not, use `summarize/3` then the gate order of NOTES F3, written as three exclusive clauses on (`HasUnmet`, `HasUnknown`).

The P2 check before using `profile_set/3` in what_if: confirm that it REPLACES an existing attribute of the same key. If it appends, a duplicate would arise and the input check would report `duplicate_key`.

### validate_props (tests only)

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_missing_key_coverage/3`
- `bad_citation/1`

### Not used, and why

- **currency_vocab, kit.deadline_lib, kit.rolling_window, date_time:** there are no money, period or date keys.
- **country:** the recipient's state is not a key. 境外 is a crisp caller statement.
- **vat_category:** not used. Its atom `out_of_scope` coincides with our contract atom, and no import is needed.
- **kit.compliance_lib:** its deny-overrides modality lattice would combine the answers into one modality, which Q16 forbids inside the queries.

### Lints to respect

- **C15:** the key readers in the kernel are presence/value tests that yield NO status. They are not clones of `check_tri`. If C15 flags them, inline `profile_get/3` in the condition clauses instead.
- **R1:** the checklist is built only by `assess/6`, never by a hand-rolled findall over items.

## 7. File layout (scaffold names kept; each file's role)

- **kernel.clausal** — the shared floor, used by the slice AND by queries.clausal.
  - The contract table, in key order: `contract_key(Position, Key, Type)`, with Type `judgement` or `crisp`.
  - The typed value test: `value_has_type(Type, Value)`, with `true`/`false`/`unsure` for judgement and `true`/`false` for crisp.
  - The input check `pipl_cross_border_transfer_input_problems/2` (§7a).
  - The key readers, each `(Profile, Key)` and single-solution, built on `profile_get/3`:
    - `key_absent/2`, `key_true/2`, `key_false/2`, `key_unsure/2`;
    - `key_not_true/2`: three exclusive clauses — absent | false | unsure;
    - `key_not_false/2`: three exclusive clauses — absent | true | unsure.
  - The `pairs/3` builder: `relied_pairs(PairsKeyList, Profile, Pairs)`, walking PairsKeyList in root order and keeping present keys as `Key-Value`.
- **citations.clausal** — `citation_vocabulary(Key, UnitId)` for the 16 keys of §4; `provenance/2` facts for the pin label.
- **parameters.clausal**
  - No statutory figures exist in this order. It holds only the declaration `pinned_text_label/1`, the pin's source label quoted verbatim, for provenance.
  - No slice reads it for a rule.
- **pipl_cross_border_transfer.clausal** — THE determination slice (§8).
- **queries.clausal**
  - The facade logic: `pipl_cross_border_transfer_requirement/4` (item mapping, NOTES F5/F6).
  - `decide_pipl_cross_border_transfer/2`, status, checklist, what_if and referrals.
- **fixtures.clausal** — §9.
- **package facade** (scaffolded file, name unchanged) — re-exports the seven queries, the input check, the facade predicates, the fixtures and the result constructors.

### 7a. The input check (kernel.clausal)

#### Profile shape

The profile shape is decided first, by exclusive clauses with no cut:

- an unbound Profile (`var/1`) gives `[wrong_type(profile)]`;
- a term that is not a proper list gives `[wrong_type(profile)]`;
- a list with an unbound element, or an element not of the form `attribute(_, _)`, gives `[wrong_type(profile)]` ALONE.

Walk the list with a shape predicate that has three outcomes: `proper_attribute_list`, `not_attribute_list` or `partial`. Each list cell is tested with `var/1` before it is matched. The tail is tested with `var/1` before `[]` or `[_|_]` is matched, so a partial list never binds.

#### Well-formed attribute list

For a well-formed attribute list, PROBLEMS is built in this order:

1. For each `contract_key` in Position order:
   - `duplicate_key(Key)` if the key occurs at least twice; no value is read, so it is never also `wrong_type`;
   - else `wrong_type(Key)` if it occurs once with a value that is unbound or fails `value_has_type`;
   - else nothing.
2. Then `unknown_key(Key)` for each distinct key not in the contract, in order of first occurrence, however often it repeats.
   - A non-atom key (number, string, compound, unbound) is an unknown key, as given.
   - Distinctness is tested with `==`, so an unbound key is not bound by the test.

Absence is never a problem, and there is no `missing_key`.

The check yields one solution: each sub-collection is a deterministic walk with exclusive clauses.

## 8. Determination slice — pipl_cross_border_transfer.clausal

### 8.1 VALUE facts owned by this slice

There are no thresholds or periods. The slice owns these tables.

#### Fixed citation lists

These are `citation_list(Name, CiteList)`, each written once:

- `scope_answer`: [cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]
- `condition_route`: [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]
- `assessment_required`: [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_40_p1)]
- `no_condition`: [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2)]
- `storage`: [cite(cn_pipl_art_40_p1)]
- `notice`: [cite(cn_pipl_art_39_p1)]
- `recipient`: [cite(cn_pipl_art_38_p3)]
- `foreign_authority`: [cite(cn_pipl_art_41_p1)]
- `restriction`: [cite(cn_pipl_art_42_p1)]
- `no_citation`: []

#### Pairs lists

These are `pairs_keys(QuestionTag, Keys)`:

- `scope_question`: [decides_purposes_and_means, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china]
- `notice_question`: [individuals_informed_of_transfer_matters, separate_consent_obtained]
- `recipient_question`: [necessary_measures_taken]

The other four questions refer nothing.

#### Question tags

`scope_question`, `condition_question`, `storage_question`, `notice_question`, `recipient_question`, `foreign_authority_question`, `restriction_list_question`.

These are distinct from the query names.

#### Step outcome facts

The ground outputs are folded into the heads (C17):

- `step_answer(QuestionTag, StepNumber, Result, CitationListName)`. For every indeterminate step, `Result` is `indeterminate([Key])` and the list name is `no_citation`.
- `step_referral(QuestionTag, StepNumber, Key, CitationKey)`.
- `step_number(QuestionTag, StepNumber)`, in ladder order.

### 8.2 Named conditions

Each named condition is single-solution by construction: exclusive clauses, read via the kernel key readers.

Notation used in this section:

| notation | meaning |
|---|---|
| T(k) | key_true |
| F(k) | key_false |
| A(k) | key_absent |
| U(k) | key_unsure |
| NT(k) | key_not_true |
| NF(k) | key_not_false |

Key shorthands:

| shorthand | key |
|---|---|
| pinned | pinned_text_in_force_at_provision |
| decides | decides_purposes_and_means |
| processing | processing_in_china |
| individuals | personal_information_of_individuals_in_china |
| offers | offers_products_or_services_to_individuals_in_china |
| analyses | analyses_or_evaluates_individuals_in_china |
| other_case | other_case_prescribed_by_law |
| collected | collected_or_generated_in_china |
| operator | critical_information_infrastructure_operator |
| quantity | reaches_prescribed_quantity |
| passed | security_assessment_passed |
| dispensed | security_assessment_dispensed_with |
| certification | protection_certification_obtained |
| contract | standard_contract_concluded |
| prescribed | other_prescribed_condition_met |
| treaty | treaty_conditions_followed |
| informed | individuals_informed_of_transfer_matters |
| consent | separate_consent_obtained |
| measures | necessary_measures_taken |
| foreign_body | recipient_is_foreign_judicial_or_enforcement_body |
| stored | stored_in_china |
| approved | competent_authority_approved |
| listed | recipient_on_restriction_list |

The conditions:

- **article_3_2_case_true(P):** three exclusive clauses —
  - T(offers);
  - NT(offers), T(analyses);
  - NT(offers), NT(analyses), T(other_case).
- **territorial_test_met(P):** two exclusive clauses —
  - T(processing);
  - NT(processing), T(individuals), article_3_2_case_true(P).
- **territorial_test_fails(P):** two exclusive clauses —
  - F(processing), F(individuals);
  - F(processing), NF(individuals), F(offers), F(analyses), F(other_case).
- **article_3_2_way_not_met(P):** never open; two exclusive clauses —
  - NT(individuals);
  - T(individuals), NT(offers), NT(analyses), NT(other_case).
- **article_40_case_holds(P):** two exclusive clauses —
  - T(collected), T(operator);
  - T(collected), NT(operator), T(quantity).
- **article_40_case_fails(P):** two exclusive clauses —
  - F(collected);
  - NF(collected), F(operator), F(quantity).
- **article_38_route_met(P):** a first-true ladder of four exclusive clauses —
  - T(certification);
  - NT(certification), T(contract);
  - NT(certification), NT(contract), T(prescribed);
  - NT(certification), NT(contract), NT(prescribed), T(treaty).
- **no_article_38_route_met(P):** F of all four routes.
- **route_alone_would_settle(P):** two exclusive clauses —
  - article_40_case_fails(P);
  - `\+` article_40_case_fails(P), T(dispensed).
- **case_status_could_hold(P):** two exclusive clauses —
  - NF(operator);
  - F(operator), NF(quantity).

### 8.3 Ladder engine (shared by the seven queries inside this slice)

- **firing_step(QuestionTag, Profile, Number):**
  - Takes `step_number(QuestionTag, Number)`, then `step_condition(QuestionTag, Number, Profile)`.
  - Then `\+` (`step_number(QuestionTag, Earlier)`, Earlier < Number, `step_condition(QuestionTag, Earlier, Profile)`).
  - Each step_condition is single-solution, so exactly ONE Number fires.
  - The last step of each ladder has condition `true` where the contract says 'otherwise'.
- **ladder_answer(QuestionTag, Profile, Result, Citations):** two exclusive clauses on the fired step —
  - **answer step:** `step_answer(QuestionTag, Number, Result, ListName)`, then `citation_list(ListName, Citations)`;
  - **referral step:** `step_referral(QuestionTag, Number, Key, CiteKey)`, then `pairs_keys(QuestionTag, Keys)`, then `relied_pairs(Keys, Profile, Pairs)`, giving `Result = needs_legal_review(open_textured(Key, cite(CiteKey)), [inputs_relied_on(Pairs)])` and `Citations = []`.
- **Each query has two exclusive clauses:**
  - **(0)** `QUERY(Profile, input_problems(Problems), [])` when the input check gives `[_|_]`;
  - otherwise the input check gives `[]` and `ladder_answer(Tag, Profile, Result, Citations)`.

### 8.4 Rules — the ladders (the first step whose condition holds on the PRESENT keys decides)

Steps 1 and 2 are the same in every ladder:

- **Step 1:** A(pinned) gives indeterminate([pinned_text_in_force_at_provision]).
- **Step 2:** F(pinned) gives pinned_text_not_applicable with list no_citation.

#### pipl_cross_border_scope (scope_question)

- **3:** F(decides) gives out_of_scope, list scope_answer.
- **4:** territorial_test_fails gives out_of_scope, list scope_answer.
- **5:** A(decides) gives indeterminate([decides_purposes_and_means]).
- **6:** A(processing) and article_3_2_way_not_met give indeterminate([processing_in_china]).
- **7:** F(processing) and A(individuals) give indeterminate([personal_information_of_individuals_in_china]).
- **8:** F(processing), T(individuals), A(offers), NT(analyses) and NT(other_case) give indeterminate([offers_products_or_services_to_individuals_in_china]).
- **9:** F(processing), T(individuals), A(analyses), NT(offers) and NT(other_case) give indeterminate([analyses_or_evaluates_individuals_in_china]).
- **10:** F(processing), T(individuals), A(other_case), NT(offers) and NT(analyses) give indeterminate([other_case_prescribed_by_law]).
- **11:** U(decides) gives a referral on decides_purposes_and_means, cite cn_pipl_art_73_p1_i1.
- **12:** F(processing), T(individuals), U(offers), NT(analyses) and F(other_case) give a referral on offers_products_or_services_to_individuals_in_china, cite cn_pipl_art_3_p2_i1.
- **13:** F(processing), T(individuals), U(analyses), F(offers) and F(other_case) give a referral on analyses_or_evaluates_individuals_in_china, cite cn_pipl_art_3_p2_i2.
- **14:** otherwise, in_scope, list scope_answer.

Invariant tested at step 14: T(decides) and territorial_test_met.

#### transfer_condition (condition_question)

- **3:** T(passed) gives condition_met, list condition_route.
- **4:** article_40_case_holds and T(dispensed) give condition_met, list condition_route.
- **5:** article_40_case_fails and article_38_route_met give condition_met, list condition_route.
- **6:** T(dispensed) and article_38_route_met give condition_met, list condition_route.
- **7:** article_40_case_holds, F(passed) and F(dispensed) give security_assessment_required, list assessment_required.
- **8:** article_40_case_fails, F(passed) and no_article_38_route_met give no_condition_met, list no_condition.
- **9:** A(passed) gives indeterminate([security_assessment_passed]).
- **10:** route_alone_would_settle, A(certification), NT(contract), NT(prescribed) and NT(treaty) give indeterminate([protection_certification_obtained]).
- **11:** route_alone_would_settle, A(contract), NT(certification), NT(prescribed) and NT(treaty) give indeterminate([standard_contract_concluded]).
- **12:** route_alone_would_settle, A(prescribed), NT(certification), NT(contract) and NT(treaty) give indeterminate([other_prescribed_condition_met]).
- **13:** route_alone_would_settle, A(treaty), NT(certification), NT(contract) and NT(prescribed) give indeterminate([treaty_conditions_followed]).
- **14:** article_38_route_met and A(dispensed) give indeterminate([security_assessment_dispensed_with]).
- **15:** A(collected) and case_status_could_hold give indeterminate([collected_or_generated_in_china]).
- **16:** NF(collected), A(operator) and NT(quantity) give indeterminate([critical_information_infrastructure_operator]).
- **17:** NF(collected), A(quantity) and NT(operator) give indeterminate([reaches_prescribed_quantity]).
- **18:** article_40_case_holds and A(dispensed) give indeterminate([security_assessment_dispensed_with]).

There is no 'otherwise' step. Totality over the full 3^10 grid of this question's ten crisp keys is a REQUIRED test. A profile on which no step fires is a slice bug, never a silent failure.

#### localisation_duty (storage_question)

- **3:** article_40_case_holds gives store_in_china, list storage.
- **4:** article_40_case_fails gives not_required, list storage.
- **5:** A(collected) gives indeterminate([collected_or_generated_in_china]).
- **6:** A(operator) and NT(quantity) give indeterminate([critical_information_infrastructure_operator]).
- **7:** A(quantity) and NT(operator) give indeterminate([reaches_prescribed_quantity]).

#### notice_and_separate_consent (notice_question)

- **3:** F(informed) gives requirement_not_met, list notice.
- **4:** F(consent) gives requirement_not_met, list notice.
- **5:** A(informed) gives indeterminate([individuals_informed_of_transfer_matters]).
- **6:** A(consent) gives indeterminate([separate_consent_obtained]).
- **7:** U(informed) gives a referral on individuals_informed_of_transfer_matters, cite cn_pipl_art_39_p1.
- **8:** U(consent) gives a referral on separate_consent_obtained, cite cn_pipl_art_39_p1.
- **9:** otherwise, requirement_met, list notice.

#### recipient_protection_measures (recipient_question)

- **3:** F(measures) gives requirement_not_met, list recipient.
- **4:** A(measures) gives indeterminate([necessary_measures_taken]).
- **5:** U(measures) gives a referral on necessary_measures_taken, cite cn_pipl_art_38_p3.
- **6:** otherwise, requirement_met, list recipient.

#### foreign_authority_provision (foreign_authority_question)

- **3:** F(foreign_body) gives approval_not_required, list foreign_authority.
- **4:** F(stored) gives approval_not_required, list foreign_authority.
- **5:** A(foreign_body) gives indeterminate([recipient_is_foreign_judicial_or_enforcement_body]).
- **6:** A(stored) gives indeterminate([stored_in_china]).
- **7:** A(approved) gives indeterminate([competent_authority_approved]).
- **8:** T(approved) gives approval_obtained, list foreign_authority.
- **9:** otherwise, provision_prohibited, list foreign_authority.

#### restriction_list_status (restriction_list_question)

- **3:** A(listed) gives indeterminate([recipient_on_restriction_list]).
- **4:** T(listed) gives listed_recipient, list restriction.
- **5:** otherwise, not_listed, list restriction.

### 8.5 Verdict atoms of the slice

The per-query RESULT atoms of §2 and the three status compounds.

### 8.6 Predicates the slice SHARES (kernel.clausal only)

The slice uses from the kernel:

- the input check;
- the key readers;
- `relied_pairs/3`;
- `contract_key/3`.

The slice exports to queries.clausal only the seven contract queries. queries.clausal reads their answers, never the slice's internals. Nothing else is shared.

## 9. Fixtures (fixtures.clausal)

1. **empty_profile** — profile []. All seven queries give indeterminate([pinned_text_in_force_at_provision]) with []. Facade: undetermined.
2. **pinned_text_superseded** — pinned false. All seven give pinned_text_not_applicable with []. Facade: pinned_text_not_applicable, [].
3. **domestic_handler_standard_contract**
   - Profile: pinned true, decides true, processing true, collected true, operator false, quantity false, passed false, contract true, certification false, prescribed false, treaty false, informed true, consent true, measures true, foreign_body false, listed false.
   - Answers: in_scope; condition_met (condition_route); not_required; requirement_met; requirement_met; approval_not_required; not_listed.
   - Facade: eligible.
4. **infrastructure_operator_without_assessment**
   - Profile: as 3, but operator true and dispensed false.
   - Answers: security_assessment_required (assessment_required); store_in_china.
   - Facade: ineligible.
5. **infrastructure_operator_dispensed** — as 4, but dispensed true. Answers: condition_met; store_in_china. Facade: eligible.
6. **offshore_handler_targeting_china** — pinned true, decides true, processing false, individuals true, offers true. Answer: in_scope.
7. **offshore_unsure_analysis**
   - Profile: pinned true, decides true, processing false, individuals true, offers false, analyses unsure, other_case false.
   - Answer: needs_legal_review(open_textured(analyses_or_evaluates_individuals_in_china, cite(cn_pipl_art_3_p2_i2)), [inputs_relied_on([decides_purposes_and_means-true, offers_products_or_services_to_individuals_in_china-false, analyses_or_evaluates_individuals_in_china-unsure])]) with [].
   - Facade: undetermined.
8. **foreign_court_request_unapproved** — foreign_body true, stored true, approved false. Answer: provision_prohibited.
9. **listed_recipient_case** — listed true. Answer: listed_recipient.
10. **consent_not_clearly_separate** — informed true, consent unsure. Answer: a referral on separate_consent_obtained, with PAIRS [individuals_informed_of_transfer_matters-true, separate_consent_obtained-unsure].
11. **not_a_handler** — pinned true, decides false. Answer: out_of_scope (scope_answer). Facade: out_of_scope.
12. **malformed_profile**
    - Profile: [attribute(processing_in_china, maybe), attribute(security_assessment_passed, true), attribute(security_assessment_passed, false), attribute(recipient_country, usa)].
    - Problems: [wrong_type(processing_in_china), duplicate_key(security_assessment_passed), unknown_key(recipient_country)].
    - Every query gives input_problems(...) with []. Facade: input_invalid.

## 10. Tests planned (seven test modes, v2 manifest)

1. **Per-rule tests:** one per ladder step, each pairing a positive test with a negative one over the same case.
2. **Exactly-one tests:** `findall` then `length(L, 1)` on every query, for every fixture and grid point.
3. **Exhaustive totality and determinism (prop_totality, prop_determinism):** over each question's relevant keys.
   - scope: 3x4x3x3x4x4x3 points;
   - transfer: 3^10;
   - the small ones: full grids.
4. **Citation completeness (prop_citation_complete, bad_citation):** every cite key is in citation_vocabulary, and every non-final answer has [].
6. **Input-check mutations:** unbound profile; partial list; unbound element; non-attribute element; non-atom and unbound keys; unbound values; duplicates with equal values. Each gives one solution, never an exception.
7. **Fixture expectations and facade verdicts, including what_if flips:**
   - fixture 4 with dispensed true goes to eligible;
   - fixture 3 with listed true goes to ineligible.
