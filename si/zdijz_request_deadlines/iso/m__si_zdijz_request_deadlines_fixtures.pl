% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_subject/1, zdijz_request_deadlines_profile_for/2, zdijz_request_deadlines_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [decide_zdijz_request_deadlines/2]).

zdijz_request_deadlines_subject(march_request).
zdijz_request_deadlines_subject(march_request_closed_end).
zdijz_request_deadlines_subject(supplement_march).
zdijz_request_deadlines_subject(supplement_march_closed).
zdijz_request_deadlines_subject(answer_on_last_day).
zdijz_request_deadlines_subject(answer_day_after_last_day).
zdijz_request_deadlines_subject(authority_decision_march).
zdijz_request_deadlines_subject(company_letter_march).
zdijz_request_deadlines_subject(company_letter_late).
zdijz_request_deadlines_subject(company_letter_on_last_day).
zdijz_request_deadlines_subject(served_twenty_second_january).
zdijz_request_deadlines_subject(served_twenty_third_january).
zdijz_request_deadlines_subject(served_twenty_second_january_closed).
zdijz_request_deadlines_subject(extension_within_limit).
zdijz_request_deadlines_subject(extension_resolution_late).
zdijz_request_deadlines_subject(extension_served_late).
zdijz_request_deadlines_subject(extension_thirty_days).
zdijz_request_deadlines_subject(extension_thirty_one_days).
zdijz_request_deadlines_subject(year_end_uncovered).
zdijz_request_deadlines_subject(year_end_covered).
zdijz_request_deadlines_subject(mixed_body_request).
zdijz_request_deadlines_subject(class_missing).
zdijz_request_deadlines_subject(calendar_years_missing).
zdijz_request_deadlines_subject(bad_types).
zdijz_request_deadlines_subject(desk_offset_backward).
zdijz_request_deadlines_subject(desk_offset_zero).
zdijz_request_deadlines_subject(desk_offset_forward).

work_free_days_2026([date(2026, 1, 1), date(2026, 1, 2), date(2026, 2, 8), date(2026, 4, 5), date(2026, 4, 6), date(2026, 4, 27), date(2026, 5, 1), date(2026, 5, 2), date(2026, 5, 24), date(2026, 6, 25), date(2026, 8, 15), date(2026, 10, 31), date(2026, 11, 1), date(2026, 12, 25), date(2026, 12, 26)]).

work_free_days_2027([date(2027, 1, 1), date(2027, 1, 2), date(2027, 2, 8), date(2027, 3, 28), date(2027, 3, 29), date(2027, 4, 27), date(2027, 5, 1), date(2027, 5, 2), date(2027, 5, 16), date(2027, 6, 25), date(2027, 8, 15), date(2027, 10, 31), date(2027, 11, 1), date(2027, 12, 25), date(2027, 12, 26)]).

calendar_2026(ClosedDays, [attribute(work_free_days, WorkFreeDays), attribute(work_free_days_years, [2026]), attribute(authority_closed_days, ClosedDays)]) :-
    work_free_days_2026(WorkFreeDays).

request_core(Class, ReceivedDate, [attribute(authority_class, Class), attribute(received_date, ReceivedDate), attribute(supplement_requested, false)]).

assembled_profile(CoreAttributes, RecordAttributes, ClosedDays, Profile) :-
    calendar_2026(ClosedDays, CalendarAttributes),
    append([CoreAttributes, RecordAttributes, CalendarAttributes], Profile).

march_profile(RecordAttributes, ClosedDays, Profile) :-
    request_core(public_body, date(2026, 3, 2), CoreAttributes),
    assembled_profile(CoreAttributes, RecordAttributes, ClosedDays, Profile).

supplement_core([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 5)), attribute(supplement_requested, true), attribute(supplement_requested_date, date(2026, 3, 6)), attribute(supplemented_date, date(2026, 3, 9))]).

extension_record(ExtensionDays, ResolutionDate, ServedDate, [attribute(extension_adopted, true), attribute(extension_working_days, ExtensionDays), attribute(extension_resolution_date, ResolutionDate), attribute(extension_served_date, ServedDate), attribute(answer, none)]).

zdijz_request_deadlines_profile_for(march_request, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, none)], [], Profile).
zdijz_request_deadlines_profile_for(march_request_closed_end, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, none)], [date(2026, 3, 30)], Profile).
zdijz_request_deadlines_profile_for(supplement_march, Profile) :-
    supplement_core(CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, none)], [], Profile).
zdijz_request_deadlines_profile_for(supplement_march_closed, Profile) :-
    supplement_core(CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, none)], [date(2026, 3, 11)], Profile).
zdijz_request_deadlines_profile_for(answer_on_last_day, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, access_given), attribute(answer_date, date(2026, 3, 30))], [], Profile).
zdijz_request_deadlines_profile_for(answer_day_after_last_day, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, access_given), attribute(answer_date, date(2026, 3, 31))], [], Profile).
zdijz_request_deadlines_profile_for(authority_decision_march, Profile) :-
    request_core(public_body, date(2026, 2, 16), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 3, 10))], [], Profile).
zdijz_request_deadlines_profile_for(company_letter_march, Profile) :-
    request_core(controlled_company, date(2026, 2, 16), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 3, 10))], [], Profile).
zdijz_request_deadlines_profile_for(company_letter_late, Profile) :-
    request_core(controlled_company, date(2026, 3, 2), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 3, 31))], [], Profile).
zdijz_request_deadlines_profile_for(company_letter_on_last_day, Profile) :-
    request_core(controlled_company, date(2026, 3, 2), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 3, 30))], [], Profile).
zdijz_request_deadlines_profile_for(served_twenty_second_january, Profile) :-
    request_core(public_body, date(2026, 1, 5), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 1, 22))], [], Profile).
zdijz_request_deadlines_profile_for(served_twenty_third_january, Profile) :-
    request_core(public_body, date(2026, 1, 5), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 1, 23))], [], Profile).
zdijz_request_deadlines_profile_for(served_twenty_second_january_closed, Profile) :-
    request_core(public_body, date(2026, 1, 5), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, written_refusal), attribute(answer_date, date(2026, 1, 22))], [date(2026, 2, 6)], Profile).
zdijz_request_deadlines_profile_for(extension_within_limit, Profile) :-
    extension_record(10, date(2026, 3, 23), date(2026, 3, 30), RecordAttributes),
    march_profile(RecordAttributes, [], Profile).
zdijz_request_deadlines_profile_for(extension_resolution_late, Profile) :-
    extension_record(10, date(2026, 3, 24), date(2026, 3, 30), RecordAttributes),
    march_profile(RecordAttributes, [], Profile).
zdijz_request_deadlines_profile_for(extension_served_late, Profile) :-
    extension_record(10, date(2026, 3, 23), date(2026, 3, 31), RecordAttributes),
    march_profile(RecordAttributes, [], Profile).
zdijz_request_deadlines_profile_for(extension_thirty_days, Profile) :-
    extension_record(30, date(2026, 3, 23), date(2026, 3, 30), RecordAttributes),
    march_profile(RecordAttributes, [], Profile).
zdijz_request_deadlines_profile_for(extension_thirty_one_days, Profile) :-
    extension_record(31, date(2026, 3, 23), date(2026, 3, 30), RecordAttributes),
    march_profile(RecordAttributes, [], Profile).
zdijz_request_deadlines_profile_for(year_end_uncovered, Profile) :-
    request_core(public_body, date(2026, 12, 10), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, none)], [], Profile).
zdijz_request_deadlines_profile_for(year_end_covered, Profile) :-
    request_core(public_body, date(2026, 12, 10), CoreAttributes),
    work_free_days_2026(FirstYearDays),
    work_free_days_2027(SecondYearDays),
    append(FirstYearDays, SecondYearDays, WorkFreeDays),
    append(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, none), attribute(work_free_days, WorkFreeDays), attribute(work_free_days_years, [2026, 2027]), attribute(authority_closed_days, [])], Profile).
zdijz_request_deadlines_profile_for(mixed_body_request, Profile) :-
    request_core(mixed_body, date(2026, 3, 2), CoreAttributes),
    assembled_profile(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, none)], [], Profile).
zdijz_request_deadlines_profile_for(class_missing, Profile) :-
    assembled_profile([attribute(received_date, date(2026, 3, 2)), attribute(supplement_requested, false)], [attribute(extension_adopted, false), attribute(answer, none)], [], Profile).
zdijz_request_deadlines_profile_for(calendar_years_missing, Profile) :-
    request_core(public_body, date(2026, 3, 2), CoreAttributes),
    work_free_days_2026(WorkFreeDays),
    append(CoreAttributes, [attribute(extension_adopted, false), attribute(answer, none), attribute(work_free_days, WorkFreeDays), attribute(authority_closed_days, [])], Profile).
zdijz_request_deadlines_profile_for(bad_types, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, maybe)], [], Profile).
zdijz_request_deadlines_profile_for(desk_offset_backward, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, none), attribute(offset_from, date(2026, 3, 2)), attribute(offset_working_days, -1)], [], Profile).
zdijz_request_deadlines_profile_for(desk_offset_zero, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, none), attribute(offset_from, date(2026, 3, 7)), attribute(offset_working_days, 0)], [], Profile).
zdijz_request_deadlines_profile_for(desk_offset_forward, Profile) :-
    march_profile([attribute(extension_adopted, false), attribute(answer, none), attribute(offset_from, date(2026, 3, 6)), attribute(offset_working_days, 1)], [], Profile).

zdijz_request_deadlines_assess(Subject, Result) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    decide_zdijz_request_deadlines(Profile, Result).
