% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [decide_market_surveillance_procedures/2, market_surveillance_procedures_status/2, market_surveillance_procedures_checklist/2, risk_procedure_status/5, classification_procedure_status/5, classification_fine_status/5, compliant_risk_procedure_status/5, provisional_measure_status/6, safeguard_time_limit/5]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_profile_for/2, market_surveillance_procedures_assess/2]).

stated(Value, attested(Value, attestation(host, recorded_at, stated_reason, none))).

result_of(Subject, Result) :-
    market_surveillance_procedures_assess(Subject, market_surveillance_procedures_verdict(Result, _Basis, _Citations)).

verdict_of(Subject, Result, Basis, Citations) :-
    market_surveillance_procedures_assess(Subject, market_surveillance_procedures_verdict(Result, Basis, Citations)).

expected_result(risk_before_the_general_date, not_applicable_on_date).
expected_result(risk_on_the_general_date_without_reason, no_duty_under_article_79).
expected_result(risk_evaluation_required, evaluation_required).
expected_result(risk_corrective_action, relevant_operator_must_take_corrective_action).
expected_result(risk_provisional_measures, provisional_measures_required).
expected_result(risk_missing_judgement, indeterminate([corrective_action_under_article_79_adequate_and_in_time])).
expected_result(risk_absent_outside_fact, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_79_2), cite(market_surveillance_authority_consideration_of_a_risk)), [resolution(cite(market_surveillance_authority_consideration_of_a_risk), not_attempted), inputs_relied_on([authority_has_sufficient_reason_to_consider_a_risk - absent, corrective_action_under_article_79_adequate_and_in_time - true])])).
expected_result(risk_unsure_judgement, needs_legal_review(open_textured(corrective_action_under_article_79_adequate_and_in_time, cite(eu_reg_2024_1689_art_79_5)), [inputs_relied_on([corrective_action_under_article_79_adequate_and_in_time - unsure])])).
expected_result(risk_unknown_key, input_problems([unknown_key(colour)])).
expected_result(risk_impossible_date, input_problems([wrong_type(assessment_date)])).
expected_result(classification_before_annex_three_date, not_applicable_on_date).
expected_result(classification_provider_must_comply, provider_must_bring_the_system_into_compliance).
expected_result(classification_article_79_applies, article_79_5_to_9_apply).
expected_result(classification_not_classified_as_not_high_risk, no_duty_under_article_80).
expected_result(classification_without_reason, no_duty_under_article_80).
expected_result(classification_evaluation_required, classification_evaluation_required).
expected_result(fine_before_annex_three_date, not_applicable_on_date).
expected_result(fine_both_grounds, subject_to_fines_under_article_80_4_and_article_80_7).
expected_result(fine_misclassification_only, subject_to_fines_under_article_80_7).
expected_result(fine_late_compliance_only, subject_to_fines_under_article_80_4).
expected_result(fine_no_ground, not_subject_to_fines_under_article_80).
expected_result(fine_not_classified, not_subject_to_fines_under_article_80).
expected_result(fine_without_high_risk_finding, not_subject_to_fines_under_article_80).
expected_result(compliant_risk_before_annex_three_date, not_applicable_on_date).
expected_result(compliant_risk_annex_three_on_its_date, relevant_operator_must_remove_the_risk).
expected_result(compliant_risk_annex_one_before_its_date, not_applicable_on_date).
expected_result(compliant_risk_annex_one_on_its_date, relevant_operator_must_remove_the_risk).
expected_result(compliant_risk_without_finding, no_duty_under_article_82).
expected_result(formal_before_annex_three_date, not_applicable_on_date).
expected_result(formal_conforming_system, no_formal_non_compliance).
expected_result(formal_ce_marking_in_violation, provider_must_end_the_non_compliance).
expected_result(formal_ce_marking_not_affixed, provider_must_end_the_non_compliance).
expected_result(formal_declaration_not_drawn_up, provider_must_end_the_non_compliance).
expected_result(formal_declaration_drawn_up_incorrectly, provider_must_end_the_non_compliance).
expected_result(formal_registration_not_carried_out, provider_must_end_the_non_compliance).
expected_result(formal_no_authorised_representative, provider_must_end_the_non_compliance).
expected_result(formal_representative_not_required, no_formal_non_compliance).
expected_result(formal_technical_documentation_unavailable, provider_must_end_the_non_compliance).
expected_result(formal_non_compliance_persists, restrictive_measures_required).
expected_result(formal_annex_one_before_its_date, not_applicable_on_date).
expected_result(formal_annex_one_on_its_date, no_formal_non_compliance).
expected_result(provisional_before_the_general_date, not_applicable_on_date).
expected_result(provisional_objection_raised, union_safeguard_procedure).
expected_result(provisional_day_after_period_end, measure_deemed_justified).
expected_result(provisional_on_period_end, objection_period_running).
expected_result(safeguard_before_the_general_date, not_applicable_on_date).
expected_result(safeguard_objection_period_article_5, thirty_days_from_receipt_of_the_notification).
expected_result(safeguard_objection_period_general, three_months_from_receipt_of_the_notification).
expected_result(safeguard_commission_period_article_5, sixty_days_from_the_notification).
expected_result(safeguard_commission_period_general, six_months_from_the_notification).
expected_result(safeguard_unknown_period, input_problems([wrong_type(period)])).

test(every_subject_gets_its_stated_result) :-
    findall(Subject - Result, expected_result(Subject, Result), Expected),
    findall(Subject - Actual, (expected_result(Subject, _), result_of(Subject, Actual)), Answered),
    Answered == Expected.
test(corrective_action_rests_on_both_outside_facts_in_order) :-
    verdict_of(risk_corrective_action, _Result, Basis, Citations),
    stated(true, Fact),
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, Fact), outside_fact(authority_found_non_compliance, Fact)],
    sort(Citations, [cite(eu_reg_2024_1689_art_79_2), cite(eu_reg_2024_1689_art_79_4)]).
test(evaluation_required_drops_the_false_finding) :-
    verdict_of(risk_evaluation_required, _Result, Basis, Citations),
    stated(true, Fact),
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, Fact)],
    sort(Citations, [cite(eu_reg_2024_1689_art_79_1), cite(eu_reg_2024_1689_art_79_2)]).
test(classification_evaluation_keeps_only_the_reason) :-
    verdict_of(classification_evaluation_required, _Result, Basis, Citations),
    stated(true, Fact),
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_the_system_high_risk, Fact)],
    Citations == [cite(eu_reg_2024_1689_art_80_1)].
test(article_79_5_to_9_cites_its_three_provisions) :-
    verdict_of(classification_article_79_applies, _Result, _Basis, Citations),
    sort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_80_2), cite(eu_reg_2024_1689_art_80_6), cite(eu_reg_2024_1689_art_79_5)], Sorted).
test(late_compliance_fine_keeps_only_the_high_risk_finding) :-
    verdict_of(fine_late_compliance_only, _Result, Basis, Citations),
    stated(true, Fact),
    Basis == [outside_fact(authority_found_the_system_high_risk, Fact)],
    Citations == [cite(eu_reg_2024_1689_art_80_4)].
test(no_fine_has_an_empty_basis_even_with_true_facts) :-
    verdict_of(fine_no_ground, _Result, Basis, Citations),
    Basis == [],
    sort(Citations, [cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_7)]).
test(deemed_justified_keeps_the_false_objection) :-
    verdict_of(provisional_day_after_period_end, _Result, Basis, Citations),
    stated(false, Fact),
    Basis == [outside_fact(objection_raised_within_the_period, Fact)],
    Citations == [cite(eu_reg_2024_1689_art_79_8)].
test(union_safeguard_procedure_cites_both_articles) :-
    verdict_of(provisional_objection_raised, _Result, _Basis, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_79_8), cite(eu_reg_2024_1689_art_81_1)]).
test(restrictive_measures_cite_all_seven_points_and_paragraph_2) :-
    verdict_of(formal_non_compliance_persists, _Result, Basis, Citations),
    Basis == [],
    length(Citations, 9).
test(not_applicable_for_annex_i_cites_point_c_ii) :-
    verdict_of(compliant_risk_annex_one_before_its_date, _Result, Basis, Citations),
    Basis == [],
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(risk_the_day_before_the_general_date) :-
    risk_procedure_status([], date(2026, 8, 1), Result, _Basis, Citations),
    Result == not_applicable_on_date,
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(classification_on_its_date_asks_for_the_classification) :-
    classification_procedure_status([], date(2027, 12, 2), Result, Basis, Citations),
    Result == indeterminate([classified_by_the_provider_as_non_high_risk_under_article_6_3]),
    Basis == [],
    Citations == [].
test(classification_the_day_before_its_date_is_settled) :-
    classification_procedure_status([], date(2027, 12, 1), Result, _Basis, _Citations),
    Result == not_applicable_on_date.
test(compliant_risk_needs_the_classification_between_the_dates) :-
    stated(true, Fact),
    compliant_risk_procedure_status([attribute(authority_found_that_the_compliant_system_presents_a_risk, Fact)], date(2028, 1, 1), Result, _Basis, _Citations),
    Result == indeterminate([high_risk_classification]).
test(compliant_risk_needs_no_classification_after_both_dates) :-
    stated(true, Fact),
    compliant_risk_procedure_status([attribute(authority_found_that_the_compliant_system_presents_a_risk, Fact)], date(2028, 8, 2), Result, Basis, _Citations),
    Result == relevant_operator_must_remove_the_risk,
    Basis == [outside_fact(authority_found_that_the_compliant_system_presents_a_risk, Fact)].
test(an_absent_compliant_finding_is_referred_on) :-
    compliant_risk_procedure_status([attribute(high_risk_classification, classified_under_annex_iii)], date(2028, 1, 1), Result, Basis, Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_82_1), cite(market_surveillance_authority_finding_of_a_risk_from_a_compliant_system)), [resolution(cite(market_surveillance_authority_finding_of_a_risk_from_a_compliant_system), not_attempted), inputs_relied_on([authority_found_that_the_compliant_system_presents_a_risk - absent])]),
    Basis == [],
    Citations == [].
test(an_absent_objection_is_referred_on) :-
    provisional_measure_status([], date(2026, 11, 30), date(2026, 12, 1), Result, _Basis, _Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_79_8), cite(objection_to_a_provisional_measure)), [resolution(cite(objection_to_a_provisional_measure), not_attempted), inputs_relied_on([objection_raised_within_the_period - absent])]).
test(an_unsure_compliance_judgement_goes_to_a_lawyer) :-
    stated(true, Fact),
    classification_fine_status([attribute(classified_by_the_provider_as_non_high_risk_under_article_6_3, true), attribute(authority_found_the_system_high_risk, Fact), attribute(brought_into_compliance_within_the_article_80_period, unsure), attribute(authority_established_misclassification_to_circumvent, Fact)], date(2028, 1, 1), Result, _Basis, _Citations),
    Result == needs_legal_review(open_textured(brought_into_compliance_within_the_article_80_period, cite(eu_reg_2024_1689_art_80_4)), [inputs_relied_on([brought_into_compliance_within_the_article_80_period - unsure])]).
test(the_article_5_ground_is_asked_for) :-
    safeguard_time_limit([], objection_period, date(2026, 9, 1), Result, Citations),
    Result == indeterminate([non_compliance_with_the_article_5_prohibition]),
    Citations == [].
test(status_projection_enumerates_one_status) :-
    market_surveillance_procedures_profile_for(risk_provisional_measures, Profile),
    findall(Status, market_surveillance_procedures_status(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), Status), Statuses),
    Statuses == [provisional_measures_required].
test(decide_enumerates_one_verdict) :-
    market_surveillance_procedures_profile_for(safeguard_commission_period_general, Profile),
    findall(Verdict, decide_market_surveillance_procedures(request(safeguard_time_limit, Profile, [commission_decision_period, date(2026, 8, 2)]), Verdict), Verdicts),
    Verdicts == [market_surveillance_procedures_verdict(six_months_from_the_notification, [], [cite(eu_reg_2024_1689_art_81_1)])].
test(the_checklist_names_the_failed_point) :-
    market_surveillance_procedures_profile_for(formal_ce_marking_not_affixed, Profile),
    market_surveillance_procedures_checklist(request(formal_non_compliance_status, Profile, [date(2028, 1, 1)]), Items),
    Items = [item(determination(formal_non_compliance_status), provider_must_end_the_non_compliance, _Citations), item(ce_marking, unmet(finding(ce_marking_state, not_affixed)), cite(eu_reg_2024_1689_art_83_1_a))|_Rest].

cp_test_names([every_subject_gets_its_stated_result, corrective_action_rests_on_both_outside_facts_in_order, evaluation_required_drops_the_false_finding, classification_evaluation_keeps_only_the_reason, article_79_5_to_9_cites_its_three_provisions, late_compliance_fine_keeps_only_the_high_risk_finding, no_fine_has_an_empty_basis_even_with_true_facts, deemed_justified_keeps_the_false_objection, union_safeguard_procedure_cites_both_articles, restrictive_measures_cite_all_seven_points_and_paragraph_2, not_applicable_for_annex_i_cites_point_c_ii, risk_the_day_before_the_general_date, classification_on_its_date_asks_for_the_classification, classification_the_day_before_its_date_is_settled, compliant_risk_needs_the_classification_between_the_dates, compliant_risk_needs_no_classification_after_both_dates, an_absent_compliant_finding_is_referred_on, an_absent_objection_is_referred_on, an_unsure_compliance_judgement_goes_to_a_lawyer, the_article_5_ground_is_asked_for, status_projection_enumerates_one_status, decide_enumerates_one_verdict, the_checklist_names_the_failed_point]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
