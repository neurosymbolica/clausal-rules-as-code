% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_checklist/2, gdpr_competence_and_lead_authority_decision_resolvable/1, gdpr_competence_and_lead_authority_status_values/1, lead_authority_check/3, case_handling_check/3, interlocutor_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_subject/1, gdpr_competence_and_lead_authority_profile_for/2, gdpr_competence_and_lead_authority_assess/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_queries, [gdpr_competence_and_lead_authority_what_if/4]).

lead_answer(Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Found - Citations, lead_authority_check(Profile, Found, Citations), [Result - Citations]),
    clausal_msort(Citations, SortedCitations).

case_answer(Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Found - Citations, case_handling_check(Profile, Found, Citations), [Result - Citations]),
    clausal_msort(Citations, SortedCitations).

interlocutor_answer(Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Found - Citations, interlocutor_check(Profile, Found, Citations), [Result - Citations]),
    clausal_msort(Citations, SortedCitations).

assessed_status(Subject, Status) :-
    findall(Found, gdpr_competence_and_lead_authority_assess(Subject, gdpr_competence_and_lead_authority_verdict(Found, _)), [Status]).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, gdpr_competence_and_lead_authority_subject(Subject), Subjects),
    length(Subjects, 21),
    maplist(assessed_status, Subjects, _Statuses).
test(scope_does_not_apply_names_no_authority) :-
    lead_answer(lead_scope_does_not_apply, competence_result(gdpr_does_not_apply, no_authority_named), []),
    assessed_status(lead_scope_does_not_apply, gdpr_does_not_apply).
test(article_55_2_body_has_no_lead) :-
    lead_answer(lead_article_55_2_body, competence_result(article_55_2_applies, no_authority_named), [cite(eu_reg_2016_679_art_55_2)]),
    assessed_status(lead_article_55_2_body, article_55_2_applies).
test(processing_not_cross_border_has_no_lead) :-
    lead_answer(lead_not_cross_border, competence_result(no_lead_processing_not_cross_border, no_authority_named), [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]),
    assessed_status(lead_not_cross_border, no_lead_processing_not_cross_border).
test(no_establishment_identified_has_no_lead) :-
    lead_answer(lead_no_establishment_identified, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_1)]),
    assessed_status(lead_no_establishment_identified, no_lead_main_or_single_establishment_not_identified).
test(the_lead_is_the_authority_of_the_main_establishment) :-
    lead_answer(lead_in_ireland, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]),
    assessed_status(lead_in_ireland, lead_authority_of_the_main_or_single_establishment).
test(article_55_2_names_the_member_state_concerned) :-
    case_answer(case_article_55_2_member_state_concerned, competence_result(article_55_2_applies, supervisory_authority_of(spain)), [cite(eu_reg_2016_679_art_55_2)]).
test(article_55_2_without_the_member_state_concerned_asks_for_it) :-
    case_answer(case_article_55_2_member_state_concerned_missing, indeterminate([member_state_concerned]), []).
test(the_seized_authority_that_is_the_lead_handles_the_case) :-
    case_answer(case_seized_authority_is_the_lead, competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(another_seized_authority_needs_the_first_judgement) :-
    case_answer(case_seized_authority_is_another, indeterminate([subject_matter_relates_only_to_establishment_in_seized_member_state]), []).
test(not_a_local_case_goes_to_the_lead) :-
    case_answer(case_not_a_local_case, competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)]).
test(a_local_case_the_lead_takes_is_handled_under_article_60) :-
    case_answer(case_local_handled_by_the_lead, competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)]).
test(a_local_case_the_lead_declines_goes_to_the_informing_authority) :-
    case_answer(case_local_handled_by_the_informing_authority, competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
test(a_local_case_awaiting_the_decision_names_no_authority) :-
    case_answer(case_local_awaiting_the_lead_decision, competence_result(local_case_awaiting_the_lead_decision, no_authority_named), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)]).
test(an_unsure_judgement_that_decides_goes_to_a_lawyer) :-
    case_answer(case_unsure_judgement_referred, Result, []),
    Result == needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, processing_by_body_acting_on_article_6_1_c_or_e - false, cross_border_processing - met, main_or_single_establishment_member_state - ireland, seized_authority_member_state - france, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure, substantially_affects_data_subjects_only_in_seized_member_state - false, lead_authority_decision - decided_to_handle])]).
test(an_unsure_judgement_still_names_a_missing_decision) :-
    case_answer(case_unsure_judgement_missing_decision, indeterminate([lead_authority_decision]), []).
test(the_lead_is_the_sole_interlocutor) :-
    interlocutor_answer(interlocutor_is_the_lead, competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(another_authority_is_not_the_sole_interlocutor) :-
    interlocutor_answer(interlocutor_is_another_authority, competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(a_missing_interlocutor_key_is_named) :-
    interlocutor_answer(interlocutor_member_state_missing, indeterminate([interlocutor_member_state]), []).
test(an_interlocutor_question_without_a_lead_cites_article_56_6) :-
    interlocutor_answer(lead_not_cross_border, competence_result(no_lead_processing_not_cross_border, no_authority_named), [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_6)]),
    interlocutor_answer(lead_no_establishment_identified, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_6)]).
test(an_empty_profile_names_the_scope_key) :-
    assessed_status(empty_profile, indeterminate([gdpr_applies])),
    lead_answer(empty_profile, indeterminate([gdpr_applies]), []).
test(an_unknown_key_is_an_input_problem) :-
    assessed_status(unknown_key_profile, input_problems([unknown_key(colour)])),
    gdpr_competence_and_lead_authority_profile_for(unknown_key_profile, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, [unknown_key(colour)]).
test(a_state_outside_the_union_is_wrong_type) :-
    assessed_status(norway_establishment_profile, input_problems([wrong_type(main_or_single_establishment_member_state)])),
    case_answer(norway_establishment_profile, input_problems([wrong_type(main_or_single_establishment_member_state)]), []).
test(a_well_formed_fixture_has_no_input_problem) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_handled_by_the_lead, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, []).
test(a_non_list_profile_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems(not_a_profile, [wrong_type(profile)]).
test(the_status_projects_the_lead_outcome) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_status(Profile, lead_authority_of_the_main_or_single_establishment),
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    member(lead_authority_of_the_main_or_single_establishment, StatusValues).
test(the_verdict_carries_the_lead_citations) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(lead_authority_of_the_main_or_single_establishment, [cite(eu_reg_2016_679_art_56_1)])).
test(the_checklist_has_one_cited_item_per_role) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_handled_by_the_lead, Profile),
    gdpr_competence_and_lead_authority_decision_resolvable(Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, Items),
    length(Items, 3),
    member(item(lead_authority, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]), Items),
    member(item(case_handling, competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), [_|_]), Items),
    member(item(sole_interlocutor, indeterminate([interlocutor_member_state]), []), Items).
test(what_if_the_regulation_does_not_apply) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, gdpr_applies, does_not_apply, gdpr_does_not_apply).

test(scope_does_not_apply_is_not_a_lead, fail) :-
    assessed_status(lead_scope_does_not_apply, lead_authority_of_the_main_or_single_establishment).
test(article_55_2_body_is_not_a_lead, fail) :-
    assessed_status(lead_article_55_2_body, lead_authority_of_the_main_or_single_establishment).
test(processing_not_cross_border_is_not_a_lead, fail) :-
    assessed_status(lead_not_cross_border, lead_authority_of_the_main_or_single_establishment).
test(no_establishment_identified_is_not_a_lead, fail) :-
    assessed_status(lead_no_establishment_identified, lead_authority_of_the_main_or_single_establishment).
test(the_lead_control_is_not_out_of_scope, fail) :-
    assessed_status(lead_in_ireland, gdpr_does_not_apply).
test(article_55_2_without_the_member_state_concerned_names_no_authority, fail) :-
    case_answer(case_article_55_2_member_state_concerned_missing, competence_result(_, _), _).
test(another_seized_authority_is_not_the_lead, fail) :-
    case_answer(case_seized_authority_is_another, competence_result(seized_authority_is_the_lead, _), _).
test(not_a_local_case_is_not_handled_under_article_60, fail) :-
    case_answer(case_not_a_local_case, competence_result(local_case_handled_by_the_lead_under_article_60, _), _).
test(a_local_case_the_lead_takes_is_not_a_non_local_case, fail) :-
    case_answer(case_local_handled_by_the_lead, competence_result(not_a_local_case_lead_authority_handles, _), _).
test(a_declined_local_case_is_not_the_lead_s, fail) :-
    case_answer(case_local_handled_by_the_informing_authority, competence_result(_, supervisory_authority_of(ireland)), _).
test(a_local_case_awaiting_the_decision_is_not_handled_yet, fail) :-
    case_answer(case_local_awaiting_the_lead_decision, competence_result(local_case_handled_by_the_lead_under_article_60, _), _).
test(an_unsure_judgement_is_never_decided_crisply, fail) :-
    case_answer(case_unsure_judgement_referred, competence_result(_, _), _).
test(an_unsure_judgement_with_a_missing_decision_is_not_referred, fail) :-
    case_answer(case_unsure_judgement_missing_decision, needs_legal_review(_, _), _).
test(the_lead_is_never_not_the_sole_interlocutor, fail) :-
    interlocutor_answer(interlocutor_is_the_lead, competence_result(is_not_the_sole_interlocutor, _), _).
test(another_authority_is_never_the_sole_interlocutor, fail) :-
    interlocutor_answer(interlocutor_is_another_authority, competence_result(is_the_sole_interlocutor, _), _).
test(a_state_outside_the_union_names_no_lead, fail) :-
    assessed_status(norway_establishment_profile, lead_authority_of_the_main_or_single_establishment).
test(what_if_the_regulation_does_not_apply_is_not_a_lead, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, gdpr_applies, does_not_apply, lead_authority_of_the_main_or_single_establishment).

cp_test_names([every_subject_has_exactly_one_verdict, scope_does_not_apply_names_no_authority, article_55_2_body_has_no_lead, processing_not_cross_border_has_no_lead, no_establishment_identified_has_no_lead, the_lead_is_the_authority_of_the_main_establishment, article_55_2_names_the_member_state_concerned, article_55_2_without_the_member_state_concerned_asks_for_it, the_seized_authority_that_is_the_lead_handles_the_case, another_seized_authority_needs_the_first_judgement, not_a_local_case_goes_to_the_lead, a_local_case_the_lead_takes_is_handled_under_article_60, a_local_case_the_lead_declines_goes_to_the_informing_authority, a_local_case_awaiting_the_decision_names_no_authority, an_unsure_judgement_that_decides_goes_to_a_lawyer, an_unsure_judgement_still_names_a_missing_decision, the_lead_is_the_sole_interlocutor, another_authority_is_not_the_sole_interlocutor, a_missing_interlocutor_key_is_named, an_interlocutor_question_without_a_lead_cites_article_56_6, an_empty_profile_names_the_scope_key, an_unknown_key_is_an_input_problem, a_state_outside_the_union_is_wrong_type, a_well_formed_fixture_has_no_input_problem, a_non_list_profile_is_wrong_type, the_status_projects_the_lead_outcome, the_verdict_carries_the_lead_citations, the_checklist_has_one_cited_item_per_role, what_if_the_regulation_does_not_apply]).
cp_test_fail_names([scope_does_not_apply_is_not_a_lead, article_55_2_body_is_not_a_lead, processing_not_cross_border_is_not_a_lead, no_establishment_identified_is_not_a_lead, the_lead_control_is_not_out_of_scope, article_55_2_without_the_member_state_concerned_names_no_authority, another_seized_authority_is_not_the_lead, not_a_local_case_is_not_handled_under_article_60, a_local_case_the_lead_takes_is_not_a_non_local_case, a_declined_local_case_is_not_the_lead_s, a_local_case_awaiting_the_decision_is_not_handled_yet, an_unsure_judgement_is_never_decided_crisply, an_unsure_judgement_with_a_missing_decision_is_not_referred, the_lead_is_never_not_the_sole_interlocutor, another_authority_is_never_the_sole_interlocutor, a_state_outside_the_union_names_no_lead, what_if_the_regulation_does_not_apply_is_not_a_lead]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
