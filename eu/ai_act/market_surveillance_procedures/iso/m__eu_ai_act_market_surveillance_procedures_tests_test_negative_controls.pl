% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [market_surveillance_procedures_status_values/1]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_assess/2]).

result_of(Subject, Result) :-
    market_surveillance_procedures_assess(Subject, market_surveillance_procedures_verdict(Result, _Basis, _Citations)).

test(the_near_miss_atoms_are_verdict_atoms) :-
    market_surveillance_procedures_status_values(StatusValues),
    member(not_applicable_on_date, StatusValues),
    member(provisional_measures_required, StatusValues),
    member(measure_deemed_justified, StatusValues),
    member(no_formal_non_compliance, StatusValues).
test(risk_before_the_date_is_not_applicable) :-
    result_of(risk_before_the_general_date, not_applicable_on_date).
test(risk_on_the_date_without_reason_has_no_duty) :-
    result_of(risk_on_the_general_date_without_reason, no_duty_under_article_79).
test(risk_with_reason_needs_evaluation) :-
    result_of(risk_evaluation_required, evaluation_required).
test(risk_with_adequate_action_needs_corrective_action) :-
    result_of(risk_corrective_action, relevant_operator_must_take_corrective_action).
test(risk_without_adequate_action_needs_provisional_measures) :-
    result_of(risk_provisional_measures, provisional_measures_required).
test(classification_before_its_date_is_not_applicable) :-
    result_of(classification_before_annex_three_date, not_applicable_on_date).
test(classification_with_adequate_action_binds_the_provider) :-
    result_of(classification_provider_must_comply, provider_must_bring_the_system_into_compliance).
test(classification_without_adequate_action_applies_article_79) :-
    result_of(classification_article_79_applies, article_79_5_to_9_apply).
test(not_classified_under_6_3_has_no_duty) :-
    result_of(classification_not_classified_as_not_high_risk, no_duty_under_article_80).
test(classification_without_reason_has_no_duty) :-
    result_of(classification_without_reason, no_duty_under_article_80).
test(classification_without_finding_needs_evaluation) :-
    result_of(classification_evaluation_required, classification_evaluation_required).
test(both_grounds_name_both_paragraphs) :-
    result_of(fine_both_grounds, subject_to_fines_under_article_80_4_and_article_80_7).
test(misclassification_alone_names_paragraph_7) :-
    result_of(fine_misclassification_only, subject_to_fines_under_article_80_7).
test(late_compliance_alone_names_paragraph_4) :-
    result_of(fine_late_compliance_only, subject_to_fines_under_article_80_4).
test(no_ground_is_not_fined) :-
    result_of(fine_no_ground, not_subject_to_fines_under_article_80).
test(without_a_6_3_classification_there_is_no_fine) :-
    result_of(fine_not_classified, not_subject_to_fines_under_article_80).
test(without_a_high_risk_finding_there_is_no_fine) :-
    result_of(fine_without_high_risk_finding, not_subject_to_fines_under_article_80).
test(fines_before_the_annex_iii_date_are_not_applicable) :-
    result_of(fine_before_annex_three_date, not_applicable_on_date).
test(compliant_risk_before_the_annex_iii_date_is_not_applicable) :-
    result_of(compliant_risk_before_annex_three_date, not_applicable_on_date).
test(compliant_risk_on_the_annex_iii_date_removes_the_risk) :-
    result_of(compliant_risk_annex_three_on_its_date, relevant_operator_must_remove_the_risk).
test(annex_i_only_the_day_before_its_date_is_not_applicable) :-
    result_of(compliant_risk_annex_one_before_its_date, not_applicable_on_date).
test(annex_i_only_on_its_date_removes_the_risk) :-
    result_of(compliant_risk_annex_one_on_its_date, relevant_operator_must_remove_the_risk).
test(without_a_finding_there_is_no_article_82_duty) :-
    result_of(compliant_risk_without_finding, no_duty_under_article_82).
test(the_conforming_system_has_no_formal_non_compliance) :-
    result_of(formal_conforming_system, no_formal_non_compliance).
test(a_ce_marking_in_violation_must_be_ended) :-
    result_of(formal_ce_marking_in_violation, provider_must_end_the_non_compliance).
test(a_representative_not_required_is_no_finding) :-
    result_of(formal_representative_not_required, no_formal_non_compliance).
test(persisting_non_compliance_needs_restrictive_measures) :-
    result_of(formal_non_compliance_persists, restrictive_measures_required).
test(annex_i_only_formal_before_its_date_is_not_applicable) :-
    result_of(formal_annex_one_before_its_date, not_applicable_on_date).
test(formal_before_the_annex_iii_date_is_not_applicable) :-
    result_of(formal_before_annex_three_date, not_applicable_on_date).
test(the_day_after_the_period_end_is_deemed_justified) :-
    result_of(provisional_day_after_period_end, measure_deemed_justified).
test(on_the_period_end_the_period_is_running) :-
    result_of(provisional_on_period_end, objection_period_running).
test(an_objection_starts_the_union_safeguard_procedure) :-
    result_of(provisional_objection_raised, union_safeguard_procedure).
test(a_measure_before_the_general_date_is_not_applicable) :-
    result_of(provisional_before_the_general_date, not_applicable_on_date).
test(an_article_5_objection_period_is_thirty_days) :-
    result_of(safeguard_objection_period_article_5, thirty_days_from_receipt_of_the_notification).
test(a_general_objection_period_is_three_months) :-
    result_of(safeguard_objection_period_general, three_months_from_receipt_of_the_notification).
test(an_article_5_commission_period_is_sixty_days) :-
    result_of(safeguard_commission_period_article_5, sixty_days_from_the_notification).
test(a_general_commission_period_is_six_months) :-
    result_of(safeguard_commission_period_general, six_months_from_the_notification).
test(a_time_limit_before_the_general_date_is_not_applicable) :-
    result_of(safeguard_before_the_general_date, not_applicable_on_date).

test(risk_on_the_date_is_applicable, fail) :-
    result_of(risk_on_the_general_date_without_reason, not_applicable_on_date).
test(risk_with_reason_has_a_duty, fail) :-
    result_of(risk_evaluation_required, no_duty_under_article_79).
test(risk_with_a_finding_is_past_evaluation, fail) :-
    result_of(risk_corrective_action, evaluation_required).
test(risk_with_adequate_action_needs_no_provisional_measures, fail) :-
    result_of(risk_corrective_action, provisional_measures_required).
test(classification_on_its_date_is_applicable, fail) :-
    result_of(classification_provider_must_comply, not_applicable_on_date).
test(classification_without_adequate_action_does_not_stop_at_the_provider, fail) :-
    result_of(classification_article_79_applies, provider_must_bring_the_system_into_compliance).
test(classified_under_6_3_with_findings_has_a_duty, fail) :-
    result_of(classification_provider_must_comply, no_duty_under_article_80).
test(classification_with_finding_is_past_evaluation, fail) :-
    result_of(classification_provider_must_comply, classification_evaluation_required).
test(timely_compliance_drops_paragraph_4, fail) :-
    result_of(fine_misclassification_only, subject_to_fines_under_article_80_4_and_article_80_7).
test(no_misclassification_drops_paragraph_7, fail) :-
    result_of(fine_late_compliance_only, subject_to_fines_under_article_80_7).
test(timely_compliance_without_misclassification_is_not_fined, fail) :-
    result_of(fine_no_ground, subject_to_fines_under_article_80_4).
test(without_a_6_3_classification_both_grounds_do_not_fine, fail) :-
    result_of(fine_not_classified, subject_to_fines_under_article_80_4_and_article_80_7).
test(compliant_risk_on_the_annex_iii_date_binds, fail) :-
    result_of(compliant_risk_annex_three_on_its_date, not_applicable_on_date).
test(annex_i_only_on_its_date_is_applicable, fail) :-
    result_of(compliant_risk_annex_one_on_its_date, not_applicable_on_date).
test(without_a_finding_the_risk_need_not_be_removed, fail) :-
    result_of(compliant_risk_without_finding, relevant_operator_must_remove_the_risk).
test(a_ce_marking_in_violation_is_a_finding, fail) :-
    result_of(formal_ce_marking_in_violation, no_formal_non_compliance).
test(a_missing_ce_marking_is_a_finding, fail) :-
    result_of(formal_ce_marking_not_affixed, no_formal_non_compliance).
test(a_missing_declaration_is_a_finding, fail) :-
    result_of(formal_declaration_not_drawn_up, no_formal_non_compliance).
test(an_incorrect_declaration_is_a_finding, fail) :-
    result_of(formal_declaration_drawn_up_incorrectly, no_formal_non_compliance).
test(a_missing_registration_is_a_finding, fail) :-
    result_of(formal_registration_not_carried_out, no_formal_non_compliance).
test(a_required_representative_not_appointed_is_a_finding, fail) :-
    result_of(formal_no_authorised_representative, no_formal_non_compliance).
test(missing_technical_documentation_is_a_finding, fail) :-
    result_of(formal_technical_documentation_unavailable, no_formal_non_compliance).
test(ended_non_compliance_needs_no_restrictive_measures, fail) :-
    result_of(formal_ce_marking_not_affixed, restrictive_measures_required).
test(annex_i_only_formal_on_its_date_is_applicable, fail) :-
    result_of(formal_annex_one_on_its_date, not_applicable_on_date).
test(on_the_period_end_the_measure_is_not_yet_justified, fail) :-
    result_of(provisional_on_period_end, measure_deemed_justified).
test(no_objection_does_not_start_the_union_safeguard_procedure, fail) :-
    result_of(provisional_day_after_period_end, union_safeguard_procedure).
test(a_general_objection_period_is_not_thirty_days, fail) :-
    result_of(safeguard_objection_period_general, thirty_days_from_receipt_of_the_notification).
test(a_general_commission_period_is_not_sixty_days, fail) :-
    result_of(safeguard_commission_period_general, sixty_days_from_the_notification).

cp_test_names([the_near_miss_atoms_are_verdict_atoms, risk_before_the_date_is_not_applicable, risk_on_the_date_without_reason_has_no_duty, risk_with_reason_needs_evaluation, risk_with_adequate_action_needs_corrective_action, risk_without_adequate_action_needs_provisional_measures, classification_before_its_date_is_not_applicable, classification_with_adequate_action_binds_the_provider, classification_without_adequate_action_applies_article_79, not_classified_under_6_3_has_no_duty, classification_without_reason_has_no_duty, classification_without_finding_needs_evaluation, both_grounds_name_both_paragraphs, misclassification_alone_names_paragraph_7, late_compliance_alone_names_paragraph_4, no_ground_is_not_fined, without_a_6_3_classification_there_is_no_fine, without_a_high_risk_finding_there_is_no_fine, fines_before_the_annex_iii_date_are_not_applicable, compliant_risk_before_the_annex_iii_date_is_not_applicable, compliant_risk_on_the_annex_iii_date_removes_the_risk, annex_i_only_the_day_before_its_date_is_not_applicable, annex_i_only_on_its_date_removes_the_risk, without_a_finding_there_is_no_article_82_duty, the_conforming_system_has_no_formal_non_compliance, a_ce_marking_in_violation_must_be_ended, a_representative_not_required_is_no_finding, persisting_non_compliance_needs_restrictive_measures, annex_i_only_formal_before_its_date_is_not_applicable, formal_before_the_annex_iii_date_is_not_applicable, the_day_after_the_period_end_is_deemed_justified, on_the_period_end_the_period_is_running, an_objection_starts_the_union_safeguard_procedure, a_measure_before_the_general_date_is_not_applicable, an_article_5_objection_period_is_thirty_days, a_general_objection_period_is_three_months, an_article_5_commission_period_is_sixty_days, a_general_commission_period_is_six_months, a_time_limit_before_the_general_date_is_not_applicable]).
cp_test_fail_names([risk_on_the_date_is_applicable, risk_with_reason_has_a_duty, risk_with_a_finding_is_past_evaluation, risk_with_adequate_action_needs_no_provisional_measures, classification_on_its_date_is_applicable, classification_without_adequate_action_does_not_stop_at_the_provider, classified_under_6_3_with_findings_has_a_duty, classification_with_finding_is_past_evaluation, timely_compliance_drops_paragraph_4, no_misclassification_drops_paragraph_7, timely_compliance_without_misclassification_is_not_fined, without_a_6_3_classification_both_grounds_do_not_fine, compliant_risk_on_the_annex_iii_date_binds, annex_i_only_on_its_date_is_applicable, without_a_finding_the_risk_need_not_be_removed, a_ce_marking_in_violation_is_a_finding, a_missing_ce_marking_is_a_finding, a_missing_declaration_is_a_finding, an_incorrect_declaration_is_a_finding, a_missing_registration_is_a_finding, a_required_representative_not_appointed_is_a_finding, missing_technical_documentation_is_a_finding, ended_non_compliance_needs_no_restrictive_measures, annex_i_only_formal_on_its_date_is_applicable, on_the_period_end_the_measure_is_not_yet_justified, no_objection_does_not_start_the_union_safeguard_procedure, a_general_objection_period_is_not_thirty_days, a_general_commission_period_is_not_sixty_days]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
