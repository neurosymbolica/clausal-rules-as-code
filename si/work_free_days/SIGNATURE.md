# SIGNATURE — si/work_free_days

## Public query surface (summary)

The called contract has three predicates. Each takes the PROFILE as its only input. Each yields exactly ONE solution for every input, and none raises.

- `work_free_day(Profile, Result, Citations)` — query type #1, factual lookup, for the key `date`.
- `work_free_days_between(Profile, Result, Citations)` — query type #4, enumeration, for the span given by the keys `from` and `to`.
- `work_free_days_input_problems(Profile, Problems)` — the input check, which runs first in every query.

The package facade keeps the scaffold names: `decide_work_free_days/2`, `work_free_days_status/2`, `work_free_days_checklist/2` (query type #7, justification, with `cite(...)` on every item), `work_free_days_what_if/4` and the fixtures.

**Totality and determinism.** Every route is guarded by disjoint conditions (no `!`, `->` or `*->`). Ground outputs are folded into clause heads (C17), one clause per disjoint route. A correct answer is never yielded twice.

**Statutory figures.** These are dates of change, day tables and Easter offsets. They are declared once, in the slice `work_free_days.clausal`. Nothing is imported from another domain.

## Verdict STATUS atoms (replace placeholder `{ satisfied, not_satisfied }`)

`work_free_days_status(Profile, Status)` projects the RESULT of `work_free_day/3` onto one bare atom:

| Status | Meaning |
|---|---|
| `work_free_date` | RESULT `work_free(NAME)` |
| `holiday_not_work_free_date` | RESULT `holiday_not_work_free(NAME)` |
| `not_a_holiday` | RESULT `not_a_holiday` (same atom) |
| `outside_pinned_period` | RESULT `outside_pinned_period` (same atom) |
| `missing_input` | RESULT `indeterminate([date])` |
| `rejected_input` | RESULT `input_problems(PROBLEMS)` |

The bare atoms `indeterminate`, `input_problems`, `work_free` and `holiday_not_work_free` are NEVER used as statuses (atom-shadowing trap).

### RESULT forms

**`work_free_day/3`** gives one of:
- `work_free(NAME)`
- `holiday_not_work_free(NAME)`
- `not_a_holiday`
- `outside_pinned_period`
- `indeterminate([date])`
- `input_problems(PROBLEMS)`

**`work_free_days_between/3`** gives one of:
- a proper list, in ascending date order, of `work_free(date(Y, M, D), NAME)` and `holiday_not_work_free(date(Y, M, D), NAME)` (`[]` when empty)
- `outside_pinned_period`
- `indeterminate([from])`
- `indeterminate([to])`
- `input_problems(PROBLEMS)`

**PROBLEMS** elements are `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)` and `to_before_from`. Their order is scored.

**Result constructors** are exported and never called as queries:
- `work_free/1`, `holiday_not_work_free/1`, `work_free/2`, `holiday_not_work_free/2`
- `indeterminate/1`, `input_problems/1`
- `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`
- `work_free_days_verdict/2`

### Day atoms (23)

`new_year`, `preseren_day_slovenian_cultural_holiday`, `day_of_uprising_against_occupation`, `labour_day`, `primoz_trubar_day`, `statehood_day`, `unification_of_prekmurje_slovenes_with_the_mother_nation`, `annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation`, `incorporation_of_primorska_into_the_homeland`, `return_of_primorska_to_the_homeland`, `triglav_day`, `slovenian_sports_day`, `sovereignty_day`, `remembrance_day_for_the_dead`, `science_day`, `rudolf_maister_day`, `independence_and_unity_day`, `easter_sunday`, `easter_monday`, `whit_sunday`, `assumption_day`, `reformation_day`, `christmas`.

### Internal text-version atoms

These are never in a public result: `consolidated_text_nine`, `consolidated_text_ten`, `consolidated_text_eleven`.

### Internal day-kind atoms

`work_free_kind`, `not_work_free_kind`.

## Profile keys

The PROFILE is an attribute list `[attribute(KEY, VALUE), ...]`. Values are read ONLY with `profile_get/3`, by presence first and then by value. Keys are bare atoms. The order below is the order of `root_exports` and `input_contract`.

| Key | Type | Read by |
|---|---|---|
| `date` | `date(Year, Month, Day)`, three bare integers, a real Gregorian day in years 1..9999; optional | `work_free_day/3` |
| `from` | same date type; optional | `work_free_days_between/3` (first day of span, included) |
| `to` | same date type; optional; not earlier than `from` (added check `to_before_from`) | `work_free_days_between/3` (last day of span, included) |

There are no numeric keys, so no unit suffixes are needed. No attested wrapper is used (ruling 2 not engaged): the keys are plain caller values. There is no judgement key and no atom `unsure`.

## Citation-key atoms

The canonical `_lexicon/citations.yaml` scheme is used. P2 registers these keys in `citation_vocabulary`, and no other key is invented.

**NPB 9:**
- `si_zpdpd_npb9_art_1_1` — ZPDPD NPB 9 Art 1(1)
- `si_zpdpd_npb9_art_1_2` — ZPDPD NPB 9 Art 1(2)
- `si_zpdpd_npb9_art_2` — ZPDPD NPB 9 Art 2
- `si_zpdpd_npb9_art_3` — ZPDPD NPB 9 Art 3

**NPB 10:**
- `si_zpdpd_npb10_art_1_1` — ZPDPD NPB 10 Art 1(1)
- `si_zpdpd_npb10_art_1_2` — ZPDPD NPB 10 Art 1(2)
- `si_zpdpd_npb10_art_2` — ZPDPD NPB 10 Art 2
- `si_zpdpd_npb10_art_3` — ZPDPD NPB 10 Art 3

**NPB 11:**
- `si_zpdpd_npb11_art_1_1` — ZPDPD NPB 11 Art 1(1)
- `si_zpdpd_npb11_art_1_2` — ZPDPD NPB 11 Art 1(2)
- `si_zpdpd_npb11_art_2` — ZPDPD NPB 11 Art 2
- `si_zpdpd_npb11_art_3` — ZPDPD NPB 11 Art 3

**Amending acts (entry keys):**
- `si_zpdpd_h_art_2` — ZPDPD-H Art 2; entry key of NPB 10
- `si_zpdpd_i_art_2` — ZPDPD-I Art 2; entry key of NPB 11

Art 1 of ZPDPD-H and Art 1 of ZPDPD-I, and Arts 4 and 5 of each NPB, are read but cited by no limb. They get no citation key.

## Public predicates (one line each)

- `work_free_day(Profile, Result, Citations)`: what the date of the key `date` is under ZPDPD Arts 1, 2 and 3 in the text in force on it. Citations come from the limb table (Art 1(1)+1(2), or Art 2, or all four), plus the entry key. Cite: `si_zpdpd_npb{9,10,11}_art_1_1/1_2/2/3`, `si_zpdpd_h_art_2`, `si_zpdpd_i_art_2`.
- `work_free_days_between(Profile, Result, Citations)`: the ordered list of work-free days and holidays that are not work-free from the key `from` to the key `to`. Citations are the four version keys of every text touching the span, plus their entry keys. Cite: as above.
- `work_free_days_input_problems(Profile, Problems)`: the typed input check. It runs first and never fails or raises. Cite: none (structural).
- `decide_work_free_days(Profile, Verdict)`: `Verdict = work_free_days_verdict(Result, Citations)`, the pair from `work_free_day/3`. Cite: as `work_free_day/3`.
- `work_free_days_status(Profile, Status)`: Status is one of the six status atoms above, projected from `work_free_day/3`. Cite: as `work_free_day/3`.
- `work_free_days_checklist(Profile, Checklist)`: a list of `item(RequirementId, Status, cite(KEY))` for the date of the key `date` in its text V. Every item carries one `cite(KEY)`. It is `[]` for the non-final and `outside_pinned_period` routes. The items are:
  - `article_1_1_holiday_on_date`: `met`, or `unmet(no_holiday_on_date)`. Cite: V's Art 1(1).
  - `article_1_2_holiday_not_work_free`: `met`, or `unmet(holiday_is_work_free)`, or `unmet(no_holiday_on_date)`. Cite: V's Art 1(2).
  - `article_2_work_free_day_on_date`: `met`, or `unmet(no_article_2_day_on_date)`. Cite: V's Art 2.
  - `article_3_day_not_moved`: always `met`. Cite: V's Art 3.
  - `text_in_force_entry`: `met`, only for NPB 10 and NPB 11. Cite: `si_zpdpd_h_art_2` or `si_zpdpd_i_art_2`.
  - Built with `eval_requirements/4` over the closure `work_free_days_requirement`, whose arguments are `(RequirementId, Profile, Status, Citation)`.
  - On 8 June 2025 both Art 1 items and the Art 2 item are `met` (I8 transparency).
  - Cite: per item.
- `work_free_days_what_if(Profile, Key, Value, Verdict)`: the verdict of `decide_work_free_days/2` on the profile with `attribute(Key, Value)` set (replacing any present value). Built with `what_if/5` and the decide closure `decide_work_free_days`; fallback `profile_set/3`. Cite: as `work_free_day/3`.
- `work_free_days_fixture(Name, Profile)` and `work_free_days_expected(Name, Query, Result, Citations)`: the named fixture cases (see the fixtures section). Cite: per case.

## Planned reuse (manifest `uses:`)

- **`formalize_lib`:**
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2` (the only way values are read);
  - `profile_set/3` (what-if fallback);
  - `eval_requirements/4`, `item/3` (checklist);
  - `not_member/2`, `memberd/2`;
  - `attribute/2`, `unmet/1`, `unknown/1`;
  - the vocabulary atom `met`.
- **`kit/deadline_lib`:**
  - `month_last_day/3` (real-day check and leap years);
  - `date_before/2`, `date_on_or_before/2`, `date_on_or_after/2` on `date(Y, M, D)`. P2 must confirm with a kernel test that these order 2 December before 15 December. If they do not, the kernel's integer-tuple comparison below is used instead.
- **`library(datetime)`** (native datetime, required idiom): `datetime/7`, `date_of/2`, `timedelta/3`, `date_add/3`, `date_string_iso/2`. These are used for EASTER + 1, EASTER + 49 and the publication + 15 entry-into-force derivation test. `date/3` is never called as a goal; the plain `date(Y, M, D)` term is data.
- **`kit/query_combinators`:** `what_if/5`.
- **`validate_props`:**
  - `run_props/1`, `prop_totality/3`, `prop_determinism/3`;
  - `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`;
  - `bad_citation/1`.
- **Not used, with reasons:**
  - `assess/6`, because the verdict is not a pos/indet/neg labelling;
  - `check_*`, because there are no thresholds;
  - `kit/rolling_window`, `compliance_lib`, `currency_vocab`, `vat_category` and `country`, because they are not engaged.
- **Local, flagged for kit promotion (see NOTES):** the Gregorian Easter computus, and the never-raising real-date type check.

## kernel.clausal (shared floor)

The kernel holds only what more than one file needs (the slice, queries, the input check and fixtures). It contains no statutory value.

- `work_free_days_real_date(Term)`: true iff `Term` is a ground `date(Y, M, D)` with integer Y in 1..9999, M in 1..12 and D in 1..`month_last_day(Y, M)`. It never raises on floats, atoms, strings, unbound terms or partial terms. Guard it with `ground/1`, `integer/1`, and the arity check before arithmetic.
- `work_free_days_date_before(DateA, DateB)` and `work_free_days_date_on_or_before(DateA, DateB)`: lexicographic order on (Y, M, D) integers. These delegate to the `deadline_lib` predicates if P2's ordering test passes.
- `work_free_days_date_plus_days(date(Y, M, D), Days, date(Y2, M2, D2))`: the single datetime conversion boundary.
  - It runs `datetime(Y, M, D, 0, 0, 0, Stamp)`, then `date_of/2`, then `timedelta(Days, 0, Delta)`, then `date_add/3`.
  - The result is read back through `date_string_iso/2` into three integers.
  - Forward-only, with inputs bound.
  - It is only ever called with a result in the same year (EASTER + 0..49) or in tests.
- `work_free_days_cite_set(Keys, Citations)`: builds `[cite(KEY), ...]` from a key list without duplicates, preserving the given order.

## citations.clausal

A `citation_vocabulary` fact for each of the 14 keys above. Each fact gives the instrument, article, paragraph, pinned unit ids, gazette numbers and the NOT-THE-OFFICIAL-VERSION flag (true for NPB 9, NPB 10, NPB 11 and ZPDPD-H; false for ZPDPD-I).

## parameters.clausal

This file holds no statutory figure. Every figure lives in the slice, following the layout rule. Its TODO is replaced by a comment pointing to `work_free_days.clausal`. The file name and module are kept.

## Determination slice: work_free_days.clausal

### Statutory VALUE facts owned (declared once, here)

**Constants** (`:- constant_value(Name, Value).`):
- `easter_monday_offset_days` = 1 (ZPDPD Art 2, first alinea)
- `whit_sunday_offset_days` = 49 (ZPDPD Art 2, second alinea; reading (6))
- `entry_into_force_offset_days` = 15 (ZPDPD-H Art 2, ZPDPD-I Art 2)

**Pinned period and text runs.** The pinned period starts on `date(2025, 4, 23)`.

`text_run(Text, FirstDate, LastDateOrOpen)`:
- `consolidated_text_nine`: `date(2025, 4, 23)` to `date(2026, 3, 3)`
- `consolidated_text_ten`: `date(2026, 3, 4)` to `date(2026, 10, 16)`
- `consolidated_text_eleven`: `date(2026, 10, 17)` to `open`

**Publications and entry keys.** `publication(Text, PublicationDate, EntryKey)`:
- `consolidated_text_ten`: `date(2026, 2, 17)`, `si_zpdpd_h_art_2`
- `consolidated_text_eleven`: `date(2026, 10, 2)`, `si_zpdpd_i_art_2`

NPB 9 has no entry key.

**Version keys.** `text_version_keys(Text, ArticleOneOneKey, ArticleOneTwoKey, ArticleTwoKey, ArticleThreeKey)`: one fact per text.

**The day table.** `day_row(Text, Article, When, NameAtom, Kind)`, rows in alinea order:
- `When` is one of `fixed(Month, Day)`, `easter_offset(Days)` with `#easter_monday_offset_days` or `#whit_sunday_offset_days` or 0.
- New Year has two `fixed` rows sharing one name (1/1 and 1/2); Labour Day likewise (5/1 and 5/2).
- Row count per text: NPB 9 and NPB 10 have 20 logical rows (22 date rows); NPB 11 has 21 logical rows (23 date rows). The work-free and not-work-free counts per text are 13/7, 13/7 and 13/8.
- The exact atoms per date and text are those in NOTES I5. The only text differences are:
  - 17 August (NPB 10 name);
  - 15 September (NPB 11 name);
  - 7 August `triglav_day`, `not_work_free_kind`, NPB 11 only.

### Rules and requirements (in order)

1. **`work_free_days_text_in_force(Date, Text)`.** Lexicographic comparison against `text_run`. It fails for a date before the pinned period (there is no `none` atom). Disjoint by construction.
2. **`work_free_days_easter(Year, date(Year, Month, Day))`.** The anonymous Gregorian algorithm in integer arithmetic (`//`, `mod`), every intermediate a full-word variable (`GoldenNumber`, `Century`, `YearOfCentury`, …), with `Month is N // 31` and `Day is N mod 31 + 1`.
3. **`work_free_days_day_falls_on(Text, Date, NameAtom, Kind, Article)`.** True when a row's `When` resolves in `Date`'s year to `Date`. Fixed rows are matched by month and day; movable rows by `work_free_days_date_plus_days(Easter, Offset, Date)` (native datetime).
4. **`work_free_days_answer_for(Date, Text, Answer, Citations)`.** Three disjoint clauses:
   - a `work_free_kind` row falls on the date gives `work_free(NAME)`;
   - else a `not_work_free_kind` row falls on the date gives `holiday_not_work_free(NAME)`;
   - else `not_a_holiday`.
   - 'Else' is expressed by `\+` on a ground date (no cut). One solution per date is guaranteed by reading (7), which a slice test enforces.
   - Citations follow the limb table: Art 1 work-free gives 1(1)+1(2)+entry; Art 2 work-free gives Art 2+entry; holiday not work-free gives 1(1)+1(2)+entry; `not_a_holiday` gives all four+entry.
5. **`work_free_days_span_entries(FromDate, ToDate, Entries)`.** Walk the YEARS from Y(from) to Y(to) (never day by day, so a 9999-year span stays bounded).
   - For each year, take the candidate dates of every row of every text, keep those in [from, to], and resolve each with rule 4.
   - Drop `not_a_holiday`.
   - Sort by (Y, M, D) integers into ascending order, each date once (`sort/2` on a `key(Y, M, D)-Entry` pair to avoid compound-date string ordering).
6. **`work_free_days_span_citations(FromDate, ToDate, Citations)`.** Every text whose run intersects [from, to] contributes its four version keys and its entry key, in text order, without duplicates.
7. **Requirement closure `work_free_days_requirement(RequirementId, Profile, Status, Citation)`.** Five ids: `article_1_1_holiday_on_date`, `article_1_2_holiday_not_work_free`, `article_2_work_free_day_on_date`, `article_3_day_not_moved`, `text_in_force_entry`. Each has met/unmet clauses that are mutually exclusive.

### Verdict atoms produced

`work_free/1`, `holiday_not_work_free/1`, `not_a_holiday`, `work_free/2`, `holiday_not_work_free/2`; the status projection atoms of the table above.

### Shared with other files (lives in kernel)

`work_free_days_real_date/1`, `work_free_days_date_before/2`, `work_free_days_date_on_or_before/2`, `work_free_days_date_plus_days/3`, `work_free_days_cite_set/2`. No other predicate is shared.

### Per-rule tests in the slice

Each negative test is paired with a positive one.

- **Easter.** The test years: 2025-04-20/21/06-08, 2026-04-05/06/05-24, 2027-03-28/29/05-16, 2028-04-16/17/06-04, 2038-04-25/26/06-13, 2285-03-22/23/05-10.
- **Entry dates derived.** `date(2026, 2, 17)` + 15 = `date(2026, 3, 4)`; `date(2026, 10, 2)` + 15 = `date(2026, 10, 17)`.
- **Row counts.** 20/13/7, 20/13/7 and 21/13/8.
- **Run boundaries.** 2025-04-22 has no text, 2025-04-23 is NPB 9, 2026-03-03 is NPB 9, 2026-03-04 is NPB 10, 2026-10-16 is NPB 10, 2026-10-17 is NPB 11.
- **Names.**
  - 2025-06-08: `work_free(whit_sunday)`.
  - 2026-06-08: `holiday_not_work_free(primoz_trubar_day)`, citing NPB 10 Art 1(1), Art 1(2) and `si_zpdpd_h_art_2`.
  - 2026-08-07: `not_a_holiday`. 2027-08-07: `triglav_day`.
  - 2026-08-17: the annexation name. 2027-08-17: the unification name.
  - 2026-09-15: `incorporation_of_primorska_into_the_homeland`. 2027-09-15: `return_of_primorska_to_the_homeland`.
  - 2026-12-25: `work_free(christmas)` with [`si_zpdpd_npb11_art_2`, `si_zpdpd_i_art_2`].
  - 2025-12-01: `not_a_holiday` with the four NPB 9 keys.
- **Uniqueness.** At most one answer per date for every date from 2025-04-23 to 2100-12-31. The only double days are 8 June 2025, 2087 and 2098.

## queries.clausal

This file holds `work_free_day/3`, `work_free_days_between/3` and `work_free_days_input_problems/2`, with steps exactly as THE LIMBS specify. Each step is one head-folded clause, guarded by `Problems == []` for steps (1) onward.

**`work_free_day/3`:**
- (0) problems;
- (1) the key `date` absent: `indeterminate([date])`;
- (2) before the pinned period: `outside_pinned_period`;
- (3) otherwise the answer.

**`work_free_days_between/3`:**
- (0) problems;
- (1) the key `from` present and before the pinned period: `outside_pinned_period`;
- (2) the key `to` present and before the pinned period: `outside_pinned_period`, guarded by the negation of (1);
- (3) the key `from` absent: `indeterminate([from])`;
- (4) the key `to` absent:
  - with the key `from` on or after `date(9999, 12, 26)`: the span up to `date(9999, 12, 31)`;
  - otherwise `indeterminate([to])`;
- (5) otherwise the span list.

**Input check.** It walks the raw list structurally: `is_list` on a proper list with no unbound elements, each element `attribute(_, _)`. Otherwise it gives `[wrong_type(profile)]`. Then:
- `duplicate_key` and `wrong_type` per contract key in the order `date`, `from`, `to`, with occurrences counted by `==`;
- then `unknown_key` by first occurrence (`==` identity, unbound keys reported as the same variable);
- then `to_before_from`.

The check never fails and never raises.

## fixtures.clausal

`work_free_days_fixture(Name, Profile)` and `work_free_days_expected(Name, Query, Result, Citations)`. Each case below is a full-word name with a short description.

**`work_free_day` cases:**
- `date_before_pinned_period`: 2025-04-22, gives `outside_pinned_period`.
- `first_pinned_date`: 2025-04-23.
- `whit_sunday_on_trubar_day_2025`: 2025-06-08.
- `last_day_of_text_nine`: 2026-03-03.
- `first_day_of_text_ten`: 2026-03-04.
- `triglav_day_2026_not_a_holiday`: 2026-08-07.
- `triglav_day_2027`: 2027-08-07.
- `prekmurje_2026` and `prekmurje_2027`: 17 August of each year.
- `primorska_2026` and `primorska_2027`: 15 September of each year.
- `last_day_of_text_ten`: 2026-10-16.
- `first_day_of_text_eleven`: 2026-10-17.
- `christmas_2026`.
- `easter_2285_set`: 2285-03-22, 2285-03-23, 2285-05-10.
- `ordinary_date_2025`: 2025-12-01.
- `missing_date`: gives `indeterminate([date])`.

**`work_free_days_between` cases:**
- `whole_year_2026`: a list across three texts, with all 14 citations.
- `whole_year_2027`: the five NPB 11 citations.
- `empty_span`: gives `[]`.
- `span_from_before_period`.
- `span_to_before_period`.
- `span_missing_from`.
- `span_missing_to`.
- `span_from_9999_12_26_missing_to`: gives the single `independence_and_unity_day` entry.
- `span_from_9999_12_27_missing_to`: gives `[]`.
- `single_day_span`.

**Input-check cases:**
- `duplicate_date_key`;
- `wrong_type_leap_day_2025`: 2025-02-29;
- `wrong_type_float_year`;
- `wrong_type_year_zero`;
- `wrong_type_year_ten_thousand`;
- `unknown_key_unbound_variables`;
- `profile_not_a_list`;
- `to_before_from_on_date_query`;
- `mixed_problem_order`.

These fixtures feed the seven test modes and the v2 manifest's eval set.

## package facade (work_free_days package module)

The facade re-exports the three contract predicates, `decide_work_free_days/2`, `work_free_days_status/2`, `work_free_days_checklist/2`, `work_free_days_what_if/4`, the fixtures and the result constructors.

`root_exports` order: `work_free_day/3`, `work_free_days_between/3`, `work_free_days_input_problems/2`.

`input_contract` keys, in order: `date`, `from`, `to`, each typed `date`, each optional, with the added check `to_before_from` documented in prose.
