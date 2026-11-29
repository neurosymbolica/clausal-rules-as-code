% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, authority_notification_content_check/2, data_subject_communication_check/2, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1, provenance/2, duplicate_key/1]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_queries, [gdpr_arts33_34_breach_notification_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_subject/1, gdpr_arts33_34_breach_notification_profile_for/2, gdpr_arts33_34_breach_notification_assess/2]).

verdict_of(Subject, Status, Citations) :-
    gdpr_arts33_34_breach_notification_assess(Subject, breach_notification_verdict_verdict(Status, Citations)).

profile_of(Subject, Profile) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, notification(Profile, _)).

obligation_of(Subject, Obligation) :-
    profile_of(Subject, Profile),
    notification_obligation(Profile, Obligation).

subject_has_one_answer(Subject) :-
    findall(Result, gdpr_arts33_34_breach_notification_assess(Subject, Result), Results),
    length(Results, 1).

subject_checklist_is_not_empty(Subject) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, Case),
    breach_notification_verdict_checklist(Case, [_|_]).

subject_is_resolvable(Subject) :-
    gdpr_arts33_34_breach_notification_profile_for(Subject, Case),
    breach_notification_verdict_decision_resolvable(Case).

test(every_subject_has_exactly_one_answer) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    length(Subjects, 24),
    maplist(subject_has_one_answer, Subjects).
test(every_subject_has_a_checklist) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    maplist(subject_checklist_is_not_empty, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    maplist(subject_is_resolvable, Subjects).
test(the_final_atoms_are_in_the_status_values) :-
    breach_notification_verdict_status_values(StatusValues),
    verdict_of(on_time_at_the_last_hour, Eligible, _),
    verdict_of(unlikely_to_result_in_risk, Ineligible, _),
    member(Eligible, StatusValues),
    member(Ineligible, StatusValues).
test(the_last_hour_is_eligible) :-
    verdict_of(on_time_at_the_last_hour, Status, Citations),
    Status == eligible,
    Citations == [cite(eu_reg_2016_679_art_33_1)].
test(one_hour_late_without_reasons_is_not_met) :-
    verdict_of(late_by_one_hour, Status, Citations),
    Status == notification_requirement_not_met(reasons_for_delay),
    Citations == [cite(eu_reg_2016_679_art_33_1)].
test(zero_hours_is_eligible) :-
    verdict_of(hours_elapsed_zero, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(negative_hours_is_an_input_problem) :-
    verdict_of(hours_elapsed_negative, Status, Citations),
    Status == input_problems([wrong_type(hours_elapsed)]),
    Citations == [].
test(risk_not_ruled_out_is_eligible) :-
    verdict_of(risk_not_ruled_out, Status, _),
    Status == eligible.
test(unlikely_risk_is_ineligible) :-
    verdict_of(unlikely_to_result_in_risk, Status, Citations),
    Status == ineligible,
    Citations == [cite(eu_reg_2016_679_art_33_1)].
test(an_undue_delay_inside_the_period_is_not_met) :-
    verdict_of(unduly_delayed_within_the_period, Status, _),
    Status == notification_requirement_not_met(without_undue_delay).
test(a_missing_risk_judgement_is_named) :-
    verdict_of(risk_judgement_missing, Status, Citations),
    Status == indeterminate([breach_unlikely_to_result_in_risk]),
    Citations == [].
test(an_unsure_risk_judgement_refers) :-
    verdict_of(risk_judgement_unsure, Status, Citations),
    Status == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Citations == [].
test(late_with_justified_reasons_is_eligible) :-
    verdict_of(late_with_justified_reasons, eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(late_with_unjustified_reasons_refers) :-
    verdict_of(late_with_unjustified_reasons, Status, Citations),
    Status == needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 100, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]),
    Citations == [].
test(the_contradictory_pair_is_refused) :-
    verdict_of(contradictory_risk_judgements, Status, Citations),
    Status == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]),
    Citations == [].
test(an_unsure_high_risk_is_not_contradictory) :-
    verdict_of(unlikely_risk_beside_an_unsure_high_risk, ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(the_input_check_names_the_contradiction) :-
    profile_of(contradictory_risk_judgements, Profile),
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(the_input_check_accepts_the_control) :-
    profile_of(unlikely_risk_beside_an_unsure_high_risk, Profile),
    gdpr_arts33_34_breach_notification_input_problems(Profile, []).
test(the_contradiction_is_refused_by_the_obligation_query) :-
    profile_of(contradictory_risk_judgements, Profile),
    notification_obligation(Profile, Obligation),
    Obligation == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).
test(a_repeated_key_is_a_duplicate_key) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, processor)], Problems),
    Problems == [duplicate_key(party_role)],
    Problems = [Problem],
    Problem = duplicate_key(Key),
    duplicate_key(Key).
test(a_repeated_key_is_refused_by_the_verdict) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_unlikely_to_result_in_risk, false)], 10, Verdict, Citations),
    Verdict == input_problems([duplicate_key(breach_unlikely_to_result_in_risk)]),
    Citations == [].
test(the_duplicate_key_constructor_holds_for_a_key_atom) :-
    duplicate_key(breach_unlikely_to_result_in_risk).
test(the_provenance_constructor_holds_for_a_clause_and_citations) :-
    provenance(article_33_1_risk_threshold, [cite(eu_reg_2016_679_art_33_1)]).
test(the_provenance_constructor_holds_for_no_citations) :-
    provenance(article_33_1_risk_threshold, []).
test(an_unbound_key_is_named_as_itself) :-
    gdpr_arts33_34_breach_notification_profile_for(unbound_variable_as_key, notification(Profile, HoursElapsed)),
    Profile = [attribute(Key, _)],
    breach_notification_verdict(Profile, HoursElapsed, input_problems([unknown_key(Found)]), Citations),
    Found == Key,
    Citations == [].
test(the_point_c_substitute_duty) :-
    obligation_of(controller_high_risk_point_c, Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c))].
test(no_exemption_owes_the_communication) :-
    obligation_of(controller_high_risk_no_exemption, Obligation),
    Obligation == [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_1))].
test(the_absent_decision_is_defaulted_and_shown) :-
    obligation_of(controller_unlikely_defaulted, Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(a_stated_no_decision_is_not_shown) :-
    obligation_of(controller_unlikely_decision_stated, Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1))].
test(the_processor_notifies_the_controller) :-
    obligation_of(processor_notifies_controller, Obligation),
    Obligation == [notify_controller(cite(eu_reg_2016_679_art_33_2))].
test(a_requirement_of_the_authority_governs) :-
    obligation_of(authority_required_communication, Obligation),
    Obligation == [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4))].
test(an_absent_party_role_is_named) :-
    obligation_of(risk_not_ruled_out, Obligation),
    Obligation == indeterminate([party_role]).
test(the_obligation_has_one_answer) :-
    profile_of(controller_high_risk_point_c, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    length(Obligations, 1).
test(a_missing_contact_point_follows_in_phases) :-
    profile_of(notification_content_in_phases, Profile),
    authority_notification_content_check(Profile, Result),
    Result == information_to_follow_in_phases([contact_point]).
test(a_missing_contact_point_not_in_phases_is_not_met) :-
    profile_of(notification_content_not_in_phases, Profile),
    authority_notification_content_check(Profile, Result),
    Result == requirements_not_met([contact_point]).
test(a_communication_without_the_contact_point_is_not_met) :-
    profile_of(communication_missing_contact_point, Profile),
    data_subject_communication_check(Profile, Result),
    Result == requirements_not_met([contact_point]).
test(a_complete_communication_meets_every_requirement) :-
    profile_of(communication_complete, Profile),
    data_subject_communication_check(Profile, all_requirements_met).
test(the_deadline_crosses_a_month_end) :-
    authority_notification_deadline(date(2025, 10, 31), Deadline, Hours),
    Deadline = date(Year, Month, Day),
    Year == 2025,
    Month == 11,
    Day == 3,
    Hours == 72.
test(the_deadline_reaches_a_leap_day) :-
    authority_notification_deadline(date(2032, 2, 26), date(2032, 2, 29), 72).
test(the_deadline_keeps_the_last_day_of_the_range) :-
    authority_notification_deadline(date(9999, 12, 28), date(9999, 12, 31), 72).
test(the_deadline_refuses_one_day_later) :-
    authority_notification_deadline(date(9999, 12, 29), Deadline, Hours),
    Deadline == input_problems([wrong_type(awareness_date)]),
    Hours == 72.
test(a_day_that_does_not_exist_is_refused) :-
    authority_notification_deadline(date(2023, 2, 29), input_problems([wrong_type(awareness_date)]), 72).
test(the_period_end_at_the_last_clock_hour) :-
    authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd),
    PeriodEnd == period_end(date(2026, 1, 2), 24).
test(the_hour_after_the_last_clock_hour_is_refused) :-
    authority_notification_period_end(date(2025, 12, 30), 24, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_hour)]).
test(the_period_end_has_one_answer) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2025, 11, 3), 11)].
test(the_facade_decides_a_case) :-
    gdpr_arts33_34_breach_notification_profile_for(risk_not_ruled_out, Case),
    decide_breach_notification_verdict(Case, breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)])).
test(the_status_projection) :-
    gdpr_arts33_34_breach_notification_profile_for(unduly_delayed_within_the_period, Case),
    breach_notification_verdict_status(Case, Status),
    Status == notification_requirement_not_met(without_undue_delay).
test(the_checklist_of_a_late_case) :-
    gdpr_arts33_34_breach_notification_profile_for(late_by_one_hour, Case),
    breach_notification_verdict_checklist(Case, Items),
    Items == [item(notification_duty_arises, met, cite(eu_reg_2016_679_art_33_1)), item(notification_period, unmet(notified_after_the_period), cite(eu_reg_2016_679_art_33_1))].
test(what_if_the_risk_were_unlikely) :-
    gdpr_arts33_34_breach_notification_profile_for(risk_not_ruled_out, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, breach_unlikely_to_result_in_risk, true, Result),
    Result == breach_notification_verdict_verdict(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(what_if_the_late_reasons_were_justified) :-
    gdpr_arts33_34_breach_notification_profile_for(late_with_unjustified_reasons, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, delay_justified_by_reasons, true, Result),
    Result == breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)]).

test(one_hour_late_is_not_eligible, fail) :-
    verdict_of(late_by_one_hour, eligible, _).
test(one_hour_late_is_never_ineligible, fail) :-
    verdict_of(late_by_one_hour, ineligible, _).
test(the_last_hour_is_not_late, fail) :-
    verdict_of(on_time_at_the_last_hour, notification_requirement_not_met(_), _).
test(negative_hours_is_not_eligible, fail) :-
    verdict_of(hours_elapsed_negative, eligible, _).
test(unlikely_risk_is_not_eligible, fail) :-
    verdict_of(unlikely_to_result_in_risk, eligible, _).
test(an_undue_delay_is_not_ineligible, fail) :-
    verdict_of(unduly_delayed_within_the_period, ineligible, _).
test(late_with_unjustified_reasons_is_not_ineligible, fail) :-
    verdict_of(late_with_unjustified_reasons, ineligible, _).
test(the_duplicate_key_constructor_refuses_a_number, fail) :-
    duplicate_key(42).
test(a_single_key_is_not_a_duplicate, fail) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)], [duplicate_key(_)]).
test(the_provenance_constructor_refuses_a_non_list, fail) :-
    provenance(article_33_1_risk_threshold, cite(eu_reg_2016_679_art_33_1)).
test(the_provenance_constructor_refuses_a_compound_clause, fail) :-
    provenance(clause(one), [cite(eu_reg_2016_679_art_33_1)]).
test(the_timing_context_carries_no_provenance, fail) :-
    verdict_of(late_with_unjustified_reasons, needs_legal_review(_, Context), _),
    member(provenance(_, _), Context).
test(an_unbound_key_is_not_a_profile_problem, fail) :-
    verdict_of(unbound_variable_as_key, input_problems([wrong_type(profile)]), _).
test(the_point_c_case_does_not_owe_the_communication, fail) :-
    obligation_of(controller_high_risk_point_c, [_, _, communicate_to_data_subject(_)]).
test(the_processor_does_not_notify_the_authority, fail) :-
    obligation_of(processor_notifies_controller, [notify_supervisory_authority(_)|_]).
test(the_phased_notification_is_not_complete, fail) :-
    profile_of(notification_content_in_phases, Profile),
    authority_notification_content_check(Profile, all_requirements_met).
test(the_complete_communication_is_not_short, fail) :-
    profile_of(communication_complete, Profile),
    data_subject_communication_check(Profile, requirements_not_met(_)).

cp_test_names([every_subject_has_exactly_one_answer, every_subject_has_a_checklist, every_subject_is_resolvable, the_final_atoms_are_in_the_status_values, the_last_hour_is_eligible, one_hour_late_without_reasons_is_not_met, zero_hours_is_eligible, negative_hours_is_an_input_problem, risk_not_ruled_out_is_eligible, unlikely_risk_is_ineligible, an_undue_delay_inside_the_period_is_not_met, a_missing_risk_judgement_is_named, an_unsure_risk_judgement_refers, late_with_justified_reasons_is_eligible, late_with_unjustified_reasons_refers, the_contradictory_pair_is_refused, an_unsure_high_risk_is_not_contradictory, the_input_check_names_the_contradiction, the_input_check_accepts_the_control, the_contradiction_is_refused_by_the_obligation_query, a_repeated_key_is_a_duplicate_key, a_repeated_key_is_refused_by_the_verdict, the_duplicate_key_constructor_holds_for_a_key_atom, the_provenance_constructor_holds_for_a_clause_and_citations, the_provenance_constructor_holds_for_no_citations, an_unbound_key_is_named_as_itself, the_point_c_substitute_duty, no_exemption_owes_the_communication, the_absent_decision_is_defaulted_and_shown, a_stated_no_decision_is_not_shown, the_processor_notifies_the_controller, a_requirement_of_the_authority_governs, an_absent_party_role_is_named, the_obligation_has_one_answer, a_missing_contact_point_follows_in_phases, a_missing_contact_point_not_in_phases_is_not_met, a_communication_without_the_contact_point_is_not_met, a_complete_communication_meets_every_requirement, the_deadline_crosses_a_month_end, the_deadline_reaches_a_leap_day, the_deadline_keeps_the_last_day_of_the_range, the_deadline_refuses_one_day_later, a_day_that_does_not_exist_is_refused, the_period_end_at_the_last_clock_hour, the_hour_after_the_last_clock_hour_is_refused, the_period_end_has_one_answer, the_facade_decides_a_case, the_status_projection, the_checklist_of_a_late_case, what_if_the_risk_were_unlikely, what_if_the_late_reasons_were_justified]).
cp_test_fail_names([one_hour_late_is_not_eligible, one_hour_late_is_never_ineligible, the_last_hour_is_not_late, negative_hours_is_not_eligible, unlikely_risk_is_not_eligible, an_undue_delay_is_not_ineligible, late_with_unjustified_reasons_is_not_ineligible, the_duplicate_key_constructor_refuses_a_number, a_single_key_is_not_a_duplicate, the_provenance_constructor_refuses_a_non_list, the_provenance_constructor_refuses_a_compound_clause, the_timing_context_carries_no_provenance, an_unbound_key_is_not_a_profile_problem, the_point_c_case_does_not_owe_the_communication, the_processor_does_not_notify_the_authority, the_phased_notification_is_not_complete, the_complete_communication_is_not_short]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
