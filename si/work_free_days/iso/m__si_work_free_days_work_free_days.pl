% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_work_free_days, [decide_work_free_days/2, decide_work_free_days_between/2, work_free_days_status/2, work_free_days_checklist/2, work_free_days_decision_resolvable/1, work_free_days_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__si_work_free_days_kernel, [work_free_days_input_problems/2, work_free_days_date_before/2, work_free_days_date_on_or_before/2]).
:- use_module(m__si_work_free_days_citations, [implements/1]).

work_free_days_status_values([not_a_holiday, outside_pinned_period]).

pinned_period_start(date(2025, 4, 23), cite(si_zpdpd_npb9_art_1_1)).

text_run(consolidated_text_9, date(2025, 4, 23), date(2026, 3, 3), cite(si_zpdpd_npb9_art_1_1)).
text_run(consolidated_text_10, date(2026, 3, 4), date(2026, 10, 16), cite(si_zpdpd_h_art_2)).

text_open_run(consolidated_text_11, date(2026, 10, 17), cite(si_zpdpd_i_art_2)).

last_table_day_of_the_date_type(date(9999, 12, 26), cite(si_zpdpd_npb11_art_1_1)).

last_day_of_the_date_type(date(9999, 12, 31)).

amending_act_publication(amendment_h, date(2026, 2, 17), consolidated_text_10, cite(si_zpdpd_h_art_2)).
amending_act_publication(amendment_i, date(2026, 10, 2), consolidated_text_11, cite(si_zpdpd_i_art_2)).

amending_act_entry_into_force(Act, EntryDate) :-
    implements(si_zpdpd_h_art_2),
    implements(si_zpdpd_i_art_2),
    amending_act_publication(Act, PublicationDate, _, _),
    PeriodDays #= 15,
    timedelta(PeriodDays, 0, EntryPeriod),
    date_add(PublicationDate, EntryPeriod, EntryDate).

text_citations(consolidated_text_9, cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2), cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_3)).
text_citations(consolidated_text_10, cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_npb10_art_2), cite(si_zpdpd_npb10_art_3)).
text_citations(consolidated_text_11, cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3)).

text_entry_citations(consolidated_text_9, []).
text_entry_citations(consolidated_text_10, [cite(si_zpdpd_h_art_2)]).
text_entry_citations(consolidated_text_11, [cite(si_zpdpd_i_art_2)]).

holiday_day(consolidated_text_9, on(1, 1), new_year, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(1, 2), new_year, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(2, 8), preseren_day_slovenian_cultural_holiday, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(4, 27), day_of_uprising_against_occupation, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(5, 1), labour_day, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(5, 2), labour_day, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(6, 8), primoz_trubar_day, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(6, 25), statehood_day, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(8, 17), unification_of_prekmurje_slovenes_with_the_mother_nation, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(9, 15), incorporation_of_primorska_into_the_homeland, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(9, 23), slovenian_sports_day, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(10, 25), sovereignty_day, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(11, 1), remembrance_day_for_the_dead, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, on(11, 10), science_day, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(11, 23), rudolf_maister_day, not_free_of_work, article_one, cite(si_zpdpd_npb9_art_1_2)).
holiday_day(consolidated_text_9, on(12, 26), independence_and_unity_day, free_of_work, article_one, cite(si_zpdpd_npb9_art_1_1)).
holiday_day(consolidated_text_9, movable(easter_sunday), easter_sunday, free_of_work, article_two, cite(si_zpdpd_npb9_art_2)).
holiday_day(consolidated_text_9, movable(easter_monday), easter_monday, free_of_work, article_two, cite(si_zpdpd_npb9_art_2)).
holiday_day(consolidated_text_9, movable(whit_sunday), whit_sunday, free_of_work, article_two, cite(si_zpdpd_npb9_art_2)).
holiday_day(consolidated_text_9, on(8, 15), assumption_day, free_of_work, article_two, cite(si_zpdpd_npb9_art_2)).
holiday_day(consolidated_text_9, on(10, 31), reformation_day, free_of_work, article_two, cite(si_zpdpd_npb9_art_2)).
holiday_day(consolidated_text_9, on(12, 25), christmas, free_of_work, article_two, cite(si_zpdpd_npb9_art_2)).
holiday_day(consolidated_text_10, on(1, 1), new_year, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(1, 2), new_year, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(2, 8), preseren_day_slovenian_cultural_holiday, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(4, 27), day_of_uprising_against_occupation, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(5, 1), labour_day, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(5, 2), labour_day, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(6, 8), primoz_trubar_day, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(6, 25), statehood_day, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(8, 17), annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(9, 15), incorporation_of_primorska_into_the_homeland, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(9, 23), slovenian_sports_day, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(10, 25), sovereignty_day, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(11, 1), remembrance_day_for_the_dead, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, on(11, 10), science_day, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(11, 23), rudolf_maister_day, not_free_of_work, article_one, cite(si_zpdpd_npb10_art_1_2)).
holiday_day(consolidated_text_10, on(12, 26), independence_and_unity_day, free_of_work, article_one, cite(si_zpdpd_npb10_art_1_1)).
holiday_day(consolidated_text_10, movable(easter_sunday), easter_sunday, free_of_work, article_two, cite(si_zpdpd_npb10_art_2)).
holiday_day(consolidated_text_10, movable(easter_monday), easter_monday, free_of_work, article_two, cite(si_zpdpd_npb10_art_2)).
holiday_day(consolidated_text_10, movable(whit_sunday), whit_sunday, free_of_work, article_two, cite(si_zpdpd_npb10_art_2)).
holiday_day(consolidated_text_10, on(8, 15), assumption_day, free_of_work, article_two, cite(si_zpdpd_npb10_art_2)).
holiday_day(consolidated_text_10, on(10, 31), reformation_day, free_of_work, article_two, cite(si_zpdpd_npb10_art_2)).
holiday_day(consolidated_text_10, on(12, 25), christmas, free_of_work, article_two, cite(si_zpdpd_npb10_art_2)).
holiday_day(consolidated_text_11, on(1, 1), new_year, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(1, 2), new_year, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(2, 8), preseren_day_slovenian_cultural_holiday, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(4, 27), day_of_uprising_against_occupation, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(5, 1), labour_day, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(5, 2), labour_day, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(6, 8), primoz_trubar_day, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(6, 25), statehood_day, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(8, 7), triglav_day, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(8, 17), unification_of_prekmurje_slovenes_with_the_mother_nation, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(9, 15), return_of_primorska_to_the_homeland, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(9, 23), slovenian_sports_day, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(10, 25), sovereignty_day, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(11, 1), remembrance_day_for_the_dead, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, on(11, 10), science_day, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(11, 23), rudolf_maister_day, not_free_of_work, article_one, cite(si_zpdpd_npb11_art_1_2)).
holiday_day(consolidated_text_11, on(12, 26), independence_and_unity_day, free_of_work, article_one, cite(si_zpdpd_npb11_art_1_1)).
holiday_day(consolidated_text_11, movable(easter_sunday), easter_sunday, free_of_work, article_two, cite(si_zpdpd_npb11_art_2)).
holiday_day(consolidated_text_11, movable(easter_monday), easter_monday, free_of_work, article_two, cite(si_zpdpd_npb11_art_2)).
holiday_day(consolidated_text_11, movable(whit_sunday), whit_sunday, free_of_work, article_two, cite(si_zpdpd_npb11_art_2)).
holiday_day(consolidated_text_11, on(8, 15), assumption_day, free_of_work, article_two, cite(si_zpdpd_npb11_art_2)).
holiday_day(consolidated_text_11, on(10, 31), reformation_day, free_of_work, article_two, cite(si_zpdpd_npb11_art_2)).
holiday_day(consolidated_text_11, on(12, 25), christmas, free_of_work, article_two, cite(si_zpdpd_npb11_art_2)).

kind_rank(free_of_work, 1).
kind_rank(not_free_of_work, 2).

easter_sunday_date(CalendarYear, date(CalendarYear, EasterMonth, EasterDay)) :-
    implements(si_zpdpd_npb9_art_2),
    implements(si_zpdpd_npb10_art_2),
    implements(si_zpdpd_npb11_art_2),
    GoldenNumber #= CalendarYear mod 19,
    Century #= CalendarYear // 100,
    YearOfCentury #= CalendarYear mod 100,
    CenturyQuarter #= Century // 4,
    CenturyRemainder #= Century mod 4,
    LunarCorrection #= (Century + 8) // 25,
    SolarCorrection #= (Century - LunarCorrection + 1) // 3,
    Epact #= (19 * GoldenNumber + Century - CenturyQuarter - SolarCorrection + 15) mod 30,
    YearOfCenturyQuarter #= YearOfCentury // 4,
    YearOfCenturyRemainder #= YearOfCentury mod 4,
    WeekdayCorrection #= (32 + 2 * CenturyRemainder + 2 * YearOfCenturyQuarter - Epact - YearOfCenturyRemainder) mod 7,
    MarchCorrection #= (GoldenNumber + 11 * Epact + 22 * WeekdayCorrection) // 451,
    EasterOrdinal #= Epact + WeekdayCorrection - 7 * MarchCorrection + 114,
    EasterMonth #= EasterOrdinal // 31,
    EasterDay #= EasterOrdinal mod 31 + 1.

year_movable_days(CalendarYear, [easter_sunday - (EasterMonth - EasterDay), easter_monday - (MondayMonth - MondayDay), whit_sunday - (WhitMonth - WhitDay)]) :-
    implements(si_zpdpd_npb9_art_2),
    implements(si_zpdpd_npb10_art_2),
    implements(si_zpdpd_npb11_art_2),
    easter_sunday_date(CalendarYear, EasterSunday),
    EasterSunday = date(_, EasterMonth, EasterDay),
    EasterMondayOffsetDays #= 1,
    timedelta(EasterMondayOffsetDays, 0, EasterMondayShift),
    date_add(EasterSunday, EasterMondayShift, EasterMonday),
    EasterMonday = date(_, MondayMonth, MondayDay),
    WhitSundayOffsetDays #= 49,
    timedelta(WhitSundayOffsetDays, 0, WhitSundayShift),
    date_add(EasterSunday, WhitSundayShift, WhitSunday),
    WhitSunday = date(_, WhitMonth, WhitDay).

text_in_force(Date, Text) :-
    implements(si_zpdpd_h_art_2),
    implements(si_zpdpd_i_art_2),
    text_run(Text, FirstDate, LastDate, _),
    work_free_days_date_on_or_before(FirstDate, Date),
    work_free_days_date_on_or_before(Date, LastDate).
text_in_force(Date, Text) :-
    implements(si_zpdpd_i_art_2),
    text_open_run(Text, FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, Date).

text_in_span(From, To, Text) :-
    implements(si_zpdpd_h_art_2),
    implements(si_zpdpd_i_art_2),
    text_run(Text, FirstDate, LastDate, _),
    work_free_days_date_on_or_before(From, LastDate),
    work_free_days_date_on_or_before(FirstDate, To).
text_in_span(_, To, Text) :-
    implements(si_zpdpd_i_art_2),
    text_open_run(Text, FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, To).

day_falls(Text, date(_, MonthNumber, DayNumber), _, Rank, Name, Article) :-
    implements(si_zpdpd_npb9_art_1_1),
    implements(si_zpdpd_npb10_art_1_1),
    implements(si_zpdpd_npb11_art_1_1),
    implements(si_zpdpd_h_art_1),
    implements(si_zpdpd_i_art_1),
    implements(si_zpdpd_npb9_art_2),
    implements(si_zpdpd_npb10_art_2),
    implements(si_zpdpd_npb11_art_2),
    holiday_day(Text, on(MonthNumber, DayNumber), Name, Kind, Article, _),
    kind_rank(Kind, Rank).
day_falls(Text, date(_, MonthNumber, DayNumber), Movables, Rank, Name, Article) :-
    implements(si_zpdpd_npb9_art_2),
    implements(si_zpdpd_npb10_art_2),
    implements(si_zpdpd_npb11_art_2),
    holiday_day(Text, movable(Which), Name, Kind, Article, _),
    member(Which - (MonthNumber - DayNumber), Movables),
    kind_rank(Kind, Rank).

date_answer(Date, Movables, Result, Citations) :-
    text_in_force(Date, Text),
    findall(day(Rank, Name, Article), day_falls(Text, Date, Movables, Rank, Name, Article), Days),
    sort(Days, RankedDays),
    text_answer(RankedDays, Text, Result, Citations).

text_answer([], Text, not_a_holiday, [ArticleOneParagraphOne, ArticleOneParagraphTwo, ArticleTwo, ArticleThree|EntryCitations]) :-
    implements(si_zpdpd_npb9_art_3),
    implements(si_zpdpd_npb10_art_3),
    implements(si_zpdpd_npb11_art_3),
    text_citations(Text, ArticleOneParagraphOne, ArticleOneParagraphTwo, ArticleTwo, ArticleThree),
    text_entry_citations(Text, EntryCitations).
text_answer([day(1, Name, article_one)|_], Text, work_free(Name), [ArticleOneParagraphOne, ArticleOneParagraphTwo|EntryCitations]) :-
    implements(si_zpdpd_npb9_art_1_2),
    implements(si_zpdpd_npb10_art_1_2),
    implements(si_zpdpd_npb11_art_1_2),
    text_citations(Text, ArticleOneParagraphOne, ArticleOneParagraphTwo, _, _),
    text_entry_citations(Text, EntryCitations).
text_answer([day(1, Name, article_two)|_], Text, work_free(Name), [ArticleTwo|EntryCitations]) :-
    implements(si_zpdpd_npb9_art_2),
    implements(si_zpdpd_npb10_art_2),
    implements(si_zpdpd_npb11_art_2),
    text_citations(Text, _, _, ArticleTwo, _),
    text_entry_citations(Text, EntryCitations).
text_answer([day(2, Name, _)|_], Text, holiday_not_work_free(Name), [ArticleOneParagraphOne, ArticleOneParagraphTwo|EntryCitations]) :-
    implements(si_zpdpd_npb9_art_1_2),
    implements(si_zpdpd_npb10_art_1_2),
    implements(si_zpdpd_npb11_art_1_2),
    text_citations(Text, ArticleOneParagraphOne, ArticleOneParagraphTwo, _, _),
    text_entry_citations(Text, EntryCitations).

date_result(Date, Result, Citations) :-
    Date = date(CalendarYear, _, _),
    year_movable_days(CalendarYear, Movables),
    date_answer(Date, Movables, Result, Citations).

version_citations(Text, [ArticleOneParagraphOne, ArticleOneParagraphTwo, ArticleTwo, ArticleThree|EntryCitations]) :-
    text_citations(Text, ArticleOneParagraphOne, ArticleOneParagraphTwo, ArticleTwo, ArticleThree),
    text_entry_citations(Text, EntryCitations).

span_citations(From, To, Citations) :-
    findall(Text, text_in_span(From, To, Text), Texts),
    maplist(version_citations, Texts, CitationLists),
    append(CitationLists, Citations).

fixed_month_days(FixedMonthDays) :-
    findall(MonthNumber - DayNumber, holiday_day(_, on(MonthNumber, DayNumber), _, _, _, _), MonthDays),
    sort(MonthDays, FixedMonthDays).

span_entry(work_free(Name), Date, work_free(Date, Name)).
span_entry(holiday_not_work_free(Name), Date, holiday_not_work_free(Date, Name)).

span_entry_of_year(From, To, FromYear, ToYear, FixedMonthDays, Entry) :-
    implements(si_zpdpd_npb9_art_1_1),
    implements(si_zpdpd_npb10_art_1_1),
    implements(si_zpdpd_npb11_art_1_1),
    between(FromYear, ToYear, CalendarYear),
    year_movable_days(CalendarYear, Movables),
    pairs_values(Movables, MovableMonthDays),
    append(FixedMonthDays, MovableMonthDays, MonthDays),
    sort(MonthDays, CandidateMonthDays),
    member(MonthNumber - DayNumber, CandidateMonthDays),
    CandidateDate = date(CalendarYear, MonthNumber, DayNumber),
    work_free_days_date_on_or_before(From, CandidateDate),
    work_free_days_date_on_or_before(CandidateDate, To),
    date_answer(CandidateDate, Movables, Result, _),
    span_entry(Result, CandidateDate, Entry).

span_answer(From, To, Entries, Citations) :-
    From = date(FromYear, _, _),
    To = date(ToYear, _, _),
    fixed_month_days(FixedMonthDays),
    findall(Entry, span_entry_of_year(From, To, FromYear, ToYear, FixedMonthDays, Entry), Entries),
    span_citations(From, To, Citations).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, present(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

decide_work_free_days(Profile, work_free_days_verdict(Result, Citations)) :-
    work_free_days_input_problems(Profile, Problems),
    date_checked(Problems, Profile, Result, Citations).

date_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).
date_checked([], Profile, Result, Citations) :-
    key_state(Profile, date, State),
    date_state(State, Result, Citations).

date_state(absent, indeterminate([date]), []).
date_state(present(Date), outside_pinned_period, []) :-
    implements(si_zpdpd_npb9_art_1_1),
    pinned_period_start(FirstDate, _),
    work_free_days_date_before(Date, FirstDate).
date_state(present(Date), Result, Citations) :-
    implements(si_zpdpd_npb9_art_1_1),
    pinned_period_start(FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, Date),
    date_result(Date, Result, Citations).

decide_work_free_days_between(Profile, work_free_days_between_verdict(Result, Citations)) :-
    work_free_days_input_problems(Profile, Problems),
    span_checked(Problems, Profile, Result, Citations).

span_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).
span_checked([], Profile, Result, Citations) :-
    key_state(Profile, from, FromState),
    key_state(Profile, to, ToState),
    span_states(FromState, ToState, Result, Citations).

span_states(present(From), _, outside_pinned_period, []) :-
    implements(si_zpdpd_npb9_art_1_1),
    pinned_period_start(FirstDate, _),
    work_free_days_date_before(From, FirstDate).
span_states(absent, present(To), outside_pinned_period, []) :-
    implements(si_zpdpd_npb9_art_1_1),
    pinned_period_start(FirstDate, _),
    work_free_days_date_before(To, FirstDate).
span_states(absent, absent, indeterminate([from]), []).
span_states(absent, present(To), indeterminate([from]), []) :-
    pinned_period_start(FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, To).
span_states(present(From), absent, indeterminate([to]), []) :-
    pinned_period_start(FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, From),
    last_table_day_of_the_date_type(LastTableDay, _),
    work_free_days_date_before(From, LastTableDay).
span_states(present(From), absent, Entries, Citations) :-
    implements(si_zpdpd_npb11_art_1_1),
    last_table_day_of_the_date_type(LastTableDay, _),
    work_free_days_date_on_or_before(LastTableDay, From),
    last_day_of_the_date_type(LastDay),
    span_answer(From, LastDay, Entries, Citations).
span_states(present(From), present(To), Entries, Citations) :-
    implements(si_zpdpd_npb9_art_1_1),
    pinned_period_start(FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, From),
    span_answer(From, To, Entries, Citations).

work_free_days_status(Profile, Status) :-
    decide_work_free_days(Profile, work_free_days_verdict(Status, _Citations)).

work_free_days_checklist(Profile, Items) :-
    work_free_days_input_problems(Profile, Problems),
    checklist_checked(Problems, Profile, Items).

checklist_checked([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), [])]).
checklist_checked([], Profile, [item(input_check, met, [])|Items]) :-
    key_state(Profile, date, State),
    state_checklist(State, Items).

state_checklist(absent, [item(date_given, unknown([date]), [])]).
state_checklist(present(Date), [item(date_given, met, []), item(pinned_period, unmet(outside_pinned_period), [])]) :-
    pinned_period_start(FirstDate, _),
    work_free_days_date_before(Date, FirstDate).
state_checklist(present(Date), [item(date_given, met, []), item(text_in_force, value(Text), TextCitations), item(day_classification, value(Result), Citations)]) :-
    pinned_period_start(FirstDate, _),
    work_free_days_date_on_or_before(FirstDate, Date),
    text_in_force(Date, Text),
    version_citations(Text, TextCitations),
    date_result(Date, Result, Citations).

work_free_days_decision_resolvable(Profile) :-
    decide_work_free_days(Profile, _Verdict).

test(easter_2025) :-
    year_movable_days(2025, Movables),
    Movables == [easter_sunday - (4 - 20), easter_monday - (4 - 21), whit_sunday - (6 - 8)].
test(easter_2026) :-
    year_movable_days(2026, Movables),
    Movables == [easter_sunday - (4 - 5), easter_monday - (4 - 6), whit_sunday - (5 - 24)].
test(easter_2027) :-
    year_movable_days(2027, Movables),
    Movables == [easter_sunday - (3 - 28), easter_monday - (3 - 29), whit_sunday - (5 - 16)].
test(easter_2028) :-
    year_movable_days(2028, Movables),
    Movables == [easter_sunday - (4 - 16), easter_monday - (4 - 17), whit_sunday - (6 - 4)].
test(easter_2038_is_the_latest) :-
    year_movable_days(2038, Movables),
    Movables == [easter_sunday - (4 - 25), easter_monday - (4 - 26), whit_sunday - (6 - 13)].
test(easter_2285_is_the_earliest) :-
    year_movable_days(2285, Movables),
    Movables == [easter_sunday - (3 - 22), easter_monday - (3 - 23), whit_sunday - (5 - 10)].
test(amendment_h_comes_into_force_with_its_text) :-
    amending_act_entry_into_force(amendment_h, EntryDate),
    EntryDate = date(2026, 3, 4),
    text_run(consolidated_text_10, date(2026, 3, 4), _, _).
test(amendment_i_comes_into_force_with_its_text) :-
    amending_act_entry_into_force(amendment_i, EntryDate),
    EntryDate = date(2026, 10, 17),
    text_open_run(consolidated_text_11, date(2026, 10, 17), _).
test(the_table_holds_twenty_three_day_atoms) :-
    findall(Name, holiday_day(_, _, Name, _, _, _), Names),
    sort(Names, DayAtoms),
    length(DayAtoms, 23).
test(text_eleven_has_eight_holidays_not_work_free) :-
    findall(Name, holiday_day(consolidated_text_11, _, Name, not_free_of_work, _, _), Names),
    length(Names, 8).
test(text_nine_has_seven_holidays_not_work_free) :-
    findall(Name, holiday_day(consolidated_text_9, _, Name, not_free_of_work, _, _), Names),
    length(Names, 7).
test(christmas_2026_is_work_free_in_text_eleven) :-
    findall(Verdict, decide_work_free_days([attribute(date, date(2026, 12, 25))], Verdict), Verdicts),
    Verdicts == [work_free_days_verdict(work_free(christmas), [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)])].
test(trubar_day_2026_is_not_work_free_in_text_ten) :-
    findall(Verdict, decide_work_free_days([attribute(date, date(2026, 6, 8))], Verdict), Verdicts),
    Verdicts == [work_free_days_verdict(holiday_not_work_free(primoz_trubar_day), [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_h_art_2)])].
test(first_december_2025_is_not_a_holiday) :-
    findall(Verdict, decide_work_free_days([attribute(date, date(2025, 12, 1))], Verdict), Verdicts),
    Verdicts == [work_free_days_verdict(not_a_holiday, [cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2), cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_3)])].
test(whit_sunday_on_trubar_day_answers_once_as_work_free) :-
    findall(Verdict, decide_work_free_days([attribute(date, date(2025, 6, 8))], Verdict), Verdicts),
    Verdicts == [work_free_days_verdict(work_free(whit_sunday), [cite(si_zpdpd_npb9_art_2)])].
test(new_year_2026_is_work_free_in_text_nine) :-
    decide_work_free_days([attribute(date, date(2026, 1, 2))], work_free_days_verdict(work_free(new_year), [cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2)])).
test(easter_monday_2026) :-
    decide_work_free_days([attribute(date, date(2026, 4, 6))], work_free_days_verdict(work_free(easter_monday), _)).
test(whit_sunday_2027) :-
    decide_work_free_days([attribute(date, date(2027, 5, 16))], work_free_days_verdict(work_free(whit_sunday), _)).
test(seventh_august_2026_is_not_a_holiday) :-
    decide_work_free_days([attribute(date, date(2026, 8, 7))], work_free_days_verdict(not_a_holiday, _)).
test(seventh_august_2027_is_triglav_day) :-
    decide_work_free_days([attribute(date, date(2027, 8, 7))], work_free_days_verdict(holiday_not_work_free(triglav_day), _)).
test(seventeenth_august_2026_has_its_text_ten_name) :-
    decide_work_free_days([attribute(date, date(2026, 8, 17))], work_free_days_verdict(holiday_not_work_free(annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation), _)).
test(seventeenth_august_2027_has_its_text_eleven_name) :-
    decide_work_free_days([attribute(date, date(2027, 8, 17))], work_free_days_verdict(holiday_not_work_free(unification_of_prekmurje_slovenes_with_the_mother_nation), _)).
test(fifteenth_september_2026_is_incorporation) :-
    decide_work_free_days([attribute(date, date(2026, 9, 15))], work_free_days_verdict(holiday_not_work_free(incorporation_of_primorska_into_the_homeland), _)).
test(fifteenth_september_2027_is_return) :-
    decide_work_free_days([attribute(date, date(2027, 9, 15))], work_free_days_verdict(holiday_not_work_free(return_of_primorska_to_the_homeland), _)).
test(the_day_before_the_pinned_period_is_outside) :-
    findall(Verdict, decide_work_free_days([attribute(date, date(2025, 4, 22))], Verdict), Verdicts),
    Verdicts == [work_free_days_verdict(outside_pinned_period, [])].
test(the_first_pinned_day_is_answered) :-
    decide_work_free_days([attribute(date, date(2025, 4, 23))], work_free_days_verdict(not_a_holiday, _)).
test(an_absent_date_is_named) :-
    findall(Verdict, decide_work_free_days([], Verdict), Verdicts),
    Verdicts == [work_free_days_verdict(indeterminate([date]), [])].
test(a_wrong_type_date_is_refused) :-
    decide_work_free_days([attribute(date, christmas)], work_free_days_verdict(input_problems([wrong_type(date)]), [])).
test(a_reversed_span_refuses_work_free_day) :-
    decide_work_free_days([attribute(date, date(2026, 12, 25)), attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))], work_free_days_verdict(input_problems([to_before_from]), [])).
test(the_status_projects_the_result) :-
    work_free_days_status([attribute(date, date(2026, 12, 26))], work_free(independence_and_unity_day)).
test(the_checklist_carries_the_text_and_its_citations) :-
    work_free_days_checklist([attribute(date, date(2026, 12, 25))], Items),
    member(item(text_in_force, value(consolidated_text_11), _), Items),
    member(item(day_classification, value(work_free(christmas)), [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]), Items).
test(the_end_of_2026) :-
    findall(Verdict, decide_work_free_days_between([attribute(from, date(2026, 12, 20)), attribute(to, date(2026, 12, 31))], Verdict), Verdicts),
    Verdicts == [work_free_days_between_verdict([work_free(date(2026, 12, 25), christmas), work_free(date(2026, 12, 26), independence_and_unity_day)], [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3), cite(si_zpdpd_i_art_2)])].
test(the_whole_of_2026_reads_three_texts) :-
    decide_work_free_days_between([attribute(from, date(2026, 1, 1)), attribute(to, date(2026, 12, 31))], work_free_days_between_verdict(Entries, Citations)),
    length(Entries, 22),
    member(holiday_not_work_free(date(2026, 8, 17), annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation), Entries),
    member(holiday_not_work_free(date(2026, 10, 25), sovereignty_day), Entries),
    clausal_msort(Citations, SortedCitations),
    clausal_msort([cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2), cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_3), cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_npb10_art_2), cite(si_zpdpd_npb10_art_3), cite(si_zpdpd_h_art_2), cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3), cite(si_zpdpd_i_art_2)], ExpectedCitations),
    SortedCitations == ExpectedCitations.
test(whit_sunday_2025_is_listed_once) :-
    decide_work_free_days_between([attribute(from, date(2025, 6, 1)), attribute(to, date(2025, 6, 10))], work_free_days_between_verdict(Entries, _)),
    Entries == [work_free(date(2025, 6, 8), whit_sunday)].
test(a_span_with_no_day_is_empty) :-
    decide_work_free_days_between([attribute(from, date(2025, 12, 1)), attribute(to, date(2025, 12, 1))], work_free_days_between_verdict([], [cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2), cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_3)])).
test(a_span_from_before_the_period_is_outside) :-
    findall(Verdict, decide_work_free_days_between([attribute(from, date(2025, 1, 1)), attribute(to, date(2025, 12, 31))], Verdict), Verdicts),
    Verdicts == [work_free_days_between_verdict(outside_pinned_period, [])].
test(a_span_to_before_the_period_is_outside) :-
    findall(Verdict, decide_work_free_days_between([attribute(to, date(2025, 1, 1))], Verdict), Verdicts),
    Verdicts == [work_free_days_between_verdict(outside_pinned_period, [])].
test(an_absent_from_is_named_first) :-
    findall(Verdict, decide_work_free_days_between([], Verdict), Verdicts),
    Verdicts == [work_free_days_between_verdict(indeterminate([from]), [])].
test(an_absent_from_with_a_pinned_to_is_named) :-
    decide_work_free_days_between([attribute(to, date(2026, 1, 1))], work_free_days_between_verdict(indeterminate([from]), [])).
test(an_absent_to_is_named) :-
    decide_work_free_days_between([attribute(from, date(2026, 1, 1))], work_free_days_between_verdict(indeterminate([to]), [])).
test(an_absent_to_is_named_before_the_last_table_day) :-
    decide_work_free_days_between([attribute(from, date(9999, 12, 25))], work_free_days_between_verdict(indeterminate([to]), [])).
test(from_the_last_table_day_no_to_is_needed) :-
    findall(Verdict, decide_work_free_days_between([attribute(from, date(9999, 12, 26))], Verdict), Verdicts),
    Verdicts == [work_free_days_between_verdict([work_free(date(9999, 12, 26), independence_and_unity_day)], [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3), cite(si_zpdpd_i_art_2)])].
test(after_the_last_table_day_the_list_is_empty) :-
    decide_work_free_days_between([attribute(from, date(9999, 12, 27))], work_free_days_between_verdict([], _)).
test(a_reversed_span_is_refused) :-
    findall(Verdict, decide_work_free_days_between([attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))], Verdict), Verdicts),
    Verdicts == [work_free_days_between_verdict(input_problems([to_before_from]), [])].

test(whit_sunday_on_trubar_day_is_not_the_holiday, fail) :-
    decide_work_free_days([attribute(date, date(2025, 6, 8))], work_free_days_verdict(holiday_not_work_free(_), _)).
test(seventh_august_2026_is_not_triglav_day, fail) :-
    decide_work_free_days([attribute(date, date(2026, 8, 7))], work_free_days_verdict(holiday_not_work_free(triglav_day), _)).
test(seventh_august_2026_is_not_listed, fail) :-
    decide_work_free_days_between([attribute(from, date(2026, 1, 1)), attribute(to, date(2026, 12, 31))], work_free_days_between_verdict(Entries, _)),
    member(holiday_not_work_free(date(2026, 8, 7), _), Entries).
