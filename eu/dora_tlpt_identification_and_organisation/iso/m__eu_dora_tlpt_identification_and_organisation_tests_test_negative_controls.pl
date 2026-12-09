% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [tlpt_identification_status/3, tlpt_organisation_duties_required/3, tlpt_organisation_duties_complete/3, tlpt_organisation_duties_outstanding/3, tlpt_provider_selection_status/3, tlpt_authority_reference/3, dora_tlpt_identification_and_organisation_status/2, dora_tlpt_identification_and_organisation_status_values/1]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    dora_tlpt_identification_and_organisation_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile),
    findall(Status, dora_tlpt_identification_and_organisation_status(Profile, Status), [_]).
test(a2_exempted_payment_institution_is_left_to_assessment) :-
    fixture(exempted_payment_institution_no_point, Profile),
    identified(Profile, left_to_assessment_under_article_2_1).
test(a2_near_miss_payment_institution_is_required) :-
    fixture(exempted_payment_institution_no_point, Base),
    set_key(Base, dora_entity_type, payment_institution, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_b)).
test(a3_missing_second_year_is_asked) :-
    fixture(payment_institution_second_year_missing, Profile),
    identified(Profile, indeterminate([payment_transactions_total_value_eur_second_preceding_calendar_year])).
test(a3_near_miss_with_second_year_asks_the_assessment) :-
    fixture(payment_institution_second_year_missing, Base),
    set_key(Base, payment_transactions_total_value_eur_second_preceding_calendar_year, 200000000000, Profile),
    identified(Profile, indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified])).
test(a3_a_figure_at_the_limit_settles_the_point_without_asking) :-
    identified([attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000000)], left_to_assessment_under_article_2_1).
test(a4_payment_at_limit_is_left) :-
    fixture(payment_institution_at_limit, Profile),
    identified(Profile, left_to_assessment_under_article_2_1).
test(a4_near_miss_one_euro_over_is_required) :-
    fixture(payment_institution_above_limit, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_b)).
test(a4_life_insurer_at_three_and_a_half_percent_is_left) :-
    fixture(life_insurer_at_asset_share, Profile),
    identified(Profile, left_to_assessment_under_article_2_1).
test(a4_near_miss_life_insurer_over_the_share_is_required) :-
    fixture(life_insurer_above_asset_share, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_g)).
test(a4_near_miss_non_life_insurer_skips_the_share_test) :-
    fixture(life_insurer_at_asset_share, Base),
    set_key(Base, insurance_undertaking_activities, non_life_only, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_g)).
test(a5_assessment_says_not_justified) :-
    fixture(central_counterparty_assessment_not_justified, Profile),
    identified(Profile, tlpt_not_justified_on_assessment).
test(a5_near_miss_assessment_false_is_required) :-
    fixture(central_counterparty_assessment_not_justified, Base),
    set_key(Base, tlpt_authority_assessment_indicates_tlpt_not_justified, false, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_e)).
test(a5_unless_words_come_before_the_group_rule) :-
    identified([attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, true), attribute(several_group_entities_meet_article_2_2_criteria, true), attribute(tlpt_authorities_decision_on_individual_requirement, not_yet_decided)], tlpt_not_justified_on_assessment).
test(a6_assessment_outcome_is_asked) :-
    fixture(central_securities_depository_assessment_missing, Profile),
    identified(Profile, indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified])).
test(a6_near_miss_with_assessment_is_required) :-
    fixture(central_securities_depository_listed, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_d)).
test(a7_systemic_credit_institution_is_required) :-
    fixture(credit_institution_systemic, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_a)).
test(a7_near_miss_not_systemic_is_left) :-
    fixture(credit_institution_not_systemic, Profile),
    identified(Profile, left_to_assessment_under_article_2_1).
test(a8_group_fact_is_asked) :-
    fixture(central_counterparty_group_fact_missing, Profile),
    identified(Profile, indeterminate([several_group_entities_meet_article_2_2_criteria])).
test(a8_near_miss_with_group_fact_false_is_required) :-
    fixture(central_counterparty_group_fact_missing, Base),
    set_key(Base, several_group_entities_meet_article_2_2_criteria, false, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_e)).
test(a9_decision_is_asked) :-
    fixture(group_entity_decision_missing, Profile),
    identified(Profile, indeterminate([tlpt_authorities_decision_on_individual_requirement])).
test(a9_near_miss_relevant_decision_is_required) :-
    fixture(group_entity_individual_requirement_relevant, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(point_e)).
test(a10_not_relevant_decision) :-
    fixture(group_entity_individual_requirement_not_relevant, Profile),
    identified(Profile, individual_requirement_not_relevant).
test(a10_awaited_decision) :-
    fixture(group_entity_decision_awaited, Profile),
    identified(Profile, individual_requirement_awaits_decision).
test(b1_form_is_asked) :-
    tlpt_organisation_duties_required([], indeterminate([tlpt_form]), []).
test(b2_near_miss_individual_lists_duties) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, individual)], required([control_team_lead_appointment|_]), _).
test(b3_designation_is_asked_for_a_pooled_test) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, pooled)], indeterminate([financial_entity_is_designated_entity_for_pooled_or_joint_tlpt]), []).
test(b4_lead_decision_is_asked) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, joint), attribute(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, true)], indeterminate([lead_tlpt_authority_decided_otherwise_on_following_each_step]), []).
test(b5_designated_entity_assesses_multiple_entity_risks) :-
    fixture(pooled_test_designated_entity_all_performed, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    member(assessment_of_risks_of_involving_multiple_financial_entities, Duties).
test(b5_near_miss_other_entity_cooperates) :-
    fixture(pooled_test_designated_entity_all_performed, Base),
    set_key(Base, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, false, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    member(cooperation_with_control_team_of_designated_financial_entity, Duties).
test(c1_a_failed_duty_is_incomplete) :-
    fixture(individual_test_control_team_lead_not_appointed, Profile),
    tlpt_organisation_duties_complete(Profile, incomplete, _).
test(c2_all_performed_is_complete) :-
    fixture(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_complete(Profile, complete, _).
test(c1_both_designation_duties_false_is_incomplete_without_asking) :-
    fixture(pooled_test_designated_entity_all_performed, Base),
    remove_key(Base, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, WithoutDesignation),
    set_key(WithoutDesignation, risks_of_involving_multiple_financial_entities_assessed, false, OneFalse),
    set_key(OneFalse, control_team_cooperates_with_control_team_of_designated_financial_entity, false, Profile),
    tlpt_organisation_duties_complete(Profile, incomplete, _).
test(c3_near_miss_one_designation_duty_true_asks_designation) :-
    fixture(pooled_test_designated_entity_all_performed, Base),
    remove_key(Base, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, WithoutDesignation),
    set_key(WithoutDesignation, risks_of_involving_multiple_financial_entities_assessed, false, Profile),
    tlpt_organisation_duties_complete(Profile, indeterminate([financial_entity_is_designated_entity_for_pooled_or_joint_tlpt]), []).
test(c3_an_absent_always_duty_is_asked) :-
    tlpt_organisation_duties_complete([attribute(tlpt_form, individual)], indeterminate([control_team_lead_appointed]), []).
test(c3_the_empty_profile_asks_a_decisive_duty_key_first) :-
    tlpt_organisation_duties_complete([], indeterminate([control_team_lead_appointed]), []).
test(c4_unsure_duty_is_referred) :-
    fixture(individual_test_control_team_lead_unsure, Profile),
    tlpt_organisation_duties_complete(Profile, needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), _), []).
test(d1_a_false_duty_does_not_end_the_question) :-
    fixture(individual_test_control_team_lead_not_appointed, Base),
    remove_key(Base, record_of_provider_documentation_kept, Profile),
    tlpt_organisation_duties_outstanding(Profile, indeterminate([record_of_provider_documentation_kept]), []).
test(d1_the_empty_profile_asks_the_form_first) :-
    tlpt_organisation_duties_outstanding([], indeterminate([tlpt_form]), []).
test(d2_unsure_duty_is_referred) :-
    fixture(individual_test_control_team_lead_unsure, Profile),
    tlpt_organisation_duties_outstanding(Profile, needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), _), []).
test(d3_decided_otherwise_leaves_none_outstanding) :-
    fixture(joint_test_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, none_outstanding, _).
test(d3_near_miss_not_decided_otherwise_lists_the_step_duty) :-
    fixture(joint_test_not_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding([following_each_step_of_articles_9_to_15]), _).
test(e1_use_of_external_testers_is_asked) :-
    fixture(threat_intelligence_only_selection_met, Base),
    remove_key(Base, external_testers_used, Profile),
    tlpt_provider_selection_status(Profile, indeterminate([external_testers_used]), []).
test(e1_not_read_when_every_external_requirement_is_met) :-
    fixture(external_testers_selection_met, Base),
    remove_key(Base, external_testers_used, Profile),
    tlpt_provider_selection_status(Profile, selection_requirements_met, _).
test(e2_a_missing_requirement_key_is_asked) :-
    fixture(threat_intelligence_only_selection_met, Base),
    remove_key(Base, threat_intelligence_provider_references_number, Profile),
    tlpt_provider_selection_status(Profile, indeterminate([threat_intelligence_provider_references_number]), []).
test(e2_the_second_key_of_a_failed_requirement_is_not_asked) :-
    fixture(threat_intelligence_only_selection_met, Base),
    set_key(Base, threat_intelligence_manager_experience_years, 4, Shorter),
    remove_key(Shorter, threat_intelligence_additional_members_with_at_least_two_years_experience_number, Profile),
    tlpt_provider_selection_status(Profile, indeterminate([exceptional_circumstances_for_contracting]), []).
test(e3_requirements_met) :-
    fixture(threat_intelligence_only_selection_met, Profile),
    tlpt_provider_selection_status(Profile, selection_requirements_met, _).
test(e4_exception_key_is_asked) :-
    fixture(threat_intelligence_references_below_minimum, Base),
    remove_key(Base, exceptional_circumstances_for_contracting, Profile),
    tlpt_provider_selection_status(Profile, indeterminate([exceptional_circumstances_for_contracting]), []).
test(e5_unsure_requirement_is_referred) :-
    fixture(threat_intelligence_knowledge_unsure_without_exception, Profile),
    tlpt_provider_selection_status(Profile, needs_legal_review(open_textured(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, cite(eu_reg_2025_1190_art_7_1)), _), []).
test(e5_near_miss_judged_requirement_is_met) :-
    fixture(threat_intelligence_knowledge_unsure_without_exception, Base),
    set_key(Base, threat_intelligence_staff_displays_appropriate_knowledge_and_skills, true, Profile),
    tlpt_provider_selection_status(Profile, selection_requirements_met, _).
test(e6_unsure_exception_judgement_is_referred) :-
    fixture(threat_intelligence_references_below_minimum_with_exception, Base),
    set_key(Base, appropriate_risk_mitigation_measures_adopted, unsure, Profile),
    tlpt_provider_selection_status(Profile, needs_legal_review(open_textured(appropriate_risk_mitigation_measures_adopted, cite(eu_reg_2025_1190_art_7_2)), _), []).
test(e6_a_false_exception_key_makes_the_unsure_one_irrelevant) :-
    fixture(threat_intelligence_references_below_minimum_with_exception, Base),
    set_key(Base, appropriate_risk_mitigation_measures_adopted, unsure, Unsure),
    set_key(Unsure, exceptional_circumstances_for_contracting, false, Profile),
    tlpt_provider_selection_status(Profile, selection_requirements_not_met([selection_point_c]), _).
test(e7_exception_permits_contracting) :-
    fixture(threat_intelligence_references_below_minimum_with_exception, Profile),
    tlpt_provider_selection_status(Profile, contracting_permitted_by_exception([selection_point_c]), _).
test(e7_near_miss_unrecorded_measures_are_not_met) :-
    fixture(threat_intelligence_references_below_minimum_with_exception, Base),
    set_key(Base, risk_mitigation_measures_recorded, false, Profile),
    tlpt_provider_selection_status(Profile, selection_requirements_not_met([selection_point_c]), _).
test(f1_single_authority_keeps_its_meaning) :-
    tlpt_authority_reference([attribute(tlpt_form, pooled), attribute(several_tlpt_authorities_involved, false)], tlpt_authority_of_the_financial_entity, _).
test(f5_near_miss_several_authorities_means_the_lead) :-
    tlpt_authority_reference([attribute(tlpt_form, pooled), attribute(several_tlpt_authorities_involved, true)], lead_tlpt_authority, _).
test(f2_individual_test_keeps_its_meaning) :-
    tlpt_authority_reference([attribute(tlpt_form, individual)], tlpt_authority_of_the_financial_entity, _).
test(f3_near_miss_without_form_asks_it) :-
    tlpt_authority_reference([attribute(several_tlpt_authorities_involved, true)], indeterminate([tlpt_form]), []).
test(f1_a_false_fact_decides_before_the_form_is_read) :-
    tlpt_authority_reference([attribute(several_tlpt_authorities_involved, false)], tlpt_authority_of_the_financial_entity, _).
test(f4_several_authorities_is_asked) :-
    tlpt_authority_reference([attribute(tlpt_form, joint)], indeterminate([several_tlpt_authorities_involved]), []).
test(input_an_unknown_key_is_refused) :-
    fixture(unknown_key_profile, Profile),
    identified(Profile, input_problems([unknown_key(financial_entity_is_microenterprise)])).
test(input_near_miss_without_the_unknown_key_asks_the_point) :-
    fixture(unknown_key_profile, Base),
    remove_key(Base, financial_entity_is_microenterprise, Profile),
    identified(Profile, indeterminate([credit_institution_is_or_is_part_of_g_sii_or_o_sii])).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    dora_tlpt_identification_and_organisation_profile_for(todo_baseline_subject, Profile),
    findall(Status, dora_tlpt_identification_and_organisation_status(Profile, Status), [BaselineStatus]),
    dora_tlpt_identification_and_organisation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_tlpt_identification_and_organisation_status(Profile, Other).
test(a2_near_miss_payment_institution_is_not_left, fail) :-
    fixture(exempted_payment_institution_no_point, Base),
    set_key(Base, dora_entity_type, payment_institution, Profile),
    identified(Profile, left_to_assessment_under_article_2_1).
test(a3_near_miss_with_second_year_does_not_ask_it, fail) :-
    fixture(payment_institution_second_year_missing, Base),
    set_key(Base, payment_transactions_total_value_eur_second_preceding_calendar_year, 200000000000, Profile),
    identified(Profile, indeterminate([payment_transactions_total_value_eur_second_preceding_calendar_year])).
test(a4_near_miss_one_euro_over_is_not_left, fail) :-
    fixture(payment_institution_above_limit, Profile),
    identified(Profile, left_to_assessment_under_article_2_1).
test(a5_near_miss_assessment_false_is_not_not_justified, fail) :-
    fixture(central_counterparty_assessment_not_justified, Base),
    set_key(Base, tlpt_authority_assessment_indicates_tlpt_not_justified, false, Profile),
    identified(Profile, tlpt_not_justified_on_assessment).
test(a6_near_miss_with_assessment_is_not_asked, fail) :-
    fixture(central_securities_depository_listed, Profile),
    identified(Profile, indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified])).
test(a7_near_miss_not_systemic_is_not_required, fail) :-
    fixture(credit_institution_not_systemic, Profile),
    identified(Profile, shall_be_required_to_perform_tlpt(_)).
test(a8_near_miss_with_group_fact_false_is_not_asked, fail) :-
    fixture(central_counterparty_group_fact_missing, Base),
    set_key(Base, several_group_entities_meet_article_2_2_criteria, false, Profile),
    identified(Profile, indeterminate([several_group_entities_meet_article_2_2_criteria])).
test(a9_near_miss_with_decision_is_not_asked, fail) :-
    fixture(group_entity_individual_requirement_relevant, Profile),
    identified(Profile, indeterminate(_)).
test(a10_near_miss_relevant_is_not_not_relevant, fail) :-
    fixture(group_entity_individual_requirement_relevant, Profile),
    identified(Profile, individual_requirement_not_relevant).
test(a10_near_miss_decided_is_not_awaited, fail) :-
    fixture(group_entity_individual_requirement_not_relevant, Profile),
    identified(Profile, individual_requirement_awaits_decision).
test(b1_near_miss_with_form_is_not_asked, fail) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, individual)], indeterminate(_), _).
test(b4_near_miss_with_lead_decision_is_not_asked, fail) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, joint), attribute(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, true), attribute(lead_tlpt_authority_decided_otherwise_on_following_each_step, true)], indeterminate(_), _).
test(b5_near_miss_other_entity_does_not_assess_them, fail) :-
    fixture(pooled_test_designated_entity_all_performed, Base),
    set_key(Base, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, false, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    member(assessment_of_risks_of_involving_multiple_financial_entities, Duties).
test(c1_near_miss_all_performed_is_not_incomplete, fail) :-
    fixture(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_complete(Profile, incomplete, _).
test(c2_near_miss_failed_duty_is_not_complete, fail) :-
    fixture(individual_test_control_team_lead_not_appointed, Profile),
    tlpt_organisation_duties_complete(Profile, complete, _).
test(c4_near_miss_performed_duty_is_not_referred, fail) :-
    fixture(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_complete(Profile, needs_legal_review(_, _), _).
test(d1_near_miss_with_every_key_is_not_asked, fail) :-
    fixture(individual_test_control_team_lead_not_appointed, Profile),
    tlpt_organisation_duties_outstanding(Profile, indeterminate(_), _).
test(d2_near_miss_false_duty_is_not_referred, fail) :-
    fixture(individual_test_control_team_lead_not_appointed, Profile),
    tlpt_organisation_duties_outstanding(Profile, needs_legal_review(_, _), _).
test(d3_near_miss_not_decided_otherwise_is_not_none, fail) :-
    fixture(joint_test_not_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, none_outstanding, _).
test(e1_near_miss_with_the_fact_is_not_asked, fail) :-
    fixture(threat_intelligence_only_selection_met, Profile),
    tlpt_provider_selection_status(Profile, indeterminate(_), _).
test(e3_near_miss_two_references_are_not_met, fail) :-
    fixture(threat_intelligence_references_below_minimum, Profile),
    tlpt_provider_selection_status(Profile, selection_requirements_met, _).
test(e4_near_miss_false_exception_key_is_not_asked, fail) :-
    fixture(threat_intelligence_references_below_minimum, Profile),
    tlpt_provider_selection_status(Profile, indeterminate(_), _).
test(e5_near_miss_judged_requirement_is_not_referred, fail) :-
    fixture(threat_intelligence_knowledge_unsure_without_exception, Base),
    set_key(Base, threat_intelligence_staff_displays_appropriate_knowledge_and_skills, true, Profile),
    tlpt_provider_selection_status(Profile, needs_legal_review(_, _), _).
test(e7_near_miss_unrecorded_measures_do_not_permit, fail) :-
    fixture(threat_intelligence_references_below_minimum_with_exception, Base),
    set_key(Base, risk_mitigation_measures_recorded, false, Profile),
    tlpt_provider_selection_status(Profile, contracting_permitted_by_exception(_), _).
test(f5_near_miss_several_authorities_is_not_own, fail) :-
    tlpt_authority_reference([attribute(tlpt_form, pooled), attribute(several_tlpt_authorities_involved, true)], tlpt_authority_of_the_financial_entity, _).
test(f3_near_miss_without_form_is_not_own, fail) :-
    tlpt_authority_reference([attribute(several_tlpt_authorities_involved, true)], tlpt_authority_of_the_financial_entity, _).
test(f4_near_miss_individual_is_not_asked, fail) :-
    tlpt_authority_reference([attribute(tlpt_form, individual)], indeterminate(_), _).
test(input_near_miss_without_the_unknown_key_is_not_refused, fail) :-
    fixture(unknown_key_profile, Base),
    remove_key(Base, financial_entity_is_microenterprise, Profile),
    identified(Profile, input_problems(_)).

set_key(Profile, KeyAtom, Value, Updated) :-
    exclude(has_key(KeyAtom), Profile, KeptAttributes),
    append(KeptAttributes, [attribute(KeyAtom, Value)], Updated).

remove_key(Profile, KeyAtom, Updated) :-
    exclude(has_key(KeyAtom), Profile, Updated).

has_key(KeyAtom, attribute(ElementKey, _)) :-
    ElementKey == KeyAtom.

fixture(Subject, Profile) :-
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile).

identified(Profile, Result) :-
    tlpt_identification_status(Profile, Result, _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, a2_exempted_payment_institution_is_left_to_assessment, a2_near_miss_payment_institution_is_required, a3_missing_second_year_is_asked, a3_near_miss_with_second_year_asks_the_assessment, a3_a_figure_at_the_limit_settles_the_point_without_asking, a4_payment_at_limit_is_left, a4_near_miss_one_euro_over_is_required, a4_life_insurer_at_three_and_a_half_percent_is_left, a4_near_miss_life_insurer_over_the_share_is_required, a4_near_miss_non_life_insurer_skips_the_share_test, a5_assessment_says_not_justified, a5_near_miss_assessment_false_is_required, a5_unless_words_come_before_the_group_rule, a6_assessment_outcome_is_asked, a6_near_miss_with_assessment_is_required, a7_systemic_credit_institution_is_required, a7_near_miss_not_systemic_is_left, a8_group_fact_is_asked, a8_near_miss_with_group_fact_false_is_required, a9_decision_is_asked, a9_near_miss_relevant_decision_is_required, a10_not_relevant_decision, a10_awaited_decision, b1_form_is_asked, b2_near_miss_individual_lists_duties, b3_designation_is_asked_for_a_pooled_test, b4_lead_decision_is_asked, b5_designated_entity_assesses_multiple_entity_risks, b5_near_miss_other_entity_cooperates, c1_a_failed_duty_is_incomplete, c2_all_performed_is_complete, c1_both_designation_duties_false_is_incomplete_without_asking, c3_near_miss_one_designation_duty_true_asks_designation, c3_an_absent_always_duty_is_asked, c3_the_empty_profile_asks_a_decisive_duty_key_first, c4_unsure_duty_is_referred, d1_a_false_duty_does_not_end_the_question, d1_the_empty_profile_asks_the_form_first, d2_unsure_duty_is_referred, d3_decided_otherwise_leaves_none_outstanding, d3_near_miss_not_decided_otherwise_lists_the_step_duty, e1_use_of_external_testers_is_asked, e1_not_read_when_every_external_requirement_is_met, e2_a_missing_requirement_key_is_asked, e2_the_second_key_of_a_failed_requirement_is_not_asked, e3_requirements_met, e4_exception_key_is_asked, e5_unsure_requirement_is_referred, e5_near_miss_judged_requirement_is_met, e6_unsure_exception_judgement_is_referred, e6_a_false_exception_key_makes_the_unsure_one_irrelevant, e7_exception_permits_contracting, e7_near_miss_unrecorded_measures_are_not_met, f1_single_authority_keeps_its_meaning, f5_near_miss_several_authorities_means_the_lead, f2_individual_test_keeps_its_meaning, f3_near_miss_without_form_asks_it, f1_a_false_fact_decides_before_the_form_is_read, f4_several_authorities_is_asked, input_an_unknown_key_is_refused, input_near_miss_without_the_unknown_key_asks_the_point]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, a2_near_miss_payment_institution_is_not_left, a3_near_miss_with_second_year_does_not_ask_it, a4_near_miss_one_euro_over_is_not_left, a5_near_miss_assessment_false_is_not_not_justified, a6_near_miss_with_assessment_is_not_asked, a7_near_miss_not_systemic_is_not_required, a8_near_miss_with_group_fact_false_is_not_asked, a9_near_miss_with_decision_is_not_asked, a10_near_miss_relevant_is_not_not_relevant, a10_near_miss_decided_is_not_awaited, b1_near_miss_with_form_is_not_asked, b4_near_miss_with_lead_decision_is_not_asked, b5_near_miss_other_entity_does_not_assess_them, c1_near_miss_all_performed_is_not_incomplete, c2_near_miss_failed_duty_is_not_complete, c4_near_miss_performed_duty_is_not_referred, d1_near_miss_with_every_key_is_not_asked, d2_near_miss_false_duty_is_not_referred, d3_near_miss_not_decided_otherwise_is_not_none, e1_near_miss_with_the_fact_is_not_asked, e3_near_miss_two_references_are_not_met, e4_near_miss_false_exception_key_is_not_asked, e5_near_miss_judged_requirement_is_not_referred, e7_near_miss_unrecorded_measures_do_not_permit, f5_near_miss_several_authorities_is_not_own, f3_near_miss_without_form_is_not_own, f4_near_miss_individual_is_not_asked, input_near_miss_without_the_unknown_key_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
