% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [request_period_end/3, extension_resolution_deadline/3, extension_limit_end/3, extension_check/3, deemed_refusal_date/3, appeal_window/3, supplement_period_minimum/3, working_day_offset/3, decide_zdijz_request_deadlines/2, zdijz_request_deadlines_status/2]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_profile_for/2]).

all_results(Query, Subject, Results) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    findall(Result, call(Query, Profile, Result, _), Results).

profile_value(Subject, Key, Value) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    member(attribute(Key, Value), Profile).

test(the_baseline_profile_yields_exactly_one_status) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    findall(Status, zdijz_request_deadlines_status(Profile, Status), Statuses),
    Statuses == [ends(date(2026, 3, 30))].
test(the_verdict_carries_a_citation) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    decide_zdijz_request_deadlines(Profile, zdijz_request_deadlines_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_period_end_is_read_out_once) :-
    all_results(request_period_end, march_request, Results),
    Results == [ends(date(2026, 3, 30))].
test(a_closed_last_day_moves_the_end) :-
    all_results(request_period_end, march_request_closed_end, Results),
    Results == [ends(date(2026, 3, 31))].
test(the_period_after_a_supplement_runs_from_the_supplement) :-
    all_results(request_period_end, supplement_march, Results),
    Results == [ends(date(2026, 4, 7))].
test(the_resolution_deadline_is_read_out_once) :-
    all_results(extension_resolution_deadline, march_request, Results),
    Results == [ends(date(2026, 3, 23))].
test(the_extension_limit_skips_the_work_free_days) :-
    all_results(extension_limit_end, march_request, Results),
    Results == [ends(date(2026, 5, 14))].
test(the_extension_check_reads_out_each_verdict) :-
    all_results(extension_check, extension_within_limit, WithinResults),
    WithinResults == [within_limit],
    all_results(extension_check, extension_resolution_late, LateResults),
    LateResults == [resolution_late],
    all_results(extension_check, extension_served_late, ServedResults),
    ServedResults == [not_served],
    all_results(extension_check, extension_thirty_one_days, LongResults),
    LongResults == [exceeds_limit].
test(a_valid_extension_moves_the_day_of_refusal) :-
    all_results(deemed_refusal_date, extension_within_limit, Results),
    Results == [deemed_refused(date(2026, 4, 15))].
test(the_longest_valid_extension_moves_it_to_the_fiftieth_day) :-
    all_results(deemed_refusal_date, extension_thirty_days, Results),
    Results == [deemed_refused(date(2026, 5, 15))].
test(a_late_resolution_goes_to_a_lawyer_with_its_pairs) :-
    profile_value(extension_resolution_late, work_free_days, WorkFreeDays),
    zdijz_request_deadlines_profile_for(extension_resolution_late, Profile),
    findall(Result - Citations, deemed_refusal_date(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(extension_validity([resolution_late]), [inputs_relied_on([authority_class - public_body, received_date - date(2026, 3, 2), supplement_requested - false, extension_adopted - true, extension_resolution_date - date(2026, 3, 24), extension_served_date - date(2026, 3, 30), extension_working_days - 10, answer - none, work_free_days - WorkFreeDays, work_free_days_years - [2026], authority_closed_days - []])]) - []].
test(silence_opens_a_window_with_its_pairs) :-
    profile_value(march_request, work_free_days, WorkFreeDays),
    zdijz_request_deadlines_profile_for(march_request, Profile),
    findall(Result - Citations, appeal_window(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == window(opens(date(2026, 3, 31)), needs_legal_review(silence_appeal_end, [inputs_relied_on([authority_class - public_body, received_date - date(2026, 3, 2), supplement_requested - false, extension_adopted - false, answer - none, work_free_days - WorkFreeDays, work_free_days_years - [2026], authority_closed_days - []])])),
    member(cite(si_zup_npb14_art_222_5), Citations).
test(the_company_letter_window_is_read_out_once) :-
    all_results(appeal_window, company_letter_march, Results),
    Results == [window(opens(date(2026, 3, 10)), ends(date(2026, 3, 25)))].
test(a_decision_of_twenty_third_january_gets_the_transition_cites) :-
    zdijz_request_deadlines_profile_for(served_twenty_third_january, Profile),
    findall(Result - Citations, appeal_window(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == window(opens(date(2026, 1, 23)), ends(date(2026, 2, 13))),
    member(cite(si_zup_i_art_80_2), Citations),
    member(cite(si_zup_i_art_64_1), Citations).
test(a_closed_old_end_keeps_the_old_period_running) :-
    all_results(appeal_window, served_twenty_second_january_closed, Results),
    Results == [window(opens(date(2026, 1, 22)), ends(date(2026, 2, 12)))].
test(an_uncovered_year_is_read_out_once) :-
    zdijz_request_deadlines_profile_for(year_end_uncovered, Profile),
    findall(Result - Citations, request_period_end(Profile, Result, Citations), Answers),
    Answers == [input_problems([work_free_days_do_not_cover(2027)]) - []].
test(a_covered_year_end_gives_the_date) :-
    all_results(request_period_end, year_end_covered, Results),
    Results == [ends(date(2027, 1, 11))].
test(the_desk_counts_are_read_out_once) :-
    all_results(working_day_offset, desk_offset_backward, BackwardResults),
    BackwardResults == [ends(date(2026, 2, 27))],
    all_results(working_day_offset, desk_offset_zero, ZeroResults),
    ZeroResults == [ends(date(2026, 3, 7))],
    all_results(working_day_offset, desk_offset_forward, ForwardResults),
    ForwardResults == [ends(date(2026, 3, 9))].
test(the_supplement_minimum_is_read_out_once) :-
    all_results(supplement_period_minimum, supplement_march, Results),
    Results == [ends(date(2026, 3, 11))].
test(no_supplement_is_read_out_once) :-
    all_results(supplement_period_minimum, march_request, Results),
    Results == [no_supplement_requested].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_period_end_is_read_out_once, a_closed_last_day_moves_the_end, the_period_after_a_supplement_runs_from_the_supplement, the_resolution_deadline_is_read_out_once, the_extension_limit_skips_the_work_free_days, the_extension_check_reads_out_each_verdict, a_valid_extension_moves_the_day_of_refusal, the_longest_valid_extension_moves_it_to_the_fiftieth_day, a_late_resolution_goes_to_a_lawyer_with_its_pairs, silence_opens_a_window_with_its_pairs, the_company_letter_window_is_read_out_once, a_decision_of_twenty_third_january_gets_the_transition_cites, a_closed_old_end_keeps_the_old_period_running, an_uncovered_year_is_read_out_once, a_covered_year_end_gives_the_date, the_desk_counts_are_read_out_once, the_supplement_minimum_is_read_out_once, no_supplement_is_read_out_once]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
