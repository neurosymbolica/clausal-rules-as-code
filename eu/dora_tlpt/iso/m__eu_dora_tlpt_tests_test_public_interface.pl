% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [decide_dora_tlpt/2, dora_tlpt_status/2, dora_tlpt_checklist/2, dora_tlpt_decision_resolvable/1, dora_tlpt_status_values/1, tlpt_identification_basis/3, tlpt_duty/3, tlpt_tester_requirements_required/3, tlpt_tester_requirements_complete/3, tlpt_tester_requirements_outstanding/3]).
:- use_module(m__eu_dora_tlpt_fixtures, [dora_tlpt_subject/1, dora_tlpt_profile_for/2, dora_tlpt_assess/2]).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_queries, [dora_tlpt_what_if/4, dora_tlpt_compliance_check/3]).

identification(Subject, Result, Citations) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Answer - Cited, tlpt_identification_basis(Profile, Answer, Cited), Solutions),
    Solutions = [Result - Citations].

duty(Subject, Result, Citations) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Answer - Cited, tlpt_duty(Profile, Answer, Cited), Solutions),
    Solutions = [Result - Citations].

required_duties(Subject, Result, Citations) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Answer - Cited, tlpt_tester_requirements_required(Profile, Answer, Cited), Solutions),
    Solutions = [Result - Citations].

completeness(Subject, Result, Citations) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Answer - Cited, tlpt_tester_requirements_complete(Profile, Answer, Cited), Solutions),
    Solutions = [Result - Citations].

outstanding_duties(Subject, Result, Citations) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Answer - Cited, tlpt_tester_requirements_outstanding(Profile, Answer, Cited), Solutions),
    Solutions = [Result - Citations].

same_citations(Citations, Expected) :-
    sort(Citations, Sorted),
    sort(Expected, ExpectedSorted),
    Sorted == ExpectedSorted.

expected_identification(article_16_entity, excluded_from_tlpt(article_16_1_entity)).
expected_identification(microenterprise, excluded_from_tlpt(microenterprise)).
expected_identification(credit_institution_systemic, listed_for_tlpt(point_a)).
expected_identification(credit_institution_not_systemic, not_listed_for_tlpt).
expected_identification(payment_institution_above_threshold, listed_for_tlpt(point_b)).
expected_identification(payment_institution_at_threshold, not_listed_for_tlpt).
expected_identification(payment_institution_one_year_at_threshold, not_listed_for_tlpt).
expected_identification(electronic_money_institution_mixed_years, listed_for_tlpt(point_c)).
expected_identification(electronic_money_institution_at_threshold, not_listed_for_tlpt).
expected_identification(central_securities_depository, listed_for_tlpt(point_d)).
expected_identification(central_counterparty, listed_for_tlpt(point_e)).
expected_identification(exempted_payment_institution, not_listed_for_tlpt).
expected_identification(trade_repository, not_listed_for_tlpt).
expected_identification(trading_venue_national_leader, listed_for_tlpt(point_f)).
expected_identification(trading_venue_without_electronic_system, not_listed_for_tlpt).
expected_identification(life_insurer_above_thresholds, listed_for_tlpt(point_g)).
expected_identification(life_insurer_share_at_threshold, not_listed_for_tlpt).
expected_identification(life_insurer_premium_at_second_list_threshold, not_listed_for_tlpt).
expected_identification(composite_insurer_premium_above_subset_threshold, listed_for_tlpt(point_g)).
expected_identification(composite_insurer_premium_at_subset_threshold, not_listed_for_tlpt).
expected_identification(non_life_insurer_above_thresholds, listed_for_tlpt(point_g)).
expected_identification(reinsurer_share_above_second_list_threshold, listed_for_tlpt(point_g)).
expected_identification(reinsurer_share_at_second_list_threshold, not_listed_for_tlpt).
expected_identification(reinsurer_provisions_at_subset_threshold, not_listed_for_tlpt).
expected_identification(insurer_without_figures, indeterminate([gross_written_premium_eur])).
expected_identification(listed_but_not_identified, listed_for_tlpt(point_d)).
expected_identification(empty_profile, indeterminate([financial_entity_is_article_16_1_entity])).
expected_identification(float_premium, input_problems([wrong_type(gross_written_premium_eur)])).

identification_as_expected(Subject - Expected) :-
    identification(Subject, Result, _),
    Result == Expected.

expected_duty(article_16_entity, no_tlpt_duty(article_16_1_entity)).
expected_duty(microenterprise, no_tlpt_duty(microenterprise)).
expected_duty(identified_entity, tlpt_required(at_least_every_three_years)).
expected_duty(identified_entity_with_changed_frequency, tlpt_required(frequency_set_by_competent_authority)).
expected_duty(identified_entity_without_frequency, indeterminate([tlpt_frequency_changed_by_competent_authority])).
expected_duty(unidentified_entity, no_tlpt_duty(not_identified)).
expected_duty(listed_but_not_identified, no_tlpt_duty(not_identified)).
expected_duty(central_securities_depository, indeterminate([identified_by_tlpt_authority_as_required_to_perform_tlpt])).
expected_duty(empty_profile, indeterminate([financial_entity_is_article_16_1_entity])).
expected_duty(unknown_key_profile, input_problems([unknown_key(foreign_key)])).

duty_as_expected(Subject - Expected) :-
    duty(Subject, Result, _),
    Result == Expected.

subject_has_one_verdict(Subject) :-
    findall(Verdict, dora_tlpt_assess(Subject, Verdict), Verdicts),
    Verdicts = [dora_tlpt_verdict(_, _)].

cited_item(item(_, _, cite(_))).

test(every_subject_has_exactly_one_duty_verdict) :-
    findall(Subject, dora_tlpt_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_has_one_verdict, Subjects).
test(every_identification_fixture_gets_its_expected_result) :-
    findall(Subject - Expected, expected_identification(Subject, Expected), Expectations),
    maplist(identification_as_expected, Expectations).
test(every_duty_fixture_gets_its_expected_result) :-
    findall(Subject - Expected, expected_duty(Subject, Expected), Expectations),
    maplist(duty_as_expected, Expectations).
test(a_final_duty_status_is_in_the_status_vocabulary) :-
    dora_tlpt_assess(identified_entity, dora_tlpt_verdict(Status, _)),
    dora_tlpt_status_values(StatusValues),
    member(Status, StatusValues).
test(the_article_16_carve_out_cites_article_26_1) :-
    identification(article_16_entity, Result, Citations),
    Result == excluded_from_tlpt(article_16_1_entity),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_26_1)]).
test(a_systemic_credit_institution_is_listed_under_point_a) :-
    identification(credit_institution_systemic, Result, Citations),
    Result == listed_for_tlpt(point_a),
    same_citations(Citations, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_a)]).
test(a_non_systemic_credit_institution_is_not_listed) :-
    identification(credit_institution_not_systemic, Result, Citations),
    Result == not_listed_for_tlpt,
    same_citations(Citations, [cite(eu_reg_2022_2554_art_26_8), cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
test(a_payment_volume_one_euro_over_the_threshold_is_listed) :-
    identification(payment_institution_above_threshold, Result, Citations),
    Result == listed_for_tlpt(point_b),
    same_citations(Citations, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_b)]).
test(a_payment_volume_at_the_threshold_is_not_listed) :-
    identification(payment_institution_at_threshold, Result, _),
    Result == not_listed_for_tlpt.
test(one_year_at_the_threshold_is_not_listed) :-
    identification(payment_institution_one_year_at_threshold, Result, _),
    Result == not_listed_for_tlpt.
test(electronic_money_at_the_threshold_is_not_listed) :-
    identification(electronic_money_institution_at_threshold, Result, _),
    Result == not_listed_for_tlpt.
test(electronic_money_mixed_years_is_listed_under_point_c) :-
    identification(electronic_money_institution_mixed_years, Result, Citations),
    Result == listed_for_tlpt(point_c),
    same_citations(Citations, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_c)]).
test(a_central_counterparty_is_listed_under_point_e) :-
    identification(central_counterparty, Result, Citations),
    Result == listed_for_tlpt(point_e),
    same_citations(Citations, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_e)]).
test(a_national_leader_trading_venue_is_listed_under_point_f) :-
    identification(trading_venue_national_leader, Result, Citations),
    Result == listed_for_tlpt(point_f),
    same_citations(Citations, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_f)]).
test(a_large_life_insurer_is_listed_under_point_g) :-
    identification(life_insurer_above_thresholds, Result, Citations),
    Result == listed_for_tlpt(point_g),
    same_citations(Citations, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_g)]).
test(a_non_life_insurer_skips_point_g_iii) :-
    identification(non_life_insurer_above_thresholds, Result, _),
    Result == listed_for_tlpt(point_g).
test(an_identified_entity_tests_every_three_years) :-
    duty(identified_entity, Result, Citations),
    Result == tlpt_required(at_least_every_three_years),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_26_1), cite(eu_reg_2022_2554_art_26_8)]).
test(an_unidentified_entity_has_no_duty) :-
    duty(unidentified_entity, Result, Citations),
    Result == no_tlpt_duty(not_identified),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_26_1), cite(eu_reg_2022_2554_art_26_8)]).
test(the_list_is_not_the_duty) :-
    identification(listed_but_not_identified, Listed, _),
    Listed == listed_for_tlpt(point_d),
    duty(listed_but_not_identified, Duty, _),
    Duty == no_tlpt_duty(not_identified).
test(a_status_compound_has_no_citations) :-
    duty(identified_entity_without_frequency, Result, Citations),
    Result == indeterminate([tlpt_frequency_changed_by_competent_authority]),
    Citations == [].
test(the_status_projection_matches_the_duty) :-
    dora_tlpt_profile_for(identified_entity_with_changed_frequency, Profile),
    dora_tlpt_status(Profile, Status),
    Status == tlpt_required(frequency_set_by_competent_authority).
test(the_verdict_carries_the_duty_citations) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    decide_dora_tlpt(Profile, dora_tlpt_verdict(Status, Citations)),
    Status == tlpt_required(at_least_every_three_years),
    Citations = [_|_].
test(the_checklist_is_non_empty_and_cited) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_decision_resolvable(Profile),
    dora_tlpt_checklist(Profile, Items),
    Items = [_|_],
    maplist(cited_item, Items).
test(the_checklist_marks_the_missing_identification_unknown) :-
    dora_tlpt_profile_for(central_securities_depository, Profile),
    dora_tlpt_checklist(Profile, Items),
    member(item(identified_by_tlpt_authority, Status, _), Items),
    Status == unknown([identified_by_tlpt_authority_as_required_to_perform_tlpt]).
test(external_testers_have_six_duties) :-
    required_duties(external_testers_all_met, Result, Citations),
    Result == required([use_testers_of_highest_suitability_and_reputability, use_testers_with_capabilities_and_specific_expertise, use_testers_certified_or_adhering_to_codes_of_conduct, use_testers_providing_independent_assurance_or_audit_report, use_testers_covered_by_professional_indemnity_insurances, ensure_contracts_with_external_testers_protect_tlpt_results]),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_1_a), cite(eu_reg_2022_2554_art_27_1_b), cite(eu_reg_2022_2554_art_27_1_c), cite(eu_reg_2022_2554_art_27_1_d), cite(eu_reg_2022_2554_art_27_1_e), cite(eu_reg_2022_2554_art_27_3)]).
test(internal_testers_have_eight_duties) :-
    required_duties(internal_testers_all_met, required(Duties), _),
    length(Duties, 8).
test(the_required_duties_ask_the_tester_kind) :-
    required_duties(empty_profile, Result, Citations),
    Result == indeterminate([tlpt_tester_kind]),
    Citations == [].
test(external_testers_meeting_everything_are_complete) :-
    completeness(external_testers_all_met, Result, Citations),
    Result == complete,
    same_citations(Citations, [cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_3)]).
test(external_testers_meeting_everything_have_none_outstanding) :-
    outstanding_duties(external_testers_all_met, Result, _),
    Result == none_outstanding.
test(a_failed_contract_duty_is_incomplete) :-
    completeness(external_testers_contract_failed, Result, _),
    Result == incomplete.
test(a_failed_contract_duty_is_outstanding) :-
    outstanding_duties(external_testers_contract_failed, Result, Citations),
    Result == outstanding([ensure_contracts_with_external_testers_protect_tlpt_results]),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_27_3)]).
test(internal_testers_meeting_everything_are_complete) :-
    completeness(internal_testers_all_met, Result, _),
    Result == complete.
test(a_refused_approval_is_outstanding) :-
    outstanding_duties(internal_testers_approval_refused, Result, Citations),
    Result == outstanding([obtain_approval_for_use_of_internal_testers]),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_2_a)]).
test(a_refused_approval_is_incomplete) :-
    completeness(internal_testers_approval_refused, Result, _),
    Result == incomplete.
test(a_failed_paragraph_one_duty_is_incomplete_without_the_kind) :-
    completeness(paragraph_one_failed_kind_unknown, Result, _),
    Result == incomplete.
test(the_outstanding_list_still_needs_the_kind) :-
    outstanding_duties(paragraph_one_failed_kind_unknown, Result, Citations),
    Result == indeterminate([tlpt_tester_kind]),
    Citations == [].
test(an_unsure_suitability_is_referred) :-
    completeness(external_testers_suitability_unsure, Result, Citations),
    Result == needs_legal_review(open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)), [inputs_relied_on([tlpt_tester_kind - external_testers, testers_are_of_highest_suitability_and_reputability - unsure, testers_possess_capabilities_and_demonstrate_specific_expertise - true, testers_are_certified_by_accreditation_body_in_member_state - true, testers_provided_independent_assurance_or_audit_report - true, testers_are_duly_and_fully_covered_by_professional_indemnity_insurances - true, contracts_with_external_testers_require_sound_management_of_tlpt_results - true, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks - true])]),
    Citations == [].
test(an_unsure_suitability_is_referred_for_the_outstanding_list) :-
    outstanding_duties(external_testers_suitability_unsure, needs_legal_review(Reason, _), _),
    Reason == open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)).
test(a_missing_key_is_named_before_an_unsure_judgement) :-
    completeness(external_testers_suitability_unsure_insurance_absent, Result, _),
    Result == indeterminate([testers_are_duly_and_fully_covered_by_professional_indemnity_insurances]).
test(a_referral_context_may_carry_an_unscored_provenance_item) :-
    completeness(external_testers_suitability_unsure, needs_legal_review(Reason, [inputs_relied_on(Pairs)|Rest]), _),
    Rest == [],
    Extended = [inputs_relied_on(Pairs), provenance(complete_open_answer, [Reason])],
    Extended = [inputs_relied_on(ExtendedPairs), provenance(Clause, ProvenanceCitations)],
    ExtendedPairs == Pairs,
    Clause == complete_open_answer,
    ProvenanceCitations == [open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a))].
test(a_float_figure_is_an_input_problem_in_every_query) :-
    completeness(float_premium, Result, Citations),
    Result == input_problems([wrong_type(gross_written_premium_eur)]),
    Citations == [],
    duty(float_premium, DutyResult, _),
    DutyResult == input_problems([wrong_type(gross_written_premium_eur)]).
test(a_duplicate_key_is_named_once) :-
    dora_tlpt_profile_for(duplicate_tester_kind, Profile),
    dora_tlpt_input_problems(Profile, Problems),
    Problems == [duplicate_key(tlpt_tester_kind)].
test(a_well_formed_fixture_has_no_input_problem) :-
    dora_tlpt_profile_for(life_insurer_above_thresholds, Profile),
    dora_tlpt_input_problems(Profile, Problems),
    Problems == [].
test(what_if_a_changed_frequency) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_what_if(Profile, tlpt_frequency_changed_by_competent_authority, true, Status),
    Status == tlpt_required(frequency_set_by_competent_authority).
test(using_complete_testers_is_permitted) :-
    dora_tlpt_profile_for(external_testers_all_met, Profile),
    dora_tlpt_compliance_check(Profile, use_testers_for_tlpt, Verdict),
    Verdict == permitted.
test(using_testers_with_a_failed_contract_is_not_permitted) :-
    dora_tlpt_profile_for(external_testers_contract_failed, Profile),
    dora_tlpt_compliance_check(Profile, use_testers_for_tlpt, Verdict),
    Verdict == not_permitted.
test(omitting_tlpt_when_identified_is_not_permitted) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_compliance_check(Profile, omit_tlpt, Verdict),
    Verdict == not_permitted.
test(omitting_tlpt_when_not_identified_is_permitted) :-
    dora_tlpt_profile_for(unidentified_entity, Profile),
    dora_tlpt_compliance_check(Profile, omit_tlpt, Verdict),
    Verdict == permitted.

test(a_payment_volume_at_the_threshold_is_not_point_b, fail) :-
    identification(payment_institution_at_threshold, listed_for_tlpt(_), _).
test(a_trading_venue_without_an_electronic_system_is_not_listed, fail) :-
    identification(trading_venue_without_electronic_system, listed_for_tlpt(_), _).
test(a_life_insurer_share_at_350_basis_points_is_not_listed, fail) :-
    identification(life_insurer_share_at_threshold, listed_for_tlpt(_), _).
test(a_reinsurer_share_at_1000_basis_points_is_not_listed, fail) :-
    identification(reinsurer_share_at_second_list_threshold, listed_for_tlpt(_), _).
test(an_unidentified_entity_is_not_required_to_test, fail) :-
    duty(unidentified_entity, tlpt_required(_), _).
test(a_failed_contract_duty_is_not_complete, fail) :-
    completeness(external_testers_contract_failed, complete, _).
test(the_referral_context_carries_no_provenance_item, fail) :-
    completeness(external_testers_suitability_unsure, needs_legal_review(_, Context), _),
    member(provenance(_, _), Context).

cp_test_names([every_subject_has_exactly_one_duty_verdict, every_identification_fixture_gets_its_expected_result, every_duty_fixture_gets_its_expected_result, a_final_duty_status_is_in_the_status_vocabulary, the_article_16_carve_out_cites_article_26_1, a_systemic_credit_institution_is_listed_under_point_a, a_non_systemic_credit_institution_is_not_listed, a_payment_volume_one_euro_over_the_threshold_is_listed, a_payment_volume_at_the_threshold_is_not_listed, one_year_at_the_threshold_is_not_listed, electronic_money_at_the_threshold_is_not_listed, electronic_money_mixed_years_is_listed_under_point_c, a_central_counterparty_is_listed_under_point_e, a_national_leader_trading_venue_is_listed_under_point_f, a_large_life_insurer_is_listed_under_point_g, a_non_life_insurer_skips_point_g_iii, an_identified_entity_tests_every_three_years, an_unidentified_entity_has_no_duty, the_list_is_not_the_duty, a_status_compound_has_no_citations, the_status_projection_matches_the_duty, the_verdict_carries_the_duty_citations, the_checklist_is_non_empty_and_cited, the_checklist_marks_the_missing_identification_unknown, external_testers_have_six_duties, internal_testers_have_eight_duties, the_required_duties_ask_the_tester_kind, external_testers_meeting_everything_are_complete, external_testers_meeting_everything_have_none_outstanding, a_failed_contract_duty_is_incomplete, a_failed_contract_duty_is_outstanding, internal_testers_meeting_everything_are_complete, a_refused_approval_is_outstanding, a_refused_approval_is_incomplete, a_failed_paragraph_one_duty_is_incomplete_without_the_kind, the_outstanding_list_still_needs_the_kind, an_unsure_suitability_is_referred, an_unsure_suitability_is_referred_for_the_outstanding_list, a_missing_key_is_named_before_an_unsure_judgement, a_referral_context_may_carry_an_unscored_provenance_item, a_float_figure_is_an_input_problem_in_every_query, a_duplicate_key_is_named_once, a_well_formed_fixture_has_no_input_problem, what_if_a_changed_frequency, using_complete_testers_is_permitted, using_testers_with_a_failed_contract_is_not_permitted, omitting_tlpt_when_identified_is_not_permitted, omitting_tlpt_when_not_identified_is_permitted]).
cp_test_fail_names([a_payment_volume_at_the_threshold_is_not_point_b, a_trading_venue_without_an_electronic_system_is_not_listed, a_life_insurer_share_at_350_basis_points_is_not_listed, a_reinsurer_share_at_1000_basis_points_is_not_listed, an_unidentified_entity_is_not_required_to_test, a_failed_contract_duty_is_not_complete, the_referral_context_carries_no_provenance_item]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
