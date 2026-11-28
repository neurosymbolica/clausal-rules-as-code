% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, interlocutor_check/3, decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_status/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

one_answer(Query, Subject, Result, SortedCitations) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Found - Citations, call(Query, Profile, Found, Citations), [Result - Citations]),
    clausal_msort(Citations, SortedCitations).

test(lead_scope_does_not_apply) :-
    one_answer(lead_authority_check, lead_scope_does_not_apply, Result, Citations),
    Result == competence_result(gdpr_does_not_apply, no_authority_named),
    Citations == [].
test(lead_article_55_2) :-
    one_answer(lead_authority_check, lead_article_55_2_body, Result, Citations),
    Result == competence_result(article_55_2_applies, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_55_2)].
test(lead_not_cross_border) :-
    one_answer(lead_authority_check, lead_not_cross_border, Result, Citations),
    Result == competence_result(no_lead_processing_not_cross_border, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)].
test(lead_no_establishment) :-
    one_answer(lead_authority_check, lead_no_establishment_identified, Result, Citations),
    Result == competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_56_1)].
test(lead_in_ireland) :-
    one_answer(lead_authority_check, lead_in_ireland, Result, Citations),
    Result == competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)),
    Citations == [cite(eu_reg_2016_679_art_56_1)].
test(lead_article_55_2_ignores_the_member_state_concerned) :-
    one_answer(lead_authority_check, case_article_55_2_member_state_concerned, Result, _),
    Result == competence_result(article_55_2_applies, no_authority_named).
test(lead_empty_profile_names_the_first_key) :-
    one_answer(lead_authority_check, empty_profile, Result, Citations),
    Result == indeterminate([gdpr_applies]),
    Citations == [].
test(lead_unknown_key) :-
    one_answer(lead_authority_check, unknown_key_profile, Result, Citations),
    Result == input_problems([unknown_key(colour)]),
    Citations == [].
test(case_article_55_2_member_state_concerned) :-
    one_answer(case_handling_check, case_article_55_2_member_state_concerned, Result, Citations),
    Result == competence_result(article_55_2_applies, supervisory_authority_of(spain)),
    Citations == [cite(eu_reg_2016_679_art_55_2)].
test(case_article_55_2_member_state_concerned_missing) :-
    one_answer(case_handling_check, case_article_55_2_member_state_concerned_missing, Result, Citations),
    Result == indeterminate([member_state_concerned]),
    Citations == [].
test(case_seized_missing) :-
    one_answer(case_handling_check, lead_in_ireland, Result, _),
    Result == indeterminate([seized_authority_member_state]).
test(case_seized_is_the_lead) :-
    one_answer(case_handling_check, case_seized_authority_is_the_lead, Result, Citations),
    Result == competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)),
    Citations == [cite(eu_reg_2016_679_art_56_1)].
test(case_seized_is_another_names_the_first_judgement) :-
    one_answer(case_handling_check, case_seized_authority_is_another, Result, _),
    Result == indeterminate([subject_matter_relates_only_to_establishment_in_seized_member_state]).
test(case_not_local) :-
    one_answer(case_handling_check, case_not_a_local_case, Result, Citations),
    Result == competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)),
    Citations == [cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)].
test(case_lead_handles) :-
    one_answer(case_handling_check, case_local_handled_by_the_lead, Result, Citations),
    Result == competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)),
    Citations == [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)].
test(case_informing_handles) :-
    one_answer(case_handling_check, case_local_handled_by_the_informing_authority, Result, Citations),
    Result == competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)),
    Citations == [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)].
test(case_awaiting) :-
    one_answer(case_handling_check, case_local_awaiting_the_lead_decision, Result, Citations),
    Result == competence_result(local_case_awaiting_the_lead_decision, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)].
test(case_unsure_referred_with_pairs_in_order) :-
    one_answer(case_handling_check, case_unsure_judgement_referred, Result, Citations),
    Result == needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, processing_by_body_acting_on_article_6_1_c_or_e - false, cross_border_processing - met, main_or_single_establishment_member_state - ireland, seized_authority_member_state - france, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure, substantially_affects_data_subjects_only_in_seized_member_state - false, lead_authority_decision - decided_to_handle])]),
    Citations == [].
test(case_unsure_still_names_the_missing_decision) :-
    one_answer(case_handling_check, case_unsure_judgement_missing_decision, Result, Citations),
    Result == indeterminate([lead_authority_decision]),
    Citations == [].
test(case_second_judgement_unsure_is_referred_on_it) :-
    Profile = [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, false), attribute(substantially_affects_data_subjects_only_in_seized_member_state, unsure), attribute(lead_authority_decision, not_yet_decided)],
    findall(Result, case_handling_check(Profile, Result, []), Results),
    Results = [needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_56_2)), _)],
    Key == substantially_affects_data_subjects_only_in_seized_member_state.
test(case_one_true_judgement_makes_a_local_case_whatever_the_other) :-
    Profile = [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(substantially_affects_data_subjects_only_in_seized_member_state, true), attribute(lead_authority_decision, decided_not_to_handle)],
    findall(Result, case_handling_check(Profile, Result, _), Results),
    Results == [competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france))].
test(interlocutor_is_the_lead) :-
    one_answer(interlocutor_check, interlocutor_is_the_lead, Result, Citations),
    Result == competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)),
    Citations == [cite(eu_reg_2016_679_art_56_6)].
test(interlocutor_is_another) :-
    one_answer(interlocutor_check, interlocutor_is_another_authority, Result, Citations),
    Result == competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)),
    Citations == [cite(eu_reg_2016_679_art_56_6)].
test(interlocutor_missing) :-
    one_answer(interlocutor_check, interlocutor_member_state_missing, Result, _),
    Result == indeterminate([interlocutor_member_state]).
test(interlocutor_not_cross_border) :-
    one_answer(interlocutor_check, lead_not_cross_border, Result, Citations),
    Result == competence_result(no_lead_processing_not_cross_border, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_6)].
test(interlocutor_no_establishment) :-
    one_answer(interlocutor_check, lead_no_establishment_identified, Result, Citations),
    Result == competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_56_6)].
test(interlocutor_article_55_2) :-
    one_answer(interlocutor_check, lead_article_55_2_body, Result, Citations),
    Result == competence_result(article_55_2_applies, no_authority_named),
    Citations == [cite(eu_reg_2016_679_art_55_2)].
test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Status, gdpr_competence_and_lead_authority_status(Profile, Status), Statuses),
    Statuses == [lead_authority_of_the_main_or_single_establishment].
test(the_verdict_carries_a_citation) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(lead_authority_of_the_main_or_single_establishment, [cite(eu_reg_2016_679_art_56_1)])).
test(the_status_of_an_open_profile_is_its_status_compound) :-
    gdpr_competence_and_lead_authority_profile_for(empty_profile, Profile),
    findall(Status, gdpr_competence_and_lead_authority_status(Profile, Status), Statuses),
    Statuses == [indeterminate([gdpr_applies])].

cp_test_names([lead_scope_does_not_apply, lead_article_55_2, lead_not_cross_border, lead_no_establishment, lead_in_ireland, lead_article_55_2_ignores_the_member_state_concerned, lead_empty_profile_names_the_first_key, lead_unknown_key, case_article_55_2_member_state_concerned, case_article_55_2_member_state_concerned_missing, case_seized_missing, case_seized_is_the_lead, case_seized_is_another_names_the_first_judgement, case_not_local, case_lead_handles, case_informing_handles, case_awaiting, case_unsure_referred_with_pairs_in_order, case_unsure_still_names_the_missing_decision, case_second_judgement_unsure_is_referred_on_it, case_one_true_judgement_makes_a_local_case_whatever_the_other, interlocutor_is_the_lead, interlocutor_is_another, interlocutor_missing, interlocutor_not_cross_border, interlocutor_no_establishment, interlocutor_article_55_2, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_status_of_an_open_profile_is_its_status_compound]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
