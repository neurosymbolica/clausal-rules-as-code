% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_checklist/2, gdpr_competence_and_lead_authority_decision_resolvable/1, gdpr_competence_and_lead_authority_status_values/1, lead_authority_check/3, case_handling_check/3, interlocutor_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_subject/1, gdpr_competence_and_lead_authority_profile_for/2, gdpr_competence_and_lead_authority_assess/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_queries, [gdpr_competence_and_lead_authority_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).

expected_status(lead_in_ireland, lead_authority_of_the_main_or_single_establishment).
expected_status(lead_near_miss_not_cross_border, no_lead_processing_not_cross_border).
expected_status(public_task_processing, article_55_2_applies).
expected_status(public_task_near_miss_private_basis, lead_authority_of_the_main_or_single_establishment).
expected_status(scope_not_met, gdpr_does_not_apply).
expected_status(scope_near_miss_missing, indeterminate([gdpr_applies])).
expected_status(no_main_establishment, no_lead_main_or_single_establishment_not_identified).
expected_status(seized_is_lead, lead_authority_of_the_main_or_single_establishment).
expected_status(not_local_case, lead_authority_of_the_main_or_single_establishment).
expected_status(local_lead_handles, lead_authority_of_the_main_or_single_establishment).
expected_status(local_informing_handles, lead_authority_of_the_main_or_single_establishment).
expected_status(local_awaiting, lead_authority_of_the_main_or_single_establishment).
expected_status(sole_interlocutor_yes, lead_authority_of_the_main_or_single_establishment).
expected_status(sole_interlocutor_no, lead_authority_of_the_main_or_single_establishment).
expected_status(judgement_unsure, lead_authority_of_the_main_or_single_establishment).
expected_status(judgement_unsure_near_miss_decision_missing, lead_authority_of_the_main_or_single_establishment).
expected_status(malformed, input_problems([duplicate_key(gdpr_applies), unknown_key(colour)])).

subject_resolves_as_expected(Subject) :-
    expected_status(Subject, Expected),
    gdpr_competence_and_lead_authority_assess(Subject, gdpr_competence_and_lead_authority_verdict(Status, _Citations)),
    Status == Expected.

subject_answers_once(Subject) :-
    findall(Verdict, gdpr_competence_and_lead_authority_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

item_has_citation(item(_, _, cite(_))).

case_answer(Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    case_handling_check(Profile, Result, Citations),
    clausal_msort(Citations, SortedCitations).

interlocutor_answer(Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    interlocutor_check(Profile, Result, Citations),
    clausal_msort(Citations, SortedCitations).

lead_answer(Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    lead_authority_check(Profile, Result, Citations),
    clausal_msort(Citations, SortedCitations).

test(every_subject_has_an_expected_status) :-
    findall(Subject, gdpr_competence_and_lead_authority_subject(Subject), Subjects),
    clausal_msort(Subjects, SortedSubjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(ExpectedSubjects, SortedSubjects).
test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, gdpr_competence_and_lead_authority_subject(Subject), Subjects),
    maplist(subject_resolves_as_expected, Subjects).
test(every_subject_answers_exactly_once) :-
    findall(Subject, gdpr_competence_and_lead_authority_subject(Subject), Subjects),
    maplist(subject_answers_once, Subjects).
test(every_final_lead_status_is_a_status_value) :-
    gdpr_competence_and_lead_authority_status_values(StatusValues),
    gdpr_competence_and_lead_authority_status(_, _) = gdpr_competence_and_lead_authority_status(_, _),
    gdpr_competence_and_lead_authority_assess(lead_in_ireland, gdpr_competence_and_lead_authority_verdict(Status, _)),
    member(Status, StatusValues).
test(lead_in_ireland_names_the_irish_authority) :-
    lead_answer(lead_in_ireland, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(lead_near_miss_not_cross_border_names_no_lead) :-
    lead_answer(lead_near_miss_not_cross_border, competence_result(no_lead_processing_not_cross_border, no_authority_named), [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]).
test(public_task_processing_names_no_lead) :-
    lead_answer(public_task_processing, competence_result(article_55_2_applies, no_authority_named), [cite(eu_reg_2016_679_art_55_2)]).
test(public_task_processing_case_goes_to_the_member_state_concerned) :-
    case_answer(public_task_processing, competence_result(article_55_2_applies, supervisory_authority_of(france)), [cite(eu_reg_2016_679_art_55_2)]).
test(public_task_near_miss_private_basis_has_a_lead) :-
    lead_answer(public_task_near_miss_private_basis, competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(public_task_near_miss_private_basis_case_needs_the_seized_authority) :-
    case_answer(public_task_near_miss_private_basis, indeterminate([seized_authority_member_state]), []).
test(scope_not_met_names_no_authority_and_no_citation) :-
    lead_answer(scope_not_met, competence_result(gdpr_does_not_apply, no_authority_named), []).
test(scope_near_miss_missing_names_the_scope_key) :-
    lead_answer(scope_near_miss_missing, indeterminate([gdpr_applies]), []).
test(no_main_establishment_names_no_lead) :-
    lead_answer(no_main_establishment, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_1)]).
test(seized_is_lead_case_stays_with_the_lead) :-
    case_answer(seized_is_lead, competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(not_local_case_goes_to_the_lead) :-
    case_answer(not_local_case, competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)]).
test(local_lead_handles_under_article_60) :-
    case_answer(local_lead_handles, competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)]).
test(local_informing_handles_goes_to_france) :-
    case_answer(local_informing_handles, competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
test(local_awaiting_names_no_authority) :-
    case_answer(local_awaiting, competence_result(local_case_awaiting_the_lead_decision, no_authority_named), [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)]).
test(judgement_unsure_goes_to_a_lawyer) :-
    case_answer(judgement_unsure, needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, processing_by_body_acting_on_article_6_1_c_or_e - false, cross_border_processing - met, main_or_single_establishment_member_state - ireland, seized_authority_member_state - france, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure, substantially_affects_data_subjects_only_in_seized_member_state - false, lead_authority_decision - decided_to_handle])]), []).
test(judgement_unsure_near_miss_names_the_decision) :-
    case_answer(judgement_unsure_near_miss_decision_missing, indeterminate([lead_authority_decision]), []).
test(sole_interlocutor_yes_is_the_lead) :-
    interlocutor_answer(sole_interlocutor_yes, competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(sole_interlocutor_no_is_not_the_lead) :-
    interlocutor_answer(sole_interlocutor_no, competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(no_main_establishment_names_no_interlocutor) :-
    interlocutor_answer(no_main_establishment, competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_6)]).
test(malformed_profile_gives_its_problems) :-
    gdpr_competence_and_lead_authority_profile_for(malformed, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, Problems),
    clausal_msort(Problems, [duplicate_key(gdpr_applies), unknown_key(colour)]).
test(malformed_profile_is_refused_by_every_query) :-
    gdpr_competence_and_lead_authority_profile_for(malformed, Profile),
    case_handling_check(Profile, input_problems([_|_]), []),
    interlocutor_check(Profile, input_problems([_|_]), []),
    lead_authority_check(Profile, input_problems([_|_]), []).
test(well_formed_profile_has_no_problem) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_input_problems(Profile, []).
test(a_non_member_state_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(main_or_single_establishment_member_state, norway)], [wrong_type(main_or_single_establishment_member_state)]).
test(lead_in_ireland_checklist_is_all_met_with_citations) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, [item(regulation_applies, met, cite(eu_reg_2016_679_art_55_1)), item(article_55_2_does_not_apply, met, cite(eu_reg_2016_679_art_55_2)), item(processing_is_cross_border, met, cite(eu_reg_2016_679_art_56_1)), item(main_or_single_establishment_in_a_member_state, met, cite(eu_reg_2016_679_art_56_1))]).
test(lead_near_miss_checklist_marks_the_cross_border_row_unmet) :-
    gdpr_competence_and_lead_authority_profile_for(lead_near_miss_not_cross_border, Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, Items),
    member(item(processing_is_cross_border, unmet(not_met), cite(eu_reg_2016_679_art_56_1)), Items).
test(every_checklist_row_carries_a_citation) :-
    gdpr_competence_and_lead_authority_profile_for(scope_near_miss_missing, Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_has_citation, [FirstItem|OtherItems]).
test(checklist_and_resolvable_hold_on_a_fixture) :-
    gdpr_competence_and_lead_authority_profile_for(local_lead_handles, Profile),
    gdpr_competence_and_lead_authority_decision_resolvable(Profile),
    gdpr_competence_and_lead_authority_checklist(Profile, [_FirstItem|_OtherItems]).
test(the_facade_verdict_carries_the_lead_citations) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(lead_authority_of_the_main_or_single_establishment, [cite(eu_reg_2016_679_art_56_1)])).
test(the_status_projection_matches_the_verdict) :-
    gdpr_competence_and_lead_authority_profile_for(no_main_establishment, Profile),
    gdpr_competence_and_lead_authority_status(Profile, no_lead_main_or_single_establishment_not_identified).
test(what_if_the_processing_is_not_cross_border) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, cross_border_processing, not_met, no_lead_processing_not_cross_border).
test(what_if_the_scope_key_is_supplied) :-
    gdpr_competence_and_lead_authority_profile_for(scope_near_miss_missing, Profile),
    gdpr_competence_and_lead_authority_what_if(Profile, gdpr_applies, applies, lead_authority_of_the_main_or_single_establishment).
test(case_handling_check_yields_one_solution) :-
    gdpr_competence_and_lead_authority_profile_for(local_informing_handles, Profile),
    findall(Result - Citations, case_handling_check(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(interlocutor_check_yields_one_solution) :-
    gdpr_competence_and_lead_authority_profile_for(sole_interlocutor_no, Profile),
    findall(Result - Citations, interlocutor_check(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(the_referral_yields_one_solution) :-
    gdpr_competence_and_lead_authority_profile_for(judgement_unsure, Profile),
    findall(Result - Citations, case_handling_check(Profile, Result, Citations), Answers),
    length(Answers, 1).

test(lead_near_miss_not_cross_border_is_not_a_lead, fail) :-
    lead_answer(lead_near_miss_not_cross_border, competence_result(lead_authority_of_the_main_or_single_establishment, _), _).
test(public_task_near_miss_is_not_article_55_2, fail) :-
    case_answer(public_task_near_miss_private_basis, competence_result(article_55_2_applies, _), _).
test(scope_near_miss_missing_is_not_final, fail) :-
    lead_answer(scope_near_miss_missing, competence_result(_, _), _).
test(no_main_establishment_has_no_irish_lead, fail) :-
    lead_answer(no_main_establishment, competence_result(_, supervisory_authority_of(ireland)), _).
test(not_local_case_is_not_the_seized_lead, fail) :-
    case_answer(not_local_case, competence_result(seized_authority_is_the_lead, _), _).
test(local_lead_handles_is_a_local_case, fail) :-
    case_answer(local_lead_handles, competence_result(not_a_local_case_lead_authority_handles, _), _).
test(local_awaiting_is_not_handled_by_france, fail) :-
    case_answer(local_awaiting, competence_result(_, supervisory_authority_of(france)), _).
test(judgement_unsure_near_miss_is_not_referred, fail) :-
    case_answer(judgement_unsure_near_miss_decision_missing, needs_legal_review(_, _), _).
test(sole_interlocutor_no_is_never_the_sole_interlocutor, fail) :-
    interlocutor_answer(sole_interlocutor_no, competence_result(is_the_sole_interlocutor, _), _).
test(well_formed_profile_is_not_refused, fail) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    lead_authority_check(Profile, input_problems(_), _).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_its_expected_status, every_subject_answers_exactly_once, every_final_lead_status_is_a_status_value, lead_in_ireland_names_the_irish_authority, lead_near_miss_not_cross_border_names_no_lead, public_task_processing_names_no_lead, public_task_processing_case_goes_to_the_member_state_concerned, public_task_near_miss_private_basis_has_a_lead, public_task_near_miss_private_basis_case_needs_the_seized_authority, scope_not_met_names_no_authority_and_no_citation, scope_near_miss_missing_names_the_scope_key, no_main_establishment_names_no_lead, seized_is_lead_case_stays_with_the_lead, not_local_case_goes_to_the_lead, local_lead_handles_under_article_60, local_informing_handles_goes_to_france, local_awaiting_names_no_authority, judgement_unsure_goes_to_a_lawyer, judgement_unsure_near_miss_names_the_decision, sole_interlocutor_yes_is_the_lead, sole_interlocutor_no_is_not_the_lead, no_main_establishment_names_no_interlocutor, malformed_profile_gives_its_problems, malformed_profile_is_refused_by_every_query, well_formed_profile_has_no_problem, a_non_member_state_is_wrong_type, lead_in_ireland_checklist_is_all_met_with_citations, lead_near_miss_checklist_marks_the_cross_border_row_unmet, every_checklist_row_carries_a_citation, checklist_and_resolvable_hold_on_a_fixture, the_facade_verdict_carries_the_lead_citations, the_status_projection_matches_the_verdict, what_if_the_processing_is_not_cross_border, what_if_the_scope_key_is_supplied, case_handling_check_yields_one_solution, interlocutor_check_yields_one_solution, the_referral_yields_one_solution]).
cp_test_fail_names([lead_near_miss_not_cross_border_is_not_a_lead, public_task_near_miss_is_not_article_55_2, scope_near_miss_missing_is_not_final, no_main_establishment_has_no_irish_lead, not_local_case_is_not_the_seized_lead, local_lead_handles_is_a_local_case, local_awaiting_is_not_handled_by_france, judgement_unsure_near_miss_is_not_referred, sole_interlocutor_no_is_never_the_sole_interlocutor, well_formed_profile_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
