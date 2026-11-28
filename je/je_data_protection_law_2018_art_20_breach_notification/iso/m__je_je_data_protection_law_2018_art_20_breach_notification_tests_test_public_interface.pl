% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [provenance/2]).

verdicts_of(Subject, Verdicts) :-
    findall(Verdict, je_data_protection_law_2018_art_20_breach_notification_assess(Subject, Verdict), Verdicts).

obligations_of(Subject, Obligations) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations).

notification_results_of(Subject, Results) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results).

communication_results_of(Subject, Results) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    findall(Result, data_subject_communication_check(Profile, Result), Results).

problems_of(Subject, Problems) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Profile),
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems).

exactly_one(Count) :-
    Count =:= 1.

test(at_72_hours_the_notification_is_eligible) :-
    verdicts_of(verdict_in_time_at_72_hours, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)])].
test(at_73_hours_the_reasons_are_asked_for) :-
    verdicts_of(verdict_late_at_73_hours_reasons_not_stated, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(indeterminate([notification_accompanied_by_reasons_for_delay]), [])].
test(late_without_reasons_is_not_met) :-
    verdicts_of(verdict_late_without_reasons, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)])].
test(late_with_justified_reasons_is_eligible) :-
    verdicts_of(verdict_late_with_justified_reasons, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)])].
test(late_with_unjustified_reasons_refers_with_timing_context) :-
    verdicts_of(verdict_late_with_unjustified_reasons, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]), [])].
test(unlikely_risk_is_ineligible_however_late) :-
    verdicts_of(verdict_unlikely_risk_however_late, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(ineligible, [cite(je_dp_law_2018_art_20_p_1)])].
test(a_missing_risk_judgement_is_asked_for) :-
    verdicts_of(verdict_risk_judgement_missing, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(indeterminate([breach_unlikely_to_result_in_risk]), [])].
test(an_unsure_risk_judgement_refers) :-
    verdicts_of(verdict_risk_unsure, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), [])].
test(not_in_writing_is_not_met) :-
    verdicts_of(verdict_not_in_writing, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)])].
test(writing_not_stated_is_asked_for) :-
    verdicts_of(verdict_writing_not_stated, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(indeterminate([notification_made_in_writing]), [])].
test(unduly_delayed_within_72_hours_is_not_met) :-
    verdicts_of(verdict_unduly_delayed_within_72_hours, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)])].
test(undue_delay_unsure_refers_with_timing_context) :-
    verdicts_of(verdict_undue_delay_unsure, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - 10, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]), [])].
test(negative_hours_are_wrong_type) :-
    verdicts_of(verdict_negative_hours, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(input_problems([wrong_type(hours_elapsed)]), [])].
test(the_contract_verdict_query_answers_once) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    findall(Verdict - Citations, breach_notification_verdict(Profile, 72, Verdict, Citations), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(the_status_projection) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_unlikely_risk_however_late, Profile),
    breach_notification_verdict_status(request(Profile, 500), Status),
    Status == ineligible.
test(the_decision_term) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_not_in_writing, Profile),
    decide_breach_notification_verdict(request(Profile, 10), Decision),
    Decision == breach_notification_verdict_verdict(notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]).
test(the_eligible_status_is_in_the_vocabulary) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(verdict_in_time_at_72_hours, breach_notification_verdict_verdict(Status, _Citations)),
    breach_notification_verdict_status_values(StatusValues),
    member(Status, StatusValues).
test(the_checklist_rows_of_a_timely_notification) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    breach_notification_verdict_decision_resolvable(request(Profile, 72)),
    breach_notification_verdict_checklist(request(Profile, 72), Items),
    Items == [item(notification_duty_arises, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_in_writing, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_timing, met, cite(je_dp_law_2018_art_20_p_1))].
test(the_checklist_of_a_late_notification_is_not_empty) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_justified_reasons, Profile),
    breach_notification_verdict_checklist(request(Profile, 73), [_FirstItem|_OtherItems]).
test(provenance_accepts_a_clause_atom_and_a_citation_list) :-
    provenance(verdict_by_form, [cite(je_dp_law_2018_art_20_p_1)]).
test(provenance_accepts_an_empty_citation_list) :-
    provenance(verdict_by_risk, []).
test(the_risk_pair_is_contradictory) :-
    problems_of(input_contradictory_risk, Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(the_risk_pair_is_refused_by_every_query) :-
    verdicts_of(input_contradictory_risk, Verdicts),
    Verdicts == [breach_notification_verdict_verdict(input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]), [])],
    communication_results_of(input_contradictory_risk, Results),
    Results == [input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])].
test(the_reasons_pair_is_contradictory) :-
    problems_of(input_contradictory_reasons, Problems),
    Problems == [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])].
test(a_repeated_key_is_a_duplicate) :-
    obligations_of(input_duplicate_key, Obligations),
    Obligations == [input_problems([duplicate_key(party_role)])].
test(a_key_outside_the_contract_is_unknown) :-
    problems_of(input_unknown_key, Problems),
    Problems == [unknown_key(breach_severity)].
test(an_unbound_key_is_unknown_as_given) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(input_unbound_key, Profile),
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    Profile = [attribute(Key, _)],
    Problems = [unknown_key(Named)],
    Named == Key.
test(a_non_list_is_not_a_profile) :-
    notification_results_of(input_not_a_list, Results),
    Results == [input_problems([wrong_type(profile)])].
test(an_unsure_crisp_key_is_wrong_type) :-
    problems_of(input_wrong_type, Problems),
    Problems == [wrong_type(notification_made_in_writing)].
test(a_well_formed_profile_has_no_problem) :-
    problems_of(verdict_in_time_at_72_hours, Problems),
    Problems == [].
test(a_processor_notifies_the_controller) :-
    obligations_of(obligation_processor, Obligations),
    Obligations == [[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]].
test(a_missing_party_role_is_asked_for) :-
    obligations_of(obligation_party_role_missing, Obligations),
    Obligations == [indeterminate([party_role])].
test(a_missing_decision_of_the_authority_is_asked_for) :-
    obligations_of(obligation_authority_decision_missing, Obligations),
    Obligations == [indeterminate([supervisory_authority_decision_on_communication])].
test(a_missing_high_risk_judgement_is_asked_for) :-
    obligations_of(obligation_high_risk_not_stated, Obligations),
    Obligations == [indeterminate([breach_likely_to_result_in_high_risk])].
test(a_high_risk_is_communicated_to_the_data_subjects) :-
    obligations_of(obligation_communicate_to_data_subjects, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(no_high_risk_needs_no_communication) :-
    obligations_of(obligation_no_high_risk, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(protection_measures_relieve_the_communication) :-
    obligations_of(obligation_protection_measures_applied, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]].
test(subsequent_measures_relieve_the_communication) :-
    obligations_of(obligation_subsequent_measures, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]].
test(disproportionate_effort_calls_for_a_public_communication) :-
    obligations_of(obligation_disproportionate_effort, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]].
test(an_unsure_high_risk_refers) :-
    obligations_of(obligation_high_risk_unsure, Obligations),
    Obligations == [needs_legal_review(open_textured(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure])])].
test(an_unsure_condition_refers) :-
    obligations_of(obligation_condition_unsure, Obligations),
    Obligations == [needs_legal_review(open_textured(subsequent_measures_ensure_high_risk_no_longer_likely, cite(je_dp_law_2018_art_20_p_7_b)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, proportionate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - unsure])])].
test(an_unlikely_risk_needs_no_notification) :-
    obligations_of(obligation_unlikely_risk, Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(a_requirement_of_the_authority_governs) :-
    obligations_of(obligation_authority_required_communication, Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]].
test(the_authority_decided_point_a) :-
    obligations_of(obligation_authority_point_a, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_8))]].
test(the_authority_decided_point_b) :-
    obligations_of(obligation_authority_point_b, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_8))]].
test(the_authority_decided_point_c) :-
    obligations_of(obligation_authority_point_c, Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))]].
test(a_complete_notification_meets_every_requirement) :-
    notification_results_of(notification_content_all_given, Results),
    Results == [all_requirements_met].
test(a_missing_nature_not_phased_is_not_met) :-
    notification_results_of(notification_content_nature_missing_not_phased, Results),
    Results == [requirements_not_met([nature_of_breach])].
test(a_missing_nature_may_follow_in_phases) :-
    notification_results_of(notification_content_nature_missing_in_phases, Results),
    Results == [information_to_follow_in_phases([nature_of_breach])].
test(the_phases_judgement_is_asked_for) :-
    notification_results_of(notification_content_phases_not_stated, Results),
    Results == [indeterminate([information_not_possible_to_provide_at_the_same_time])].
test(categories_that_were_not_possible_are_not_missing) :-
    notification_results_of(notification_content_categories_not_possible, Results),
    Results == [all_requirements_met].
test(categories_that_were_possible_are_missing) :-
    notification_results_of(notification_content_categories_possible_omitted, Results),
    Results == [requirements_not_met([categories_and_approximate_numbers])].
test(an_unsure_where_possible_refers) :-
    notification_results_of(notification_content_categories_possible_unsure, Results),
    Results == [needs_legal_review(open_textured(categories_and_approximate_numbers_possible, cite(je_dp_law_2018_art_20_p_3_a)), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])])].
test(an_empty_notification_names_the_first_key) :-
    notification_results_of(notification_content_nothing_stated, Results),
    Results == [indeterminate([notification_describes_nature_of_breach])].
test(a_complete_communication_meets_every_requirement) :-
    communication_results_of(communication_content_all_given, Results),
    Results == [all_requirements_met].
test(an_unduly_delayed_communication_is_not_met) :-
    communication_results_of(communication_content_unduly_delayed, Results),
    Results == [requirements_not_met([without_undue_delay])].
test(mitigation_that_was_not_appropriate_is_not_missing) :-
    communication_results_of(communication_content_mitigation_not_appropriate, Results),
    Results == [all_requirements_met].
test(mitigation_that_was_appropriate_is_missing) :-
    communication_results_of(communication_content_mitigation_omitted, Results),
    Results == [requirements_not_met([mitigation_measures])].
test(an_unsure_plain_language_refers) :-
    communication_results_of(communication_content_language_unsure, Results),
    Results == [needs_legal_review(open_textured(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)), [inputs_relied_on([mitigation_measures_appropriate - false, communication_made_without_undue_delay - true, communication_describes_nature_in_clear_and_plain_language - unsure])])].
test(the_mitigation_judgement_is_asked_for) :-
    communication_results_of(communication_content_mitigation_judgement_not_stated, Results),
    Results == [indeterminate([mitigation_measures_appropriate])].
test(every_subject_has_exactly_one_verdict) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), verdicts_of(Subject, Verdicts), length(Verdicts, Count)), Counts),
    Counts = [_|_],
    maplist(exactly_one, Counts).
test(every_subject_has_exactly_one_obligation_answer) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), obligations_of(Subject, Obligations), length(Obligations, Count)), Counts),
    Counts = [_|_],
    maplist(exactly_one, Counts).
test(every_subject_has_exactly_one_notification_result) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), notification_results_of(Subject, Results), length(Results, Count)), Counts),
    Counts = [_|_],
    maplist(exactly_one, Counts).
test(every_subject_has_exactly_one_communication_result) :-
    findall(Count, (je_data_protection_law_2018_art_20_breach_notification_subject(Subject), communication_results_of(Subject, Results), length(Results, Count)), Counts),
    Counts = [_|_],
    maplist(exactly_one, Counts).

test(at_72_hours_the_notification_is_not_short_of_reasons, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(verdict_in_time_at_72_hours, breach_notification_verdict_verdict(indeterminate(_), _)).
test(at_73_hours_the_same_notification_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(verdict_late_at_73_hours_reasons_not_stated, breach_notification_verdict_verdict(eligible, _)).
test(late_is_never_ineligible_on_lateness_alone, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(verdict_late_with_unjustified_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(a_missing_risk_judgement_is_not_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(verdict_risk_judgement_missing, breach_notification_verdict_verdict(ineligible, _)).
test(unduly_delayed_within_72_hours_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(verdict_unduly_delayed_within_72_hours, breach_notification_verdict_verdict(eligible, _)).
test(provenance_refuses_a_clause_that_is_not_an_atom, fail) :-
    provenance(clause(verdict_by_form), [cite(je_dp_law_2018_art_20_p_1)]).
test(provenance_refuses_citations_that_are_not_a_list, fail) :-
    provenance(verdict_by_form, cite(je_dp_law_2018_art_20_p_1)).
test(a_processor_has_no_communication_duty, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(obligation_processor, Profile),
    notification_obligation(Profile, [_, _, _]).

cp_test_names([at_72_hours_the_notification_is_eligible, at_73_hours_the_reasons_are_asked_for, late_without_reasons_is_not_met, late_with_justified_reasons_is_eligible, late_with_unjustified_reasons_refers_with_timing_context, unlikely_risk_is_ineligible_however_late, a_missing_risk_judgement_is_asked_for, an_unsure_risk_judgement_refers, not_in_writing_is_not_met, writing_not_stated_is_asked_for, unduly_delayed_within_72_hours_is_not_met, undue_delay_unsure_refers_with_timing_context, negative_hours_are_wrong_type, the_contract_verdict_query_answers_once, the_status_projection, the_decision_term, the_eligible_status_is_in_the_vocabulary, the_checklist_rows_of_a_timely_notification, the_checklist_of_a_late_notification_is_not_empty, provenance_accepts_a_clause_atom_and_a_citation_list, provenance_accepts_an_empty_citation_list, the_risk_pair_is_contradictory, the_risk_pair_is_refused_by_every_query, the_reasons_pair_is_contradictory, a_repeated_key_is_a_duplicate, a_key_outside_the_contract_is_unknown, an_unbound_key_is_unknown_as_given, a_non_list_is_not_a_profile, an_unsure_crisp_key_is_wrong_type, a_well_formed_profile_has_no_problem, a_processor_notifies_the_controller, a_missing_party_role_is_asked_for, a_missing_decision_of_the_authority_is_asked_for, a_missing_high_risk_judgement_is_asked_for, a_high_risk_is_communicated_to_the_data_subjects, no_high_risk_needs_no_communication, protection_measures_relieve_the_communication, subsequent_measures_relieve_the_communication, disproportionate_effort_calls_for_a_public_communication, an_unsure_high_risk_refers, an_unsure_condition_refers, an_unlikely_risk_needs_no_notification, a_requirement_of_the_authority_governs, the_authority_decided_point_a, the_authority_decided_point_b, the_authority_decided_point_c, a_complete_notification_meets_every_requirement, a_missing_nature_not_phased_is_not_met, a_missing_nature_may_follow_in_phases, the_phases_judgement_is_asked_for, categories_that_were_not_possible_are_not_missing, categories_that_were_possible_are_missing, an_unsure_where_possible_refers, an_empty_notification_names_the_first_key, a_complete_communication_meets_every_requirement, an_unduly_delayed_communication_is_not_met, mitigation_that_was_not_appropriate_is_not_missing, mitigation_that_was_appropriate_is_missing, an_unsure_plain_language_refers, the_mitigation_judgement_is_asked_for, every_subject_has_exactly_one_verdict, every_subject_has_exactly_one_obligation_answer, every_subject_has_exactly_one_notification_result, every_subject_has_exactly_one_communication_result]).
cp_test_fail_names([at_72_hours_the_notification_is_not_short_of_reasons, at_73_hours_the_same_notification_is_not_eligible, late_is_never_ineligible_on_lateness_alone, a_missing_risk_judgement_is_not_ineligible, unduly_delayed_within_72_hours_is_not_eligible, provenance_refuses_a_clause_that_is_not_an_atom, provenance_refuses_citations_that_are_not_a_list, a_processor_has_no_communication_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
