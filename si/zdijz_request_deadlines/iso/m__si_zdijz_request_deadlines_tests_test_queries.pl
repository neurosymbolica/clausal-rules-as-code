% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_queries, [zdijz_request_deadlines_profile_keys/1, zdijz_request_deadlines_what_if/4, zdijz_request_deadlines_lookup/3, zdijz_request_deadlines_compliance/3, zdijz_request_deadlines_supplement_period_lawful/3, zdijz_request_deadlines_deadline/3]).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_profile_for/2]).

lookup_count(Profile, QueryName, Count) :-
    findall(Answer, zdijz_request_deadlines_lookup(Profile, QueryName, Answer), Answers),
    length(Answers, Count).

test(profile_keys_are_the_contract_keys) :-
    zdijz_request_deadlines_profile_keys(ProfileKeys),
    ProfileKeys == [authority_class, received_date, supplement_requested, supplement_requested_date, supplemented_date, extension_adopted, extension_resolution_date, extension_served_date, extension_working_days, answer, answer_date, work_free_days, work_free_days_years, authority_closed_days, offset_from, offset_working_days].
test(the_input_check_names_an_unknown_key) :-
    zdijz_request_deadlines_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_input_check_accepts_a_fixture) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_input_problems(Profile, []).
test(the_lookup_gives_the_period_end) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_lookup(Profile, request_period_end, answer(ends(date(2026, 3, 30)), _)).
test(the_lookup_gives_the_supplement_minimum) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    zdijz_request_deadlines_lookup(Profile, supplement_period_minimum, answer(ends(date(2026, 3, 11)), _)).
test(an_unknown_query_name_is_a_problem) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_lookup(Profile, colour, answer(input_problems([unknown_query(colour)]), [])).
test(every_named_query_has_exactly_one_answer) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    findall(Count, (member(QueryName, [request_period_end, extension_resolution_deadline, extension_limit_end, extension_check, deemed_refusal_date, appeal_window, supplement_period_minimum, working_day_offset, colour]), lookup_count(Profile, QueryName, Count)), Counts),
    sort(Counts, [1]).
test(a_late_resolution_does_not_comply) :-
    zdijz_request_deadlines_profile_for(extension_resolution_late, Profile),
    zdijz_request_deadlines_compliance(Profile, resolution_late, _).
test(a_timely_extension_complies) :-
    zdijz_request_deadlines_profile_for(extension_within_limit, Profile),
    zdijz_request_deadlines_compliance(Profile, within_limit, _).
test(a_proposed_supplement_end_on_the_minimum_is_lawful) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 11), verdict(lawful, _)).
test(a_proposed_supplement_end_a_day_early_is_too_short) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 10), verdict(too_short, _)).
test(no_supplement_requested_passes_through) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 11), verdict(no_supplement_requested, _)).
test(a_proposed_end_that_is_not_a_date_is_a_problem) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 2, 30), verdict(input_problems([wrong_type(proposed_end)]), [])).
test(the_day_of_refusal_carries_its_consequence) :-
    zdijz_request_deadlines_profile_for(answer_day_after_last_day, Profile),
    zdijz_request_deadlines_deadline(Profile, deemed_refusal_date, deadline(deemed_refused(date(2026, 3, 31)), _, consequence(appeal_against_silence_opens, _))).
test(the_period_end_carries_its_consequence) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_deadline(Profile, request_period_end, deadline(ends(date(2026, 3, 30)), _, consequence(request_counts_as_refused, _))).
test(the_desk_count_is_not_a_deadline) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_deadline(Profile, working_day_offset, deadline(input_problems([unknown_deadline(working_day_offset)]), [], no_consequence)).
test(what_if_the_request_came_a_day_later) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_what_if(Profile, received_date, date(2026, 3, 3), ends(date(2026, 3, 31))).
test(what_if_a_mixed_body) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_what_if(Profile, authority_class, mixed_body, not_in_scope).
test(what_if_the_missing_class_is_given) :-
    zdijz_request_deadlines_profile_for(class_missing, Profile),
    zdijz_request_deadlines_what_if(Profile, authority_class, public_body, ends(date(2026, 3, 30))).

test(an_unknown_query_name_gets_no_date, fail) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_lookup(Profile, colour, answer(ends(_), _)).
test(a_late_resolution_is_not_within_the_limit, fail) :-
    zdijz_request_deadlines_profile_for(extension_resolution_late, Profile),
    zdijz_request_deadlines_compliance(Profile, within_limit, _).
test(a_proposed_supplement_end_a_day_early_is_not_lawful, fail) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 10), verdict(lawful, _)).
test(the_desk_count_has_no_consequence, fail) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_deadline(Profile, working_day_offset, deadline(_, _, consequence(_, _))).
test(what_if_a_mixed_body_gives_no_date, fail) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_what_if(Profile, authority_class, mixed_body, ends(_)).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_names_an_unknown_key, the_input_check_accepts_a_fixture, the_lookup_gives_the_period_end, the_lookup_gives_the_supplement_minimum, an_unknown_query_name_is_a_problem, every_named_query_has_exactly_one_answer, a_late_resolution_does_not_comply, a_timely_extension_complies, a_proposed_supplement_end_on_the_minimum_is_lawful, a_proposed_supplement_end_a_day_early_is_too_short, no_supplement_requested_passes_through, a_proposed_end_that_is_not_a_date_is_a_problem, the_day_of_refusal_carries_its_consequence, the_period_end_carries_its_consequence, the_desk_count_is_not_a_deadline, what_if_the_request_came_a_day_later, what_if_a_mixed_body, what_if_the_missing_class_is_given]).
cp_test_fail_names([an_unknown_query_name_gets_no_date, a_late_resolution_is_not_within_the_limit, a_proposed_supplement_end_a_day_early_is_not_lawful, the_desk_count_has_no_consequence, what_if_a_mixed_body_gives_no_date]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
