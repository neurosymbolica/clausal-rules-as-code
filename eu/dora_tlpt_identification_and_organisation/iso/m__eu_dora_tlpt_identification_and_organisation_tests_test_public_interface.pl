% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2, min_list/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [tlpt_identification_status/3, tlpt_organisation_duties_required/3, tlpt_organisation_duties_complete/3, tlpt_organisation_duties_outstanding/3, tlpt_provider_selection_status/3, tlpt_authority_reference/3, decide_dora_tlpt_identification_and_organisation/2, dora_tlpt_identification_and_organisation_status/2, dora_tlpt_identification_and_organisation_checklist/2, dora_tlpt_identification_and_organisation_decision_resolvable/1]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_queries, [dora_tlpt_identification_and_organisation_what_if/4]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_subject/1, dora_tlpt_identification_and_organisation_profile_for/2, dora_tlpt_identification_and_organisation_assess/2]).

expected_identification(credit_institution_systemic, shall_be_required_to_perform_tlpt(point_a), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_a)]).
expected_identification(credit_institution_not_systemic, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(payment_institution_above_limit, shall_be_required_to_perform_tlpt(point_b), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_b)]).
expected_identification(payment_institution_at_limit, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(electronic_money_institution_mixed_measures, shall_be_required_to_perform_tlpt(point_c), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_c)]).
expected_identification(electronic_money_institution_at_limit, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(central_securities_depository_listed, shall_be_required_to_perform_tlpt(point_d), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_d)]).
expected_identification(central_counterparty_assessment_justified, shall_be_required_to_perform_tlpt(point_e), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_e)]).
expected_identification(central_counterparty_assessment_not_justified, tlpt_not_justified_on_assessment, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(trading_venue_union_share, shall_be_required_to_perform_tlpt(point_f), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_f)]).
expected_identification(trading_venue_without_electronic_system, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(life_insurer_above_asset_share, shall_be_required_to_perform_tlpt(point_g), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_g)]).
expected_identification(life_insurer_at_asset_share, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(non_life_insurer_above_provisions, shall_be_required_to_perform_tlpt(point_g), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_g)]).
expected_identification(non_life_insurer_at_provisions, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(reinsurer_above_ten_percent, shall_be_required_to_perform_tlpt(point_g), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_g)]).
expected_identification(reinsurer_at_ten_percent, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(reinsurer_sector_zero, shall_be_required_to_perform_tlpt(point_g), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_g)]).
expected_identification(reinsurer_at_subset_premium, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(group_entity_individual_requirement_relevant, shall_be_required_to_perform_tlpt(point_e), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_e)]).
expected_identification(group_entity_individual_requirement_not_relevant, individual_requirement_not_relevant, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_3)]).
expected_identification(group_entity_decision_awaited, individual_requirement_awaits_decision, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_3)]).
expected_identification(investment_firm_no_point, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(exempted_payment_institution_no_point, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
expected_identification(entity_type_missing, indeterminate([dora_entity_type]), []).
expected_identification(payment_institution_second_year_missing, indeterminate([payment_transactions_total_value_eur_second_preceding_calendar_year]), []).
expected_identification(central_securities_depository_assessment_missing, indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified]), []).
expected_identification(central_counterparty_group_fact_missing, indeterminate([several_group_entities_meet_article_2_2_criteria]), []).
expected_identification(group_entity_decision_missing, indeterminate([tlpt_authorities_decision_on_individual_requirement]), []).
expected_identification(individual_test_all_duties_performed, indeterminate([dora_entity_type]), []).
expected_identification(individual_test_control_team_lead_not_appointed, indeterminate([dora_entity_type]), []).
expected_identification(individual_test_control_team_lead_unsure, indeterminate([dora_entity_type]), []).
expected_identification(pooled_test_designated_entity_all_performed, indeterminate([dora_entity_type]), []).
expected_identification(joint_test_decided_otherwise_step_not_followed, indeterminate([dora_entity_type]), []).
expected_identification(joint_test_not_decided_otherwise_step_not_followed, indeterminate([dora_entity_type]), []).
expected_identification(threat_intelligence_only_selection_met, indeterminate([dora_entity_type]), []).
expected_identification(threat_intelligence_references_below_minimum, indeterminate([dora_entity_type]), []).
expected_identification(threat_intelligence_references_below_minimum_with_exception, indeterminate([dora_entity_type]), []).
expected_identification(external_testers_selection_met, indeterminate([dora_entity_type]), []).
expected_identification(red_team_manager_experience_below_minimum, indeterminate([dora_entity_type]), []).
expected_identification(threat_intelligence_knowledge_unsure, indeterminate([dora_entity_type]), []).
expected_identification(threat_intelligence_knowledge_unsure_without_exception, indeterminate([dora_entity_type]), []).
expected_identification(central_counterparty_fully_compliant, shall_be_required_to_perform_tlpt(point_e), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_e)]).
expected_identification(unknown_key_profile, input_problems([unknown_key(financial_entity_is_microenterprise)]), []).
expected_identification(float_figure_profile, input_problems([wrong_type(gross_written_premium_eur)]), []).
expected_identification(duplicate_key_profile, input_problems([duplicate_key(tlpt_form)]), []).

expected_item(individual_test_all_duties_performed, tlpt_organisation_duties, complete).
expected_item(individual_test_control_team_lead_not_appointed, tlpt_organisation_duties, incomplete).
expected_item(pooled_test_designated_entity_all_performed, tlpt_organisation_duties, complete).
expected_item(joint_test_decided_otherwise_step_not_followed, tlpt_organisation_duties, complete).
expected_item(joint_test_not_decided_otherwise_step_not_followed, tlpt_organisation_duties, incomplete).
expected_item(central_counterparty_fully_compliant, tlpt_organisation_duties, complete).
expected_item(individual_test_all_duties_performed, tlpt_authority_reference, tlpt_authority_of_the_financial_entity).
expected_item(pooled_test_designated_entity_all_performed, tlpt_authority_reference, lead_tlpt_authority).
expected_item(joint_test_decided_otherwise_step_not_followed, tlpt_authority_reference, tlpt_authority_of_the_financial_entity).
expected_item(central_counterparty_fully_compliant, tlpt_authority_reference, tlpt_authority_of_the_financial_entity).
expected_item(threat_intelligence_only_selection_met, tlpt_provider_selection, selection_requirements_met).
expected_item(threat_intelligence_references_below_minimum, tlpt_provider_selection, selection_requirements_not_met([selection_point_c])).
expected_item(threat_intelligence_references_below_minimum_with_exception, tlpt_provider_selection, contracting_permitted_by_exception([selection_point_c])).
expected_item(external_testers_selection_met, tlpt_provider_selection, selection_requirements_met).
expected_item(red_team_manager_experience_below_minimum, tlpt_provider_selection, selection_requirements_not_met([selection_point_f_i])).
expected_item(threat_intelligence_knowledge_unsure, tlpt_provider_selection, indeterminate([exceptional_circumstances_for_contracting])).
expected_item(central_counterparty_fully_compliant, tlpt_provider_selection, selection_requirements_met).
expected_item(entity_type_missing, tlpt_provider_selection, indeterminate([external_testers_used])).
expected_item(entity_type_missing, tlpt_authority_reference, indeterminate([tlpt_form])).

near_miss(credit_institution_systemic, credit_institution_not_systemic).
near_miss(payment_institution_above_limit, payment_institution_at_limit).
near_miss(electronic_money_institution_mixed_measures, electronic_money_institution_at_limit).
near_miss(central_counterparty_assessment_justified, central_counterparty_assessment_not_justified).
near_miss(trading_venue_union_share, trading_venue_without_electronic_system).
near_miss(life_insurer_above_asset_share, life_insurer_at_asset_share).
near_miss(non_life_insurer_above_provisions, non_life_insurer_at_provisions).
near_miss(reinsurer_above_ten_percent, reinsurer_at_ten_percent).
near_miss(reinsurer_sector_zero, reinsurer_at_subset_premium).
near_miss(group_entity_individual_requirement_relevant, group_entity_individual_requirement_not_relevant).

subject_profile(Subject, Profile) :-
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile).

checklist_result(Subject, ItemName, Result) :-
    subject_profile(Subject, Profile),
    dora_tlpt_identification_and_organisation_checklist(Profile, Checklist),
    member(item(ItemName, Result, _), Checklist).

answer_count(Profile, Query, Count) :-
    findall(Result, call(Query, Profile, Result, _), Results),
    length(Results, Count).

referral_context_tail([]).
referral_context_tail([provenance(_, _)]).

test(every_subject_has_an_expected_identification) :-
    findall(Subject, dora_tlpt_identification_and_organisation_subject(Subject), Subjects),
    findall(Subject, expected_identification(Subject, _, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected.
test(every_subject_resolves_to_its_expected_identification) :-
    findall(Subject, expected_identification(Subject, _, _), ExpectedSubjects),
    findall(Subject, (expected_identification(Subject, Result, Citations), dora_tlpt_identification_and_organisation_assess(Subject, dora_tlpt_identification_and_organisation_verdict(ActualResult, ActualCitations)), ActualResult == Result, ActualCitations == Citations), MatchedSubjects),
    MatchedSubjects == ExpectedSubjects.
test(every_near_miss_control_gets_a_different_answer) :-
    findall(Positive, near_miss(Positive, _), Positives),
    findall(Positive, (near_miss(Positive, Control), dora_tlpt_identification_and_organisation_assess(Positive, dora_tlpt_identification_and_organisation_verdict(PositiveResult, _)), dora_tlpt_identification_and_organisation_assess(Control, dora_tlpt_identification_and_organisation_verdict(ControlResult, _)), PositiveResult \== ControlResult), Differing),
    Differing == Positives.
test(payment_institution_above_limit_is_required) :-
    dora_tlpt_identification_and_organisation_assess(payment_institution_above_limit, dora_tlpt_identification_and_organisation_verdict(shall_be_required_to_perform_tlpt(point_b), _)).
test(life_insurer_at_exactly_three_and_a_half_percent_is_left_to_assessment) :-
    subject_profile(life_insurer_at_asset_share, Profile),
    tlpt_identification_status(Profile, left_to_assessment_under_article_2_1, _).
test(unless_words_take_the_central_counterparty_off_the_list) :-
    subject_profile(central_counterparty_assessment_not_justified, Profile),
    dora_tlpt_identification_and_organisation_status(Profile, tlpt_not_justified_on_assessment).
test(decide_wraps_the_identification_answer) :-
    subject_profile(credit_institution_systemic, Profile),
    decide_dora_tlpt_identification_and_organisation(Profile, dora_tlpt_identification_and_organisation_verdict(shall_be_required_to_perform_tlpt(point_a), [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_a)])).
test(every_subject_is_resolvable) :-
    findall(Subject, dora_tlpt_identification_and_organisation_subject(Subject), Subjects),
    findall(Subject, (dora_tlpt_identification_and_organisation_subject(Subject), subject_profile(Subject, Profile), dora_tlpt_identification_and_organisation_decision_resolvable(Profile)), Resolvable),
    Resolvable == Subjects.
test(individual_test_owes_twenty_duties) :-
    subject_profile(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), Citations),
    length(Duties, 20),
    Duties = [control_team_lead_appointment|_],
    last(Duties, record_of_provider_documentation),
    member(cite(eu_reg_2025_1190_art_4_1), Citations).
test(pooled_designated_entity_owes_twenty_four_duties) :-
    subject_profile(pooled_test_designated_entity_all_performed, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    length(Duties, 24),
    member(assessment_of_risks_of_involving_multiple_financial_entities, Duties),
    last(Duties, following_each_step_of_articles_9_to_15).
test(joint_entity_decided_otherwise_owes_twenty_three_duties) :-
    subject_profile(joint_test_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    length(Duties, 23),
    member(cooperation_with_control_team_of_designated_financial_entity, Duties).
test(all_duties_performed_are_complete) :-
    subject_profile(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_complete(Profile, complete, [cite(eu_reg_2025_1190_art_4_1), cite(eu_reg_2025_1190_art_4_2), cite(eu_reg_2025_1190_art_5_1), cite(eu_reg_2025_1190_art_5_2), cite(eu_reg_2025_1190_art_6_1), cite(eu_reg_2025_1190_art_6_2), cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2), cite(eu_reg_2025_1190_art_8_1)]).
test(nothing_outstanding_when_all_duties_performed) :-
    subject_profile(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_outstanding(Profile, none_outstanding, _).
test(lead_not_appointed_is_outstanding) :-
    subject_profile(individual_test_control_team_lead_not_appointed, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding([control_team_lead_appointment]), [cite(eu_reg_2025_1190_art_4_1)]).
test(step_not_followed_is_outstanding_unless_decided_otherwise) :-
    subject_profile(joint_test_not_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding([following_each_step_of_articles_9_to_15]), [cite(eu_reg_2025_1190_art_8_1)]).
test(step_not_followed_is_not_outstanding_when_decided_otherwise) :-
    subject_profile(joint_test_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, none_outstanding, _).
test(unsure_lead_appointment_is_referred) :-
    checklist_result(individual_test_control_team_lead_unsure, tlpt_organisation_duties, needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), [inputs_relied_on([tlpt_form - individual, control_team_lead_appointed - unsure|_])])).
test(duty_referral_context_holds_inputs_and_at_most_one_provenance_item) :-
    subject_profile(individual_test_control_team_lead_unsure, Profile),
    tlpt_organisation_duties_outstanding(Profile, needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), Context), []),
    Context = [inputs_relied_on([tlpt_form - individual|_])|Tail],
    referral_context_tail(Tail).
test(selection_referral_context_holds_inputs_and_at_most_one_provenance_item) :-
    subject_profile(threat_intelligence_knowledge_unsure_without_exception, Profile),
    tlpt_provider_selection_status(Profile, needs_legal_review(_, Context), []),
    Context = [inputs_relied_on(_)|Tail],
    referral_context_tail(Tail).
test(every_checklist_item_resolves_to_its_expected_answer) :-
    findall(Subject - ItemName, expected_item(Subject, ItemName, _), Expected),
    findall(Subject - ItemName, (expected_item(Subject, ItemName, Result), checklist_result(Subject, ItemName, ActualResult), ActualResult == Result), Matched),
    Matched == Expected.
test(every_subject_has_a_four_item_checklist) :-
    findall(Length, (dora_tlpt_identification_and_organisation_subject(Subject), subject_profile(Subject, Profile), dora_tlpt_identification_and_organisation_checklist(Profile, Checklist), length(Checklist, Length)), Lengths),
    sort(Lengths, [4]).
test(fully_compliant_checklist_cites_every_item) :-
    subject_profile(central_counterparty_fully_compliant, Profile),
    dora_tlpt_identification_and_organisation_checklist(Profile, Checklist),
    findall(Count, (member(item(_, _, Citations), Checklist), length(Citations, Count)), Counts),
    length(Counts, 4),
    min_list(Counts, Smallest),
    Smallest >= 1.
test(references_below_minimum_without_exception_is_not_met) :-
    checklist_result(threat_intelligence_references_below_minimum, tlpt_provider_selection, selection_requirements_not_met([selection_point_c])).
test(unsure_knowledge_with_failed_exception_is_referred) :-
    subject_profile(threat_intelligence_knowledge_unsure_without_exception, Profile),
    tlpt_provider_selection_status(Profile, needs_legal_review(open_textured(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, cite(eu_reg_2025_1190_art_7_1)), [inputs_relied_on([external_testers_used - false|_])]), []).
test(several_authorities_in_a_pooled_test_mean_the_lead) :-
    subject_profile(pooled_test_designated_entity_all_performed, Profile),
    tlpt_authority_reference(Profile, lead_tlpt_authority, [cite(eu_reg_2025_1190_art_8_2)]).
test(a_well_formed_profile_has_no_problem) :-
    subject_profile(reinsurer_at_subset_premium, Profile),
    dora_tlpt_identification_and_organisation_input_problems(Profile, []).
test(a_float_figure_is_wrong_type) :-
    subject_profile(float_figure_profile, Profile),
    dora_tlpt_identification_and_organisation_input_problems(Profile, [wrong_type(gross_written_premium_eur)]).
test(a_repeated_key_is_a_duplicate) :-
    subject_profile(duplicate_key_profile, Profile),
    tlpt_organisation_duties_required(Profile, input_problems([duplicate_key(tlpt_form)]), []).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    dora_tlpt_identification_and_organisation_input_problems(not_a_list, [wrong_type(profile)]).
test(what_if_crosses_the_payment_limit) :-
    subject_profile(payment_institution_at_limit, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000001, shall_be_required_to_perform_tlpt(point_b)).
test(what_if_back_at_the_limit_is_left_to_assessment) :-
    subject_profile(payment_institution_above_limit, Profile),
    dora_tlpt_identification_and_organisation_what_if(Profile, payment_transactions_total_value_eur_second_preceding_calendar_year, 150000000000, left_to_assessment_under_article_2_1).
test(every_query_gives_exactly_one_answer_on_every_subject) :-
    Queries = [tlpt_identification_status, tlpt_organisation_duties_required, tlpt_organisation_duties_complete, tlpt_organisation_duties_outstanding, tlpt_provider_selection_status, tlpt_authority_reference],
    findall(Count, (dora_tlpt_identification_and_organisation_subject(Subject), subject_profile(Subject, Profile), member(Query, Queries), answer_count(Profile, Query, Count)), Counts),
    sort(Counts, [1]).

test(payment_institution_at_limit_is_not_required, fail) :-
    dora_tlpt_identification_and_organisation_assess(payment_institution_at_limit, dora_tlpt_identification_and_organisation_verdict(shall_be_required_to_perform_tlpt(_), _)).
test(life_insurer_at_exactly_three_and_a_half_percent_is_not_required, fail) :-
    subject_profile(life_insurer_at_asset_share, Profile),
    tlpt_identification_status(Profile, shall_be_required_to_perform_tlpt(_), _).
test(unless_words_do_not_require_the_central_counterparty, fail) :-
    subject_profile(central_counterparty_assessment_not_justified, Profile),
    dora_tlpt_identification_and_organisation_status(Profile, shall_be_required_to_perform_tlpt(_)).
test(individual_test_does_not_cite_article_6, fail) :-
    subject_profile(individual_test_all_duties_performed, Profile),
    tlpt_organisation_duties_required(Profile, required(_), Citations),
    member(cite(eu_reg_2025_1190_art_6_1), Citations).
test(pooled_designated_entity_does_not_owe_cooperation, fail) :-
    subject_profile(pooled_test_designated_entity_all_performed, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    member(cooperation_with_control_team_of_designated_financial_entity, Duties).
test(joint_entity_decided_otherwise_does_not_follow_each_step, fail) :-
    subject_profile(joint_test_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_required(Profile, required(Duties), _),
    member(following_each_step_of_articles_9_to_15, Duties).
test(lead_not_appointed_is_not_complete, fail) :-
    subject_profile(individual_test_control_team_lead_not_appointed, Profile),
    tlpt_organisation_duties_complete(Profile, complete, _).
test(unsure_lead_appointment_is_not_complete, fail) :-
    checklist_result(individual_test_control_team_lead_unsure, tlpt_organisation_duties, complete).
test(a_provenance_item_never_stands_first_in_the_context, fail) :-
    subject_profile(individual_test_control_team_lead_unsure, Profile),
    tlpt_organisation_duties_complete(Profile, needs_legal_review(_, [provenance(_, _)|_]), _).
test(references_below_minimum_is_not_selection_met, fail) :-
    checklist_result(threat_intelligence_references_below_minimum, tlpt_provider_selection, selection_requirements_met).
test(individual_test_never_means_the_lead, fail) :-
    subject_profile(individual_test_all_duties_performed, Profile),
    tlpt_authority_reference(Profile, lead_tlpt_authority, _).

cp_test_names([every_subject_has_an_expected_identification, every_subject_resolves_to_its_expected_identification, every_near_miss_control_gets_a_different_answer, payment_institution_above_limit_is_required, life_insurer_at_exactly_three_and_a_half_percent_is_left_to_assessment, unless_words_take_the_central_counterparty_off_the_list, decide_wraps_the_identification_answer, every_subject_is_resolvable, individual_test_owes_twenty_duties, pooled_designated_entity_owes_twenty_four_duties, joint_entity_decided_otherwise_owes_twenty_three_duties, all_duties_performed_are_complete, nothing_outstanding_when_all_duties_performed, lead_not_appointed_is_outstanding, step_not_followed_is_outstanding_unless_decided_otherwise, step_not_followed_is_not_outstanding_when_decided_otherwise, unsure_lead_appointment_is_referred, duty_referral_context_holds_inputs_and_at_most_one_provenance_item, selection_referral_context_holds_inputs_and_at_most_one_provenance_item, every_checklist_item_resolves_to_its_expected_answer, every_subject_has_a_four_item_checklist, fully_compliant_checklist_cites_every_item, references_below_minimum_without_exception_is_not_met, unsure_knowledge_with_failed_exception_is_referred, several_authorities_in_a_pooled_test_mean_the_lead, a_well_formed_profile_has_no_problem, a_float_figure_is_wrong_type, a_repeated_key_is_a_duplicate, a_term_that_is_not_a_list_is_not_a_profile, what_if_crosses_the_payment_limit, what_if_back_at_the_limit_is_left_to_assessment, every_query_gives_exactly_one_answer_on_every_subject]).
cp_test_fail_names([payment_institution_at_limit_is_not_required, life_insurer_at_exactly_three_and_a_half_percent_is_not_required, unless_words_do_not_require_the_central_counterparty, individual_test_does_not_cite_article_6, pooled_designated_entity_does_not_owe_cooperation, joint_entity_decided_otherwise_does_not_follow_each_step, lead_not_appointed_is_not_complete, unsure_lead_appointment_is_not_complete, a_provenance_item_never_stands_first_in_the_context, references_below_minimum_is_not_selection_met, individual_test_never_means_the_lead]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
