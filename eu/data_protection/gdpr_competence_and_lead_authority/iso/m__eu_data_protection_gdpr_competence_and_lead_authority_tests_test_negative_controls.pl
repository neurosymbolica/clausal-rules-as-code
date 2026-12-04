% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_status_values/1, lead_authority_check/3, case_handling_check/3, interlocutor_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

answer(Query, Subject, Result, Citations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations).

test(the_status_table_has_a_near_miss_atom) :-
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_near_miss_atoms_are_status_table_atoms) :-
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    member(no_lead_processing_not_cross_border, StatusValues),
    member(lead_authority_of_the_main_or_single_establishment, StatusValues),
    member(gdpr_does_not_apply, StatusValues),
    member(article_55_2_applies, StatusValues),
    member(no_lead_main_or_single_establishment_not_identified, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Status, gdpr_competence_and_lead_authority_status(Profile, Status), [_]).
test(lead_route_positive) :-
    answer(lead_authority_check, lead_in_ireland, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(lead_near_miss_not_cross_border_gets_no_lead) :-
    answer(lead_authority_check, lead_near_miss_not_cross_border, competence_result(no_lead_processing_not_cross_border, no_authority_named), _).
test(article_55_2_route_positive) :-
    answer(case_handling_check, public_task_processing, competence_result(article_55_2_applies, supervisory_authority_of(france)), [cite(eu_reg_2016_679_art_55_2)]).
test(article_55_2_near_miss_private_basis_reads_on) :-
    answer(case_handling_check, public_task_near_miss_private_basis, indeterminate([seized_authority_member_state]), []).
test(scope_route_positive) :-
    answer(interlocutor_check, scope_not_met, competence_result(gdpr_does_not_apply, no_authority_named), []).
test(scope_near_miss_missing_names_the_key) :-
    answer(interlocutor_check, scope_near_miss_missing, indeterminate([gdpr_applies]), []).
test(no_establishment_route_positive) :-
    answer(lead_authority_check, no_main_establishment, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_1)]).
test(seized_lead_route_positive) :-
    answer(case_handling_check, seized_is_lead, competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(seized_lead_near_miss_another_authority_is_read_on) :-
    answer(case_handling_check, not_local_case, competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), _).
test(not_local_route_positive) :-
    answer(case_handling_check, not_local_case, competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), _).
test(not_local_near_miss_local_case_goes_to_the_decision) :-
    answer(case_handling_check, local_lead_handles, competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), _).
test(lead_handles_route_positive) :-
    answer(case_handling_check, local_lead_handles, competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), _).
test(lead_handles_near_miss_goes_to_the_informing_authority) :-
    answer(case_handling_check, local_informing_handles, competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), _).
test(informing_route_positive) :-
    answer(case_handling_check, local_informing_handles, competence_result(local_case_handled_by_the_informing_authority, _), _).
test(informing_near_miss_awaits_the_decision) :-
    answer(case_handling_check, local_awaiting, competence_result(local_case_awaiting_the_lead_decision, no_authority_named), _).
test(sole_interlocutor_route_positive) :-
    answer(interlocutor_check, sole_interlocutor_yes, competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(sole_interlocutor_near_miss_is_not_the_sole_interlocutor) :-
    answer(interlocutor_check, sole_interlocutor_no, competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(referral_route_positive) :-
    answer(case_handling_check, judgement_unsure, needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on(_)]), []).
test(referral_near_miss_decision_missing_names_the_decision) :-
    answer(case_handling_check, judgement_unsure_near_miss_decision_missing, indeterminate([lead_authority_decision]), []).
test(input_problems_route_positive) :-
    answer(lead_authority_check, malformed, input_problems(_), []).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Status, gdpr_competence_and_lead_authority_status(Profile, Status), [BaselineStatus]),
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    gdpr_competence_and_lead_authority_status(Profile, Other).
test(lead_near_miss_not_cross_border_names_no_lead, fail) :-
    answer(lead_authority_check, lead_near_miss_not_cross_border, competence_result(lead_authority_of_the_main_or_single_establishment, _), _).
test(article_55_2_near_miss_private_basis_is_not_article_55_2, fail) :-
    answer(case_handling_check, public_task_near_miss_private_basis, competence_result(article_55_2_applies, _), _).
test(scope_near_miss_missing_is_never_read_as_does_not_apply, fail) :-
    answer(interlocutor_check, scope_near_miss_missing, competence_result(gdpr_does_not_apply, _), _).
test(no_establishment_near_miss_names_a_lead, fail) :-
    answer(lead_authority_check, lead_in_ireland, competence_result(no_lead_main_or_single_establishment_not_identified, _), _).
test(seized_lead_near_miss_is_not_the_lead, fail) :-
    answer(case_handling_check, not_local_case, competence_result(seized_authority_is_the_lead, _), _).
test(not_local_near_miss_is_a_local_case, fail) :-
    answer(case_handling_check, local_lead_handles, competence_result(not_a_local_case_lead_authority_handles, _), _).
test(lead_handles_near_miss_is_not_handled_by_the_lead, fail) :-
    answer(case_handling_check, local_informing_handles, competence_result(local_case_handled_by_the_lead_under_article_60, _), _).
test(the_informing_authority_is_never_the_lead, fail) :-
    answer(case_handling_check, local_informing_handles, competence_result(_, supervisory_authority_of(ireland)), _).
test(informing_near_miss_names_no_authority, fail) :-
    answer(case_handling_check, local_awaiting, competence_result(_, supervisory_authority_of(_)), _).
test(sole_interlocutor_near_miss_is_never_the_sole_interlocutor, fail) :-
    answer(interlocutor_check, sole_interlocutor_no, competence_result(is_the_sole_interlocutor, _), _).
test(referral_near_miss_decision_missing_does_not_refer, fail) :-
    answer(case_handling_check, judgement_unsure_near_miss_decision_missing, needs_legal_review(_, _), _).
test(an_unsure_judgement_never_gives_a_final_answer, fail) :-
    answer(case_handling_check, judgement_unsure, competence_result(_, _), _).
test(input_problems_near_miss_well_formed_is_not_refused, fail) :-
    answer(lead_authority_check, lead_in_ireland, input_problems(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_near_miss_atoms_are_status_table_atoms, the_baseline_profile_yields_exactly_one_status, lead_route_positive, lead_near_miss_not_cross_border_gets_no_lead, article_55_2_route_positive, article_55_2_near_miss_private_basis_reads_on, scope_route_positive, scope_near_miss_missing_names_the_key, no_establishment_route_positive, seized_lead_route_positive, seized_lead_near_miss_another_authority_is_read_on, not_local_route_positive, not_local_near_miss_local_case_goes_to_the_decision, lead_handles_route_positive, lead_handles_near_miss_goes_to_the_informing_authority, informing_route_positive, informing_near_miss_awaits_the_decision, sole_interlocutor_route_positive, sole_interlocutor_near_miss_is_not_the_sole_interlocutor, referral_route_positive, referral_near_miss_decision_missing_names_the_decision, input_problems_route_positive]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, lead_near_miss_not_cross_border_names_no_lead, article_55_2_near_miss_private_basis_is_not_article_55_2, scope_near_miss_missing_is_never_read_as_does_not_apply, no_establishment_near_miss_names_a_lead, seized_lead_near_miss_is_not_the_lead, not_local_near_miss_is_a_local_case, lead_handles_near_miss_is_not_handled_by_the_lead, the_informing_authority_is_never_the_lead, informing_near_miss_names_no_authority, sole_interlocutor_near_miss_is_never_the_sole_interlocutor, referral_near_miss_decision_missing_does_not_refer, an_unsure_judgement_never_gives_a_final_answer, input_problems_near_miss_well_formed_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
