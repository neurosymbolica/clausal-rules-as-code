% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [bsig_entity_class/3, bsig_registration_duty/3, bsig_registration_deadline/5, bsig_entities_and_registration_status_values/1]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_profile_for/2]).

with_value([], _, _, []).
with_value([attribute(ProfileKey, _)|Remaining], ProfileKey, NewValue, [attribute(ProfileKey, NewValue)|Changed]) :-
    with_value(Remaining, ProfileKey, NewValue, Changed).
with_value([attribute(OtherKey, OldValue)|Remaining], ProfileKey, NewValue, [attribute(OtherKey, OldValue)|Changed]) :-
    dif(OtherKey, ProfileKey),
    with_value(Remaining, ProfileKey, NewValue, Changed).

near_miss(Subject, ProfileKey, NewValue, Profile) :-
    bsig_entities_and_registration_profile_for(Subject, Original),
    with_value(Original, ProfileKey, NewValue, Profile).

class_of(Subject, Result) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    bsig_entity_class(Profile, Result, _).

near_miss_class(Subject, ProfileKey, NewValue, Result) :-
    near_miss(Subject, ProfileKey, NewValue, Profile),
    bsig_entity_class(Profile, Result, _).

duty_of(Subject, Result) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    bsig_registration_duty(Profile, Result, _).

near_miss_duty(Subject, ProfileKey, NewValue, Result) :-
    near_miss(Subject, ProfileKey, NewValue, Profile),
    bsig_registration_duty(Profile, Result, _).

test(the_class_atoms_are_in_the_status_table) :-
    bsig_entities_and_registration_status_values(StatusValues),
    member(besonders_wichtige_einrichtung, StatusValues),
    member(wichtige_einrichtung, StatusValues),
    member(einrichtung_der_bundesverwaltung, StatusValues),
    member(not_covered, StatusValues),
    member(outside_the_act, StatusValues).
test(route_a1_outside_the_act) :-
    class_of(outside_the_act_operator, outside_the_act).
test(route_a1_near_miss_is_besonders_wichtig) :-
    near_miss_class(outside_the_act_operator, excluded_under_section_28_absatz_8, false, besonders_wichtige_einrichtung).
test(route_a2_operator_is_besonders_wichtig) :-
    class_of(critical_facility_operator, besonders_wichtige_einrichtung).
test(route_a2_near_miss_is_not_covered) :-
    near_miss_class(critical_facility_operator, operator_of_critical_facility, false, not_covered).
test(route_a3_federal_entity) :-
    class_of(federal_administration_entity, einrichtung_der_bundesverwaltung).
test(route_a3_near_miss_is_not_covered) :-
    near_miss_class(federal_administration_entity, entity_of_the_federal_administration, false, not_covered).
test(route_a4_dns_is_besonders_wichtig) :-
    class_of(dns_service_provider_small, besonders_wichtige_einrichtung).
test(route_a4_near_miss_without_a_listed_type_is_not_covered) :-
    near_miss_class(dns_service_provider_small, einrichtungsart, none_of_the_listed_einrichtungsarten, not_covered).
test(route_a4_qualified_trust_is_besonders_wichtig) :-
    class_of(qualified_trust_small, besonders_wichtige_einrichtung).
test(route_a4_near_miss_not_qualified_is_wichtig) :-
    near_miss_class(qualified_trust_small, qualified_trust_service_provider, false, wichtige_einrichtung).
test(route_a5_fifty_employees_is_besonders_wichtig) :-
    class_of(telecommunications_at_fifty_employees, besonders_wichtige_einrichtung).
test(route_a5_near_miss_forty_nine_is_wichtig) :-
    near_miss_class(telecommunications_at_fifty_employees, employee_count, 49, wichtige_einrichtung).
test(route_a6_large_trust_is_besonders_wichtig) :-
    class_of(non_qualified_trust_large, besonders_wichtige_einrichtung).
test(route_a6_near_miss_negligible_is_wichtig) :-
    near_miss_class(non_qualified_trust_large, activities_of_the_einrichtungsart_negligible, true, wichtige_einrichtung).
test(route_a7_two_hundred_fifty_is_besonders_wichtig) :-
    class_of(anlage_1_at_two_hundred_fifty_employees, besonders_wichtige_einrichtung).
test(route_a7_near_miss_two_hundred_forty_nine_is_wichtig) :-
    near_miss_class(anlage_1_at_two_hundred_fifty_employees, employee_count, 249, wichtige_einrichtung).
test(route_a7_fifty_is_wichtig) :-
    class_of(anlage_1_at_fifty_employees, wichtige_einrichtung).
test(route_a7_near_miss_forty_nine_is_not_covered) :-
    near_miss_class(anlage_1_at_fifty_employees, employee_count, 49, not_covered).
test(route_a7_near_miss_not_for_payment_is_not_covered) :-
    near_miss_class(anlage_1_at_two_hundred_fifty_employees, offers_goods_or_services_for_payment, false, not_covered).
test(route_a8_fifty_is_wichtig) :-
    class_of(anlage_2_at_fifty_employees, wichtige_einrichtung).
test(route_a8_near_miss_forty_nine_is_not_covered) :-
    near_miss_class(anlage_2_at_fifty_employees, employee_count, 49, not_covered).
test(route_review_unsure_goes_to_a_lawyer) :-
    class_of(negligible_unsure_anlage_2, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])])).
test(route_review_near_miss_false_is_wichtig) :-
    near_miss_class(negligible_unsure_anlage_2, activities_of_the_einrichtungsart_negligible, false, wichtige_einrichtung).
test(route_a9_registry_service_is_not_covered) :-
    class_of(domain_name_registry_service, not_covered).
test(route_b1_registry_service_registers_under_section_33) :-
    duty_of(domain_name_registry_service, registration_duty_section_33).
test(route_b1_near_miss_without_registry_service_has_no_duty) :-
    near_miss_duty(domain_name_registry_service, einrichtungsart, none_of_the_listed_einrichtungsarten, no_registration_duty).
test(route_b1_intelligence_body_has_only_section_34) :-
    duty_of(federal_intelligence_body, registration_duty_section_34).
test(route_b1_near_miss_other_federal_body_has_both) :-
    near_miss_duty(federal_intelligence_body, federal_body_named_in_section_29_absatz_3, false, registration_duty_sections_33_and_34).
test(route_b2_section_60_entity_registers_under_section_34) :-
    duty_of(section_60_entity, registration_duty_section_34).
test(route_b2_near_miss_has_no_duty) :-
    near_miss_duty(section_60_entity, einrichtungsart_named_in_section_60_absatz_1_satz_1, false, no_registration_duty).
test(route_c2_section_60_entity_registers_by_three_months) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    bsig_registration_deadline(Profile, section_34, date(2026, 1, 15), register_by(date(2026, 4, 15)), [cite(de_bsig_34_1_1)]).
test(route_c1_near_miss_has_no_registration_duty) :-
    near_miss(section_60_entity, einrichtungsart_named_in_section_60_absatz_1_satz_1, false, Profile),
    bsig_registration_deadline(Profile, section_34, date(2026, 1, 15), no_registration_duty, [cite(de_bsig_34_1_1)]).

test(route_a1_near_miss_is_not_outside_the_act, fail) :-
    near_miss_class(outside_the_act_operator, excluded_under_section_28_absatz_8, false, outside_the_act).
test(route_a2_near_miss_is_not_besonders_wichtig, fail) :-
    near_miss_class(critical_facility_operator, operator_of_critical_facility, false, besonders_wichtige_einrichtung).
test(route_a3_near_miss_is_not_federal, fail) :-
    near_miss_class(federal_administration_entity, entity_of_the_federal_administration, false, einrichtung_der_bundesverwaltung).
test(route_a4_near_miss_is_not_besonders_wichtig, fail) :-
    near_miss_class(dns_service_provider_small, einrichtungsart, none_of_the_listed_einrichtungsarten, besonders_wichtige_einrichtung).
test(route_a4_near_miss_not_qualified_is_not_besonders_wichtig, fail) :-
    near_miss_class(qualified_trust_small, qualified_trust_service_provider, false, besonders_wichtige_einrichtung).
test(route_a5_near_miss_forty_nine_is_not_besonders_wichtig, fail) :-
    near_miss_class(telecommunications_at_fifty_employees, employee_count, 49, besonders_wichtige_einrichtung).
test(route_a6_near_miss_negligible_is_not_besonders_wichtig, fail) :-
    near_miss_class(non_qualified_trust_large, activities_of_the_einrichtungsart_negligible, true, besonders_wichtige_einrichtung).
test(route_a7_near_miss_two_hundred_forty_nine_is_not_besonders_wichtig, fail) :-
    near_miss_class(anlage_1_at_two_hundred_fifty_employees, employee_count, 249, besonders_wichtige_einrichtung).
test(route_a7_near_miss_forty_nine_is_not_wichtig, fail) :-
    near_miss_class(anlage_1_at_fifty_employees, employee_count, 49, wichtige_einrichtung).
test(route_a7_near_miss_not_for_payment_is_not_besonders_wichtig, fail) :-
    near_miss_class(anlage_1_at_two_hundred_fifty_employees, offers_goods_or_services_for_payment, false, besonders_wichtige_einrichtung).
test(route_a8_near_miss_forty_nine_is_not_wichtig, fail) :-
    near_miss_class(anlage_2_at_fifty_employees, employee_count, 49, wichtige_einrichtung).
test(route_review_near_miss_false_is_not_referred, fail) :-
    near_miss_class(negligible_unsure_anlage_2, activities_of_the_einrichtungsart_negligible, false, needs_legal_review(_, _)).
test(route_b1_near_miss_without_registry_service_has_no_section_33_duty, fail) :-
    near_miss_duty(domain_name_registry_service, einrichtungsart, none_of_the_listed_einrichtungsarten, registration_duty_section_33).
test(route_b1_near_miss_other_federal_body_is_not_section_34_only, fail) :-
    near_miss_duty(federal_intelligence_body, federal_body_named_in_section_29_absatz_3, false, registration_duty_section_34).
test(route_b2_near_miss_has_no_section_34_duty, fail) :-
    near_miss_duty(section_60_entity, einrichtungsart_named_in_section_60_absatz_1_satz_1, false, registration_duty_section_34).
test(route_c1_near_miss_has_no_register_by, fail) :-
    near_miss(section_60_entity, einrichtungsart_named_in_section_60_absatz_1_satz_1, false, Profile),
    bsig_registration_deadline(Profile, section_34, date(2026, 1, 15), register_by(_), _).

cp_test_names([the_class_atoms_are_in_the_status_table, route_a1_outside_the_act, route_a1_near_miss_is_besonders_wichtig, route_a2_operator_is_besonders_wichtig, route_a2_near_miss_is_not_covered, route_a3_federal_entity, route_a3_near_miss_is_not_covered, route_a4_dns_is_besonders_wichtig, route_a4_near_miss_without_a_listed_type_is_not_covered, route_a4_qualified_trust_is_besonders_wichtig, route_a4_near_miss_not_qualified_is_wichtig, route_a5_fifty_employees_is_besonders_wichtig, route_a5_near_miss_forty_nine_is_wichtig, route_a6_large_trust_is_besonders_wichtig, route_a6_near_miss_negligible_is_wichtig, route_a7_two_hundred_fifty_is_besonders_wichtig, route_a7_near_miss_two_hundred_forty_nine_is_wichtig, route_a7_fifty_is_wichtig, route_a7_near_miss_forty_nine_is_not_covered, route_a7_near_miss_not_for_payment_is_not_covered, route_a8_fifty_is_wichtig, route_a8_near_miss_forty_nine_is_not_covered, route_review_unsure_goes_to_a_lawyer, route_review_near_miss_false_is_wichtig, route_a9_registry_service_is_not_covered, route_b1_registry_service_registers_under_section_33, route_b1_near_miss_without_registry_service_has_no_duty, route_b1_intelligence_body_has_only_section_34, route_b1_near_miss_other_federal_body_has_both, route_b2_section_60_entity_registers_under_section_34, route_b2_near_miss_has_no_duty, route_c2_section_60_entity_registers_by_three_months, route_c1_near_miss_has_no_registration_duty]).
cp_test_fail_names([route_a1_near_miss_is_not_outside_the_act, route_a2_near_miss_is_not_besonders_wichtig, route_a3_near_miss_is_not_federal, route_a4_near_miss_is_not_besonders_wichtig, route_a4_near_miss_not_qualified_is_not_besonders_wichtig, route_a5_near_miss_forty_nine_is_not_besonders_wichtig, route_a6_near_miss_negligible_is_not_besonders_wichtig, route_a7_near_miss_two_hundred_forty_nine_is_not_besonders_wichtig, route_a7_near_miss_forty_nine_is_not_wichtig, route_a7_near_miss_not_for_payment_is_not_besonders_wichtig, route_a8_near_miss_forty_nine_is_not_wichtig, route_review_near_miss_false_is_not_referred, route_b1_near_miss_without_registry_service_has_no_section_33_duty, route_b1_near_miss_other_federal_body_is_not_section_34_only, route_b2_near_miss_has_no_section_34_duty, route_c1_near_miss_has_no_register_by]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
