% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2, zdijz_request_deadlines_valid_date/1, zdijz_request_deadlines_date_order/3, zdijz_request_deadlines_day_of_week/2, zdijz_request_deadlines_add_calendar_days/3]).
:- use_module(m__si_zdijz_request_deadlines_citations, [citation/2, implements/1, zdijz_request_deadlines_class_citations/2, zdijz_request_deadlines_period_citation/2, zdijz_request_deadlines_refusal_citations/2]).

test(the_input_check_loads_and_accepts_an_empty_profile) :-
    zdijz_request_deadlines_input_problems([], []).
test(the_input_check_names_a_wrong_class) :-
    zdijz_request_deadlines_input_problems([attribute(authority_class, ministry)], [wrong_type(authority_class)]).
test(the_input_check_accepts_a_well_formed_class) :-
    zdijz_request_deadlines_input_problems([attribute(authority_class, controlled_company)], []).
test(the_zup_i_in_force_day_is_a_valid_date) :-
    zdijz_request_deadlines_valid_date(date(2026, 2, 7)).
test(the_transition_day_is_before_the_in_force_day) :-
    zdijz_request_deadlines_date_order(date(2026, 1, 23), date(2026, 2, 7), before).
test(the_in_force_day_is_a_saturday) :-
    zdijz_request_deadlines_day_of_week(date(2026, 2, 7), saturday).
test(twenty_one_calendar_days_from_the_in_force_day) :-
    zdijz_request_deadlines_add_calendar_days(date(2026, 2, 7), 21, stepped(date(2026, 2, 28))).
test(the_ends_term_carries_its_date) :-
    Result = ends(date(2026, 3, 30)),
    Result = ends(EndDate),
    EndDate == date(2026, 3, 30).
test(the_window_term_carries_its_first_and_last_day) :-
    Result = window(opens(date(2026, 3, 2)), ends(date(2026, 3, 23))),
    Result = window(opens(OpeningDate), ends(ClosingDate)),
    OpeningDate == date(2026, 3, 2),
    ClosingDate == date(2026, 3, 23).
test(the_silence_window_carries_its_referral) :-
    Pairs = [authority_class - public_body, answer - none],
    Result = window(opens(date(2026, 4, 1)), needs_legal_review(silence_appeal_end, [inputs_relied_on(Pairs)])),
    Result = window(opens(OpeningDate), needs_legal_review(Reason, [inputs_relied_on(ReliedPairs)])),
    OpeningDate == date(2026, 4, 1),
    Reason == silence_appeal_end,
    ReliedPairs == Pairs.
test(the_extension_referral_carries_its_failures) :-
    Result = needs_legal_review(extension_validity([exceeds_limit, not_served]), [inputs_relied_on([extension_adopted - true])]),
    Result = needs_legal_review(extension_validity(Failures), [inputs_relied_on(Pairs)]),
    Failures == [exceeds_limit, not_served],
    Pairs == [extension_adopted - true].
test(the_deemed_refusal_term_carries_its_first_day) :-
    Result = deemed_refused(date(2026, 3, 31)),
    Result = deemed_refused(RefusalDate),
    RefusalDate == date(2026, 3, 31).
test(the_own_result_atoms_sit_in_their_terms) :-
    WindowResult = window_not_computed(served_before_zup_i),
    WindowResult = window_not_computed(WindowReason),
    WindowReason == served_before_zup_i,
    RefusalResult = refusal_day_not_computed(letter_sending_date_not_in_profile),
    RefusalResult = refusal_day_not_computed(RefusalReason),
    RefusalReason == letter_sending_date_not_in_profile.
test(the_statuses_carry_their_arguments) :-
    Missing = indeterminate([received_date]),
    Missing = indeterminate([MissingKey]),
    MissingKey == received_date,
    Problems = input_problems([work_free_days_do_not_cover(2025)]),
    Problems = input_problems([work_free_days_do_not_cover(Year)]),
    Year == 2025.
test(the_extension_check_atoms_are_distinct) :-
    dif(no_extension, exceeds_limit),
    dif(no_extension, resolution_late),
    dif(no_extension, not_served),
    dif(no_extension, within_limit),
    dif(exceeds_limit, resolution_late),
    dif(exceeds_limit, not_served),
    dif(exceeds_limit, within_limit),
    dif(resolution_late, not_served),
    dif(resolution_late, within_limit),
    dif(not_served, within_limit).
test(the_other_result_atoms_are_distinct) :-
    dif(not_in_scope, not_deemed_refused),
    dif(not_in_scope, no_refusal),
    dif(not_in_scope, no_supplement_requested),
    dif(not_deemed_refused, no_refusal),
    dif(no_refusal, no_supplement_requested).
test(the_value_atoms_are_distinct) :-
    dif(public_body, controlled_company),
    dif(public_body, mixed_body),
    dif(controlled_company, mixed_body),
    dif(access_given, written_refusal),
    dif(access_given, none),
    dif(written_refusal, none).
test(the_response_period_citation_is_recorded) :-
    citation(si_zdijz_npb14_art_23, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_zup_i_entry_into_force_citation_is_recorded) :-
    citation(si_zup_i_art_87, _).
test(implements_holds_for_a_recorded_key) :-
    implements(si_zup_npb14_art_101_2).
test(the_company_class_citations_resolve) :-
    zdijz_request_deadlines_class_citations(controlled_company, Citations),
    Citations == [cite(si_zdijz_npb14_art_1a_1), cite(si_zdijz_npb14_art_1a_7), cite(si_zdijz_npb14_art_26a_1)].
test(the_period_citation_follows_the_class) :-
    zdijz_request_deadlines_period_citation(public_body, cite(si_zdijz_npb14_art_23)),
    zdijz_request_deadlines_period_citation(controlled_company, cite(si_zdijz_npb14_art_26a_3)).
test(every_refusal_citation_is_recorded) :-
    zdijz_request_deadlines_refusal_citations(public_body, Citations),
    findall(Key, member(cite(Key), Citations), Keys),
    maplist(implements, Keys).

test(the_in_force_day_is_not_a_sunday, fail) :-
    zdijz_request_deadlines_day_of_week(date(2026, 2, 7), sunday).
test(the_ends_term_is_not_a_window, fail) :-
    ends(date(2026, 3, 30)) = window(_, _).
test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(si_todo_primary_source).

cp_test_names([the_input_check_loads_and_accepts_an_empty_profile, the_input_check_names_a_wrong_class, the_input_check_accepts_a_well_formed_class, the_zup_i_in_force_day_is_a_valid_date, the_transition_day_is_before_the_in_force_day, the_in_force_day_is_a_saturday, twenty_one_calendar_days_from_the_in_force_day, the_ends_term_carries_its_date, the_window_term_carries_its_first_and_last_day, the_silence_window_carries_its_referral, the_extension_referral_carries_its_failures, the_deemed_refusal_term_carries_its_first_day, the_own_result_atoms_sit_in_their_terms, the_statuses_carry_their_arguments, the_extension_check_atoms_are_distinct, the_other_result_atoms_are_distinct, the_value_atoms_are_distinct, the_response_period_citation_is_recorded, the_zup_i_entry_into_force_citation_is_recorded, implements_holds_for_a_recorded_key, the_company_class_citations_resolve, the_period_citation_follows_the_class, every_refusal_citation_is_recorded]).
cp_test_fail_names([the_in_force_day_is_not_a_sunday, the_ends_term_is_not_a_window, implements_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
