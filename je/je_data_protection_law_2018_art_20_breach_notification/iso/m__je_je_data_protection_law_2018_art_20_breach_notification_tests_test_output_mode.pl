% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_checklist/2, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_subject/1, je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

expected_answer(within_period_at_72_hours, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_answer(after_period_at_73_hours, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
expected_answer(within_period_with_undue_delay, notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)]).
expected_answer(within_period_undue_delay_unsure, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - 72, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]), []).
expected_answer(late_with_justified_reasons, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
expected_answer(late_with_unjustified_reasons, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]), []).
expected_answer(not_in_writing, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]).
expected_answer(unlikely_to_result_in_risk, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_answer(risk_judgement_missing, indeterminate([breach_unlikely_to_result_in_risk]), []).
expected_answer(risk_judgement_unsure, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []).
expected_answer(not_a_personal_data_breach, not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]).
expected_answer(personal_data_breach_confirmed, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_answer(personal_data_breach_unsure, needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]), []).
expected_answer(ill_typed_party_role, input_problems([wrong_type(party_role)]), []).
expected_answer(well_typed_party_role, ineligible, [cite(je_dp_law_2018_art_20_p_1)]).
expected_answer(contradictory_risk_judgements, input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]), []).
expected_answer(negative_hours_elapsed, input_problems([wrong_type(hours_elapsed)]), []).

subject_gives_its_expected_answer(Subject) :-
    je_data_protection_law_2018_art_20_breach_notification_subject(Subject),
    expected_answer(Subject, Verdict, Citations),
    je_data_protection_law_2018_art_20_breach_notification_profile_for(Subject, Request),
    findall(Answer, decide_breach_notification_verdict(Request, Answer), Answers),
    Answers == [breach_notification_verdict_verdict(Verdict, Citations)].

test(every_subject_has_an_expected_answer) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    findall(Subject, expected_answer(Subject, _, _), ExpectedSubjects),
    Subjects == ExpectedSubjects.
test(every_subject_gives_its_expected_answer_once) :-
    findall(Subject, je_data_protection_law_2018_art_20_breach_notification_subject(Subject), Subjects),
    findall(Subject, subject_gives_its_expected_answer(Subject), Matching),
    Matching == Subjects.
test(the_checklist_reads_out_four_rows) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    findall(Items, breach_notification_verdict_checklist(Request, Items), Checklists),
    Checklists == [[item(personal_data_breach, met, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), item(risk_to_rights_and_freedoms, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_in_writing, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_timing, met, cite(je_dp_law_2018_art_20_p_1))]].
test(every_obligation_case_is_read_out_once) :-
    findall(Profile, expected_obligation(Profile, _), Profiles),
    findall(Profile, obligation_is_read_out(Profile), Matching),
    Matching == Profiles.
test(a_complete_notification_meets_all_requirements) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(missing_items_are_listed_in_order) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, false), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, false), attribute(mitigation_measures_appropriate, false), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result), Results),
    Results == [requirements_not_met([nature_of_breach, categories_and_approximate_numbers, likely_consequences])].
test(an_unsure_phases_judgement_refers) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, unsure)], Result), Results),
    Results == [needs_legal_review(open_textured(information_not_possible_to_provide_at_the_same_time, cite(je_dp_law_2018_art_20_p_4)), [inputs_relied_on([information_not_possible_to_provide_at_the_same_time - unsure])])].
test(a_complete_communication_meets_all_requirements) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(an_unsure_plain_language_judgement_refers) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, unsure), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [needs_legal_review(open_textured(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)), [inputs_relied_on([communication_made_without_undue_delay - true, communication_describes_nature_in_clear_and_plain_language - unsure])])].
test(a_false_breach_key_ends_both_content_checks) :-
    findall(First - Second, (authority_notification_content_check([attribute(personal_data_breach_occurred, false)], First), data_subject_communication_check([attribute(personal_data_breach_occurred, false)], Second)), Results),
    Results == [not_a_personal_data_breach - not_a_personal_data_breach].
test(the_own_end_is_read_out_once) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 12, 30), 23, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 1, 2), 24)].
test(the_other_reading_is_read_out_once) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 12, 30), 0, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 1, 1), 24)].
test(the_other_reading_on_a_leap_day) :-
    findall(PeriodEnd, notification_period_end_other_reading(date(2032, 2, 29), 5, _, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2032, 3, 3), 5)].
test(the_other_reading_of_the_last_hour) :-
    findall(PeriodEnd, notification_period_end_other_reading(date(2025, 12, 30), 23, _, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 1, 2), 23)].

expected_obligation([attribute(party_role, processor)], [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]).
expected_obligation([], indeterminate([party_role])).
expected_obligation([attribute(party_role, controller)], indeterminate([breach_unlikely_to_result_in_risk])).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], indeterminate([supervisory_authority_decision_on_communication])).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision)], [no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], [no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))]).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, decided_point_c_condition_met)], [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))]).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision)], indeterminate([breach_likely_to_result_in_high_risk])).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, false)], [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))]).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, true)], [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, unsure)], indeterminate([subsequent_measures_ensure_high_risk_no_longer_likely])).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, true)], [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))]).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, unsure), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], needs_legal_review(open_textured(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure])])).
expected_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, unsure)], needs_legal_review(open_textured(communication_would_involve_disproportionate_effort, cite(je_dp_law_2018_art_20_p_7_c)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, proportionate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - false, communication_would_involve_disproportionate_effort - unsure])])).
expected_obligation([attribute(personal_data_breach_occurred, false), attribute(party_role, controller)], not_a_personal_data_breach).
expected_obligation([attribute(personal_data_breach_occurred, unsure), attribute(party_role, processor)], needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])])).
expected_obligation([attribute(personal_data_breach_occurred, unsure)], indeterminate([party_role])).

obligation_is_read_out(Profile) :-
    expected_obligation(Profile, Expected),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [Expected].

cp_test_names([every_subject_has_an_expected_answer, every_subject_gives_its_expected_answer_once, the_checklist_reads_out_four_rows, every_obligation_case_is_read_out_once, a_complete_notification_meets_all_requirements, missing_items_are_listed_in_order, an_unsure_phases_judgement_refers, a_complete_communication_meets_all_requirements, an_unsure_plain_language_judgement_refers, a_false_breach_key_ends_both_content_checks, the_own_end_is_read_out_once, the_other_reading_is_read_out_once, the_other_reading_on_a_leap_day, the_other_reading_of_the_last_hour]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
