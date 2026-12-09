% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, provenance/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_what_if/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).

expected_verdict(notification_at_72_hours, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_verdict(notification_at_73_hours_without_reasons, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
expected_verdict(late_notification_with_justified_reasons, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
expected_verdict(late_notification_with_unjustified_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]), []).
expected_verdict(notification_not_in_writing, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]).
expected_verdict(notification_unduly_delayed_within_72_hours, notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)]).
expected_verdict(prompt_written_notification, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_verdict(breach_judged_likely_to_result_in_risk_form_unknown, indeterminate([notification_made_in_writing]), []).
expected_verdict(incident_not_a_personal_data_breach, not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]).
expected_verdict(incident_confirmed_as_personal_data_breach, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_verdict(incident_unsure_as_personal_data_breach, needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
expected_verdict(incident_unsure_with_timing_judgement_missing, indeterminate([notification_made_without_undue_delay]), []).
expected_verdict(profile_with_no_facts, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(contradictory_risk_judgements, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]), []).
expected_verdict(processor_aware_of_breach, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(processor_unsure_of_breach, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(controller_high_risk_must_communicate, indeterminate([notification_made_in_writing]), []).
expected_verdict(controller_protection_measures_applied, indeterminate([notification_made_in_writing]), []).
expected_verdict(controller_disproportionate_effort, indeterminate([notification_made_in_writing]), []).
expected_verdict(controller_breach_not_high_risk, indeterminate([notification_made_in_writing]), []).
expected_verdict(controller_authority_required_communication, indeterminate([notification_made_in_writing]), []).
expected_verdict(controller_without_risk_judgement, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(complete_authority_notification, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(notification_missing_nature_no_phases, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(notification_missing_nature_in_phases, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(notification_missing_nature_phases_unknown, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(notification_categories_not_possible, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(notification_categories_possible_not_given, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(complete_data_subject_communication, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(communication_unduly_delayed, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_verdict(communication_plain_language_unsure, indeterminate([breach_unlikely_to_result_in_risk]), []).

subject_meets_expected_verdict(SubjectName) :-
    expected_verdict(SubjectName, Verdict, Cites),
    findall(Answer, je_data_protection_law_2018_art_20_breach_notification_assess(SubjectName, Answer), Answers),
    Answers == [breach_notification_verdict_verdict(Verdict, Cites)].

subject_has_one_answer_per_query(SubjectName) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(SubjectName, Profile),
    findall(Answer, je_data_protection_law_2018_art_20_breach_notification_assess(SubjectName, Answer), Answers),
    length(Answers, 1),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    length(Obligations, 1),
    findall(Result, authority_notification_content_check(Profile, Result), NotificationResults),
    length(NotificationResults, 1),
    findall(Result, data_subject_communication_check(Profile, Result), CommunicationResults),
    length(CommunicationResults, 1),
    findall(Problems, je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems), ProblemLists),
    length(ProblemLists, 1).

subject_has_a_checklist(SubjectName) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(SubjectName, Profile),
    breach_notification_verdict_decision_resolvable(case(Profile, 72)),
    breach_notification_verdict_checklist(case(Profile, 72), [item(_, _, cite(_))|_]).

subject_obligation(SubjectName, Obligation) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(SubjectName, Profile),
    notification_obligation(Profile, Obligation).

subject_notification_content(SubjectName, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(SubjectName, Profile),
    authority_notification_content_check(Profile, Result).

subject_communication_content(SubjectName, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(SubjectName, Profile),
    data_subject_communication_check(Profile, Result).

test(every_subject_resolves_to_its_expected_verdict) :-
    findall(SubjectName, je_data_protection_law_2018_art_20_breach_notification_subject(SubjectName), Subjects),
    length(Subjects, 31),
    maplist(subject_meets_expected_verdict, Subjects).
test(every_subject_has_exactly_one_answer_per_query) :-
    findall(SubjectName, je_data_protection_law_2018_art_20_breach_notification_subject(SubjectName), Subjects),
    maplist(subject_has_one_answer_per_query, Subjects).
test(every_subject_has_a_non_empty_cited_checklist) :-
    findall(SubjectName, je_data_protection_law_2018_art_20_breach_notification_subject(SubjectName), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(final_verdict_atoms_are_in_the_status_vocabulary) :-
    breach_notification_verdict_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues),
    member(not_a_personal_data_breach, StatusValues).
test(notification_at_72_hours_is_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_72_hours, breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)])).
test(notification_at_73_hours_without_reasons_is_unmet) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_73_hours_without_reasons, breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)])).
test(late_notification_with_justified_reasons_is_eligible) :-
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 73), eligible).
test(late_notification_with_unjustified_reasons_refers) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), _), [])).
test(notification_not_in_writing_names_the_form) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_not_in_writing, breach_notification_verdict_verdict(notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)])).
test(unduly_delayed_notification_within_72_hours_is_unmet) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_unduly_delayed_within_72_hours, breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)])).
test(prompt_written_notification_is_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(prompt_written_notification, breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)])).
test(breach_unlikely_to_result_in_risk_is_ineligible_however_late) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, Verdict, Cites), Answers),
    Answers == [ineligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(breach_likely_to_result_in_risk_asks_for_the_form) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(breach_judged_likely_to_result_in_risk_form_unknown, breach_notification_verdict_verdict(indeterminate([notification_made_in_writing]), [])).
test(an_incident_that_is_not_a_breach_has_no_duty) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_not_a_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)])).
test(a_confirmed_breach_keeps_its_answer) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_confirmed_as_personal_data_breach, breach_notification_verdict_verdict(eligible, [cite(je_dp_law_2018_art_20_p_1)])).
test(a_false_breach_key_gives_the_bare_atom_for_every_profile_query) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(incident_not_a_personal_data_breach, Profile),
    notification_obligation(Profile, not_a_personal_data_breach),
    authority_notification_content_check(Profile, not_a_personal_data_breach),
    data_subject_communication_check(Profile, not_a_personal_data_breach).
test(a_false_breach_key_with_an_input_problem_reports_the_problem) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(personal_data_breach_occurred, false), attribute(party_role, banana)], 10, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(party_role)]) - []].
test(a_processor_notifies_the_controller) :-
    findall(Obligation, subject_obligation(processor_aware_of_breach, Obligation), Obligations),
    Obligations == [[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]].
test(a_processor_unsure_of_the_breach_is_referred) :-
    findall(Obligation, subject_obligation(processor_unsure_of_breach, Obligation), Obligations),
    Obligations == [needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])])].
test(a_controller_with_a_high_risk_breach_communicates) :-
    findall(Obligation, subject_obligation(controller_high_risk_must_communicate, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(protection_measures_relieve_the_communication) :-
    findall(Obligation, subject_obligation(controller_protection_measures_applied, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]].
test(disproportionate_effort_calls_for_a_public_communication) :-
    findall(Obligation, subject_obligation(controller_disproportionate_effort, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]].
test(a_breach_not_likely_to_be_high_risk_needs_no_communication) :-
    findall(Obligation, subject_obligation(controller_breach_not_high_risk, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(a_decision_of_the_authority_governs_the_communication) :-
    findall(Obligation, subject_obligation(controller_authority_required_communication, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]].
test(a_decision_of_the_authority_governs_an_unlikely_breach_too) :-
    findall(Obligation, notification_obligation([attribute(breach_unlikely_to_result_in_risk, true), attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, required_communication)], Obligation), Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]].
test(without_a_decision_an_unlikely_breach_needs_no_communication) :-
    findall(Obligation, notification_obligation([attribute(breach_unlikely_to_result_in_risk, true), attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, no_decision)], Obligation), Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(a_controller_without_a_risk_judgement_is_asked_for_it) :-
    findall(Obligation, subject_obligation(controller_without_risk_judgement, Obligation), Obligations),
    Obligations == [indeterminate([breach_unlikely_to_result_in_risk])].
test(a_profile_without_a_role_is_asked_for_the_role) :-
    findall(Obligation, subject_obligation(profile_with_no_facts, Obligation), Obligations),
    Obligations == [indeterminate([party_role])].
test(a_complete_notification_meets_every_requirement) :-
    findall(Result, subject_notification_content(complete_authority_notification, Result), Results),
    Results == [all_requirements_met].
test(a_notification_missing_the_nature_is_unmet) :-
    findall(Result, subject_notification_content(notification_missing_nature_no_phases, Result), Results),
    Results == [requirements_not_met([nature_of_breach])].
test(a_notification_missing_the_nature_may_follow_in_phases) :-
    findall(Result, subject_notification_content(notification_missing_nature_in_phases, Result), Results),
    Results == [information_to_follow_in_phases([nature_of_breach])].
test(a_notification_missing_the_nature_asks_for_the_phases_judgement) :-
    findall(Result, subject_notification_content(notification_missing_nature_phases_unknown, Result), Results),
    Results == [indeterminate([information_not_possible_to_provide_at_the_same_time])].
test(categories_that_were_not_possible_are_not_missing) :-
    findall(Result, subject_notification_content(notification_categories_not_possible, Result), Results),
    Results == [all_requirements_met].
test(categories_that_were_possible_are_missing) :-
    findall(Result, subject_notification_content(notification_categories_possible_not_given, Result), Results),
    Results == [requirements_not_met([categories_and_approximate_numbers])].
test(a_complete_communication_meets_every_requirement) :-
    findall(Result, subject_communication_content(complete_data_subject_communication, Result), Results),
    Results == [all_requirements_met].
test(an_unduly_delayed_communication_is_unmet) :-
    findall(Result, subject_communication_content(communication_unduly_delayed, Result), Results),
    Results == [requirements_not_met([without_undue_delay])].
test(an_unsure_plain_language_judgement_refers) :-
    findall(Result, subject_communication_content(communication_plain_language_unsure, Result), Results),
    Results == [needs_legal_review(open_textured(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)), [inputs_relied_on([communication_made_without_undue_delay - true, communication_describes_nature_in_clear_and_plain_language - unsure])])].
test(the_own_end_crosses_a_month_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2025, 11, 3), 11)].
test(the_own_end_crosses_a_leap_day) :-
    findall(PeriodEnd, authority_notification_period_end(date(2032, 2, 27), 10, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2032, 3, 1), 11)].
test(the_own_end_of_hour_23_is_hour_24_across_a_year_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2026, 1, 2), 24)].
test(the_last_admissible_day_of_9999_has_an_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(9999, 12, 28), 5, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(9999, 12, 31), 6)].
test(the_day_after_it_is_refused) :-
    findall(PeriodEnd, authority_notification_period_end(date(9999, 12, 29), 5, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(hour_23_is_a_clock_hour) :-
    authority_notification_period_end(date(2025, 1, 1), 23, period_end(_, 24)).
test(hour_24_is_not_a_clock_hour) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 1, 1), 24, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_hour)])].
test(a_day_that_does_not_exist_is_refused) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 2, 29), 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(both_bad_arguments_are_reported_date_first) :-
    findall(PeriodEnd, authority_notification_period_end(tomorrow, -1, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])].
test(the_other_reading_of_hour_0_in_a_leap_year) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2032, 2, 27), 0, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2032, 2, 29), 24)].
test(the_other_reading_from_a_leap_day) :-
    findall(PeriodEnd, notification_period_end_other_reading(date(2032, 2, 29), 5, _, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2032, 3, 3), 5)].
test(the_other_reading_of_hour_0_across_a_year_end) :-
    findall(PeriodEnd, notification_period_end_other_reading(date(2025, 12, 30), 0, _, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2026, 1, 1), 24)].
test(the_other_reading_is_one_hour_before_the_own_end) :-
    notification_period_end_other_reading(date(2025, 12, 30), 23, drafters_reading(start_of_hour), period_end(date(2026, 1, 2), 23)),
    authority_notification_period_end(date(2025, 12, 30), 23, period_end(date(2026, 1, 2), 24)).
test(the_other_reading_keeps_its_label_on_bad_input) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(9999, 12, 30), 24, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])].
test(zero_hours_are_within) :-
    findall(Position - Cites, notification_position(0, Position, Cites), Answers),
    Answers == [within_72_hours - [cite(je_dp_law_2018_art_20_p_1)]].
test(seventy_two_hours_are_within) :-
    findall(Position - Cites, notification_position(72, Position, Cites), Answers),
    Answers == [within_72_hours - [cite(je_dp_law_2018_art_20_p_1)]].
test(seventy_three_hours_are_after) :-
    findall(Position - Cites, notification_position(73, Position, Cites), Answers),
    Answers == [after_72_hours - [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]].
test(negative_hours_are_wrong_type) :-
    findall(Position - Cites, notification_position(-1, Position, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(an_atom_of_hours_is_wrong_type) :-
    findall(Position - Cites, notification_position(many, Position, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(unbound_hours_are_wrong_type) :-
    findall(Position - Cites, notification_position(_, Position, Cites), Answers),
    Answers == [input_problems([wrong_type(hours_elapsed)]) - []].
test(a_well_formed_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    Problems == [].
test(duplicate_and_unknown_keys_are_reported) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(colour, red), attribute(party_role, controller), attribute(party_role, processor)], Problems),
    Problems == [duplicate_key(party_role), unknown_key(colour)].
test(a_value_outside_its_type_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_made_in_writing, unsure)], Problems),
    Problems == [wrong_type(notification_made_in_writing)].
test(a_profile_that_is_not_a_list_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(profile_problems_come_before_the_hours_problem) :-
    findall(Verdict - Cites, breach_notification_verdict([attribute(party_role, banana)], -3, Verdict, Cites), Answers),
    Answers == [input_problems([wrong_type(party_role), wrong_type(hours_elapsed)]) - []].
test(provenance_marks_a_deciding_clause) :-
    provenance(o5_referral, [cite(je_dp_law_2018_art_20_p_1)]).
test(the_original_case_lacks_the_timing_judgement) :-
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10), indeterminate([notification_made_without_undue_delay])).
test(the_what_if_with_a_prompt_notification_is_eligible) :-
    je_data_protection_law_2018_art_20_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10), notification_made_without_undue_delay, true, eligible).
test(the_what_if_with_an_undue_delay_is_unmet) :-
    je_data_protection_law_2018_art_20_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10), notification_made_without_undue_delay, false, notification_requirement_not_met(without_undue_delay)).
test(the_facade_decides_a_case) :-
    decide_breach_notification_verdict(case([attribute(breach_unlikely_to_result_in_risk, true)], 3), breach_notification_verdict_verdict(ineligible, [cite(je_dp_law_2018_art_20_p_1)])).

test(notification_at_72_hours_is_not_unmet, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_72_hours, breach_notification_verdict_verdict(notification_requirement_not_met(_), _)).
test(notification_at_73_hours_without_reasons_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_at_73_hours_without_reasons, breach_notification_verdict_verdict(eligible, _)).
test(late_notification_is_never_ineligible_on_lateness_alone, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_notification_with_unjustified_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(notification_not_in_writing_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(notification_not_in_writing, breach_notification_verdict_verdict(eligible, _)).
test(prompt_written_notification_is_not_unmet, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(prompt_written_notification, breach_notification_verdict_verdict(notification_requirement_not_met(_), _)).
test(breach_likely_to_result_in_risk_is_not_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(breach_judged_likely_to_result_in_risk_form_unknown, breach_notification_verdict_verdict(ineligible, _)).
test(a_confirmed_breach_is_not_answered_as_no_breach, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(incident_confirmed_as_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, _)).
test(without_a_decision_an_unlikely_breach_owes_no_communication, fail) :-
    notification_obligation([attribute(breach_unlikely_to_result_in_risk, true), attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, no_decision)], [_, _, communicate_to_data_subject(_)]).
test(seventy_two_hours_are_not_after, fail) :-
    notification_position(72, after_72_hours, _).
test(seventy_three_hours_are_not_within, fail) :-
    notification_position(73, within_72_hours, _).
test(provenance_needs_an_atom_clause_name, fail) :-
    provenance(42, [cite(je_dp_law_2018_art_20_p_1)]).

cp_test_names([every_subject_resolves_to_its_expected_verdict, every_subject_has_exactly_one_answer_per_query, every_subject_has_a_non_empty_cited_checklist, final_verdict_atoms_are_in_the_status_vocabulary, notification_at_72_hours_is_eligible, notification_at_73_hours_without_reasons_is_unmet, late_notification_with_justified_reasons_is_eligible, late_notification_with_unjustified_reasons_refers, notification_not_in_writing_names_the_form, unduly_delayed_notification_within_72_hours_is_unmet, prompt_written_notification_is_eligible, breach_unlikely_to_result_in_risk_is_ineligible_however_late, breach_likely_to_result_in_risk_asks_for_the_form, an_incident_that_is_not_a_breach_has_no_duty, a_confirmed_breach_keeps_its_answer, a_false_breach_key_gives_the_bare_atom_for_every_profile_query, a_false_breach_key_with_an_input_problem_reports_the_problem, a_processor_notifies_the_controller, a_processor_unsure_of_the_breach_is_referred, a_controller_with_a_high_risk_breach_communicates, protection_measures_relieve_the_communication, disproportionate_effort_calls_for_a_public_communication, a_breach_not_likely_to_be_high_risk_needs_no_communication, a_decision_of_the_authority_governs_the_communication, a_decision_of_the_authority_governs_an_unlikely_breach_too, without_a_decision_an_unlikely_breach_needs_no_communication, a_controller_without_a_risk_judgement_is_asked_for_it, a_profile_without_a_role_is_asked_for_the_role, a_complete_notification_meets_every_requirement, a_notification_missing_the_nature_is_unmet, a_notification_missing_the_nature_may_follow_in_phases, a_notification_missing_the_nature_asks_for_the_phases_judgement, categories_that_were_not_possible_are_not_missing, categories_that_were_possible_are_missing, a_complete_communication_meets_every_requirement, an_unduly_delayed_communication_is_unmet, an_unsure_plain_language_judgement_refers, the_own_end_crosses_a_month_end, the_own_end_crosses_a_leap_day, the_own_end_of_hour_23_is_hour_24_across_a_year_end, the_last_admissible_day_of_9999_has_an_end, the_day_after_it_is_refused, hour_23_is_a_clock_hour, hour_24_is_not_a_clock_hour, a_day_that_does_not_exist_is_refused, both_bad_arguments_are_reported_date_first, the_other_reading_of_hour_0_in_a_leap_year, the_other_reading_from_a_leap_day, the_other_reading_of_hour_0_across_a_year_end, the_other_reading_is_one_hour_before_the_own_end, the_other_reading_keeps_its_label_on_bad_input, zero_hours_are_within, seventy_two_hours_are_within, seventy_three_hours_are_after, negative_hours_are_wrong_type, an_atom_of_hours_is_wrong_type, unbound_hours_are_wrong_type, a_well_formed_profile_has_no_problem, duplicate_and_unknown_keys_are_reported, a_value_outside_its_type_is_wrong_type, a_profile_that_is_not_a_list_is_wrong_type, profile_problems_come_before_the_hours_problem, provenance_marks_a_deciding_clause, the_original_case_lacks_the_timing_judgement, the_what_if_with_a_prompt_notification_is_eligible, the_what_if_with_an_undue_delay_is_unmet, the_facade_decides_a_case]).
cp_test_fail_names([notification_at_72_hours_is_not_unmet, notification_at_73_hours_without_reasons_is_not_eligible, late_notification_is_never_ineligible_on_lateness_alone, notification_not_in_writing_is_not_eligible, prompt_written_notification_is_not_unmet, breach_likely_to_result_in_risk_is_not_ineligible, a_confirmed_breach_is_not_answered_as_no_breach, without_a_decision_an_unlikely_breach_owes_no_communication, seventy_two_hours_are_not_after, seventy_three_hours_are_not_within, provenance_needs_an_atom_clause_name]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
