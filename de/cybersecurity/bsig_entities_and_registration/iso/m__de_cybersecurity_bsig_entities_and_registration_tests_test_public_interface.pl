% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [decide_bsig_entities_and_registration/2, bsig_entities_and_registration_status/2, bsig_entities_and_registration_checklist/2, bsig_entities_and_registration_decision_resolvable/1, bsig_entities_and_registration_status_values/1, bsig_entity_class/3, bsig_registration_duty/3, bsig_registration_deadline/5, bsig_registration_change_deadline/5, bsig_registration_content/4]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_subject/1, bsig_entities_and_registration_profile_for/2, bsig_entities_and_registration_assess/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).

class_of(Subject, Status) :-
    bsig_entities_and_registration_assess(Subject, bsig_entities_and_registration_verdict(Status, _Citations)).

duty_of(Subject, Duty, Citations) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    bsig_registration_duty(Profile, Duty, Citations).

one_verdict(Subject) :-
    findall(Verdict, bsig_entities_and_registration_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

one_duty(Subject) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    findall(Duty, bsig_registration_duty(Profile, Duty, _), Duties),
    length(Duties, 1).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, bsig_entities_and_registration_subject(Subject), Subjects),
    length(Subjects, 34),
    maplist(one_verdict, Subjects).
test(every_subject_has_exactly_one_duty_answer) :-
    findall(Subject, bsig_entities_and_registration_subject(Subject), Subjects),
    maplist(one_duty, Subjects).
test(the_class_values_are_the_five_atoms) :-
    bsig_entities_and_registration_status_values(StatusValues),
    StatusValues == [besonders_wichtige_einrichtung, wichtige_einrichtung, einrichtung_der_bundesverwaltung, not_covered, outside_the_act].
test(outside_the_act_operator_is_outside_the_act) :-
    bsig_entities_and_registration_assess(outside_the_act_operator, bsig_entities_and_registration_verdict(outside_the_act, [cite(de_bsig_28_8_1)])).
test(critical_facility_operator_is_besonders_wichtig) :-
    bsig_entities_and_registration_assess(critical_facility_operator, bsig_entities_and_registration_verdict(besonders_wichtige_einrichtung, [cite(de_bsig_28_1_1)])).
test(no_listed_einrichtungsart_is_not_covered) :-
    bsig_entities_and_registration_assess(no_listed_einrichtungsart_small, bsig_entities_and_registration_verdict(not_covered, [cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)])).
test(federal_administration_entity_has_its_own_class) :-
    bsig_entities_and_registration_assess(federal_administration_entity, bsig_entities_and_registration_verdict(einrichtung_der_bundesverwaltung, [cite(de_bsig_28_1_2), cite(de_bsig_28_2_2), cite(de_bsig_29_1_1)])).
test(federal_administration_operator_is_besonders_wichtig) :-
    class_of(federal_administration_operator, besonders_wichtige_einrichtung).
test(small_dns_provider_is_besonders_wichtig) :-
    class_of(dns_service_provider_small, besonders_wichtige_einrichtung).
test(small_qualified_trust_provider_is_besonders_wichtig) :-
    class_of(qualified_trust_small, besonders_wichtige_einrichtung).
test(small_non_qualified_trust_provider_is_wichtig) :-
    bsig_entities_and_registration_assess(non_qualified_trust_small, bsig_entities_and_registration_verdict(wichtige_einrichtung, [cite(de_bsig_28_2_1)])).
test(telecommunications_at_fifty_employees_is_besonders_wichtig) :-
    class_of(telecommunications_at_fifty_employees, besonders_wichtige_einrichtung).
test(telecommunications_at_forty_nine_employees_is_wichtig) :-
    class_of(telecommunications_at_forty_nine_employees, wichtige_einrichtung).
test(telecommunications_above_ten_million_is_besonders_wichtig) :-
    class_of(telecommunications_above_ten_million, besonders_wichtige_einrichtung).
test(telecommunications_balance_at_ten_million_is_wichtig) :-
    class_of(telecommunications_balance_at_ten_million, wichtige_einrichtung).
test(large_non_qualified_trust_provider_is_besonders_wichtig) :-
    class_of(non_qualified_trust_large, besonders_wichtige_einrichtung).
test(non_qualified_trust_at_two_hundred_forty_nine_is_wichtig) :-
    class_of(non_qualified_trust_at_two_hundred_forty_nine_employees, wichtige_einrichtung).
test(anlage_1_at_two_hundred_fifty_is_besonders_wichtig) :-
    class_of(anlage_1_at_two_hundred_fifty_employees, besonders_wichtige_einrichtung).
test(anlage_1_at_two_hundred_forty_nine_is_wichtig) :-
    class_of(anlage_1_at_two_hundred_forty_nine_employees, wichtige_einrichtung).
test(anlage_1_at_fifty_is_wichtig) :-
    class_of(anlage_1_at_fifty_employees, wichtige_einrichtung).
test(anlage_1_at_forty_nine_is_not_covered) :-
    class_of(anlage_1_at_forty_nine_employees, not_covered).
test(anlage_1_large_money_is_besonders_wichtig) :-
    class_of(anlage_1_large_money, besonders_wichtige_einrichtung).
test(anlage_1_turnover_at_fifty_million_is_wichtig) :-
    class_of(anlage_1_turnover_at_fifty_million, wichtige_einrichtung).
test(anlage_1_balance_at_forty_three_million_is_wichtig) :-
    class_of(anlage_1_balance_at_forty_three_million, wichtige_einrichtung).
test(anlage_1_medium_money_is_wichtig) :-
    class_of(anlage_1_medium_money, wichtige_einrichtung).
test(anlage_1_turnover_at_ten_million_is_not_covered) :-
    class_of(anlage_1_turnover_at_ten_million, not_covered).
test(anlage_1_not_for_payment_is_not_covered) :-
    class_of(anlage_1_not_for_payment, not_covered).
test(anlage_1_negligible_activities_is_not_covered) :-
    class_of(anlage_1_negligible_activities, not_covered).
test(anlage_2_at_fifty_is_wichtig) :-
    class_of(anlage_2_at_fifty_employees, wichtige_einrichtung).
test(anlage_2_at_forty_nine_is_not_covered) :-
    class_of(anlage_2_at_forty_nine_employees, not_covered).
test(anlage_2_at_two_hundred_fifty_is_only_wichtig) :-
    class_of(anlage_2_at_two_hundred_fifty_employees, wichtige_einrichtung).
test(domain_name_registry_service_is_not_covered) :-
    class_of(domain_name_registry_service, not_covered).
test(unsure_negligible_judgement_goes_to_a_lawyer) :-
    bsig_entities_and_registration_profile_for(negligible_unsure_anlage_2, Profile),
    bsig_entity_class(Profile, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []).
test(unsure_negligible_judgement_refers_the_duty_too) :-
    duty_of(negligible_unsure_anlage_2, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []).
test(empty_profile_names_section_28_absatz_8) :-
    bsig_entities_and_registration_status([], indeterminate([excluded_under_section_28_absatz_8])).
test(empty_profile_fixture_names_section_28_absatz_8) :-
    class_of(empty_profile, indeterminate([excluded_under_section_28_absatz_8])).
test(excluded_alone_settles_the_class) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, true)], outside_the_act, [cite(de_bsig_28_8_1)]).
test(negligible_true_settles_before_missing_figures) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_2_nummer_7_1_1), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, true)], not_covered, [cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)]).
test(behind_test_names_the_federal_key_first) :-
    bsig_registration_duty([attribute(excluded_under_section_28_absatz_8, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)], indeterminate([entity_of_the_federal_administration]), []).
test(the_provenance_constructor_builds_the_optional_context_item) :-
    Context = [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure]), provenance(class_answer, [cite(de_bsig_28_3_1)])],
    Context = [inputs_relied_on(Pairs), provenance(Clause, ProvenanceCitations)],
    Pairs == [activities_of_the_einrichtungsart_negligible - unsure],
    Clause == class_answer,
    ProvenanceCitations == [cite(de_bsig_28_3_1)].
test(critical_facility_operator_registers_under_section_33) :-
    duty_of(critical_facility_operator, registration_duty_section_33, [cite(de_bsig_33_1_1)]).
test(operator_named_in_section_60_registers_under_both) :-
    duty_of(operator_named_in_section_60, registration_duty_sections_33_and_34, [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]).
test(federal_intelligence_body_registers_only_under_section_34) :-
    duty_of(federal_intelligence_body, registration_duty_section_34, [cite(de_bsig_34_1_1)]).
test(federal_intelligence_body_class_is_federal) :-
    class_of(federal_intelligence_body, einrichtung_der_bundesverwaltung).
test(federal_administration_entity_registers_under_section_33) :-
    duty_of(federal_administration_entity, registration_duty_section_33, [cite(de_bsig_33_1_1)]).
test(section_60_entity_registers_only_under_section_34) :-
    duty_of(section_60_entity, registration_duty_section_34, [cite(de_bsig_34_1_1)]).
test(section_60_entity_class_is_not_covered) :-
    class_of(section_60_entity, not_covered).
test(registry_service_registers_under_section_33) :-
    duty_of(domain_name_registry_service, registration_duty_section_33, [cite(de_bsig_33_1_1)]).
test(no_listed_einrichtungsart_has_no_duty) :-
    duty_of(no_listed_einrichtungsart_small, no_registration_duty, [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]).
test(outside_the_act_has_no_duty_even_under_section_60) :-
    duty_of(outside_the_act_operator, no_registration_duty, [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]).
test(section_33_deadline_clamps_to_end_of_february) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_deadline(Profile, section_33, date(2026, 11, 30), register_by(date(2027, 2, 28)), [cite(de_bsig_33_1_1)]).
test(section_33_deadline_reaches_a_leap_day) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_deadline(Profile, section_33, date(2023, 11, 30), register_by(date(2024, 2, 29)), [cite(de_bsig_33_1_1)]).
test(section_33_deadline_into_the_year_ten_thousand) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_deadline(Profile, section_33, date(9999, 11, 30), register_by(date(10000, 2, 29)), [cite(de_bsig_33_1_1)]).
test(section_34_deadline_clamps_to_end_of_april) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    bsig_registration_deadline(Profile, section_34, date(2026, 1, 31), register_by(date(2026, 4, 30)), [cite(de_bsig_34_1_1)]).
test(section_33_deadline_without_duty) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    bsig_registration_deadline(Profile, section_33, date(2026, 1, 31), no_registration_duty, [cite(de_bsig_33_1_1)]).
test(section_33_change_over_the_year_end) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_change_deadline(Profile, section_33, date(2026, 12, 25), notify_without_undue_delay_and_at_the_latest_by(date(2027, 1, 8)), [cite(de_bsig_33_5_1)]).
test(section_33_change_reaches_a_leap_day) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_change_deadline(Profile, section_33, date(2024, 2, 15), notify_without_undue_delay_and_at_the_latest_by(date(2024, 2, 29)), [cite(de_bsig_33_5_1)]).
test(section_33_change_in_a_common_year_reaches_march) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_change_deadline(Profile, section_33, date(2023, 2, 15), notify_without_undue_delay_and_at_the_latest_by(date(2023, 3, 1)), [cite(de_bsig_33_5_1)]).
test(section_33_change_into_the_year_ten_thousand) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_change_deadline(Profile, section_33, date(9999, 12, 25), notify_without_undue_delay_and_at_the_latest_by(date(10000, 1, 8)), [cite(de_bsig_33_5_1)]).
test(section_34_change_three_months_on) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    bsig_registration_change_deadline(Profile, section_34, date(2026, 11, 30), notify_without_undue_delay_and_at_the_latest_by(date(2027, 2, 28)), [cite(de_bsig_34_2_1)]).
test(section_34_change_without_duty) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_change_deadline(Profile, section_34, date(2026, 11, 30), no_registration_duty, [cite(de_bsig_34_1_1)]).
test(section_33_registration_holds_five_items) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_content(Profile, section_33, content([name_legal_form_and_commercial_register_number, address_and_current_contact_details_with_public_ip_address_ranges, relevant_sector_or_branche, member_states_in_which_services_of_the_einrichtungsarten_are_provided, competent_federal_and_land_supervisory_authorities]), [cite(de_bsig_33_1_1)]).
test(section_34_registration_holds_six_items) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    bsig_registration_content(Profile, section_34, content([name_of_the_einrichtung, sector_branche_and_einrichtungsart_as_in_anlage_1, address_of_main_establishment_and_other_establishments_or_of_representative, current_contact_details_of_the_einrichtung_and_of_its_representative, member_states_in_which_the_einrichtung_provides_services, public_ip_address_ranges_of_the_einrichtung]), [cite(de_bsig_34_1_1)]).
test(section_33_content_without_duty) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    bsig_registration_content(Profile, section_33, no_registration_duty, [cite(de_bsig_33_1_1)]).
test(complete_fixture_has_no_input_problem) :-
    bsig_entities_and_registration_profile_for(anlage_1_at_fifty_employees, Profile),
    bsig_entities_and_registration_input_problems(Profile, []).
test(duplicate_key_is_one_problem) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 1), attribute(employee_count, 2)], [duplicate_key(employee_count)]).
test(unsure_on_a_crisp_key_is_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(operator_of_critical_facility, unsure)], [wrong_type(operator_of_critical_facility)]).
test(float_figure_is_wrong_type) :-
    bsig_entities_and_registration_input_problems([attribute(employee_count, 50.0)], [wrong_type(employee_count)]).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    bsig_entities_and_registration_input_problems(not_a_profile, [wrong_type(profile)]).
test(problems_come_before_any_answer) :-
    bsig_entity_class([attribute(employee_count, -1), attribute(colour, red)], input_problems([wrong_type(employee_count), unknown_key(colour)]), []).
test(argument_problems_follow_profile_problems) :-
    bsig_registration_deadline([attribute(employee_count, 50.0)], section_99, date(2025, 2, 29), input_problems([wrong_type(employee_count), wrong_type(registration), wrong_type(start_date)]), []).
test(year_ten_thousand_is_not_an_input_date) :-
    bsig_registration_change_deadline([], section_33, date(10000, 1, 1), input_problems([wrong_type(event_date)]), []).
test(last_day_of_year_9999_is_an_input_date) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_deadline(Profile, section_33, date(9999, 12, 31), register_by(date(10000, 3, 31)), [cite(de_bsig_33_1_1)]).
test(checklist_is_non_empty_for_a_fixture) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_entities_and_registration_decision_resolvable(Profile),
    bsig_entities_and_registration_checklist(Profile, [item(entity_class, besonders_wichtige_einrichtung, [cite(de_bsig_28_1_1)]), item(registration_duty, registration_duty_section_33, [cite(de_bsig_33_1_1)])]).
test(decision_matches_the_class_query) :-
    bsig_entities_and_registration_profile_for(anlage_2_at_fifty_employees, Profile),
    decide_bsig_entities_and_registration(Profile, bsig_entities_and_registration_verdict(wichtige_einrichtung, [cite(de_bsig_28_2_1)])),
    bsig_entity_class(Profile, wichtige_einrichtung, [cite(de_bsig_28_2_1)]).

test(outside_the_act_operator_is_not_besonders_wichtig, fail) :-
    class_of(outside_the_act_operator, besonders_wichtige_einrichtung).
test(critical_facility_operator_is_not_outside_the_act, fail) :-
    class_of(critical_facility_operator, outside_the_act).
test(no_listed_einrichtungsart_is_not_besonders_wichtig, fail) :-
    class_of(no_listed_einrichtungsart_small, besonders_wichtige_einrichtung).
test(federal_administration_operator_is_not_federal_class, fail) :-
    class_of(federal_administration_operator, einrichtung_der_bundesverwaltung).
test(small_dns_provider_is_not_wichtig, fail) :-
    class_of(dns_service_provider_small, wichtige_einrichtung).
test(small_non_qualified_trust_provider_is_not_besonders_wichtig, fail) :-
    class_of(non_qualified_trust_small, besonders_wichtige_einrichtung).
test(telecommunications_at_forty_nine_employees_is_not_besonders_wichtig, fail) :-
    class_of(telecommunications_at_forty_nine_employees, besonders_wichtige_einrichtung).
test(telecommunications_balance_at_ten_million_is_not_besonders_wichtig, fail) :-
    class_of(telecommunications_balance_at_ten_million, besonders_wichtige_einrichtung).
test(non_qualified_trust_at_two_hundred_forty_nine_is_not_besonders_wichtig, fail) :-
    class_of(non_qualified_trust_at_two_hundred_forty_nine_employees, besonders_wichtige_einrichtung).
test(anlage_1_at_two_hundred_forty_nine_is_not_besonders_wichtig, fail) :-
    class_of(anlage_1_at_two_hundred_forty_nine_employees, besonders_wichtige_einrichtung).
test(anlage_1_at_forty_nine_is_not_wichtig, fail) :-
    class_of(anlage_1_at_forty_nine_employees, wichtige_einrichtung).
test(anlage_1_turnover_at_fifty_million_is_not_besonders_wichtig, fail) :-
    class_of(anlage_1_turnover_at_fifty_million, besonders_wichtige_einrichtung).
test(anlage_1_balance_at_forty_three_million_is_not_besonders_wichtig, fail) :-
    class_of(anlage_1_balance_at_forty_three_million, besonders_wichtige_einrichtung).
test(anlage_1_turnover_at_ten_million_is_not_wichtig, fail) :-
    class_of(anlage_1_turnover_at_ten_million, wichtige_einrichtung).
test(anlage_1_not_for_payment_is_not_besonders_wichtig, fail) :-
    class_of(anlage_1_not_for_payment, besonders_wichtige_einrichtung).
test(anlage_1_negligible_activities_is_not_besonders_wichtig, fail) :-
    class_of(anlage_1_negligible_activities, besonders_wichtige_einrichtung).
test(anlage_2_at_forty_nine_is_not_wichtig, fail) :-
    class_of(anlage_2_at_forty_nine_employees, wichtige_einrichtung).
test(anlage_2_at_two_hundred_fifty_is_not_besonders_wichtig, fail) :-
    class_of(anlage_2_at_two_hundred_fifty_employees, besonders_wichtige_einrichtung).
test(behind_test_does_not_name_the_operator_key, fail) :-
    bsig_registration_duty([attribute(excluded_under_section_28_absatz_8, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)], indeterminate([operator_of_critical_facility]), _).
test(operator_named_in_section_60_is_not_only_section_33, fail) :-
    duty_of(operator_named_in_section_60, registration_duty_section_33, _).
test(no_listed_einrichtungsart_has_no_section_33_duty, fail) :-
    duty_of(no_listed_einrichtungsart_small, registration_duty_section_33, _).
test(section_33_deadline_is_not_the_first_of_march, fail) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    bsig_registration_deadline(Profile, section_33, date(2026, 11, 30), register_by(date(2027, 3, 1)), _).

cp_test_names([every_subject_has_exactly_one_verdict, every_subject_has_exactly_one_duty_answer, the_class_values_are_the_five_atoms, outside_the_act_operator_is_outside_the_act, critical_facility_operator_is_besonders_wichtig, no_listed_einrichtungsart_is_not_covered, federal_administration_entity_has_its_own_class, federal_administration_operator_is_besonders_wichtig, small_dns_provider_is_besonders_wichtig, small_qualified_trust_provider_is_besonders_wichtig, small_non_qualified_trust_provider_is_wichtig, telecommunications_at_fifty_employees_is_besonders_wichtig, telecommunications_at_forty_nine_employees_is_wichtig, telecommunications_above_ten_million_is_besonders_wichtig, telecommunications_balance_at_ten_million_is_wichtig, large_non_qualified_trust_provider_is_besonders_wichtig, non_qualified_trust_at_two_hundred_forty_nine_is_wichtig, anlage_1_at_two_hundred_fifty_is_besonders_wichtig, anlage_1_at_two_hundred_forty_nine_is_wichtig, anlage_1_at_fifty_is_wichtig, anlage_1_at_forty_nine_is_not_covered, anlage_1_large_money_is_besonders_wichtig, anlage_1_turnover_at_fifty_million_is_wichtig, anlage_1_balance_at_forty_three_million_is_wichtig, anlage_1_medium_money_is_wichtig, anlage_1_turnover_at_ten_million_is_not_covered, anlage_1_not_for_payment_is_not_covered, anlage_1_negligible_activities_is_not_covered, anlage_2_at_fifty_is_wichtig, anlage_2_at_forty_nine_is_not_covered, anlage_2_at_two_hundred_fifty_is_only_wichtig, domain_name_registry_service_is_not_covered, unsure_negligible_judgement_goes_to_a_lawyer, unsure_negligible_judgement_refers_the_duty_too, empty_profile_names_section_28_absatz_8, empty_profile_fixture_names_section_28_absatz_8, excluded_alone_settles_the_class, negligible_true_settles_before_missing_figures, behind_test_names_the_federal_key_first, the_provenance_constructor_builds_the_optional_context_item, critical_facility_operator_registers_under_section_33, operator_named_in_section_60_registers_under_both, federal_intelligence_body_registers_only_under_section_34, federal_intelligence_body_class_is_federal, federal_administration_entity_registers_under_section_33, section_60_entity_registers_only_under_section_34, section_60_entity_class_is_not_covered, registry_service_registers_under_section_33, no_listed_einrichtungsart_has_no_duty, outside_the_act_has_no_duty_even_under_section_60, section_33_deadline_clamps_to_end_of_february, section_33_deadline_reaches_a_leap_day, section_33_deadline_into_the_year_ten_thousand, section_34_deadline_clamps_to_end_of_april, section_33_deadline_without_duty, section_33_change_over_the_year_end, section_33_change_reaches_a_leap_day, section_33_change_in_a_common_year_reaches_march, section_33_change_into_the_year_ten_thousand, section_34_change_three_months_on, section_34_change_without_duty, section_33_registration_holds_five_items, section_34_registration_holds_six_items, section_33_content_without_duty, complete_fixture_has_no_input_problem, duplicate_key_is_one_problem, unsure_on_a_crisp_key_is_wrong_type, float_figure_is_wrong_type, a_term_that_is_not_a_list_is_wrong_type_profile, problems_come_before_any_answer, argument_problems_follow_profile_problems, year_ten_thousand_is_not_an_input_date, last_day_of_year_9999_is_an_input_date, checklist_is_non_empty_for_a_fixture, decision_matches_the_class_query]).
cp_test_fail_names([outside_the_act_operator_is_not_besonders_wichtig, critical_facility_operator_is_not_outside_the_act, no_listed_einrichtungsart_is_not_besonders_wichtig, federal_administration_operator_is_not_federal_class, small_dns_provider_is_not_wichtig, small_non_qualified_trust_provider_is_not_besonders_wichtig, telecommunications_at_forty_nine_employees_is_not_besonders_wichtig, telecommunications_balance_at_ten_million_is_not_besonders_wichtig, non_qualified_trust_at_two_hundred_forty_nine_is_not_besonders_wichtig, anlage_1_at_two_hundred_forty_nine_is_not_besonders_wichtig, anlage_1_at_forty_nine_is_not_wichtig, anlage_1_turnover_at_fifty_million_is_not_besonders_wichtig, anlage_1_balance_at_forty_three_million_is_not_besonders_wichtig, anlage_1_turnover_at_ten_million_is_not_wichtig, anlage_1_not_for_payment_is_not_besonders_wichtig, anlage_1_negligible_activities_is_not_besonders_wichtig, anlage_2_at_forty_nine_is_not_wichtig, anlage_2_at_two_hundred_fifty_is_not_besonders_wichtig, behind_test_does_not_name_the_operator_key, operator_named_in_section_60_is_not_only_section_33, no_listed_einrichtungsart_has_no_section_33_duty, section_33_deadline_is_not_the_first_of_march]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
