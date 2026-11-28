% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2, valid_calendar_date/1, calendar_date_before/2, calendar_date_on_or_after/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_citations, [citation/2, implements/1, citation_vocabulary/2]).

test(a_final_compound_result_builds_and_destructures) :-
    Result = erasure_right_not_available(no_erasure_ground),
    Result = erasure_right_not_available(Reason),
    Reason == no_erasure_ground.
test(a_rejection_result_carries_its_ground) :-
    Result = controller_may_reject(unrelated_request),
    Result = controller_may_reject(Ground),
    Ground == unrelated_request.
test(the_restriction_continuation_carries_its_case) :-
    Result = controller_may_continue_processing(storage_only),
    Result = controller_may_continue_processing(Case),
    Case == storage_only.
test(an_indeterminate_result_names_one_key) :-
    Result = indeterminate([request_date]),
    Result = indeterminate([MissingKey]),
    MissingKey == request_date.
test(a_referral_result_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(transfer_technically_feasible, cite(uae_pdpl_art_14_2)), [inputs_relied_on([transfer_technically_feasible - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == transfer_technically_feasible,
    CitationKey == uae_pdpl_art_14_2,
    Pairs == [transfer_technically_feasible - unsure].
test(the_facade_verdict_term_carries_status_and_citations) :-
    Verdict = uae_pdpl_data_subject_rights_verdict(eligible, [cite(uae_pdpl_art_31)]),
    Verdict = uae_pdpl_data_subject_rights_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(uae_pdpl_art_31)].
test(the_facade_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, indeterminate),
    dif(ineligible, indeterminate).
test(the_query_result_atoms_are_distinct) :-
    dif(not_in_force, information_right_available),
    dif(transfer_right_available, transfer_right_not_available),
    dif(objection_right_available, objection_right_not_available),
    dif(restriction_right_available, restriction_right_not_available),
    dif(prior_information_given, not_in_force).
test(the_erasure_reason_atoms_are_distinct) :-
    dif(data_not_held_by_controller, prejudice_to_legislation_or_public_interest),
    dif(no_erasure_ground, public_health_data_in_private_facilities),
    dif(investigation_or_claiming_and_defending_rights, contradicts_legislation_controller_subject_to).
test(the_commencement_citation_is_recorded) :-
    citation(uae_pdpl_art_31, _Record).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(uae_pdpl_art_15_2).
test(the_information_vocabulary_holds_the_commencement_key) :-
    citation_vocabulary(pdpl_right_to_information, Keys),
    member(uae_pdpl_art_31, Keys).
test(an_empty_profile_has_no_problem) :-
    uae_pdpl_data_subject_rights_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 5, 1)), attribute(transfer_technically_feasible, unsure)], []).
test(a_term_that_is_not_an_attribute_list_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems(not_a_profile, [wrong_type(profile)]).
test(a_key_outside_the_contract_is_unknown) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(favourite_colour, blue)], [unknown_key(favourite_colour)]).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(personal_data_held_by_controller, unsure)], [wrong_type(personal_data_held_by_controller)]).
test(the_commencement_day_is_a_valid_date) :-
    valid_calendar_date(date(2022, 1, 2)).
test(the_first_day_of_twenty_twenty_two_is_before_commencement) :-
    calendar_date_before(date(2022, 1, 1), date(2022, 1, 2)).
test(the_commencement_day_is_on_or_after_itself) :-
    calendar_date_on_or_after(date(2022, 1, 2), date(2022, 1, 2)).

test(a_shortened_citation_key_is_not_recorded, fail) :-
    citation(pdpl_art_31, _Record).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(uae_pdpl_art_15_3_d).
test(the_commencement_day_is_not_before_itself, fail) :-
    calendar_date_before(date(2022, 1, 2), date(2022, 1, 2)).

cp_test_names([a_final_compound_result_builds_and_destructures, a_rejection_result_carries_its_ground, the_restriction_continuation_carries_its_case, an_indeterminate_result_names_one_key, a_referral_result_builds_and_destructures, the_facade_verdict_term_carries_status_and_citations, the_facade_verdict_atoms_are_distinct, the_query_result_atoms_are_distinct, the_erasure_reason_atoms_are_distinct, the_commencement_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key, the_information_vocabulary_holds_the_commencement_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type, a_key_outside_the_contract_is_unknown, a_crisp_key_given_unsure_is_wrong_type, the_commencement_day_is_a_valid_date, the_first_day_of_twenty_twenty_two_is_before_commencement, the_commencement_day_is_on_or_after_itself]).
cp_test_fail_names([a_shortened_citation_key_is_not_recorded, the_provenance_marker_fails_for_an_unrecorded_key, the_commencement_day_is_not_before_itself]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
