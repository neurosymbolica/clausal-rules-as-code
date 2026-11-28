% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [supervision_cooperation_duties/3, mutual_assistance_request_outcome/3, joint_supervisory_action_status/3, decide_nis2_mutual_assistance_and_supervision_cooperation/2, nis2_mutual_assistance_and_supervision_cooperation_status/2, nis2_mutual_assistance_and_supervision_cooperation_checklist/2, nis2_mutual_assistance_and_supervision_cooperation_decision_resolvable/1, nis2_mutual_assistance_and_supervision_cooperation_status_values/1]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_queries, [nis2_mutual_assistance_and_supervision_cooperation_eligibility/3, nis2_mutual_assistance_and_supervision_cooperation_what_if/4, provenance/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_fixtures, [nis2_mutual_assistance_and_supervision_cooperation_subject/1, nis2_mutual_assistance_and_supervision_cooperation_profile_for/2, nis2_mutual_assistance_and_supervision_cooperation_assess/2]).

expected_answer(cross_border_with_measures, duties, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]), [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_a)]).
expected_answer(cross_border_without_measures, duties, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned]), [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1)]).
expected_answer(domestic_breach_only, duties, required([cooperate_with_data_protection_supervisory_authorities]), [cite(eu_dir_2022_2555_art_31_3)]).
expected_answer(domestic_breach_only, request, no_cross_border_situation, [cite(eu_dir_2022_2555_art_37_1)]).
expected_answer(domestic_without_breach, duties, no_cooperation_duty, [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1)]).
expected_answer(systems_limb_only, duties, required([cooperate_with_and_assist_competent_authorities_concerned]), [cite(eu_dir_2022_2555_art_37_1)]).
expected_answer(cross_border_both_limbs, duties, required([cooperate_with_and_assist_competent_authorities_concerned]), [cite(eu_dir_2022_2555_art_37_1)]).
expected_answer(breach_key_absent, duties, indeterminate([authority_addressing_incident_resulting_in_personal_data_breach]), []).
expected_answer(second_limb_absent, duties, indeterminate([entity_network_and_information_systems_located_in_other_member_state]), []).
expected_answer(measures_absent, duties, indeterminate([authority_applying_supervisory_or_enforcement_measures]), []).
expected_answer(request_not_substantiated, request, no_assistance_duty, [cite(eu_dir_2022_2555_art_37_1_c)]).
expected_answer(request_must_be_met, request, assistance_required, [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]).
expected_answer(refusal_lacks_competence_with_commission, request, refusal_permitted([other_competent_authorities_concerned, commission, enisa]), [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]).
expected_answer(refusal_security_without_commission, request, refusal_permitted([other_competent_authorities_concerned]), [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]).
expected_answer(substantiation_absent, request, indeterminate([assistance_request_substantiated]), []).
expected_answer(ground_absent, request, indeterminate([requested_assistance_not_proportionate_to_supervisory_tasks]), []).
expected_answer(unsure_substantiation_referred, request, needs_legal_review(open_textured(assistance_request_substantiated, cite(eu_dir_2022_2555_art_37_1_c)), [inputs_relied_on([entity_provides_services_in_more_than_one_member_state - true, assistance_request_substantiated - unsure, requested_authority_lacks_competence - false, requested_assistance_not_proportionate_to_supervisory_tasks - false, request_contrary_to_essential_security_interests - false])]), []).
expected_answer(unsure_proportionality_referred, request, needs_legal_review(open_textured(requested_assistance_not_proportionate_to_supervisory_tasks, cite(eu_dir_2022_2555_art_37_1)), [inputs_relied_on([entity_provides_services_in_more_than_one_member_state - true, assistance_request_substantiated - true, requested_authority_lacks_competence - false, requested_assistance_not_proportionate_to_supervisory_tasks - unsure, request_contrary_to_essential_security_interests - false, member_state_concerned_requested_commission_and_enisa_consultation - false])]), []).
expected_answer(consultation_absent_with_unsure_ground, request, indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]), []).
expected_answer(joint_action_agreed_and_appropriate, joint, joint_supervisory_action_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
expected_answer(joint_action_not_agreed, joint, joint_supervisory_action_not_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
expected_answer(joint_action_not_appropriate, joint, joint_supervisory_action_not_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
expected_answer(joint_action_appropriateness_unsure, joint, needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on([joint_supervisory_action_commonly_agreed - true, joint_supervisory_action_appropriate - unsure])]), []).
expected_answer(joint_agreement_absent, joint, indeterminate([joint_supervisory_action_commonly_agreed]), []).
expected_answer(duplicate_and_unknown_keys, duties, input_problems([duplicate_key(authority_addressing_incident_resulting_in_personal_data_breach), wrong_type(assistance_request_substantiated), unknown_key(colour)]), []).
expected_answer(duplicate_and_unknown_keys, request, input_problems([duplicate_key(authority_addressing_incident_resulting_in_personal_data_breach), wrong_type(assistance_request_substantiated), unknown_key(colour)]), []).
expected_answer(duplicate_and_unknown_keys, joint, input_problems([duplicate_key(authority_addressing_incident_resulting_in_personal_data_breach), wrong_type(assistance_request_substantiated), unknown_key(colour)]), []).
expected_answer(crisp_key_given_unsure, request, input_problems([wrong_type(requested_authority_lacks_competence)]), []).
expected_answer(not_an_attribute_list, duties, input_problems([wrong_type(profile)]), []).
expected_answer(not_an_attribute_list, joint, input_problems([wrong_type(profile)]), []).

query_answer(duties, Profile, Result, Citations) :-
    supervision_cooperation_duties(Profile, Result, Citations).
query_answer(request, Profile, Result, Citations) :-
    mutual_assistance_request_outcome(Profile, Result, Citations).
query_answer(joint, Profile, Result, Citations) :-
    joint_supervisory_action_status(Profile, Result, Citations).

expected_answer_holds(expected_answer(Subject, Query, Result, Citations)) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    findall(Found - FoundCitations, query_answer(Query, Profile, Found, FoundCitations), Answers),
    length(Answers, 1),
    Answers = [Answer - AnswerCitations],
    Answer == Result,
    sort(AnswerCitations, SortedCitations),
    sort(Citations, SortedCitations).

subject_has_expected_answer(Subject) :-
    expected_answer(Subject, _, _, _).

subject_status_is_known(Subject) :-
    nis2_mutual_assistance_and_supervision_cooperation_assess(Subject, nis2_mutual_assistance_and_supervision_cooperation_verdict(Result, _Citations)),
    functor(Result, Status, _),
    nis2_mutual_assistance_and_supervision_cooperation_status_values(StatusValues),
    member(Status, StatusValues).

item_is_cited(item(_, _, cite(CitationKey))) :-
    atom(CitationKey).

profile_of(Subject, Profile) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile).

test(every_expected_answer_holds_once) :-
    findall(expected_answer(Subject, Query, Result, Citations), expected_answer(Subject, Query, Result, Citations), Rows),
    Rows = [_|_],
    maplist(expected_answer_holds, Rows).
test(every_subject_has_an_expected_answer) :-
    findall(Subject, nis2_mutual_assistance_and_supervision_cooperation_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_has_expected_answer, Subjects).
test(every_subject_resolves_to_a_known_status) :-
    findall(Subject, nis2_mutual_assistance_and_supervision_cooperation_subject(Subject), Subjects),
    maplist(subject_status_is_known, Subjects).
test(cross_border_with_measures_has_all_three_duties) :-
    profile_of(cross_border_with_measures, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]), _).
test(cross_border_without_measures_has_two_duties) :-
    profile_of(cross_border_without_measures, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned]), _).
test(domestic_breach_only_has_the_data_protection_duty) :-
    profile_of(domestic_breach_only, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities]), [cite(eu_dir_2022_2555_art_31_3)]).
test(domestic_without_breach_has_no_duty) :-
    profile_of(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, no_cooperation_duty, _).
test(both_limbs_true_gives_one_solution) :-
    profile_of(cross_border_both_limbs, Profile),
    findall(Result, supervision_cooperation_duties(Profile, Result, _), Results),
    Results == [required([cooperate_with_and_assist_competent_authorities_concerned])].
test(breach_key_absent_is_named_first) :-
    profile_of(breach_key_absent, Profile),
    supervision_cooperation_duties(Profile, indeterminate([authority_addressing_incident_resulting_in_personal_data_breach]), []).
test(measures_absent_is_named_when_cross_border) :-
    profile_of(measures_absent, Profile),
    supervision_cooperation_duties(Profile, indeterminate([authority_applying_supervisory_or_enforcement_measures]), []).
test(domestic_request_has_no_cross_border_situation) :-
    profile_of(domestic_breach_only, Profile),
    mutual_assistance_request_outcome(Profile, no_cross_border_situation, [cite(eu_dir_2022_2555_art_37_1)]).
test(unsubstantiated_request_gives_no_assistance_duty) :-
    profile_of(request_not_substantiated, Profile),
    mutual_assistance_request_outcome(Profile, no_assistance_duty, _).
test(every_ground_false_requires_assistance) :-
    profile_of(request_must_be_met, Profile),
    mutual_assistance_request_outcome(Profile, assistance_required, _).
test(lack_of_competence_permits_refusal_after_consulting_all) :-
    profile_of(refusal_lacks_competence_with_commission, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted([other_competent_authorities_concerned, commission, enisa]), _).
test(security_ground_permits_refusal_after_consulting_authorities) :-
    profile_of(refusal_security_without_commission, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted([other_competent_authorities_concerned]), _).
test(substantiation_absent_is_named_before_a_true_ground) :-
    profile_of(substantiation_absent, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate([assistance_request_substantiated]), []).
test(first_absent_ground_is_named) :-
    profile_of(ground_absent, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate([requested_assistance_not_proportionate_to_supervisory_tasks]), []).
test(unsure_proportionality_is_referred) :-
    profile_of(unsure_proportionality_referred, Profile),
    mutual_assistance_request_outcome(Profile, needs_legal_review(open_textured(requested_assistance_not_proportionate_to_supervisory_tasks, cite(eu_dir_2022_2555_art_37_1)), _), []).
test(consultation_key_named_before_unsure_ground_is_referred) :-
    profile_of(consultation_absent_with_unsure_ground, Profile),
    mutual_assistance_request_outcome(Profile, indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]), []).
test(joint_action_agreed_and_appropriate_is_permitted) :-
    profile_of(joint_action_agreed_and_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
test(joint_action_not_agreed_is_not_permitted) :-
    profile_of(joint_action_not_agreed, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_not_permitted, _).
test(joint_action_not_appropriate_is_not_permitted) :-
    profile_of(joint_action_not_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_not_permitted, _).
test(joint_action_unsure_appropriateness_is_referred) :-
    profile_of(joint_action_appropriateness_unsure, Profile),
    joint_supervisory_action_status(Profile, needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on([joint_supervisory_action_commonly_agreed - true, joint_supervisory_action_appropriate - unsure])]), []).
test(joint_agreement_absent_is_named) :-
    profile_of(joint_agreement_absent, Profile),
    joint_supervisory_action_status(Profile, indeterminate([joint_supervisory_action_commonly_agreed]), []).
test(duplicate_wrong_type_and_unknown_in_order) :-
    profile_of(duplicate_and_unknown_keys, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [duplicate_key(authority_addressing_incident_resulting_in_personal_data_breach), wrong_type(assistance_request_substantiated), unknown_key(colour)]).
test(unsure_for_a_crisp_key_is_wrong_type) :-
    profile_of(crisp_key_given_unsure, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [wrong_type(requested_authority_lacks_competence)]).
test(unsure_for_a_judgement_key_is_no_problem) :-
    profile_of(unsure_proportionality_referred, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, []).
test(a_list_of_pairs_is_not_an_attribute_list) :-
    profile_of(not_an_attribute_list, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(_, [wrong_type(profile)]).
test(request_must_be_met_is_eligible_with_cited_checklist) :-
    profile_of(request_must_be_met, Profile),
    findall(Verdict - Checklist, nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, Verdict, Checklist), Answers),
    Answers = [eligible - [FirstItem|OtherItems]],
    maplist(item_is_cited, [FirstItem|OtherItems]).
test(refusal_near_miss_is_ineligible) :-
    profile_of(refusal_lacks_competence_with_commission, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, ineligible, [_|_]).
test(unsubstantiated_request_is_ineligible) :-
    profile_of(request_not_substantiated, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, ineligible, _).
test(unsure_judgement_is_indeterminate_not_decided) :-
    profile_of(unsure_proportionality_referred, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, indeterminate, Checklist),
    member(item(refusal_ground, unknown([requested_assistance_not_proportionate_to_supervisory_tasks]), cite(eu_dir_2022_2555_art_37_1)), Checklist).
test(substantiation_absent_is_indeterminate) :-
    profile_of(substantiation_absent, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, indeterminate, _).
test(decide_bundles_the_duties_answer) :-
    profile_of(cross_border_with_measures, Profile),
    decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, nis2_mutual_assistance_and_supervision_cooperation_verdict(required(_), [_|_])).
test(status_projection_for_no_duty) :-
    profile_of(domestic_without_breach, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_status(Profile, no_cooperation_duty).
test(status_projection_for_the_near_miss) :-
    profile_of(domestic_breach_only, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_status(Profile, required).
test(checklist_is_non_empty_and_cited) :-
    profile_of(cross_border_with_measures, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_decision_resolvable(Profile),
    nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_is_cited, [FirstItem|OtherItems]).
test(what_if_breach_flips_no_duty_to_required) :-
    profile_of(domestic_without_breach, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_what_if(Profile, authority_addressing_incident_resulting_in_personal_data_breach, true, required).
test(provenance_recognises_a_deciding_clause_with_citations) :-
    provenance(assistance_outcome, [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]).
test(provenance_recognises_an_empty_citation_list) :-
    provenance(joint_outcome, []).

test(cross_border_without_measures_lacks_the_point_a_duty, fail) :-
    profile_of(cross_border_without_measures, Profile),
    supervision_cooperation_duties(Profile, required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]), _).
test(domestic_without_breach_is_not_required, fail) :-
    profile_of(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, required(_), _).
test(every_ground_false_does_not_permit_refusal, fail) :-
    profile_of(request_must_be_met, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted(_), _).
test(lack_of_competence_does_not_require_assistance, fail) :-
    profile_of(refusal_lacks_competence_with_commission, Profile),
    mutual_assistance_request_outcome(Profile, assistance_required, _).
test(consultation_absent_is_not_referred, fail) :-
    profile_of(consultation_absent_with_unsure_ground, Profile),
    mutual_assistance_request_outcome(Profile, needs_legal_review(_, _), _).
test(joint_action_not_agreed_is_never_permitted, fail) :-
    profile_of(joint_action_not_agreed, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, _).
test(refusal_near_miss_is_not_eligible, fail) :-
    profile_of(refusal_lacks_competence_with_commission, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, eligible, _).
test(input_problems_get_no_eligibility_verdict, fail) :-
    profile_of(duplicate_and_unknown_keys, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_eligibility(Profile, _, _).
test(checklist_refused_for_input_problems, fail) :-
    profile_of(not_an_attribute_list, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, _).
test(what_if_breach_does_not_stay_no_duty, fail) :-
    profile_of(domestic_without_breach, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_what_if(Profile, authority_addressing_incident_resulting_in_personal_data_breach, true, no_cooperation_duty).
test(provenance_without_a_clause_is_rejected, fail) :-
    provenance(_, [cite(eu_dir_2022_2555_art_37_2)]).
test(provenance_with_citations_not_a_list_is_rejected, fail) :-
    provenance(joint_outcome, cite(eu_dir_2022_2555_art_37_2)).

cp_test_names([every_expected_answer_holds_once, every_subject_has_an_expected_answer, every_subject_resolves_to_a_known_status, cross_border_with_measures_has_all_three_duties, cross_border_without_measures_has_two_duties, domestic_breach_only_has_the_data_protection_duty, domestic_without_breach_has_no_duty, both_limbs_true_gives_one_solution, breach_key_absent_is_named_first, measures_absent_is_named_when_cross_border, domestic_request_has_no_cross_border_situation, unsubstantiated_request_gives_no_assistance_duty, every_ground_false_requires_assistance, lack_of_competence_permits_refusal_after_consulting_all, security_ground_permits_refusal_after_consulting_authorities, substantiation_absent_is_named_before_a_true_ground, first_absent_ground_is_named, unsure_proportionality_is_referred, consultation_key_named_before_unsure_ground_is_referred, joint_action_agreed_and_appropriate_is_permitted, joint_action_not_agreed_is_not_permitted, joint_action_not_appropriate_is_not_permitted, joint_action_unsure_appropriateness_is_referred, joint_agreement_absent_is_named, duplicate_wrong_type_and_unknown_in_order, unsure_for_a_crisp_key_is_wrong_type, unsure_for_a_judgement_key_is_no_problem, a_list_of_pairs_is_not_an_attribute_list, an_unbound_profile_is_wrong_type, request_must_be_met_is_eligible_with_cited_checklist, refusal_near_miss_is_ineligible, unsubstantiated_request_is_ineligible, unsure_judgement_is_indeterminate_not_decided, substantiation_absent_is_indeterminate, decide_bundles_the_duties_answer, status_projection_for_no_duty, status_projection_for_the_near_miss, checklist_is_non_empty_and_cited, what_if_breach_flips_no_duty_to_required, provenance_recognises_a_deciding_clause_with_citations, provenance_recognises_an_empty_citation_list]).
cp_test_fail_names([cross_border_without_measures_lacks_the_point_a_duty, domestic_without_breach_is_not_required, every_ground_false_does_not_permit_refusal, lack_of_competence_does_not_require_assistance, consultation_absent_is_not_referred, joint_action_not_agreed_is_never_permitted, refusal_near_miss_is_not_eligible, input_problems_get_no_eligibility_verdict, checklist_refused_for_input_problems, what_if_breach_does_not_stay_no_duty, provenance_without_a_clause_is_rejected, provenance_with_citations_not_a_list_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
