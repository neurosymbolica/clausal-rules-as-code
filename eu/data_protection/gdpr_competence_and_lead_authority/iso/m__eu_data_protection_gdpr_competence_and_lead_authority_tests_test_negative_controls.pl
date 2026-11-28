% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, interlocutor_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

outcome_of(Query, Subject, Outcome) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    call(Query, Profile, competence_result(Outcome, _), _).

result_of(Query, Subject, Result) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    call(Query, Profile, Result, _).

test(scope_route_positive) :-
    outcome_of(lead_authority_check, lead_scope_does_not_apply, gdpr_does_not_apply).
test(article_55_2_lead_positive) :-
    outcome_of(lead_authority_check, lead_article_55_2_body, article_55_2_applies).
test(article_55_2_case_positive) :-
    result_of(case_handling_check, case_article_55_2_member_state_concerned, competence_result(article_55_2_applies, supervisory_authority_of(spain))).
test(not_cross_border_positive) :-
    outcome_of(lead_authority_check, lead_not_cross_border, no_lead_processing_not_cross_border).
test(no_establishment_positive) :-
    outcome_of(lead_authority_check, lead_no_establishment_identified, no_lead_main_or_single_establishment_not_identified).
test(lead_named_positive) :-
    outcome_of(lead_authority_check, lead_in_ireland, lead_authority_of_the_main_or_single_establishment).
test(seized_is_the_lead_positive) :-
    outcome_of(case_handling_check, case_seized_authority_is_the_lead, seized_authority_is_the_lead).
test(not_local_positive) :-
    outcome_of(case_handling_check, case_not_a_local_case, not_a_local_case_lead_authority_handles).
test(lead_handles_positive) :-
    outcome_of(case_handling_check, case_local_handled_by_the_lead, local_case_handled_by_the_lead_under_article_60).
test(informing_handles_positive) :-
    outcome_of(case_handling_check, case_local_handled_by_the_informing_authority, local_case_handled_by_the_informing_authority).
test(informing_authority_is_the_seized_one) :-
    result_of(case_handling_check, case_local_handled_by_the_informing_authority, competence_result(_, supervisory_authority_of(france))).
test(awaiting_positive) :-
    result_of(case_handling_check, case_local_awaiting_the_lead_decision, competence_result(local_case_awaiting_the_lead_decision, no_authority_named)).
test(referral_positive) :-
    result_of(case_handling_check, case_unsure_judgement_referred, needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), _)).
test(missing_before_referral_positive) :-
    result_of(case_handling_check, case_unsure_judgement_missing_decision, indeterminate([lead_authority_decision])).
test(sole_interlocutor_positive) :-
    outcome_of(interlocutor_check, interlocutor_is_the_lead, is_the_sole_interlocutor).
test(not_sole_interlocutor_positive) :-
    outcome_of(interlocutor_check, interlocutor_is_another_authority, is_not_the_sole_interlocutor).
test(missing_interlocutor_positive) :-
    result_of(interlocutor_check, interlocutor_member_state_missing, indeterminate([interlocutor_member_state])).
test(input_problems_positive) :-
    result_of(lead_authority_check, unknown_key_profile, input_problems([unknown_key(colour)])).

test(scope_route_near_miss, fail) :-
    outcome_of(lead_authority_check, lead_in_ireland, gdpr_does_not_apply).
test(article_55_2_lead_near_miss, fail) :-
    outcome_of(lead_authority_check, lead_in_ireland, article_55_2_applies).
test(article_55_2_case_near_miss, fail) :-
    result_of(case_handling_check, case_article_55_2_member_state_concerned_missing, competence_result(article_55_2_applies, _)).
test(not_cross_border_near_miss, fail) :-
    outcome_of(lead_authority_check, lead_in_ireland, no_lead_processing_not_cross_border).
test(no_establishment_near_miss, fail) :-
    outcome_of(lead_authority_check, lead_in_ireland, no_lead_main_or_single_establishment_not_identified).
test(lead_named_near_miss, fail) :-
    outcome_of(lead_authority_check, lead_not_cross_border, lead_authority_of_the_main_or_single_establishment).
test(seized_is_the_lead_near_miss, fail) :-
    outcome_of(case_handling_check, case_seized_authority_is_another, seized_authority_is_the_lead).
test(not_local_near_miss, fail) :-
    outcome_of(case_handling_check, case_local_handled_by_the_lead, not_a_local_case_lead_authority_handles).
test(lead_handles_near_miss, fail) :-
    outcome_of(case_handling_check, case_local_awaiting_the_lead_decision, local_case_handled_by_the_lead_under_article_60).
test(informing_handles_near_miss, fail) :-
    outcome_of(case_handling_check, case_not_a_local_case, local_case_handled_by_the_informing_authority).
test(informing_authority_is_not_the_lead, fail) :-
    result_of(case_handling_check, case_local_handled_by_the_informing_authority, competence_result(_, supervisory_authority_of(ireland))).
test(awaiting_near_miss, fail) :-
    outcome_of(case_handling_check, case_local_handled_by_the_lead, local_case_awaiting_the_lead_decision).
test(referral_near_miss, fail) :-
    result_of(case_handling_check, case_not_a_local_case, needs_legal_review(_, _)).
test(missing_before_referral_near_miss, fail) :-
    result_of(case_handling_check, case_unsure_judgement_referred, indeterminate(_)).
test(sole_interlocutor_near_miss, fail) :-
    outcome_of(interlocutor_check, interlocutor_is_another_authority, is_the_sole_interlocutor).
test(not_sole_interlocutor_near_miss, fail) :-
    outcome_of(interlocutor_check, interlocutor_is_the_lead, is_not_the_sole_interlocutor).
test(missing_interlocutor_near_miss, fail) :-
    result_of(interlocutor_check, interlocutor_is_the_lead, indeterminate(_)).
test(input_problems_near_miss, fail) :-
    result_of(lead_authority_check, lead_in_ireland, input_problems(_)).

cp_test_names([scope_route_positive, article_55_2_lead_positive, article_55_2_case_positive, not_cross_border_positive, no_establishment_positive, lead_named_positive, seized_is_the_lead_positive, not_local_positive, lead_handles_positive, informing_handles_positive, informing_authority_is_the_seized_one, awaiting_positive, referral_positive, missing_before_referral_positive, sole_interlocutor_positive, not_sole_interlocutor_positive, missing_interlocutor_positive, input_problems_positive]).
cp_test_fail_names([scope_route_near_miss, article_55_2_lead_near_miss, article_55_2_case_near_miss, not_cross_border_near_miss, no_establishment_near_miss, lead_named_near_miss, seized_is_the_lead_near_miss, not_local_near_miss, lead_handles_near_miss, informing_handles_near_miss, informing_authority_is_not_the_lead, awaiting_near_miss, referral_near_miss, missing_before_referral_near_miss, sole_interlocutor_near_miss, not_sole_interlocutor_near_miss, missing_interlocutor_near_miss, input_problems_near_miss]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
