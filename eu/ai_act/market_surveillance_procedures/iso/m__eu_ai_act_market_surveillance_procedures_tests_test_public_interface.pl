% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [decide_market_surveillance_procedures/2, market_surveillance_procedures_status/2, market_surveillance_procedures_checklist/2, market_surveillance_procedures_decision_resolvable/1, market_surveillance_procedures_status_values/1, classification_procedure_status/5, compliant_risk_procedure_status/5, risk_procedure_status/5]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_subject/1, market_surveillance_procedures_profile_for/2, market_surveillance_procedures_assess/2]).

expected_status(risk_before_the_general_date, not_applicable_on_date).
expected_status(risk_on_the_general_date_without_reason, no_duty_under_article_79).
expected_status(risk_evaluation_required, evaluation_required).
expected_status(risk_corrective_action, relevant_operator_must_take_corrective_action).
expected_status(risk_provisional_measures, provisional_measures_required).
expected_status(risk_missing_judgement, indeterminate([corrective_action_under_article_79_adequate_and_in_time])).
expected_status(risk_absent_outside_fact, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_79_2), cite(market_surveillance_authority_consideration_of_a_risk)), [resolution(cite(market_surveillance_authority_consideration_of_a_risk), not_attempted), inputs_relied_on([authority_has_sufficient_reason_to_consider_a_risk - absent, corrective_action_under_article_79_adequate_and_in_time - true])])).
expected_status(risk_unsure_judgement, needs_legal_review(open_textured(corrective_action_under_article_79_adequate_and_in_time, cite(eu_reg_2024_1689_art_79_5)), [inputs_relied_on([corrective_action_under_article_79_adequate_and_in_time - unsure])])).
expected_status(risk_unknown_key, input_problems([unknown_key(colour)])).
expected_status(risk_impossible_date, input_problems([wrong_type(assessment_date)])).
expected_status(classification_before_annex_three_date, not_applicable_on_date).
expected_status(classification_provider_must_comply, provider_must_bring_the_system_into_compliance).
expected_status(classification_article_79_applies, article_79_5_to_9_apply).
expected_status(classification_not_classified_as_not_high_risk, no_duty_under_article_80).
expected_status(classification_without_reason, no_duty_under_article_80).
expected_status(classification_evaluation_required, classification_evaluation_required).
expected_status(fine_before_annex_three_date, not_applicable_on_date).
expected_status(fine_both_grounds, subject_to_fines_under_article_80_4_and_article_80_7).
expected_status(fine_misclassification_only, subject_to_fines_under_article_80_7).
expected_status(fine_late_compliance_only, subject_to_fines_under_article_80_4).
expected_status(fine_no_ground, not_subject_to_fines_under_article_80).
expected_status(fine_not_classified, not_subject_to_fines_under_article_80).
expected_status(fine_without_high_risk_finding, not_subject_to_fines_under_article_80).
expected_status(compliant_risk_before_annex_three_date, not_applicable_on_date).
expected_status(compliant_risk_annex_three_on_its_date, relevant_operator_must_remove_the_risk).
expected_status(compliant_risk_annex_one_before_its_date, not_applicable_on_date).
expected_status(compliant_risk_annex_one_on_its_date, relevant_operator_must_remove_the_risk).
expected_status(compliant_risk_without_finding, no_duty_under_article_82).
expected_status(formal_before_annex_three_date, not_applicable_on_date).
expected_status(formal_conforming_system, no_formal_non_compliance).
expected_status(formal_ce_marking_in_violation, provider_must_end_the_non_compliance).
expected_status(formal_ce_marking_not_affixed, provider_must_end_the_non_compliance).
expected_status(formal_declaration_not_drawn_up, provider_must_end_the_non_compliance).
expected_status(formal_declaration_drawn_up_incorrectly, provider_must_end_the_non_compliance).
expected_status(formal_registration_not_carried_out, provider_must_end_the_non_compliance).
expected_status(formal_no_authorised_representative, provider_must_end_the_non_compliance).
expected_status(formal_representative_not_required, no_formal_non_compliance).
expected_status(formal_technical_documentation_unavailable, provider_must_end_the_non_compliance).
expected_status(formal_non_compliance_persists, restrictive_measures_required).
expected_status(formal_annex_one_before_its_date, not_applicable_on_date).
expected_status(formal_annex_one_on_its_date, no_formal_non_compliance).
expected_status(provisional_before_the_general_date, not_applicable_on_date).
expected_status(provisional_objection_raised, union_safeguard_procedure).
expected_status(provisional_day_after_period_end, measure_deemed_justified).
expected_status(provisional_on_period_end, objection_period_running).
expected_status(safeguard_before_the_general_date, not_applicable_on_date).
expected_status(safeguard_objection_period_article_5, thirty_days_from_receipt_of_the_notification).
expected_status(safeguard_objection_period_general, three_months_from_receipt_of_the_notification).
expected_status(safeguard_commission_period_article_5, sixty_days_from_the_notification).
expected_status(safeguard_commission_period_general, six_months_from_the_notification).
expected_status(safeguard_unknown_period, input_problems([wrong_type(period)])).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, market_surveillance_procedures_assess(Subject, market_surveillance_procedures_verdict(Status, _Basis, _Citations)), Statuses),
    Statuses == [Expected].

subject_citations_fit(Subject) :-
    market_surveillance_procedures_assess(Subject, market_surveillance_procedures_verdict(Status, Basis, Citations)),
    citations_fit(Status, Basis, Citations).

citations_fit(Status, _, [cite(_)|_]) :-
    atom(Status),
    market_surveillance_procedures_status_values(StatusValues),
    member(Status, StatusValues).
citations_fit(Status, [], []) :-
    compound(Status).

affirmed(attested(true, attestation(host, recorded_at, stated_reason, none))).

denied(attested(false, attestation(host, recorded_at, stated_reason, none))).

test(every_fixture_subject_resolves_to_its_expected_status) :-
    findall(Subject, market_surveillance_procedures_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_has_expected_status, Subjects).
test(every_expected_status_names_a_registered_subject) :-
    findall(Subject, market_surveillance_procedures_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected.
test(every_fixture_subject_has_fitting_citations) :-
    findall(Subject, market_surveillance_procedures_subject(Subject), Subjects),
    maplist(subject_citations_fit, Subjects).
test(the_public_interface_resolves_on_the_baseline_fixture) :-
    market_surveillance_procedures_profile_for(risk_provisional_measures, Profile),
    findall(Verdict, decide_market_surveillance_procedures(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), Verdict), Verdicts),
    Verdicts = [market_surveillance_procedures_verdict(provisional_measures_required, [_, _], [_|_])].
test(checklist_and_resolvable_hold_on_the_baseline_fixture) :-
    market_surveillance_procedures_profile_for(risk_provisional_measures, Profile),
    market_surveillance_procedures_checklist(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), [item(determination(risk_procedure_status), provisional_measures_required, [_|_])]),
    market_surveillance_procedures_decision_resolvable(request(risk_procedure_status, Profile, [date(2026, 9, 1)])).
test(classification_procedure_status_is_not_applicable_before_december_2027) :-
    market_surveillance_procedures_profile_for(classification_provider_must_comply, Profile),
    classification_procedure_status(Profile, date(2027, 12, 1), Result, Basis, Citations),
    Result == not_applicable_on_date,
    Basis == [],
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(classification_procedure_status_gives_no_duty_without_an_article_6_3_classification) :-
    market_surveillance_procedures_profile_for(classification_not_classified_as_not_high_risk, Profile),
    classification_procedure_status(Profile, date(2027, 12, 2), Result, Basis, Citations),
    Result == no_duty_under_article_80,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_80_1)].
test(classification_procedure_status_requires_an_evaluation) :-
    affirmed(Affirmed),
    market_surveillance_procedures_profile_for(classification_evaluation_required, Profile),
    classification_procedure_status(Profile, date(2027, 12, 2), Result, Basis, Citations),
    Result == classification_evaluation_required,
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_the_system_high_risk, Affirmed)],
    Citations == [cite(eu_reg_2024_1689_art_80_1)].
test(classification_procedure_status_requires_the_provider_to_comply) :-
    affirmed(Affirmed),
    market_surveillance_procedures_profile_for(classification_provider_must_comply, Profile),
    classification_procedure_status(Profile, date(2027, 12, 2), Result, Basis, Citations),
    Result == provider_must_bring_the_system_into_compliance,
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_the_system_high_risk, Affirmed), outside_fact(authority_found_the_system_high_risk, Affirmed)],
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_80_2), cite(eu_reg_2024_1689_art_80_4), cite(eu_reg_2024_1689_art_80_5)]).
test(classification_procedure_status_applies_article_79_5_to_9) :-
    market_surveillance_procedures_profile_for(classification_article_79_applies, Profile),
    classification_procedure_status(Profile, date(2027, 12, 2), Result, _, Citations),
    Result == article_79_5_to_9_apply,
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_79_5), cite(eu_reg_2024_1689_art_80_2), cite(eu_reg_2024_1689_art_80_6)]).
test(compliant_risk_procedure_status_is_not_applicable_before_december_2027) :-
    market_surveillance_procedures_profile_for(compliant_risk_annex_three_on_its_date, Profile),
    compliant_risk_procedure_status(Profile, date(2027, 12, 1), Result, Basis, _),
    Result == not_applicable_on_date,
    Basis == [].
test(compliant_risk_procedure_status_gives_no_duty_without_a_finding) :-
    market_surveillance_procedures_profile_for(compliant_risk_without_finding, Profile),
    compliant_risk_procedure_status(Profile, date(2028, 1, 1), Result, Basis, Citations),
    Result == no_duty_under_article_82,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_82_1)].
test(compliant_risk_procedure_status_requires_the_risk_removed) :-
    affirmed(Affirmed),
    market_surveillance_procedures_profile_for(compliant_risk_annex_three_on_its_date, Profile),
    compliant_risk_procedure_status(Profile, date(2027, 12, 2), Result, Basis, Citations),
    Result == relevant_operator_must_remove_the_risk,
    Basis == [outside_fact(authority_found_that_the_compliant_system_presents_a_risk, Affirmed)],
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_82_1), cite(eu_reg_2024_1689_art_82_2)]).
test(url_and_document_evidence_are_copied_into_the_basis) :-
    ReasonFact = attested(true, attestation(host, recorded_at, stated_reason, url('https://example.org/authority/decision', retrieved_on_first_october))),
    FindingFact = attested(true, attestation(host, recorded_at, stated_reason, document(upload_one, sha_digest_one))),
    Profile = [attribute(authority_has_sufficient_reason_to_consider_a_risk, ReasonFact), attribute(authority_found_non_compliance, FindingFact), attribute(corrective_action_under_article_79_adequate_and_in_time, false)],
    risk_procedure_status(Profile, date(2026, 9, 1), Result, Basis, _),
    Result == provisional_measures_required,
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, ReasonFact), outside_fact(authority_found_non_compliance, FindingFact)],
    Basis = [outside_fact(_, attested(_, attestation(_, _, _, url(Address, _)))), outside_fact(_, attested(_, attestation(_, _, _, document(Upload, _))))],
    Address == 'https://example.org/authority/decision',
    Upload == upload_one.
test(an_unbound_url_evidence_is_an_input_problem) :-
    Profile = [attribute(authority_has_sufficient_reason_to_consider_a_risk, attested(true, attestation(host, recorded_at, stated_reason, url(_Address, retrieved))))],
    risk_procedure_status(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == input_problems([wrong_type(authority_has_sufficient_reason_to_consider_a_risk)]),
    Basis == [],
    Citations == [].
test(a_referral_context_takes_an_optional_trailing_provenance) :-
    market_surveillance_procedures_assess(risk_unsure_judgement, market_surveillance_procedures_verdict(needs_legal_review(Reason, Context), [], [])),
    Context = [inputs_relied_on(Pairs)],
    append(Context, [provenance(s4, [cite(eu_reg_2024_1689_art_79_5)])], WithProvenance),
    WithProvenance = [inputs_relied_on(Relied), provenance(Clause, ProvenanceCitations)],
    Relied == Pairs,
    Clause == s4,
    ProvenanceCitations == [cite(eu_reg_2024_1689_art_79_5)],
    Reason == open_textured(corrective_action_under_article_79_adequate_and_in_time, cite(eu_reg_2024_1689_art_79_5)).
test(the_general_date_itself_binds_article_79) :-
    market_surveillance_procedures_assess(risk_on_the_general_date_without_reason, market_surveillance_procedures_verdict(no_duty_under_article_79, [], Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_79_1), cite(eu_reg_2024_1689_art_79_2)]).
test(the_day_before_the_general_date_is_not_applicable) :-
    market_surveillance_procedures_assess(risk_before_the_general_date, market_surveillance_procedures_verdict(not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)])).
test(article_80_is_not_applicable_the_day_before_december_2027) :-
    market_surveillance_procedures_assess(classification_before_annex_three_date, market_surveillance_procedures_verdict(not_applicable_on_date, [], Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(an_annex_one_system_is_not_bound_the_day_before_august_2028) :-
    market_surveillance_procedures_assess(compliant_risk_annex_one_before_its_date, market_surveillance_procedures_verdict(not_applicable_on_date, [], Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(provisional_measures_rest_on_both_findings_in_order) :-
    affirmed(Affirmed),
    market_surveillance_procedures_assess(risk_provisional_measures, market_surveillance_procedures_verdict(provisional_measures_required, Basis, Citations)),
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, Affirmed), outside_fact(authority_found_non_compliance, Affirmed)],
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_79_2), cite(eu_reg_2024_1689_art_79_5)]).
test(the_evaluation_keeps_only_the_reason_in_its_basis) :-
    affirmed(Affirmed),
    market_surveillance_procedures_assess(risk_evaluation_required, market_surveillance_procedures_verdict(evaluation_required, Basis, _)),
    Basis == [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, Affirmed)].
test(the_late_compliance_fine_keeps_only_the_finding) :-
    affirmed(Affirmed),
    market_surveillance_procedures_assess(fine_late_compliance_only, market_surveillance_procedures_verdict(subject_to_fines_under_article_80_4, Basis, [cite(eu_reg_2024_1689_art_80_4)])),
    Basis == [outside_fact(authority_found_the_system_high_risk, Affirmed)].
test(no_fine_ground_has_an_empty_basis) :-
    market_surveillance_procedures_assess(fine_no_ground, market_surveillance_procedures_verdict(not_subject_to_fines_under_article_80, [], _)).
test(a_deemed_justified_measure_keeps_the_denied_objection) :-
    denied(Denied),
    market_surveillance_procedures_assess(provisional_day_after_period_end, market_surveillance_procedures_verdict(measure_deemed_justified, Basis, [cite(eu_reg_2024_1689_art_79_8)])),
    Basis == [outside_fact(objection_raised_within_the_period, Denied)].
test(an_objection_starts_the_union_safeguard_procedure) :-
    market_surveillance_procedures_assess(provisional_objection_raised, market_surveillance_procedures_verdict(union_safeguard_procedure, _, Citations)),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_79_8), cite(eu_reg_2024_1689_art_81_1)]).
test(a_missing_representative_where_required_is_a_finding) :-
    market_surveillance_procedures_assess(formal_no_authorised_representative, market_surveillance_procedures_verdict(provider_must_end_the_non_compliance, [], [_|_])).
test(persistence_adds_article_83_2) :-
    market_surveillance_procedures_assess(formal_non_compliance_persists, market_surveillance_procedures_verdict(restrictive_measures_required, [], Citations)),
    member(cite(eu_reg_2024_1689_art_83_2), Citations),
    length(Citations, 9).
test(the_commission_period_for_article_5_is_sixty_days) :-
    market_surveillance_procedures_assess(safeguard_commission_period_article_5, market_surveillance_procedures_verdict(sixty_days_from_the_notification, [], [cite(eu_reg_2024_1689_art_81_1)])).
test(the_status_projection_gives_the_result_only) :-
    market_surveillance_procedures_profile_for(safeguard_objection_period_article_5, Profile),
    market_surveillance_procedures_status(request(safeguard_time_limit, Profile, [objection_period, date(2026, 9, 1)]), Status),
    Status == thirty_days_from_receipt_of_the_notification.
test(the_checklist_names_the_failing_point_with_its_citation) :-
    market_surveillance_procedures_profile_for(formal_ce_marking_in_violation, Profile),
    market_surveillance_procedures_checklist(request(formal_non_compliance_status, Profile, [date(2028, 1, 1)]), Checklist),
    Checklist = [item(determination(formal_non_compliance_status), provider_must_end_the_non_compliance, [_|_])|Points],
    member(item(ce_marking, unmet(_), cite(eu_reg_2024_1689_art_83_1_a)), Points),
    member(item(technical_documentation, met, cite(eu_reg_2024_1689_art_83_1_g)), Points).
test(the_checklist_of_a_conforming_system_has_every_point_met) :-
    market_surveillance_procedures_profile_for(formal_conforming_system, Profile),
    market_surveillance_procedures_checklist(request(formal_non_compliance_status, Profile, [date(2027, 12, 2)]), [_Determination|Points]),
    length(Points, 5),
    maplist(point_met, Points).
test(the_checklist_is_never_empty) :-
    market_surveillance_procedures_profile_for(risk_corrective_action, Profile),
    market_surveillance_procedures_checklist(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), [item(determination(risk_procedure_status), relevant_operator_must_take_corrective_action, [_|_])]).
test(a_request_is_resolvable) :-
    market_surveillance_procedures_profile_for(provisional_on_period_end, Profile),
    market_surveillance_procedures_decision_resolvable(request(provisional_measure_status, Profile, [date(2026, 11, 30), date(2026, 11, 30)])).
test(a_request_yields_exactly_one_verdict) :-
    market_surveillance_procedures_profile_for(fine_both_grounds, Profile),
    findall(Verdict, decide_market_surveillance_procedures(request(classification_fine_status, Profile, [date(2027, 12, 2)]), Verdict), Verdicts),
    length(Verdicts, 1).

test(classification_procedure_status_with_inadequate_action_is_not_compliance_only, fail) :-
    market_surveillance_procedures_profile_for(classification_article_79_applies, Profile),
    classification_procedure_status(Profile, date(2027, 12, 2), provider_must_bring_the_system_into_compliance, _, _).
test(compliant_risk_procedure_status_without_a_finding_is_no_removal, fail) :-
    market_surveillance_procedures_profile_for(compliant_risk_without_finding, Profile),
    compliant_risk_procedure_status(Profile, date(2028, 1, 1), relevant_operator_must_remove_the_risk, _, _).
test(the_package_context_carries_no_unscored_provenance, fail) :-
    market_surveillance_procedures_assess(risk_unsure_judgement, market_surveillance_procedures_verdict(needs_legal_review(_, [_, provenance(_, _)]), _, _)).
test(the_day_before_the_general_date_gives_no_article_79_answer, fail) :-
    market_surveillance_procedures_assess(risk_before_the_general_date, market_surveillance_procedures_verdict(no_duty_under_article_79, _, _)).
test(article_80_binds_on_december_2027, fail) :-
    market_surveillance_procedures_assess(classification_provider_must_comply, market_surveillance_procedures_verdict(not_applicable_on_date, _, _)).
test(an_annex_one_system_is_bound_on_august_2028, fail) :-
    market_surveillance_procedures_assess(compliant_risk_annex_one_on_its_date, market_surveillance_procedures_verdict(not_applicable_on_date, _, _)).
test(adequate_corrective_action_is_not_provisional_measures, fail) :-
    market_surveillance_procedures_assess(risk_corrective_action, market_surveillance_procedures_verdict(provisional_measures_required, _, _)).
test(on_the_period_end_the_measure_is_not_yet_justified, fail) :-
    market_surveillance_procedures_assess(provisional_on_period_end, market_surveillance_procedures_verdict(measure_deemed_justified, _, _)).
test(a_missing_representative_where_not_required_is_no_finding, fail) :-
    market_surveillance_procedures_assess(formal_representative_not_required, market_surveillance_procedures_verdict(provider_must_end_the_non_compliance, _, _)).
test(the_general_commission_period_is_not_sixty_days, fail) :-
    market_surveillance_procedures_assess(safeguard_commission_period_general, market_surveillance_procedures_verdict(sixty_days_from_the_notification, _, _)).

point_met(item(_, met, cite(_))).

cp_test_names([every_fixture_subject_resolves_to_its_expected_status, every_expected_status_names_a_registered_subject, every_fixture_subject_has_fitting_citations, the_public_interface_resolves_on_the_baseline_fixture, checklist_and_resolvable_hold_on_the_baseline_fixture, classification_procedure_status_is_not_applicable_before_december_2027, classification_procedure_status_gives_no_duty_without_an_article_6_3_classification, classification_procedure_status_requires_an_evaluation, classification_procedure_status_requires_the_provider_to_comply, classification_procedure_status_applies_article_79_5_to_9, compliant_risk_procedure_status_is_not_applicable_before_december_2027, compliant_risk_procedure_status_gives_no_duty_without_a_finding, compliant_risk_procedure_status_requires_the_risk_removed, url_and_document_evidence_are_copied_into_the_basis, an_unbound_url_evidence_is_an_input_problem, a_referral_context_takes_an_optional_trailing_provenance, the_general_date_itself_binds_article_79, the_day_before_the_general_date_is_not_applicable, article_80_is_not_applicable_the_day_before_december_2027, an_annex_one_system_is_not_bound_the_day_before_august_2028, provisional_measures_rest_on_both_findings_in_order, the_evaluation_keeps_only_the_reason_in_its_basis, the_late_compliance_fine_keeps_only_the_finding, no_fine_ground_has_an_empty_basis, a_deemed_justified_measure_keeps_the_denied_objection, an_objection_starts_the_union_safeguard_procedure, a_missing_representative_where_required_is_a_finding, persistence_adds_article_83_2, the_commission_period_for_article_5_is_sixty_days, the_status_projection_gives_the_result_only, the_checklist_names_the_failing_point_with_its_citation, the_checklist_of_a_conforming_system_has_every_point_met, the_checklist_is_never_empty, a_request_is_resolvable, a_request_yields_exactly_one_verdict]).
cp_test_fail_names([classification_procedure_status_with_inadequate_action_is_not_compliance_only, compliant_risk_procedure_status_without_a_finding_is_no_removal, the_package_context_carries_no_unscored_provenance, the_day_before_the_general_date_gives_no_article_79_answer, article_80_binds_on_december_2027, an_annex_one_system_is_bound_on_august_2028, adequate_corrective_action_is_not_provisional_measures, on_the_period_end_the_measure_is_not_yet_justified, a_missing_representative_where_not_required_is_no_finding, the_general_commission_period_is_not_sixty_days]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
