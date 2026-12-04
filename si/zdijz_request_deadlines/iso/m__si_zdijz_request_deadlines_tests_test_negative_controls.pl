% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [request_period_end/3, extension_check/3, deemed_refusal_date/3, appeal_window/3, supplement_period_minimum/3, working_day_offset/3, zdijz_request_deadlines_status_values/1]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_profile_for/2]).

result_of(Query, Subject, Result) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    call(Query, Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    zdijz_request_deadlines_status_values(StatusValues),
    StatusValues = [_, _|_].
test(period_ends_on_the_twentieth_working_day) :-
    result_of(request_period_end, march_request, ends(date(2026, 3, 30))).
test(period_with_a_closed_last_day_moves) :-
    result_of(request_period_end, march_request_closed_end, ends(date(2026, 3, 31))).
test(supplement_minimum_is_the_third_working_day) :-
    result_of(supplement_period_minimum, supplement_march, ends(date(2026, 3, 11))).
test(supplement_minimum_on_a_closed_day_moves) :-
    result_of(supplement_period_minimum, supplement_march_closed, ends(date(2026, 3, 12))).
test(no_supplement_was_requested) :-
    result_of(supplement_period_minimum, march_request, no_supplement_requested).
test(an_answer_on_the_last_day_is_not_a_refusal) :-
    result_of(deemed_refusal_date, answer_on_last_day, not_deemed_refused).
test(an_answer_the_day_after_is_a_refusal) :-
    result_of(deemed_refusal_date, answer_day_after_last_day, deemed_refused(date(2026, 3, 31))).
test(a_company_letter_on_the_last_day_is_timely) :-
    result_of(deemed_refusal_date, company_letter_on_last_day, not_deemed_refused).
test(a_late_company_letter_cannot_be_dated) :-
    result_of(deemed_refusal_date, company_letter_late, refusal_day_not_computed(letter_sending_date_not_in_profile)).
test(an_authority_decision_has_twenty_one_days) :-
    result_of(appeal_window, authority_decision_march, window(opens(date(2026, 3, 10)), ends(date(2026, 3, 31)))).
test(a_company_letter_has_fifteen_days) :-
    result_of(appeal_window, company_letter_march, window(opens(date(2026, 3, 10)), ends(date(2026, 3, 25)))).
test(access_given_is_no_refusal) :-
    result_of(appeal_window, answer_on_last_day, no_refusal).
test(silence_opens_a_window_whose_end_goes_to_a_lawyer) :-
    result_of(appeal_window, march_request, window(opens(date(2026, 3, 31)), needs_legal_review(silence_appeal_end, _))).
test(a_decision_of_twenty_second_january_is_not_computed) :-
    result_of(appeal_window, served_twenty_second_january, window_not_computed(served_before_zup_i)).
test(a_decision_of_twenty_third_january_gets_twenty_one_days) :-
    result_of(appeal_window, served_twenty_third_january, window(opens(date(2026, 1, 23)), ends(date(2026, 2, 13)))).
test(a_closed_old_end_brings_twenty_second_january_into_the_transition) :-
    result_of(appeal_window, served_twenty_second_january_closed, window(opens(date(2026, 1, 22)), ends(date(2026, 2, 12)))).
test(a_resolution_on_the_fifteenth_day_is_within_the_limit) :-
    result_of(extension_check, extension_within_limit, within_limit).
test(a_resolution_on_the_sixteenth_day_is_late) :-
    result_of(extension_check, extension_resolution_late, resolution_late).
test(service_after_the_period_is_not_served) :-
    result_of(extension_check, extension_served_late, not_served).
test(thirty_days_are_within_the_limit) :-
    result_of(extension_check, extension_thirty_days, within_limit).
test(thirty_one_days_exceed_the_limit) :-
    result_of(extension_check, extension_thirty_one_days, exceeds_limit).
test(a_valid_extension_moves_the_refusal) :-
    result_of(deemed_refusal_date, extension_within_limit, deemed_refused(date(2026, 4, 15))).
test(a_late_resolution_goes_to_a_lawyer) :-
    result_of(deemed_refusal_date, extension_resolution_late, needs_legal_review(extension_validity([resolution_late]), _)).
test(a_too_long_extension_goes_to_a_lawyer) :-
    result_of(deemed_refusal_date, extension_thirty_one_days, needs_legal_review(extension_validity([exceeds_limit]), _)).
test(an_uncovered_year_is_a_problem) :-
    result_of(request_period_end, year_end_uncovered, input_problems([work_free_days_do_not_cover(2027)])).
test(a_covered_year_gives_the_date) :-
    result_of(request_period_end, year_end_covered, ends(date(2027, 1, 11))).
test(missing_years_are_named) :-
    result_of(request_period_end, calendar_years_missing, indeterminate([work_free_days_years])).
test(a_mixed_body_is_not_in_scope) :-
    result_of(request_period_end, mixed_body_request, not_in_scope).
test(a_missing_class_is_named) :-
    result_of(request_period_end, class_missing, indeterminate([authority_class])).
test(a_badly_typed_answer_is_refused_first) :-
    result_of(request_period_end, bad_types, input_problems([wrong_type(answer)])).
test(an_offset_of_zero_is_the_day_itself) :-
    result_of(working_day_offset, desk_offset_zero, ends(date(2026, 3, 7))).
test(an_offset_forward_skips_the_weekend) :-
    result_of(working_day_offset, desk_offset_forward, ends(date(2026, 3, 9))).
test(an_offset_backward_skips_the_weekend) :-
    result_of(working_day_offset, desk_offset_backward, ends(date(2026, 2, 27))).

test(period_with_a_closed_last_day_does_not_end_on_it, fail) :-
    result_of(request_period_end, march_request_closed_end, ends(date(2026, 3, 30))).
test(supplement_minimum_on_a_closed_day_does_not_end_on_it, fail) :-
    result_of(supplement_period_minimum, supplement_march_closed, ends(date(2026, 3, 11))).
test(no_supplement_gives_no_date, fail) :-
    result_of(supplement_period_minimum, march_request, ends(_)).
test(an_answer_the_day_after_is_not_timely, fail) :-
    result_of(deemed_refusal_date, answer_day_after_last_day, not_deemed_refused).
test(a_late_company_letter_gets_no_day_of_refusal, fail) :-
    result_of(deemed_refusal_date, company_letter_late, deemed_refused(_)).
test(a_company_letter_does_not_have_twenty_one_days, fail) :-
    result_of(appeal_window, company_letter_march, window(_, ends(date(2026, 3, 31)))).
test(access_given_opens_no_window, fail) :-
    result_of(appeal_window, answer_on_last_day, window(_, _)).
test(silence_is_not_no_refusal, fail) :-
    result_of(appeal_window, march_request, no_refusal).
test(a_decision_of_twenty_second_january_gets_no_window, fail) :-
    result_of(appeal_window, served_twenty_second_january, window(_, _)).
test(a_resolution_on_the_sixteenth_day_is_not_within_the_limit, fail) :-
    result_of(extension_check, extension_resolution_late, within_limit).
test(service_after_the_period_is_not_within_the_limit, fail) :-
    result_of(extension_check, extension_served_late, within_limit).
test(thirty_one_days_are_not_within_the_limit, fail) :-
    result_of(extension_check, extension_thirty_one_days, within_limit).
test(a_valid_extension_goes_to_no_lawyer, fail) :-
    result_of(deemed_refusal_date, extension_within_limit, needs_legal_review(_, _)).
test(a_covered_year_is_no_problem, fail) :-
    result_of(request_period_end, year_end_covered, input_problems(_)).
test(missing_years_give_no_date, fail) :-
    result_of(request_period_end, calendar_years_missing, ends(_)).
test(a_public_body_is_in_scope, fail) :-
    result_of(request_period_end, march_request, not_in_scope).
test(a_badly_typed_profile_gets_no_date, fail) :-
    result_of(request_period_end, bad_types, ends(_)).
test(an_offset_of_zero_does_not_move, fail) :-
    result_of(working_day_offset, desk_offset_zero, ends(date(2026, 3, 9))).

cp_test_names([the_status_table_has_a_near_miss_atom, period_ends_on_the_twentieth_working_day, period_with_a_closed_last_day_moves, supplement_minimum_is_the_third_working_day, supplement_minimum_on_a_closed_day_moves, no_supplement_was_requested, an_answer_on_the_last_day_is_not_a_refusal, an_answer_the_day_after_is_a_refusal, a_company_letter_on_the_last_day_is_timely, a_late_company_letter_cannot_be_dated, an_authority_decision_has_twenty_one_days, a_company_letter_has_fifteen_days, access_given_is_no_refusal, silence_opens_a_window_whose_end_goes_to_a_lawyer, a_decision_of_twenty_second_january_is_not_computed, a_decision_of_twenty_third_january_gets_twenty_one_days, a_closed_old_end_brings_twenty_second_january_into_the_transition, a_resolution_on_the_fifteenth_day_is_within_the_limit, a_resolution_on_the_sixteenth_day_is_late, service_after_the_period_is_not_served, thirty_days_are_within_the_limit, thirty_one_days_exceed_the_limit, a_valid_extension_moves_the_refusal, a_late_resolution_goes_to_a_lawyer, a_too_long_extension_goes_to_a_lawyer, an_uncovered_year_is_a_problem, a_covered_year_gives_the_date, missing_years_are_named, a_mixed_body_is_not_in_scope, a_missing_class_is_named, a_badly_typed_answer_is_refused_first, an_offset_of_zero_is_the_day_itself, an_offset_forward_skips_the_weekend, an_offset_backward_skips_the_weekend]).
cp_test_fail_names([period_with_a_closed_last_day_does_not_end_on_it, supplement_minimum_on_a_closed_day_does_not_end_on_it, no_supplement_gives_no_date, an_answer_the_day_after_is_not_timely, a_late_company_letter_gets_no_day_of_refusal, a_company_letter_does_not_have_twenty_one_days, access_given_opens_no_window, silence_is_not_no_refusal, a_decision_of_twenty_second_january_gets_no_window, a_resolution_on_the_sixteenth_day_is_not_within_the_limit, service_after_the_period_is_not_within_the_limit, thirty_one_days_are_not_within_the_limit, a_valid_extension_goes_to_no_lawyer, a_covered_year_is_no_problem, missing_years_give_no_date, a_public_body_is_in_scope, a_badly_typed_profile_gets_no_date, an_offset_of_zero_does_not_move]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
