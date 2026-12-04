% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2, je_data_protection_law_2018_art_20_breach_notification_assess/2]).

expected_outcome(within_period_at_72_hours, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_outcome(after_period_at_73_hours, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
expected_outcome(within_period_with_undue_delay, notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)]).
expected_outcome(within_period_undue_delay_unsure, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - 72, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]), []).
expected_outcome(late_with_justified_reasons, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
expected_outcome(late_with_unjustified_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]), []).
expected_outcome(not_in_writing, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]).
expected_outcome(unlikely_to_result_in_risk, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_outcome(risk_judgement_missing, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_outcome(risk_judgement_unsure, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []).
expected_outcome(not_a_personal_data_breach, not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]).
expected_outcome(personal_data_breach_confirmed, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_outcome(personal_data_breach_unsure, needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
expected_outcome(ill_typed_party_role, input_problems([wrong_type(party_role)]), []).
expected_outcome(well_typed_party_role, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_outcome(contradictory_risk_judgements, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]), []).
expected_outcome(negative_hours_elapsed, input_problems([wrong_type(hours_elapsed)]), []).

subject_outcomes(Subject, Outcomes) :-
    findall(Status - Citations, je_data_protection_law_2018_art_20_breach_notification_assess(Subject, breach_notification_verdict_verdict(Status, Citations)), Outcomes).

subject_matches_expectation(Subject) :-
    expected_outcome(Subject, Status, Citations),
    subject_outcomes(Subject, Outcomes),
    Outcomes == [Status - Citations].

test(every_subject_resolves_to_its_expected_answer) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    findall(Subject, subject_matches_expectation(Subject), MatchingSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(MatchingSubjects, SortedMatching),
    SortedSubjects == SortedMatching,
    length(Subjects, 17).
test(within_period_at_72_hours_is_eligible) :-
    subject_outcomes(within_period_at_72_hours, Outcomes),
    Outcomes == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(after_period_at_73_hours_lacks_reasons) :-
    subject_outcomes(after_period_at_73_hours, Outcomes),
    Outcomes == [notification_requirement_not_met(reasons_for_delay) - [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]].
test(within_period_with_undue_delay_is_not_met) :-
    subject_outcomes(within_period_with_undue_delay, Outcomes),
    Outcomes == [notification_requirement_not_met(without_undue_delay) - [cite(je_dp_law_2018_art_20_p_1)]].
test(within_period_undue_delay_unsure_refers_with_the_timing_context) :-
    breach_notification_verdict_status(request([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, unsure)], 72), Status),
    Status == needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - 72, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]).
test(late_with_justified_reasons_is_eligible) :-
    subject_outcomes(late_with_justified_reasons, Outcomes),
    Outcomes == [eligible - [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]].
test(not_in_writing_names_the_form) :-
    subject_outcomes(not_in_writing, Outcomes),
    Outcomes == [notification_requirement_not_met(in_writing) - [cite(je_dp_law_2018_art_20_p_1)]].
test(unlikely_to_result_in_risk_is_ineligible) :-
    subject_outcomes(unlikely_to_result_in_risk, Outcomes),
    Outcomes == [ineligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(risk_judgement_missing_is_indeterminate) :-
    subject_outcomes(risk_judgement_missing, Outcomes),
    Outcomes == [indeterminate([breach_unlikely_to_result_in_risk]) - []].
test(not_a_personal_data_breach_gives_the_bare_atom) :-
    subject_outcomes(not_a_personal_data_breach, Outcomes),
    Outcomes == [not_a_personal_data_breach - [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]].
test(a_confirmed_breach_is_eligible) :-
    subject_outcomes(personal_data_breach_confirmed, Outcomes),
    Outcomes == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(ill_typed_party_role_is_an_input_problem) :-
    subject_outcomes(ill_typed_party_role, Outcomes),
    Outcomes == [input_problems([wrong_type(party_role)]) - []].
test(well_typed_party_role_is_ineligible) :-
    subject_outcomes(well_typed_party_role, Outcomes),
    Outcomes == [ineligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(final_atoms_belong_to_the_status_values) :-
    breach_notification_verdict_status_values(StatusValues),
    breach_notification_verdict_status(request([attribute(breach_unlikely_to_result_in_risk, true)], 5), IneligibleStatus),
    member(IneligibleStatus, StatusValues),
    breach_notification_verdict_status(request([attribute(personal_data_breach_occurred, false)], 5), BreachStatus),
    member(BreachStatus, StatusValues).
test(the_verdict_query_gives_one_solution) :-
    findall(Verdict - Citations, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Citations), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(a_malformed_profile_and_hours_report_both_problems) :-
    breach_notification_verdict(not_a_list, half, Verdict, Citations),
    Verdict == input_problems([wrong_type(profile), wrong_type(hours_elapsed)]),
    Citations == [].
test(a_provenance_item_follows_inputs_relied_on_in_a_context) :-
    Context = [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure]), provenance(risk_assessment_for_notification, [cite(je_dp_law_2018_art_20_p_1)])],
    last(Context, provenance(Clause, Citations)),
    Clause == risk_assessment_for_notification,
    Citations == [cite(je_dp_law_2018_art_20_p_1)].
test(checklist_and_resolvable_hold_on_every_subject) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    findall(Subject, (je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Request), breach_notification_verdict_decision_resolvable(Request), breach_notification_verdict_checklist(Request, [_|_])), Resolved),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(Resolved, SortedResolved),
    SortedSubjects == SortedResolved.
test(the_decide_predicate_wraps_the_verdict) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(not_in_writing, Request),
    decide_breach_notification_verdict(Request, breach_notification_verdict_verdict(notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)])).
test(what_if_undue_delay_turns_eligible_into_not_met) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(Request, notification_made_without_undue_delay, false, Status), Statuses),
    Statuses == [notification_requirement_not_met(without_undue_delay)].
test(what_if_a_true_breach_key_changes_nothing) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    je_data_protection_law_2018_art_20_breach_notification_what_if(Request, personal_data_breach_occurred, true, Status),
    Status == eligible.
test(what_if_a_false_breach_key_gives_the_bare_atom) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    je_data_protection_law_2018_art_20_breach_notification_what_if(Request, personal_data_breach_occurred, false, Status),
    Status == not_a_personal_data_breach.
test(the_processor_notifies_the_controller) :-
    findall(Obligation, notification_obligation([attribute(party_role, processor)], Obligation), Obligations),
    Obligations == [[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]].
test(an_absent_role_is_asked_for) :-
    findall(Obligation, notification_obligation([attribute(breach_unlikely_to_result_in_risk, false)], Obligation), Obligations),
    Obligations == [indeterminate([party_role])].
test(a_low_risk_controller_documents_only) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision)], Obligation), Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]].
test(a_decision_of_the_authority_governs) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], Obligation), Obligations),
    Obligations == [[no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]].
test(a_high_risk_controller_tells_the_data_subjects) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(protection_measures_relieve_the_communication) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, true)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]].
test(disproportionate_effort_gives_a_public_communication) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, true)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]].
test(an_absent_high_risk_judgement_is_asked_for) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision)], Obligation), Obligations),
    Obligations == [indeterminate([breach_likely_to_result_in_high_risk])].
test(an_unsure_high_risk_judgement_refers) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, unsure), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation), Obligations),
    Obligations == [needs_legal_review(open_textured(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure])])].
test(a_false_breach_key_gives_no_obligation_list) :-
    findall(Obligation, notification_obligation([attribute(personal_data_breach_occurred, false), attribute(party_role, processor)], Obligation), Obligations),
    Obligations == [not_a_personal_data_breach].
test(a_complete_notification_meets_every_requirement) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(a_notification_without_its_nature_is_not_met) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result), Results),
    Results == [requirements_not_met([nature_of_breach])].
test(missing_notification_items_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], Result),
    Result == information_to_follow_in_phases([nature_of_breach]).
test(a_complete_communication_meets_every_requirement) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(a_communication_without_a_contact_point_is_not_met) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, false), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [requirements_not_met([contact_point])].
test(an_unsure_communication_delay_refers) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, unsure), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result),
    Result == needs_legal_review(open_textured(communication_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_6_a)), [inputs_relied_on([communication_made_without_undue_delay - unsure])]).
test(the_own_end_gives_one_solution) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd), PeriodEnds),
    length(PeriodEnds, 1).
test(the_own_end_crosses_a_month_end) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(date(2025, 11, 3), 11)).
test(the_own_end_crosses_a_leap_day) :-
    authority_notification_period_end(date(2032, 2, 27), 10, period_end(date(2032, 3, 1), 11)).
test(the_own_end_of_hour_twenty_three_is_hour_twenty_four) :-
    authority_notification_period_end(date(2025, 12, 30), 23, period_end(date(2026, 1, 2), 24)).
test(the_other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2025, 10, 31), 10, drafters_reading(start_of_hour), period_end(date(2025, 11, 3), 10)).
test(the_other_reading_of_hour_zero_in_a_leap_year) :-
    notification_period_end_other_reading(date(2032, 2, 27), 0, drafters_reading(start_of_hour), period_end(date(2032, 2, 29), 24)).
test(the_other_reading_from_a_leap_day) :-
    notification_period_end_other_reading(date(2032, 2, 29), 5, drafters_reading(start_of_hour), period_end(date(2032, 3, 3), 5)).
test(the_other_reading_of_hour_zero_crosses_a_year_end) :-
    notification_period_end_other_reading(date(2025, 12, 30), 0, drafters_reading(start_of_hour), period_end(date(2026, 1, 1), 24)).
test(the_last_admitted_day_of_the_range_has_an_end) :-
    authority_notification_period_end(date(9999, 12, 28), 0, period_end(date(9999, 12, 31), 1)).
test(the_first_refused_day_of_the_range_is_wrong_type) :-
    authority_notification_period_end(date(9999, 12, 29), 0, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date)]).
test(the_other_reading_refuses_the_same_day) :-
    notification_period_end_other_reading(date(9999, 12, 31), 12, Reading, PeriodEnd),
    Reading == drafters_reading(start_of_hour),
    PeriodEnd == input_problems([wrong_type(awareness_date)]).
test(hour_twenty_three_is_admitted) :-
    notification_period_end_other_reading(date(2025, 1, 1), 23, drafters_reading(start_of_hour), period_end(date(2025, 1, 4), 23)).
test(hour_twenty_four_is_refused) :-
    authority_notification_period_end(date(2025, 1, 1), 24, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_hour)]).
test(a_non_leap_february_twenty_ninth_and_a_bad_hour_are_both_refused) :-
    authority_notification_period_end(date(2025, 2, 29), -1, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]).
test(the_schema_holds_twenty_seven_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(Keys),
    length(Keys, 27).
test(a_well_formed_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller)], Problems),
    Problems == [].
test(a_non_list_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unknown_key_is_named_as_given) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(colour, 7)], Problems),
    Problems == [unknown_key(colour)].
test(a_repeated_key_is_a_duplicate) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, controller)], Problems),
    Problems == [duplicate_key(party_role)].
test(reasons_not_given_cannot_justify_a_delay) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], Problems),
    Problems == [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])].

test(after_period_at_73_hours_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(after_period_at_73_hours, breach_notification_verdict_verdict(eligible, _)).
test(within_period_with_undue_delay_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(within_period_with_undue_delay, breach_notification_verdict_verdict(eligible, _)).
test(late_with_unjustified_reasons_is_not_eligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_with_unjustified_reasons, breach_notification_verdict_verdict(eligible, _)).
test(late_with_unjustified_reasons_is_never_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(late_with_unjustified_reasons, breach_notification_verdict_verdict(ineligible, _)).
test(the_risk_near_miss_is_not_ineligible, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(within_period_at_72_hours, breach_notification_verdict_verdict(ineligible, _)).
test(a_confirmed_breach_is_not_the_bare_atom, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_assess(personal_data_breach_confirmed, breach_notification_verdict_verdict(not_a_personal_data_breach, _)).
test(the_own_end_is_never_hour_zero, fail) :-
    authority_notification_period_end(date(2025, 12, 30), 23, period_end(_, 0)).

cp_test_names([every_subject_resolves_to_its_expected_answer, within_period_at_72_hours_is_eligible, after_period_at_73_hours_lacks_reasons, within_period_with_undue_delay_is_not_met, within_period_undue_delay_unsure_refers_with_the_timing_context, late_with_justified_reasons_is_eligible, not_in_writing_names_the_form, unlikely_to_result_in_risk_is_ineligible, risk_judgement_missing_is_indeterminate, not_a_personal_data_breach_gives_the_bare_atom, a_confirmed_breach_is_eligible, ill_typed_party_role_is_an_input_problem, well_typed_party_role_is_ineligible, final_atoms_belong_to_the_status_values, the_verdict_query_gives_one_solution, a_malformed_profile_and_hours_report_both_problems, a_provenance_item_follows_inputs_relied_on_in_a_context, checklist_and_resolvable_hold_on_every_subject, the_decide_predicate_wraps_the_verdict, what_if_undue_delay_turns_eligible_into_not_met, what_if_a_true_breach_key_changes_nothing, what_if_a_false_breach_key_gives_the_bare_atom, the_processor_notifies_the_controller, an_absent_role_is_asked_for, a_low_risk_controller_documents_only, a_decision_of_the_authority_governs, a_high_risk_controller_tells_the_data_subjects, protection_measures_relieve_the_communication, disproportionate_effort_gives_a_public_communication, an_absent_high_risk_judgement_is_asked_for, an_unsure_high_risk_judgement_refers, a_false_breach_key_gives_no_obligation_list, a_complete_notification_meets_every_requirement, a_notification_without_its_nature_is_not_met, missing_notification_items_may_follow_in_phases, a_complete_communication_meets_every_requirement, a_communication_without_a_contact_point_is_not_met, an_unsure_communication_delay_refers, the_own_end_gives_one_solution, the_own_end_crosses_a_month_end, the_own_end_crosses_a_leap_day, the_own_end_of_hour_twenty_three_is_hour_twenty_four, the_other_reading_is_one_hour_earlier, the_other_reading_of_hour_zero_in_a_leap_year, the_other_reading_from_a_leap_day, the_other_reading_of_hour_zero_crosses_a_year_end, the_last_admitted_day_of_the_range_has_an_end, the_first_refused_day_of_the_range_is_wrong_type, the_other_reading_refuses_the_same_day, hour_twenty_three_is_admitted, hour_twenty_four_is_refused, a_non_leap_february_twenty_ninth_and_a_bad_hour_are_both_refused, the_schema_holds_twenty_seven_keys, a_well_formed_profile_has_no_problem, a_non_list_is_not_a_profile, an_unknown_key_is_named_as_given, a_repeated_key_is_a_duplicate, reasons_not_given_cannot_justify_a_delay]).
cp_test_fail_names([after_period_at_73_hours_is_not_eligible, within_period_with_undue_delay_is_not_eligible, late_with_unjustified_reasons_is_not_eligible, late_with_unjustified_reasons_is_never_ineligible, the_risk_near_miss_is_not_ineligible, a_confirmed_breach_is_not_the_bare_atom, the_own_end_is_never_hour_zero]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
