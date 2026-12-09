# SIGNATURE — uk/uk_pecr_breach_notification

## Public query surface

The package layout and file names are kept: kernel -> citations -> parameters -> uk_pecr_breach_notification -> queries -> fixtures -> package facade.

There is one determination slice, `uk_pecr_breach_notification.clausal`. It owns:
- every value fact;
- every rule;
- the input check;
- the seven contract queries.

`queries.clausal` re-exports them and adds the facade predicates.

Every query yields exactly ONE solution. Totality and determinism are achieved without `!`, `->` or `*->`: routes are guarded by mutually exclusive conditions, using negation as failure over ground lists. Ground outputs are folded into clause heads (C17).

Prefix: the facade uses `uk_pecr_breach_notification_`. The contract query names are fixed by the order and are exported unprefixed as the order names them.

### Verdict / status atoms

These replace the placeholders `required`, `permitted` and `not_applicable`. This is the `verdict_vocabulary`.

- **Status query (A):** `authority_and_individual_notification_due`, `authority_notification_due`, `not_applicable`.
- **Verdict query (B):**
  - `eligible`;
  - `ineligible`;
  - `notification_requirement_not_met(REQUIREMENT)`, where REQUIREMENT is one of `without_undue_delay`, `reasons_for_delay`, `within_72_hours_where_feasible`.
- **Content checks (C), (D):** `all_requirements_met`, `requirements_not_met(ITEMS)`.
  - ITEMS for (C): `nature_of_breach`, `consequences_of_breach`, `measures_taken_or_proposed`.
  - ITEMS for (D): `without_undue_delay`, `nature_of_breach`, `contact_point`, `mitigation_measures_recommendations`.
- **Position query (G):** `within_72_hours`, `after_72_hours`.
- **Period-end queries (E), (F):** `period_end(date(Y,M,D), END_HOUR)` and `drafters_reading(start_of_hour)`.
- **Statuses:** `indeterminate([KEY])`, `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), CONTEXT)`, `input_problems(PROBLEMS)`.
- **CONTEXT** = `[inputs_relied_on(PAIRS)]`, optionally followed by a final `provenance(CLAUSE, CITATIONS)`. PAIRS are `KEY-VALUE` terms.
- **Problems:** `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`, `contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])`.
- **Result constructors** (exported, never called as queries): `notification_requirement_not_met/1`, `requirements_not_met/1`, `period_end/2`, `drafters_reading/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `contradictory_inputs/1`.
- The atoms `true`, `false` and `unsure` are values, not verdict atoms. They are never listed in `verdict_vocabulary` or `root_exports`.

### Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. These are the fifteen keys, in root_exports / input_contract order:

| # | Key | Type | Source |
|---|---|---|---|
| 1 | `breach_provider_of_public_electronic_communications_service` | judgement (true/false/unsure) | reg 5A(1) with reg 5(1) |
| 2 | `personal_data_breach_occurred` | judgement | reg 5A(2) with reg 2(1) |
| 3 | `authority_required_individual_notification` | boolean (true/false) | reg 5A(7) |
| 4 | `breach_likely_to_adversely_affect_subscriber_or_user` | judgement | reg 5A(3) |
| 5 | `protection_measures_demonstrated_to_authority` | boolean | reg 5A(6) |
| 6 | `notification_made_without_undue_delay` | judgement | reg 5A(2) |
| 7 | `notification_accompanied_by_reasons_for_delay` | boolean | reg 5A(3A) |
| 8 | `delay_justified_by_reasons` | judgement | reg 5A(2) 'where feasible' with reg 5A(3A) |
| 9 | `notification_describes_nature_of_breach` | boolean | reg 5A(4)(a) |
| 10 | `notification_describes_consequences_of_breach` | boolean | reg 5A(4)(b) |
| 11 | `notification_describes_measures_taken_or_proposed` | boolean | reg 5A(4)(c) |
| 12 | `communication_made_without_undue_delay` | judgement | reg 5A(3) |
| 13 | `communication_describes_nature_of_breach` | boolean | reg 5A(5)(a) |
| 14 | `communication_gives_contact_point` | boolean | reg 5A(5)(b) |
| 15 | `communication_recommends_mitigation_measures` | boolean | reg 5A(5)(c) |

**Arguments** (these are not profile keys):
- `hours_elapsed`: a non-negative integer of hours, partial hour rounded UP, with no upper bound.
- `awareness_date`: a ground `date(Year, Month, Day)` of a real Gregorian day, year 1 to 9999, excluding 29, 30 and 31 December 9999.
- `awareness_hour`: an integer from 0 to 23, in UTC.

The typed input_contract gives `awareness_date: date` and `awareness_hour: non_negative_integer`. The added checks are the hour range 0 to 23 and the 9999 end-of-range refusal.

There are no attested outside facts. No money key exists, so the `currency_vocab` and `vat_category` modules are unused.

### Citation-key atoms

This is the `citation_vocabulary`, the canonical lexicon scheme, emitted as `cite(KEY)`.

- `uk_si_2003_2426_reg_2_1` — PECR reg 2(1), definitions. Referral citation for `personal_data_breach_occurred`.
- `uk_si_2003_2426_reg_5_1` — PECR reg 5(1). Provenance only.
- `uk_si_2003_2426_reg_5a_1` — PECR reg 5A(1). Referral citation for the service-provider judgement.
- `uk_si_2003_2426_reg_5a_2` — PECR reg 5A(2).
- `uk_si_2003_2426_reg_5a_3` — PECR reg 5A(3).
- `uk_si_2003_2426_reg_5a_3a` — PECR reg 5A(3A).
- `uk_si_2003_2426_reg_5a_4` — PECR reg 5A(4)(a) to (c).
- `uk_si_2003_2426_reg_5a_5` — PECR reg 5A(5)(a) to (c).
- `uk_si_2003_2426_reg_5a_6` — PECR reg 5A(6). Provenance only.
- `uk_si_2003_2426_reg_5a_7` — PECR reg 5A(7). Provenance only.
- `uk_eur_2013_611_article_2_1`, `uk_eur_2013_611_article_2_2`, `uk_eur_2013_611_article_2_3` — Reg 611/2013 (UK) Art 2. Provenance only.
- `eu_regulation_1971_1182_article_3_1`, `eu_regulation_1971_1182_article_3_2_a`, `eu_regulation_1971_1182_article_3_3`, `eu_regulation_1971_1182_article_3_4` — the counting rule. Provenance for the period-end queries, which have no CITATIONS output.

No shortened citation atom is ever invented.

### Public predicates

**Contract queries:**
- `personal_data_breach_notification_status(Profile, Result, Citations)`: which notifications are due, by limbs (A.1) to (A.3) via steps (0) to (3) + reg 5A(2), (3), (6), (7).
- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`: whether the notification to the Commission is in time and in order, by limbs (V.1) to (V.3) + reg 5A(2), (3A).
- `authority_notification_content_check(Profile, Result, Citations)`: the reg 5A(4) items, by limb (N.1) + reg 5A(4).
- `subscriber_or_user_notification_check(Profile, Result, Citations)`: reg 5A(3) timing and reg 5A(5) items, by limb (S.1) + reg 5A(3), (5).
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: the own legal end, `period_end(AwarenessDate+3 days, AwarenessHour+1)`, by steps (P0) and (P1) + reg 5A(2), Art 2(2) of 611/2013, Art 3 of 1182/71.
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: the start-of-hour end, by steps (R0) to (R2), with `drafters_reading(start_of_hour)` + reg 5A(2).
- `notification_position(HoursElapsed, Position, Citations)`: `within_72_hours` or `after_72_hours`, by steps (T0) to (T2) + reg 5A(2), (3A).
- `uk_pecr_breach_notification_input_problems(Profile, Problems)`: THE INPUT CHECK. It never fails and gives exactly one solution.

**Facade (scaffold names kept):**
- `decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, Citations))`: the obligation-surfacing decision. It wraps `personal_data_breach_notification_status/3` + reg 5A(2), (3).
- `uk_pecr_breach_notification_status(Profile, Status)`: the Status projection of the decision above + reg 5A(2), (3).
- `uk_pecr_breach_notification_checklist(Profile, Checklist)`: a cited `item(RequirementId, Status, cite(Key))` checklist over requirements `nature_of_breach`, `consequences_of_breach` and `measures_taken_or_proposed` (reg 5A(4)), and `subscriber_without_undue_delay`, `subscriber_nature_of_breach`, `subscriber_contact_point` and `subscriber_mitigation_measures` (reg 5A(3), (5)). It is built with `eval_requirements/4` over `requirement/4`.
- `uk_pecr_breach_notification_what_if(Profile, Key, Value, Result)`: overrides one key and re-decides. It uses `what_if/5` with the closure `decide_uk_pecr_breach_notification`.

**Fixtures** (`fixtures.clausal`): `uk_pecr_breach_notification_fixture(Name, Profile)` with these names:
- `fixture_full_due_both`
- `fixture_authority_only_protected`
- `fixture_commission_required`
- `fixture_not_provider`
- `fixture_unsure_provider`
- `fixture_missing_likely_effect`
- `fixture_late_with_justified_reasons`
- `fixture_late_no_reasons`
- `fixture_contradictory_pair`
- `fixture_duplicate_key`
- `fixture_unknown_key`
- `fixture_content_complete`
- `fixture_content_missing_consequences`
- `fixture_subscriber_late_missing_contact`

Period fixtures:
- `period_fixture(Name, AwarenessDate, AwarenessHour)`: `leap_day_2028`, `year_end_2026`, `hour_zero`, `hour_twenty_three`, `range_end_9999`.
- `position_fixture(Name, HoursElapsed)`: `seventy_two`, `seventy_three`, `zero`, `large`.

### Planned reuse (manifest `uses:`)

- **`formalize_lib`**:
  - profile access: `profile_get/3`, `profile_has/2`, `profile_keys/2`, `profile_set/3`;
  - list helpers: `memberd/2`, `not_member/2`;
  - checklist engine: `eval_requirements/4`;
  - constructors: `attribute/2`, `item/3`, `unmet/1`, `unknown/1`.
  - `check_tri/4` is NOT used for the contract queries. Their unsure semantics (completion-based settle / missing / refer) differ from Kleene unknown. It is used only in the facade checklist requirements for the judgement row, via `check_tri/4`, with `check_true/4` for the boolean rows.
- **`kit/deadline_lib`**: `month_last_day/3`, which validates the day of the month, including the Gregorian leap rule.
- **`library(datetime)`** (native, required idiom): `datetime/7`, `timedelta/3`, `date_add/3`, used for the +3 and +2 calendar-day arithmetic.
  - Since `date/3` is not yet registered, the input `date(Y, M, D)` compound is decomposed and the date is built as `datetime(Y, M, D, 0, 0, 0, StartStamp)`.
  - `timedelta(OffsetDays, 0, Delta)` and `date_add(StartStamp, Delta, EndStamp)` are then applied.
  - Year, Month and Day are read back with `datetime(EndYear, EndMonth, EndDay, _, _, _, EndStamp)`.
  - The output is the compound `date(EndYear, EndMonth, EndDay)` as the contract demands.
  - All inputs are bound and range-checked before `date_add/3` is called (forward-only).
- **`kit/query_combinators`**: `what_if/5` (facade).
- **`validate_props`**: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`. These are used in tests: the 72/73 boundary, hour 0/23, and month, year and leap ends.
- **No family backbone (`_common`)** predicate is needed beyond `formalize_lib`. The deontic `kit/compliance_lib` modality lattice is not used, because the contract fixes its own result atoms.

## Slice: uk_pecr_breach_notification.clausal

This is the only determination slice. It is self-contained and imports only `kernel`, `citations`, `parameters` and the kit modules above.

### Value facts owned by this slice

These are declared once with `:- constant_value(...)` and read as `#Name`:

| Name | Value | Meaning |
|---|---|---|
| `notification_period_hours` | 72 | Reg 5A(2) / (3A), Art 2(2). Inclusive: `HoursElapsed =< #notification_period_hours`. |
| `period_end_offset_days` | 3 | 72 hours = 3 calendar days on the UTC clock. |
| `other_reading_hour_zero_offset_days` | 2 | Reading (14), hour 0. |
| `end_of_day_hour` | 24 | END_HOUR meaning the end of DAY. |
| `last_awareness_hour` | 23 | The awareness_hour upper bound. |
| `first_calendar_year` | 1 | |
| `last_calendar_year` | 9999 | |
| `last_refusable_december_day_start` | 29 | 29 to 31 December 9999 are refused. |

The key tables are ordered facts:
- `contract_key(Key, Type)`, with Type `judgement` or `boolean`, for all fifteen keys in order.
- `query_key(Query, Key)` gives each query's decision order:
  - status: keys 1, 2, 3, 4, 5;
  - verdict: keys 1, 2, 6, 7, 8;
  - authority content: keys 9, 10, 11;
  - subscriber check: keys 12, 13, 14, 15.
- `referral_citation(Key, CitationKey)` for the six judgements.
- `authority_content_item(Key, ItemAtom)` and `subscriber_content_item(Key, ItemAtom)` in limb order.

### Rules / requirements

1. **Input check** (`uk_pecr_breach_notification_input_problems/2`):
   - First, a profile shape test. Any of the following gives `[wrong_type(profile)]`:
     - the profile is not a proper list;
     - an element is unbound or is not `attribute/2`;
     - a key is a compound containing a variable.
   - Then, for each contract key in order: `duplicate_key(K)` if it occurs more than once, else `wrong_type(K)` if its value is outside its type (a non-ground value included).
   - Then `unknown_key(K)` per distinct non-contract key, in order of first occurrence, using identity (`==`) so that variables are kept distinct.
   - Then `contradictory_inputs([...])` when each of the two keys occurs once, with values true and false.
   - It is written as one accumulating pass with disjoint clauses.
2. **Completion engine** (local; see NOTES S4 point 19):
   - `query_completions(Query, Profile, Completions)` enumerates the assignments over the query's keys:
     - a given true or false value is kept;
     - an unsure value or an absent key becomes {true, false};
     - assignments forming the contradictory pair are dropped.
   - `outcome(Query, Assignment, HoursElapsed, Answer)` applies the limbs to a complete assignment.
   - **Step (1) SETTLED:** the set of answers is a singleton.
   - **Step (2):** the first absent key, in decision order, for which some pair of completions differing only in that key gives different answers yields `indeterminate([Key])`.
   - **Step (3):** otherwise the first unsure judgement that matters yields `needs_legal_review(open_textured(Key, cite(C)), [inputs_relied_on(Pairs)])`. PAIRS are the present keys of the query in decision order, and for the verdict query they are prefixed by `hours_elapsed-HoursElapsed`.
   - Exclusivity comes from negation-as-failure guards over these computed sets, not from cuts.
3. **Limb (A.1)–(A.3)**:
   - (A.1) provider false or breach false gives `not_applicable` with [reg_5a_2].
   - (A.2) otherwise, required true, or likely true with protection false, gives `authority_and_individual_notification_due` with [reg_5a_2, reg_5a_3].
   - (A.3) otherwise `authority_notification_due` with [reg_5a_2].
4. **Limb (V.1)–(V.3)**:
   - (V.1) provider false or breach false gives `ineligible` with [reg_5a_2].
   - (V.2) when `HoursElapsed =< #notification_period_hours`: undue-delay true gives `eligible`, false gives `notification_requirement_not_met(without_undue_delay)`, both with [reg_5a_2].
   - (V.3) when `HoursElapsed > #notification_period_hours`:
     - reasons false gives `notification_requirement_not_met(reasons_for_delay)` with [reg_5a_3a];
     - reasons true and justified true gives `eligible` with [reg_5a_2];
     - reasons true and justified false gives `notification_requirement_not_met(within_72_hours_where_feasible)` with [reg_5a_2].
   - The verdict PROBLEMS are the profile problems followed by `wrong_type(hours_elapsed)`.
5. **Limb (N.1)**: ITEMS are collected by plain recursion over `authority_content_item/2` (atoms, not `item/3` terms, so R1 is not engaged). Empty ITEMS gives `all_requirements_met`, otherwise `requirements_not_met(ITEMS)`, both with [reg_5a_4].
6. **Limb (S.1)**: the same shape over `subscriber_content_item/2`, with [reg_5a_3, reg_5a_5].
7. **Steps (P0)/(P1)**:
   - The date is valid when it is a ground `date/3` of integers, with Year in 1..9999 and Month in 1..12.
   - Day must be in `1..LastDay` via `month_last_day(Year, Month, LastDay)`.
   - The date must not be 9999-12-29..31.
   - The hour must be an integer in 0..23.
   - PROBLEMS are `wrong_type(awareness_date)` then `wrong_type(awareness_hour)`, each only when at fault.
   - Otherwise the answer is `period_end(AwarenessDate + #period_end_offset_days, AwarenessHour + 1)`.
8. **Steps (R0)–(R2)**:
   - The input check is the same as (P0).
   - Hours 1..23 give `period_end(AwarenessDate+3, AwarenessHour)`.
   - Hour 0 gives `period_end(AwarenessDate+2, 24)`.
   - READING is always `drafters_reading(start_of_hour)`, including with input problems.
9. **Steps (T0)–(T2)**:
   - (T0) when HoursElapsed is not a non-negative integer (unbound, negative, a float such as 72.0, an atom or a string): `input_problems([wrong_type(hours_elapsed)])` with [].
   - (T1) when `HoursElapsed =< 72`: `within_72_hours` with [reg_5a_2].
   - (T2) otherwise: `after_72_hours` with [reg_5a_2, reg_5a_3a].

### Verdict atoms of this slice

All atoms listed under 'Verdict / status atoms' above.

### Shared predicates (kernel.clausal)

There are none. With a single slice, nothing is shared. `kernel.clausal` keeps only its scaffold floor (module header and re-exports of the formalize_lib profile accessors). No domain value fact or rule moves there.

### Tests (seven modes; v2 manifest)

- **Per-limb unit tests:** A.1 to A.3, V.1 to V.3, N.1, S.1, P1, R1, R2, T0 to T2, each paired positive and negative.
- **Settled, missing-key and referral tests**, including:
  - provider false with all else absent is settled;
  - delay_justified true with reasons absent is settled;
  - the first missing key that matters;
  - a referral context with the hours_elapsed pair.
- **Input-check tests:** duplicate keys, wrong types, unknown variable keys, a non-attribute element, the contradictory pair, and its precedence over every other step.
- **Boundary tests:** 72/73, hour 0/23/24, 28 Feb / 29 Feb 2028, 31 Dec 2026, 28 Dec 9999 against 29 Dec 9999.
- **Determinism / totality** with `findall` counting exactly one solution per query.
- **Citation completeness** against `citation_vocabulary`.
- **Fixtures round-trip** through the facade and `what_if/4`.
