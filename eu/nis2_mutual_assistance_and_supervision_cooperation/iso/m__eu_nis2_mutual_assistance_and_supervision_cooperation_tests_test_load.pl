% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_citations, [citation/2, implements/1]).

test(the_duties_result_builds_and_destructures) :-
    Result = required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]),
    Result = required(Duties),
    length(Duties, 3),
    Duties = [FirstDuty|_],
    FirstDuty == cooperate_with_data_protection_supervisory_authorities.
test(the_refusal_result_builds_and_destructures) :-
    Result = refusal_permitted([other_competent_authorities_concerned, commission, enisa]),
    Result = refusal_permitted(Consultees),
    Consultees == [other_competent_authorities_concerned, commission, enisa].
test(the_referral_status_builds_and_destructures) :-
    Status = needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on([joint_supervisory_action_commonly_agreed - true, joint_supervisory_action_appropriate - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == joint_supervisory_action_appropriate,
    CitationKey == eu_dir_2022_2555_art_37_2,
    Pairs == [joint_supervisory_action_commonly_agreed - true, joint_supervisory_action_appropriate - unsure].
test(the_indeterminate_status_holds_one_key) :-
    Status = indeterminate([assistance_request_substantiated]),
    Status = indeterminate([MissingKey]),
    MissingKey == assistance_request_substantiated.
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = nis2_mutual_assistance_and_supervision_cooperation_verdict(assistance_required, [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]),
    Verdict = nis2_mutual_assistance_and_supervision_cooperation_verdict(Status, Citations),
    Status == assistance_required,
    Citations == [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)].
test(the_final_answer_atoms_are_distinct) :-
    Atoms = [no_cooperation_duty, no_cross_border_situation, no_assistance_duty, assistance_required, joint_supervisory_action_permitted, joint_supervisory_action_not_permitted],
    sort(Atoms, Sorted),
    length(Sorted, 6).
test(the_joint_action_answers_differ) :-
    dif(joint_supervisory_action_permitted, joint_supervisory_action_not_permitted).
test(the_assistance_answers_differ) :-
    dif(assistance_required, no_assistance_duty).
test(the_duty_atoms_are_distinct) :-
    Duties = [cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact],
    sort(Duties, Sorted),
    length(Sorted, 3).
test(the_consultee_atoms_are_distinct) :-
    dif(other_competent_authorities_concerned, commission),
    dif(commission, enisa),
    dif(other_competent_authorities_concerned, enisa).
test(the_mutual_assistance_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_37_1, _Record).
test(the_joint_action_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_37_2, Record),
    Record = [label - _, ref - _, verbatim - _].
test(every_result_citation_is_implemented) :-
    implements(eu_dir_2022_2555_art_31_3),
    implements(eu_dir_2022_2555_art_37_1),
    implements(eu_dir_2022_2555_art_37_1_a),
    implements(eu_dir_2022_2555_art_37_1_c),
    implements(eu_dir_2022_2555_art_37_2).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, nis2_mutual_assistance_and_supervision_cooperation_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(assistance_request_substantiated, unsure), attribute(requested_authority_lacks_competence, false)], Problems),
    Problems == [].
test(a_non_list_is_not_a_profile) :-
    findall(Problems, nis2_mutual_assistance_and_supervision_cooperation_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(unsure_is_wrong_type_for_a_crisp_key) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(requested_authority_lacks_competence, unsure)], Problems),
    Problems == [wrong_type(requested_authority_lacks_competence)].
test(a_repeated_key_is_a_duplicate_only) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_commonly_agreed, true), attribute(joint_supervisory_action_commonly_agreed, maybe)], Problems),
    Problems == [duplicate_key(joint_supervisory_action_commonly_agreed)].
test(an_unknown_key_follows_the_contract_problems) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(stray_key, 7), attribute(authority_applying_supervisory_or_enforcement_measures, 1)], Problems),
    Problems == [wrong_type(authority_applying_supervisory_or_enforcement_measures), unknown_key(stray_key)].

test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(unsure_is_not_a_problem_for_a_judgement_key, fail) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems([attribute(joint_supervisory_action_appropriate, unsure)], [wrong_type(joint_supervisory_action_appropriate)]).

cp_test_names([the_duties_result_builds_and_destructures, the_refusal_result_builds_and_destructures, the_referral_status_builds_and_destructures, the_indeterminate_status_holds_one_key, the_verdict_term_carries_status_and_citations, the_final_answer_atoms_are_distinct, the_joint_action_answers_differ, the_assistance_answers_differ, the_duty_atoms_are_distinct, the_consultee_atoms_are_distinct, the_mutual_assistance_citation_is_recorded, the_joint_action_citation_is_recorded, every_result_citation_is_implemented, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_non_list_is_not_a_profile, unsure_is_wrong_type_for_a_crisp_key, a_repeated_key_is_a_duplicate_only, an_unknown_key_follows_the_contract_problems]).
cp_test_fail_names([the_placeholder_citation_is_gone, unsure_is_not_a_problem_for_a_judgement_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
