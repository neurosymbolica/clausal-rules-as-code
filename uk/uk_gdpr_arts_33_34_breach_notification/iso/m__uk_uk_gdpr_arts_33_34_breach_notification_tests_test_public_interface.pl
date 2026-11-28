% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_kernel, [uk_gdpr_arts_33_34_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_queries, [uk_gdpr_arts_33_34_breach_notification_what_if/4, uk_gdpr_arts_33_34_breach_notification_profile_keys/1]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_fixtures, [uk_gdpr_arts_33_34_breach_notification_subject/1, uk_gdpr_arts_33_34_breach_notification_profile_for/2, uk_gdpr_arts_33_34_breach_notification_assess/2]).

subject_profile(Subject, Profile) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Profile - _HoursElapsed).

subject_assessments(Subject, Results) :-
    findall(Result, uk_gdpr_arts_33_34_breach_notification_assess(Subject, Result), Results).

subject_obligations(Subject, Obligations) :-
    subject_profile(Subject, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations).

each_subject_has_one_assessment([]).
each_subject_has_one_assessment([Subject|Subjects]) :-
    subject_assessments(Subject, [_Result]),
    each_subject_has_one_assessment(Subjects).

each_subject_has_a_checklist([]).
each_subject_has_a_checklist([Subject|Subjects]) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(Subject, Request),
    breach_notification_verdict_decision_resolvable(Request),
    breach_notification_verdict_checklist(Request, [_FirstItem|_OtherItems]),
    each_subject_has_a_checklist(Subjects).

test(every_subject_has_exactly_one_assessment) :-
    findall(Subject, uk_gdpr_arts_33_34_breach_notification_subject(Subject), Subjects),
    length(Subjects, 27),
    each_subject_has_one_assessment(Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, uk_gdpr_arts_33_34_breach_notification_subject(Subject), Subjects),
    each_subject_has_a_checklist(Subjects).
test(the_final_verdict_atoms_are_the_status_values) :-
    breach_notification_verdict_status_values(StatusValues),
    StatusValues == [eligible, ineligible].
test(seventy_two_hours_is_in_time) :-
    subject_assessments(in_time_at_the_seventy_two_hour_boundary, Results),
    Results == [breach_notification_verdict_verdict(eligible, [cite(uk_gdpr_art_33_1)])].
test(seventy_three_hours_without_reasons_is_not_met) :-
    subject_assessments(one_hour_past_the_boundary_without_reasons, Results),
    Results == [breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(uk_gdpr_art_33_1)])].
test(the_checklist_window_flips_at_seventy_three_hours) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, InTimeRequest),
    uk_gdpr_arts_33_34_breach_notification_profile_for(one_hour_past_the_boundary_without_reasons, LateRequest),
    breach_notification_verdict_checklist(InTimeRequest, [item(notification_period, InTimeWindow, _)|_]),
    breach_notification_verdict_checklist(LateRequest, [item(notification_period, LateWindow, _)|_]),
    InTimeWindow == within_period,
    LateWindow == after_period.
test(late_with_justifying_reasons_is_eligible) :-
    subject_assessments(late_with_justifying_reasons, Results),
    Results == [breach_notification_verdict_verdict(eligible, [cite(uk_gdpr_art_33_1)])].
test(late_with_unjustifying_reasons_refers_with_the_timing_context) :-
    subject_assessments(late_with_unjustifying_reasons, Results),
    Results == [breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]), [])].
test(unduly_delayed_inside_the_period_is_not_met) :-
    subject_assessments(unduly_delayed_inside_the_period, Results),
    Results == [breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), [cite(uk_gdpr_art_33_1)])].
test(promptly_notified_inside_the_period_is_eligible) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(promptly_notified_inside_the_period, Request),
    breach_notification_verdict_status(Request, Status),
    Status == eligible.
test(risk_unlikely_is_ineligible_however_late) :-
    subject_assessments(risk_unlikely_however_late, Results),
    Results == [breach_notification_verdict_verdict(ineligible, [cite(uk_gdpr_art_33_1)])].
test(risk_not_unlikely_late_without_reasons_is_not_met) :-
    subject_assessments(risk_not_unlikely_late_without_reasons, Results),
    Results == [breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(uk_gdpr_art_33_1)])].
test(a_missing_risk_judgement_is_named) :-
    subject_assessments(risk_judgement_missing, Results),
    Results == [breach_notification_verdict_verdict(indeterminate([breach_unlikely_to_result_in_risk]), [])].
test(an_unsure_risk_judgement_refers) :-
    subject_assessments(risk_judgement_unsure, Results),
    Results == [breach_notification_verdict_verdict(needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), [])].
test(contradictory_risk_judgements_are_refused) :-
    subject_assessments(contradictory_risk_judgements, Results),
    Results == [breach_notification_verdict_verdict(input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]), [])].
test(contradictory_risk_judgements_are_refused_by_the_obligation) :-
    subject_obligations(contradictory_risk_judgements, Obligations),
    Obligations == [input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])].
test(consistent_risk_judgements_are_ineligible) :-
    subject_assessments(consistent_risk_judgements, Results),
    Results == [breach_notification_verdict_verdict(ineligible, [cite(uk_gdpr_art_33_1)])].
test(contradictory_reasons_are_refused) :-
    subject_assessments(contradictory_reasons_for_delay, Results),
    Results == [breach_notification_verdict_verdict(input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]), [])].
test(the_input_check_query_reports_the_contradiction) :-
    subject_profile(contradictory_reasons_for_delay, Profile),
    findall(Problems, uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems), Answers),
    Answers == [[contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]].
test(the_input_check_query_passes_a_good_profile) :-
    subject_profile(late_with_justifying_reasons, Profile),
    uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems),
    Problems == [].
test(negative_hours_are_wrong_type) :-
    subject_assessments(negative_hours_elapsed, Results),
    Results == [breach_notification_verdict_verdict(input_problems([wrong_type(hours_elapsed)]), [])].
test(zero_hours_are_in_time) :-
    subject_assessments(zero_hours_elapsed, Results),
    Results == [breach_notification_verdict_verdict(eligible, [cite(uk_gdpr_art_33_1)])].
test(the_scored_verdict_query_has_one_answer) :-
    subject_profile(zero_hours_elapsed, Profile),
    findall(Verdict - Citations, breach_notification_verdict(Profile, 0, Verdict, Citations), Answers),
    Answers == [eligible - [cite(uk_gdpr_art_33_1)]].
test(a_repeated_key_is_a_duplicate_key_problem) :-
    findall(Problems, uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, processor)], Problems), Answers),
    Answers == [[duplicate_key(party_role)]],
    Answers = [[duplicate_key(Key)]],
    Key == party_role.
test(a_repeated_key_is_refused_by_the_obligation) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(party_role, controller)], Obligation), Obligations),
    Obligations == [input_problems([duplicate_key(party_role)])].
test(a_repeated_key_is_refused_by_the_verdict) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_unlikely_to_result_in_risk, true)], 10, Verdict, Citations),
    Verdict == input_problems([duplicate_key(breach_unlikely_to_result_in_risk)]),
    Citations == [].
test(the_provenance_term_destructures_as_a_context_item) :-
    Context = [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure]), provenance(o5_referral, [cite(uk_gdpr_art_33_1)])],
    Context = [_, provenance(Clause, Citations)],
    Clause == o5_referral,
    Citations == [cite(uk_gdpr_art_33_1)].
test(the_timing_context_is_inputs_relied_on_only) :-
    subject_assessments(late_with_unjustifying_reasons, [breach_notification_verdict_verdict(needs_legal_review(_, Context), _)]),
    Context = [inputs_relied_on(_)].
test(the_processor_notifies_the_controller) :-
    subject_obligations(processor_notifies_the_controller, Obligations),
    Obligations == [[notify_controller(cite(uk_gdpr_art_33_2))]].
test(a_missing_party_role_is_named) :-
    subject_obligations(party_role_missing, Obligations),
    Obligations == [indeterminate([party_role])].
test(high_risk_communication_defaulted) :-
    subject_obligations(high_risk_communication_defaulted, Obligations),
    Obligations == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(high_risk_communication_with_a_stated_no_decision_shows_no_default) :-
    subject_obligations(high_risk_communication_no_decision_stated, Obligations),
    Obligations == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_1))]].
test(encryption_relieves_the_communication) :-
    subject_obligations(encryption_applied_to_affected_data, Obligations),
    Obligations == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_3)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(disproportionate_effort_gives_a_public_communication) :-
    subject_obligations(disproportionate_effort_public_communication, Obligations),
    Obligations == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), public_communication_or_similar_measure(cite(uk_gdpr_art_34_3_c)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(no_high_risk_needs_no_communication) :-
    subject_obligations(high_risk_not_likely, Obligations),
    Obligations == [[notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(a_requirement_of_the_commission_governs) :-
    subject_obligations(commission_required_communication, Obligations),
    Obligations == [[no_notification_required(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_4))]].
test(without_a_decision_an_unlikely_risk_needs_no_communication) :-
    subject_obligations(risk_unlikely_however_late, Obligations),
    Obligations == [[no_notification_required(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(the_commission_verdict_is_still_ineligible) :-
    subject_assessments(commission_required_communication, Results),
    Results == [breach_notification_verdict_verdict(ineligible, [cite(uk_gdpr_art_33_1)])].
test(a_complete_notification_meets_every_requirement) :-
    subject_profile(content_complete, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results),
    Results == [all_requirements_met].
test(a_notification_gap_may_follow_in_phases) :-
    subject_profile(notification_gap_to_follow_in_phases, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results),
    Results == [information_to_follow_in_phases([nature_of_breach])].
test(a_notification_gap_not_in_phases_is_not_met) :-
    subject_profile(notification_gap_not_in_phases, Profile),
    findall(Result, authority_notification_content_check(Profile, Result), Results),
    Results == [requirements_not_met([nature_of_breach])].
test(a_complete_communication_meets_every_requirement) :-
    subject_profile(content_complete, Profile),
    findall(Result, data_subject_communication_check(Profile, Result), Results),
    Results == [all_requirements_met].
test(a_late_communication_is_not_met) :-
    subject_profile(communication_unduly_delayed, Profile),
    findall(Result, data_subject_communication_check(Profile, Result), Results),
    Results == [requirements_not_met([without_undue_delay])].
test(the_profile_key_schema_has_twenty_five_keys) :-
    uk_gdpr_arts_33_34_breach_notification_profile_keys(Keys),
    length(Keys, 25).
test(what_if_one_hour_more_crosses_the_boundary) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, hours_elapsed, 73, Status),
    Status == notification_requirement_not_met(reasons_for_delay).
test(what_if_the_reasons_justify_the_delay) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(late_with_unjustifying_reasons, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, delay_justified_by_reasons, true, Status),
    Status == eligible.
test(the_facade_decides_the_request) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(risk_unlikely_however_late, Request),
    decide_breach_notification_verdict(Request, Verdict),
    Verdict == breach_notification_verdict_verdict(ineligible, [cite(uk_gdpr_art_33_1)]).

test(seventy_two_hours_is_not_the_reasons_route, fail) :-
    uk_gdpr_arts_33_34_breach_notification_assess(in_time_at_the_seventy_two_hour_boundary, breach_notification_verdict_verdict(notification_requirement_not_met(_), _)).
test(seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    uk_gdpr_arts_33_34_breach_notification_assess(one_hour_past_the_boundary_without_reasons, breach_notification_verdict_verdict(eligible, _)).
test(late_is_never_ineligible_on_lateness_alone, fail) :-
    uk_gdpr_arts_33_34_breach_notification_assess(late_with_unjustifying_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(risk_not_unlikely_is_not_ineligible, fail) :-
    uk_gdpr_arts_33_34_breach_notification_assess(risk_not_unlikely_late_without_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(a_single_key_is_not_a_duplicate, fail) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, controller)], [duplicate_key(party_role)]).
test(the_timing_context_carries_no_provenance, fail) :-
    subject_assessments(late_with_unjustifying_reasons, [breach_notification_verdict_verdict(needs_legal_review(_, Context), _)]),
    member(provenance(_, _), Context).
test(a_late_communication_is_not_all_met, fail) :-
    subject_profile(communication_unduly_delayed, Profile),
    data_subject_communication_check(Profile, all_requirements_met).

cp_test_names([every_subject_has_exactly_one_assessment, every_subject_has_a_non_empty_checklist, the_final_verdict_atoms_are_the_status_values, seventy_two_hours_is_in_time, seventy_three_hours_without_reasons_is_not_met, the_checklist_window_flips_at_seventy_three_hours, late_with_justifying_reasons_is_eligible, late_with_unjustifying_reasons_refers_with_the_timing_context, unduly_delayed_inside_the_period_is_not_met, promptly_notified_inside_the_period_is_eligible, risk_unlikely_is_ineligible_however_late, risk_not_unlikely_late_without_reasons_is_not_met, a_missing_risk_judgement_is_named, an_unsure_risk_judgement_refers, contradictory_risk_judgements_are_refused, contradictory_risk_judgements_are_refused_by_the_obligation, consistent_risk_judgements_are_ineligible, contradictory_reasons_are_refused, the_input_check_query_reports_the_contradiction, the_input_check_query_passes_a_good_profile, negative_hours_are_wrong_type, zero_hours_are_in_time, the_scored_verdict_query_has_one_answer, a_repeated_key_is_a_duplicate_key_problem, a_repeated_key_is_refused_by_the_obligation, a_repeated_key_is_refused_by_the_verdict, the_provenance_term_destructures_as_a_context_item, the_timing_context_is_inputs_relied_on_only, the_processor_notifies_the_controller, a_missing_party_role_is_named, high_risk_communication_defaulted, high_risk_communication_with_a_stated_no_decision_shows_no_default, encryption_relieves_the_communication, disproportionate_effort_gives_a_public_communication, no_high_risk_needs_no_communication, a_requirement_of_the_commission_governs, without_a_decision_an_unlikely_risk_needs_no_communication, the_commission_verdict_is_still_ineligible, a_complete_notification_meets_every_requirement, a_notification_gap_may_follow_in_phases, a_notification_gap_not_in_phases_is_not_met, a_complete_communication_meets_every_requirement, a_late_communication_is_not_met, the_profile_key_schema_has_twenty_five_keys, what_if_one_hour_more_crosses_the_boundary, what_if_the_reasons_justify_the_delay, the_facade_decides_the_request]).
cp_test_fail_names([seventy_two_hours_is_not_the_reasons_route, seventy_three_hours_without_reasons_is_not_eligible, late_is_never_ineligible_on_lateness_alone, risk_not_unlikely_is_not_ineligible, a_single_key_is_not_a_duplicate, the_timing_context_carries_no_provenance, a_late_communication_is_not_all_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
