% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [request_period_end/3, extension_resolution_deadline/3, extension_limit_end/3, extension_check/3, deemed_refusal_date/3, appeal_window/3, supplement_period_minimum/3, working_day_offset/3, zdijz_request_deadlines_status/2, zdijz_request_deadlines_status_values/1]).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_profile_for/2]).

citation_set(public_period, CitationSet) :-
    sort([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_23), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)], CitationSet).
citation_set(public_refusal, CitationSet) :-
    sort([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_22_2), cite(si_zdijz_npb14_art_22_8), cite(si_zdijz_npb14_art_23), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)], CitationSet).
citation_set(public_appeal, CitationSet) :-
    sort([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_27_1), cite(si_zdijz_npb14_art_27_4), cite(si_zup_npb14_art_235_1), cite(si_zup_npb14_art_235_2), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_1), cite(si_zup_npb14_art_101_2), cite(si_zup_i_art_87)], CitationSet).
citation_set(public_extension_check, CitationSet) :-
    sort([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_24_1), cite(si_zdijz_npb14_art_24_2), cite(si_zdijz_npb14_art_23), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)], CitationSet).
citation_set(public_supplement, CitationSet) :-
    sort([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_18_1), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2)], CitationSet).

test(the_period_end_holds_with_result_and_citations_bound) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    citation_set(public_period, CitationSet),
    request_period_end(Profile, ends(date(2026, 3, 30)), CitationSet).
test(the_resolution_deadline_holds_bound) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    extension_resolution_deadline(Profile, ends(date(2026, 3, 23)), _).
test(the_extension_limit_holds_bound) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    extension_limit_end(Profile, ends(date(2026, 5, 14)), _).
test(the_extension_check_holds_bound) :-
    zdijz_request_deadlines_profile_for(extension_within_limit, Profile),
    citation_set(public_extension_check, CitationSet),
    extension_check(Profile, within_limit, CitationSet).
test(the_day_of_refusal_holds_bound) :-
    zdijz_request_deadlines_profile_for(answer_day_after_last_day, Profile),
    citation_set(public_refusal, CitationSet),
    deemed_refusal_date(Profile, deemed_refused(date(2026, 3, 31)), CitationSet).
test(the_appeal_window_holds_bound) :-
    zdijz_request_deadlines_profile_for(authority_decision_march, Profile),
    citation_set(public_appeal, CitationSet),
    appeal_window(Profile, window(opens(date(2026, 3, 10)), ends(date(2026, 3, 31))), CitationSet).
test(the_transition_result_holds_bound) :-
    zdijz_request_deadlines_profile_for(served_twenty_second_january, Profile),
    appeal_window(Profile, window_not_computed(served_before_zup_i), [cite(si_zup_i_art_80_2), cite(si_zup_i_art_87)]).
test(the_supplement_minimum_holds_bound) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    citation_set(public_supplement, CitationSet),
    supplement_period_minimum(Profile, ends(date(2026, 3, 11)), CitationSet).
test(the_desk_count_holds_bound) :-
    zdijz_request_deadlines_profile_for(desk_offset_backward, Profile),
    working_day_offset(Profile, ends(date(2026, 2, 27)), []).
test(not_in_scope_holds_bound) :-
    zdijz_request_deadlines_profile_for(mixed_body_request, Profile),
    request_period_end(Profile, not_in_scope, [cite(si_zdijz_npb14_art_1a_8)]).
test(input_problems_hold_bound) :-
    zdijz_request_deadlines_profile_for(bad_types, Profile),
    request_period_end(Profile, input_problems([wrong_type(answer)]), []).
test(the_input_check_holds_with_problems_bound) :-
    zdijz_request_deadlines_input_problems([attribute(authority_class, public_body), attribute(authority_class, mixed_body), attribute(extension_working_days, 0), attribute(colour, red)], [duplicate_key(authority_class), wrong_type(extension_working_days), unknown_key(colour)]).
test(the_status_holds_bound) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_status(Profile, ends(date(2026, 3, 30))).

test(a_bound_wrong_period_end_is_rejected, fail) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    request_period_end(Profile, ends(date(2026, 3, 31)), _).
test(a_bound_wrong_extension_verdict_is_rejected, fail) :-
    zdijz_request_deadlines_profile_for(extension_within_limit, Profile),
    extension_check(Profile, resolution_late, _).
test(the_input_check_rejects_a_reordered_problem_list, fail) :-
    zdijz_request_deadlines_input_problems([attribute(authority_class, public_body), attribute(authority_class, mixed_body), attribute(colour, red)], [unknown_key(colour), duplicate_key(authority_class)]).
test(every_other_status_kind_is_rejected, fail) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_status_values(StatusValues),
    member(OtherName, StatusValues),
    dif(OtherName, ends),
    zdijz_request_deadlines_status(Profile, Status),
    functor(Status, OtherName, _).

cp_test_names([the_period_end_holds_with_result_and_citations_bound, the_resolution_deadline_holds_bound, the_extension_limit_holds_bound, the_extension_check_holds_bound, the_day_of_refusal_holds_bound, the_appeal_window_holds_bound, the_transition_result_holds_bound, the_supplement_minimum_holds_bound, the_desk_count_holds_bound, not_in_scope_holds_bound, input_problems_hold_bound, the_input_check_holds_with_problems_bound, the_status_holds_bound]).
cp_test_fail_names([a_bound_wrong_period_end_is_rejected, a_bound_wrong_extension_verdict_is_rejected, the_input_check_rejects_a_reordered_problem_list, every_other_status_kind_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
