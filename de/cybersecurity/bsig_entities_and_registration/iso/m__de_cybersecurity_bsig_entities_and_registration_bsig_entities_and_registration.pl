% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [decide_bsig_entities_and_registration/2, bsig_entities_and_registration_status/2, bsig_entities_and_registration_checklist/2, bsig_entities_and_registration_decision_resolvable/1, bsig_entities_and_registration_status_values/1, bsig_entity_class/3, bsig_registration_duty/3, bsig_registration_deadline/5, bsig_registration_change_deadline/5, bsig_registration_content/4, besonders_wichtige_einrichtung/0, wichtige_einrichtung/0, einrichtung_der_bundesverwaltung/0, not_covered/0, outside_the_act/0, registration_duty_section_33/0, registration_duty_sections_33_and_34/0, registration_duty_section_34/0, no_registration_duty/0, name_legal_form_and_commercial_register_number/0, address_and_current_contact_details_with_public_ip_address_ranges/0, relevant_sector_or_branche/0, member_states_in_which_services_of_the_einrichtungsarten_are_provided/0, competent_federal_and_land_supervisory_authorities/0, name_of_the_einrichtung/0, sector_branche_and_einrichtungsart_as_in_anlage_1/0, address_of_main_establishment_and_other_establishments_or_of_representative/0, current_contact_details_of_the_einrichtung_and_of_its_representative/0, member_states_in_which_the_einrichtung_provides_services/0, public_ip_address_ranges_of_the_einrichtung/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, intersection/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_citations, [implements/1]).

besonders_wichtige_einrichtung.

wichtige_einrichtung.

einrichtung_der_bundesverwaltung.

not_covered.

outside_the_act.

registration_duty_section_33.

registration_duty_sections_33_and_34.

registration_duty_section_34.

no_registration_duty.

name_legal_form_and_commercial_register_number.

address_and_current_contact_details_with_public_ip_address_ranges.

relevant_sector_or_branche.

member_states_in_which_services_of_the_einrichtungsarten_are_provided.

competent_federal_and_land_supervisory_authorities.

name_of_the_einrichtung.

sector_branche_and_einrichtungsart_as_in_anlage_1.

address_of_main_establishment_and_other_establishments_or_of_representative.

current_contact_details_of_the_einrichtung_and_of_its_representative.

member_states_in_which_the_einrichtung_provides_services.

public_ip_address_ranges_of_the_einrichtung.

bsig_entities_and_registration_status_values([besonders_wichtige_einrichtung, wichtige_einrichtung, einrichtung_der_bundesverwaltung, not_covered, outside_the_act]).

profile_key(excluded_under_section_28_absatz_8, crisp, cite(de_bsig_28_8_1)).
profile_key(operator_of_critical_facility, crisp, cite(de_bsig_2_nr_22)).
profile_key(entity_of_the_federal_administration, crisp, cite(de_bsig_29_1_1)).
profile_key(einrichtungsart, enumeration, cite(de_bsig_anlage_1)).
profile_key(qualified_trust_service_provider, crisp, cite(de_bsig_2_nr_34)).
profile_key(offers_goods_or_services_for_payment, crisp, cite(de_bsig_28_1_1)).
profile_key(activities_of_the_einrichtungsart_negligible, judgement, cite(de_bsig_28_3_1)).
profile_key(employee_count, figure, cite(de_bsig_28_4_1)).
profile_key(annual_turnover_euro, figure, cite(de_bsig_28_4_1)).
profile_key(annual_balance_sheet_total_euro, figure, cite(de_bsig_28_4_1)).
profile_key(federal_body_named_in_section_29_absatz_3, crisp, cite(de_bsig_29_3_1)).
profile_key(einrichtungsart_named_in_section_60_absatz_1_satz_1, crisp, cite(de_bsig_34_1_1)).

kind_domain(crisp, [true, false]).
kind_domain(judgement, [true, false]).
kind_domain(enumeration, [direct_named, trust_service, telecommunications, other_anlage_1, anlage_2, registry_service, no_listed_einrichtungsart]).
kind_domain(figure, [low, middle, high]).

size_limit(medium, employee_count, at_least, 50, cite(de_bsig_28_2_1)).
size_limit(medium, annual_turnover_euro, more_than, 10000000, cite(de_bsig_28_2_1)).
size_limit(medium, annual_balance_sheet_total_euro, more_than, 10000000, cite(de_bsig_28_2_1)).
size_limit(large, employee_count, at_least, 250, cite(de_bsig_28_1_1)).
size_limit(large, annual_turnover_euro, more_than, 50000000, cite(de_bsig_28_1_1)).
size_limit(large, annual_balance_sheet_total_euro, more_than, 43000000, cite(de_bsig_28_1_1)).

statutory_period(section_33, registration, months(3), cite(de_bsig_33_1_1)).
statutory_period(section_34, registration, months(3), cite(de_bsig_34_1_1)).
statutory_period(section_33, change, days(14), cite(de_bsig_33_5_1)).
statutory_period(section_34, change, months(3), cite(de_bsig_34_2_1)).

registration_items(section_33, [name_legal_form_and_commercial_register_number, address_and_current_contact_details_with_public_ip_address_ranges, relevant_sector_or_branche, member_states_in_which_services_of_the_einrichtungsarten_are_provided, competent_federal_and_land_supervisory_authorities], cite(de_bsig_33_1_1)).
registration_items(section_34, [name_of_the_einrichtung, sector_branche_and_einrichtungsart_as_in_anlage_1, address_of_main_establishment_and_other_establishments_or_of_representative, current_contact_details_of_the_einrichtung_and_of_its_representative, member_states_in_which_the_einrichtung_provides_services, public_ip_address_ranges_of_the_einrichtung], cite(de_bsig_34_1_1)).

class_citations(outside_the_act, [cite(de_bsig_28_8_1)]).
class_citations(besonders_wichtige_einrichtung, [cite(de_bsig_28_1_1)]).
class_citations(wichtige_einrichtung, [cite(de_bsig_28_2_1)]).
class_citations(einrichtung_der_bundesverwaltung, [cite(de_bsig_28_1_2), cite(de_bsig_28_2_2), cite(de_bsig_29_1_1)]).
class_citations(not_covered, [cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)]).

duty_citations(registration_duty_section_33, [cite(de_bsig_33_1_1)]).
duty_citations(registration_duty_sections_33_and_34, [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]).
duty_citations(registration_duty_section_34, [cite(de_bsig_34_1_1)]).
duty_citations(no_registration_duty, [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]).

registration_citations(section_33, [cite(de_bsig_33_1_1)]).
registration_citations(section_34, [cite(de_bsig_34_1_1)]).

change_citations(section_33, [cite(de_bsig_33_5_1)]).
change_citations(section_34, [cite(de_bsig_34_2_1)]).

einrichtungsart_group(anlage_1_nummer_1_1_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_3, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_4, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_5, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_6, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_7, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_8, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_1_9, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_2_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_3_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_3_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_3_3, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_3, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_4, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_5, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_6, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_7, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_1_4_8, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_1_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_1_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_1_3, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_2_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_2_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_3_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_3_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_3_3, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_4_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_2_4_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_3_1_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_3_2_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_3_2_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_4_1_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_4_1_2, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_4_1_3, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_4_1_4, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_4_1_5, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_5_1_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_5_2_1, other_anlage_1, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_6_1_1, other_anlage_1, cite(de_bsig_2_nr_20)).
einrichtungsart_group(anlage_1_nummer_6_1_2, direct_named, cite(de_bsig_2_nr_8)).
einrichtungsart_group(anlage_1_nummer_6_1_3, direct_named, cite(de_bsig_2_nr_42)).
einrichtungsart_group(anlage_1_nummer_6_1_4, other_anlage_1, cite(de_bsig_2_nr_4)).
einrichtungsart_group(anlage_1_nummer_6_1_5, other_anlage_1, cite(de_bsig_2_nr_35)).
einrichtungsart_group(anlage_1_nummer_6_1_6, other_anlage_1, cite(de_bsig_2_nr_5)).
einrichtungsart_group(anlage_1_nummer_6_1_7, trust_service, cite(de_bsig_2_nr_44)).
einrichtungsart_group(anlage_1_nummer_6_1_8, telecommunications, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_6_1_9, telecommunications, cite(de_bsig_anlage_1)).
einrichtungsart_group(anlage_1_nummer_6_1_10, other_anlage_1, cite(de_bsig_2_nr_26)).
einrichtungsart_group(anlage_1_nummer_6_1_11, other_anlage_1, cite(de_bsig_2_nr_25)).
einrichtungsart_group(anlage_1_nummer_7_1_1, other_anlage_1, cite(de_bsig_2_nr_3)).
einrichtungsart_group(anlage_2_nummer_1_1_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_2_1_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_3_1_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_4_1_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_5_1_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_5_2_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_5_3_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_5_4_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_5_5_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_5_6_1, anlage_2, cite(de_bsig_anlage_2)).
einrichtungsart_group(anlage_2_nummer_6_1_1, anlage_2, cite(de_bsig_2_nr_28)).
einrichtungsart_group(anlage_2_nummer_6_1_2, anlage_2, cite(de_bsig_2_nr_29)).
einrichtungsart_group(anlage_2_nummer_6_1_3, anlage_2, cite(de_bsig_2_nr_30)).
einrichtungsart_group(anlage_2_nummer_7_1_1, anlage_2, cite(de_bsig_2_nr_12)).
einrichtungsart_group(domain_name_registry_dienstleister, registry_service, cite(de_bsig_2_nr_9)).
einrichtungsart_group(none_of_the_listed_einrichtungsarten, no_listed_einrichtungsart, cite(de_bsig_anlage_1)).

month_length(1, 31).
month_length(2, leap_dependent).
month_length(3, 31).
month_length(4, 30).
month_length(5, 31).
month_length(6, 30).
month_length(7, 31).
month_length(8, 31).
month_length(9, 30).
month_length(10, 31).
month_length(11, 30).
month_length(12, 31).

profile_key_order(ProfileKeys) :-
    findall(ProfileKey, profile_key(ProfileKey, _, _), ProfileKeys).

key_domain(ProfileKey, Domain) :-
    profile_key(ProfileKey, Kind, _),
    kind_domain(Kind, Domain).

value_set(ProfileKey, Value, ValueSet) :-
    profile_key(ProfileKey, Kind, _),
    kind_value_set(Kind, ProfileKey, Value, ValueSet).

kind_value_set(crisp, _, Value, [Value]).
kind_value_set(judgement, _, true, [true]) :-
    implements(de_bsig_28_3_1).
kind_value_set(judgement, _, false, [false]) :-
    implements(de_bsig_28_3_1).
kind_value_set(judgement, _, unsure, [true, false]) :-
    implements(de_bsig_28_3_1).
kind_value_set(enumeration, _, Value, [Group]) :-
    implements(de_bsig_anlage_1),
    implements(de_bsig_anlage_2),
    implements(de_bsig_2),
    implements(de_bsig_2_nr_45),
    einrichtungsart_group(Value, Group, _).
kind_value_set(figure, FigureKey, Value, [Band]) :-
    implements(de_bsig_28_4_1),
    implements(de_bsig_28_4_2),
    figure_band(FigureKey, Value, Band).

figure_band(FigureKey, Figure, low) :-
    implements(de_bsig_28_2_1),
    size_limit(medium, FigureKey, Comparison, MediumLimit, _),
    below_limit(Comparison, Figure, MediumLimit).
figure_band(FigureKey, Figure, middle) :-
    implements(de_bsig_28_2_1),
    size_limit(medium, FigureKey, Comparison, MediumLimit, _),
    reaches_limit(Comparison, Figure, MediumLimit),
    size_limit(large, FigureKey, Comparison, LargeLimit, _),
    below_limit(Comparison, Figure, LargeLimit).
figure_band(FigureKey, Figure, high) :-
    implements(de_bsig_28_1_1),
    size_limit(large, FigureKey, Comparison, LargeLimit, _),
    reaches_limit(Comparison, Figure, LargeLimit).

reaches_limit(at_least, Figure, Limit) :-
    Figure #>= Limit.
reaches_limit(more_than, Figure, Limit) :-
    Figure #> Limit.

below_limit(at_least, Figure, Limit) :-
    Figure #< Limit.
below_limit(more_than, Figure, Limit) :-
    Figure #=< Limit.

medium_tree(ThenTree, ElseTree, test(employee_count, [middle, high], ThenTree, test(annual_turnover_euro, [middle, high], test(annual_balance_sheet_total_euro, [middle, high], ThenTree, ElseTree), ElseTree))) :-
    implements(de_bsig_28_2_1).

large_tree(ThenTree, ElseTree, test(employee_count, [high], ThenTree, test(annual_turnover_euro, [high], test(annual_balance_sheet_total_euro, [high], ThenTree, ElseTree), ElseTree))) :-
    implements(de_bsig_28_1_1).

open_limb_tree(ThenTree, ElseTree, test(offers_goods_or_services_for_payment, [true], test(activities_of_the_einrichtungsart_negligible, [false], ThenTree, ElseTree), ElseTree)) :-
    implements(de_bsig_28_3_1).

class_tree(test(excluded_under_section_28_absatz_8, [true], leaf(outside_the_act), OperatorTree)) :-
    implements(de_bsig_28_8_1),
    operator_tree(OperatorTree).

operator_tree(test(operator_of_critical_facility, [true], leaf(besonders_wichtige_einrichtung), FederalTree)) :-
    implements(de_bsig_28_1_1),
    implements(de_bsig_2_nr_22),
    federal_tree(FederalTree).

federal_tree(test(entity_of_the_federal_administration, [true], leaf(einrichtung_der_bundesverwaltung), EinrichtungsartTree)) :-
    implements(de_bsig_28_1_2),
    implements(de_bsig_28_2_2),
    implements(de_bsig_29_1_1),
    implements(de_bsig_2_nr_19),
    einrichtungsart_tree(EinrichtungsartTree).

einrichtungsart_tree(test(einrichtungsart, [direct_named], leaf(besonders_wichtige_einrichtung), test(einrichtungsart, [trust_service], TrustTree, test(einrichtungsart, [telecommunications], TelecommunicationsTree, test(einrichtungsart, [other_anlage_1], OtherAnlageTree, test(einrichtungsart, [anlage_2], SecondAnlageTree, leaf(not_covered))))))) :-
    implements(de_bsig_28_1_1),
    implements(de_bsig_2_nr_8),
    implements(de_bsig_2_nr_42),
    trust_tree(TrustTree),
    telecommunications_tree(TelecommunicationsTree),
    other_anlage_tree(OtherAnlageTree),
    second_anlage_tree(SecondAnlageTree).

trust_tree(test(qualified_trust_service_provider, [true], leaf(besonders_wichtige_einrichtung), OpenTree)) :-
    implements(de_bsig_2_nr_34),
    implements(de_bsig_2_nr_44),
    implements(de_bsig_28_2_1),
    large_tree(leaf(besonders_wichtige_einrichtung), leaf(wichtige_einrichtung), LargeTree),
    open_limb_tree(LargeTree, leaf(wichtige_einrichtung), OpenTree).

telecommunications_tree(MediumTree) :-
    implements(de_bsig_28_1_1),
    medium_tree(leaf(besonders_wichtige_einrichtung), leaf(wichtige_einrichtung), MediumTree).

other_anlage_tree(OpenTree) :-
    implements(de_bsig_28_1_1),
    medium_tree(leaf(wichtige_einrichtung), leaf(not_covered), MediumTree),
    large_tree(leaf(besonders_wichtige_einrichtung), MediumTree, LargeTree),
    open_limb_tree(LargeTree, leaf(not_covered), OpenTree).

second_anlage_tree(OpenTree) :-
    implements(de_bsig_28_2_1),
    medium_tree(leaf(wichtige_einrichtung), leaf(not_covered), MediumTree),
    open_limb_tree(MediumTree, leaf(not_covered), OpenTree).

class_section_33(outside_the_act, leaf(not_met)) :-
    implements(de_bsig_28_8_1).
class_section_33(besonders_wichtige_einrichtung, ExceptionTree) :-
    implements(de_bsig_33_1_1),
    federal_exception_tree(ExceptionTree).
class_section_33(wichtige_einrichtung, ExceptionTree) :-
    implements(de_bsig_33_1_1),
    federal_exception_tree(ExceptionTree).
class_section_33(einrichtung_der_bundesverwaltung, ExceptionTree) :-
    implements(de_bsig_29_2_1),
    federal_exception_tree(ExceptionTree).
class_section_33(not_covered, test(einrichtungsart, [registry_service], ExceptionTree, leaf(not_met))) :-
    implements(de_bsig_2_nr_9),
    federal_exception_tree(ExceptionTree).

federal_exception_tree(test(entity_of_the_federal_administration, [true], test(federal_body_named_in_section_29_absatz_3, [true], leaf(not_met), leaf(met)), leaf(met))) :-
    implements(de_bsig_29_3_1).

class_section_34(outside_the_act, leaf(not_met)) :-
    implements(de_bsig_28_8_1).
class_section_34(ClassResult, test(einrichtungsart_named_in_section_60_absatz_1_satz_1, [true], leaf(met), leaf(not_met))) :-
    implements(de_bsig_34_1_1),
    dif(ClassResult, outside_the_act).

class_duty(outside_the_act, leaf(no_registration_duty)) :-
    implements(de_bsig_28_8_1).
class_duty(ClassResult, DutyTree) :-
    implements(de_bsig_33_1_1),
    dif(ClassResult, outside_the_act),
    class_section_33(ClassResult, SectionTree),
    graft(SectionTree, section_33_duty, DutyTree).

section_33_duty(met, test(einrichtungsart_named_in_section_60_absatz_1_satz_1, [true], leaf(registration_duty_sections_33_and_34), leaf(registration_duty_section_33))) :-
    implements(de_bsig_34_1_1).
section_33_duty(not_met, test(einrichtungsart_named_in_section_60_absatz_1_satz_1, [true], leaf(registration_duty_section_34), leaf(no_registration_duty))) :-
    implements(de_bsig_34_1_1).

graft(leaf(LeafResult), Mapper, GraftedTree) :-
    call(Mapper, LeafResult, GraftedTree).
graft(test(TestedKey, ValueSet, ThenTree, ElseTree), Mapper, test(TestedKey, ValueSet, GraftedThen, GraftedElse)) :-
    graft(ThenTree, Mapper, GraftedThen),
    graft(ElseTree, Mapper, GraftedElse).

rule_tree(class, ClassTree) :-
    class_tree(ClassTree).
rule_tree(duty, DutyTree) :-
    class_tree(ClassTree),
    graft(ClassTree, class_duty, DutyTree).
rule_tree(section_33, LimbTree) :-
    class_tree(ClassTree),
    graft(ClassTree, class_section_33, LimbTree).
rule_tree(section_34, LimbTree) :-
    class_tree(ClassTree),
    graft(ClassTree, class_section_34, LimbTree).

tree_keys(DecisionTree, TreeKeys) :-
    findall(TestedKey, tree_key(DecisionTree, TestedKey), FoundKeys),
    sort(FoundKeys, TreeKeys).

tree_key(test(TestedKey, _, _, _), TestedKey).
tree_key(test(_, _, ThenTree, _), TestedKey) :-
    tree_key(ThenTree, TestedKey).
tree_key(test(_, _, _, ElseTree), TestedKey) :-
    tree_key(ElseTree, TestedKey).

tree_cubes(DecisionTree, StartPairs, Cubes) :-
    findall(CubePairs - CubeResult, tree_cube(DecisionTree, StartPairs, CubePairs, CubeResult), Cubes).

tree_cube(leaf(LeafResult), CubePairs, CubePairs, LeafResult).
tree_cube(test(TestedKey, ValueSet, ThenTree, ElseTree), CubePairs, FinalPairs, LeafResult) :-
    member(TestedKey - CurrentSet, CubePairs),
    intersection(CurrentSet, ValueSet, InsideSet),
    subtract(CurrentSet, ValueSet, OutsideSet),
    tree_branch(InsideSet, OutsideSet, TestedKey, ThenTree, ElseTree, CubePairs, FinalPairs, LeafResult).

tree_branch([Inside|Insides], _, TestedKey, ThenTree, _, CubePairs, FinalPairs, LeafResult) :-
    replace_set(CubePairs, TestedKey, [Inside|Insides], ThenPairs),
    tree_cube(ThenTree, ThenPairs, FinalPairs, LeafResult).
tree_branch(_, [Outside|Outsides], TestedKey, _, ElseTree, CubePairs, FinalPairs, LeafResult) :-
    replace_set(CubePairs, TestedKey, [Outside|Outsides], ElsePairs),
    tree_cube(ElseTree, ElsePairs, FinalPairs, LeafResult).

replace_set([], _, _, []).
replace_set([TargetKey - _|CubePairs], TargetKey, NewSet, [TargetKey - NewSet|CubePairs]).
replace_set([PairKey - PairSet|CubePairs], TargetKey, NewSet, [PairKey - PairSet|Replaced]) :-
    dif(PairKey, TargetKey),
    replace_set(CubePairs, TargetKey, NewSet, Replaced).

cube_results(Cubes, Results) :-
    findall(CubeResult, member(_ - CubeResult, Cubes), FoundResults),
    sort(FoundResults, Results).

partial_answer(RuleName, Profile, Answer) :-
    rule_tree(RuleName, DecisionTree),
    tree_keys(DecisionTree, TreeKeys),
    profile_key_order(ProfileKeys),
    start_entries(ProfileKeys, Profile, StartPairs, AbsentKeys),
    tree_cubes(DecisionTree, StartPairs, Cubes),
    cube_results(Cubes, Results),
    settled_answer(Results, rule(DecisionTree, TreeKeys), StartPairs, Cubes, AbsentKeys, Answer).

start_entries([], _, [], []).
start_entries([ProfileKey|ProfileKeys], Profile, [ProfileKey - ValueSet|StartPairs], AbsentKeys) :-
    start_entry(Profile, ProfileKey, ValueSet, Presence),
    start_entries(ProfileKeys, Profile, StartPairs, LaterAbsentKeys),
    absent_list(Presence, ProfileKey, LaterAbsentKeys, AbsentKeys).

start_entry(Profile, ProfileKey, ValueSet, absent) :-
    profile_lacks(Profile, ProfileKey),
    key_domain(ProfileKey, ValueSet).
start_entry(Profile, ProfileKey, ValueSet, present) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value),
    value_set(ProfileKey, Value, ValueSet).

absent_list(absent, ProfileKey, LaterAbsentKeys, [ProfileKey|LaterAbsentKeys]).
absent_list(present, _, LaterAbsentKeys, LaterAbsentKeys).

settled_answer([OnlyResult], _, _, _, _, settled(OnlyResult)).
settled_answer([_, _|_], RuleTerm, StartPairs, Cubes, AbsentKeys, Answer) :-
    candidate_keys(AbsentKeys, RuleTerm, Cubes, Candidates),
    unsettled_answer(Candidates, RuleTerm, StartPairs, Answer).

unsettled_answer([], _, _, review).
unsettled_answer([Candidate|Candidates], RuleTerm, StartPairs, missing(NamedKey)) :-
    named_key([Candidate|Candidates], [Candidate|Candidates], RuleTerm, StartPairs, NamedKey).

candidate_keys([], _, _, []).
candidate_keys([AbsentKey|AbsentKeys], RuleTerm, Cubes, Candidates) :-
    can_change_t(RuleTerm, Cubes, AbsentKey, Changes),
    candidate_keys(AbsentKeys, RuleTerm, Cubes, LaterCandidates),
    keep_candidate(Changes, AbsentKey, LaterCandidates, Candidates).

keep_candidate(true, AbsentKey, LaterCandidates, [AbsentKey|LaterCandidates]).
keep_candidate(false, _, LaterCandidates, LaterCandidates).

can_change_t(rule(_, TreeKeys), Cubes, ChangingKey, Changes) :-
    memberd_t(ChangingKey, TreeKeys, Tested),
    tested_change_t(Tested, Cubes, ChangingKey, Changes).

tested_change_t(false, _, _, false).
tested_change_t(true, Cubes, ChangingKey, Changes) :-
    some_pair_t(Cubes, ChangingKey, Changes).

some_pair_t([], _, false).
some_pair_t([Cube|Cubes], ChangingKey, Truth) :-
    partner_t(Cubes, Cube, ChangingKey, Found),
    some_pair_rest(Found, Cubes, ChangingKey, Truth).

some_pair_rest(true, _, _, true).
some_pair_rest(false, Cubes, ChangingKey, Truth) :-
    some_pair_t(Cubes, ChangingKey, Truth).

partner_t([], _, _, false).
partner_t([Other|Others], Cube, ChangingKey, Truth) :-
    adjacent_t(Cube, Other, ChangingKey, Adjacent),
    partner_rest(Adjacent, Others, Cube, ChangingKey, Truth).

partner_rest(true, _, _, _, true).
partner_rest(false, Others, Cube, ChangingKey, Truth) :-
    partner_t(Others, Cube, ChangingKey, Truth).

adjacent_t(_ - CubeResult, _ - OtherResult, _, false) :-
    CubeResult == OtherResult.
adjacent_t(CubePairs - CubeResult, OtherPairs - OtherResult, ChangingKey, Truth) :-
    CubeResult \== OtherResult,
    overlap_except_t(CubePairs, OtherPairs, ChangingKey, Truth).

overlap_except_t([], [], _, true).
overlap_except_t([ChangingKey - _|CubePairs], [ChangingKey - _|OtherPairs], ChangingKey, Truth) :-
    overlap_except_t(CubePairs, OtherPairs, ChangingKey, Truth).
overlap_except_t([PairKey - PairSet|CubePairs], [PairKey - OtherSet|OtherPairs], ChangingKey, Truth) :-
    dif(PairKey, ChangingKey),
    intersection(PairSet, OtherSet, SharedSet),
    shared_t(SharedSet, Shared),
    overlap_rest(Shared, CubePairs, OtherPairs, ChangingKey, Truth).

shared_t([], false).
shared_t([_|_], true).

overlap_rest(false, _, _, _, false).
overlap_rest(true, CubePairs, OtherPairs, ChangingKey, Truth) :-
    overlap_except_t(CubePairs, OtherPairs, ChangingKey, Truth).

named_key([], [FirstCandidate|_], _, _, FirstCandidate).
named_key([Candidate|Remaining], Candidates, RuleTerm, StartPairs, NamedKey) :-
    blocked_t(Candidates, Candidate, RuleTerm, StartPairs, Blocked),
    named_when(Blocked, Candidate, Remaining, Candidates, RuleTerm, StartPairs, NamedKey).

named_when(false, Candidate, _, _, _, _, Candidate).
named_when(true, _, Remaining, Candidates, RuleTerm, StartPairs, NamedKey) :-
    named_key(Remaining, Candidates, RuleTerm, StartPairs, NamedKey).

blocked_t([], _, _, _, false).
blocked_t([Rival|Rivals], Candidate, RuleTerm, StartPairs, Blocked) :-
    blocks_t(Rival, Candidate, RuleTerm, StartPairs, RivalBlocks),
    blocked_when(RivalBlocks, Rivals, Candidate, RuleTerm, StartPairs, Blocked).

blocked_when(true, _, _, _, _, true).
blocked_when(false, Rivals, Candidate, RuleTerm, StartPairs, Blocked) :-
    blocked_t(Rivals, Candidate, RuleTerm, StartPairs, Blocked).

blocks_t(Rival, Candidate, _, _, false) :-
    Rival == Candidate.
blocks_t(Rival, Candidate, RuleTerm, StartPairs, Blocks) :-
    Rival \== Candidate,
    behind_t(Candidate, Rival, RuleTerm, StartPairs, CandidateBehind),
    blocks_when(CandidateBehind, Rival, Candidate, RuleTerm, StartPairs, Blocks).

blocks_when(false, _, _, _, _, false).
blocks_when(true, Rival, Candidate, RuleTerm, StartPairs, Blocks) :-
    behind_t(Rival, Candidate, RuleTerm, StartPairs, RivalBehind),
    truth_not(RivalBehind, Blocks).

behind_t(Candidate, Rival, RuleTerm, StartPairs, Behind) :-
    key_domain(Candidate, CandidateValues),
    each_value_lets_change_t(CandidateValues, Candidate, Rival, RuleTerm, StartPairs, RivalAlwaysChanges),
    behind_when(RivalAlwaysChanges, Candidate, Rival, RuleTerm, StartPairs, Behind).

behind_when(false, _, _, _, _, false).
behind_when(true, Candidate, Rival, RuleTerm, StartPairs, Behind) :-
    key_domain(Rival, RivalValues),
    some_value_fixes_t(RivalValues, Rival, Candidate, RuleTerm, StartPairs, Behind).

each_value_lets_change_t([], _, _, _, _, true).
each_value_lets_change_t([Value|Values], FixedKey, ChangingKey, RuleTerm, StartPairs, Truth) :-
    restricted_change_t(FixedKey, Value, ChangingKey, RuleTerm, StartPairs, Changes),
    each_value_rest(Changes, Values, FixedKey, ChangingKey, RuleTerm, StartPairs, Truth).

each_value_rest(false, _, _, _, _, _, false).
each_value_rest(true, Values, FixedKey, ChangingKey, RuleTerm, StartPairs, Truth) :-
    each_value_lets_change_t(Values, FixedKey, ChangingKey, RuleTerm, StartPairs, Truth).

some_value_fixes_t([], _, _, _, _, false).
some_value_fixes_t([Value|Values], FixedKey, ChangingKey, RuleTerm, StartPairs, Truth) :-
    restricted_change_t(FixedKey, Value, ChangingKey, RuleTerm, StartPairs, Changes),
    some_value_rest(Changes, Values, FixedKey, ChangingKey, RuleTerm, StartPairs, Truth).

some_value_rest(false, _, _, _, _, _, true).
some_value_rest(true, Values, FixedKey, ChangingKey, RuleTerm, StartPairs, Truth) :-
    some_value_fixes_t(Values, FixedKey, ChangingKey, RuleTerm, StartPairs, Truth).

restricted_change_t(FixedKey, Value, ChangingKey, rule(DecisionTree, TreeKeys), StartPairs, Changes) :-
    replace_set(StartPairs, FixedKey, [Value], RestrictedPairs),
    tree_cubes(DecisionTree, RestrictedPairs, Cubes),
    can_change_t(rule(DecisionTree, TreeKeys), Cubes, ChangingKey, Changes).

truth_not(true, false).
truth_not(false, true).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

registration_problems(Registration, []) :-
    registration_atom_t(Registration, true).
registration_problems(Registration, [wrong_type(registration)]) :-
    registration_atom_t(Registration, false).

registration_atom_t(Registration, false) :-
    var(Registration).
registration_atom_t(Registration, Truth) :-
    nonvar(Registration),
    memberd_t(Registration, [section_33, section_34], Truth).

date_problems(DateArgument, _, []) :-
    input_date_t(DateArgument, true).
date_problems(DateArgument, ArgumentName, [wrong_type(ArgumentName)]) :-
    input_date_t(DateArgument, false).

input_date_t(DateArgument, Truth) :-
    term_variables(DateArgument, Variables),
    ground_date_t(Variables, DateArgument, Truth).

ground_date_t([_|_], _, false).
ground_date_t([], DateArgument, Truth) :-
    date_term_t(DateArgument, Truth).

date_term_t(date(CalendarYear, CalendarMonth, CalendarDay), Truth) :-
    integer_value_t(CalendarYear, YearInteger),
    integer_value_t(CalendarMonth, MonthInteger),
    integer_value_t(CalendarDay, DayInteger),
    truth_and(YearInteger, MonthInteger, YearMonthInteger),
    truth_and(YearMonthInteger, DayInteger, AllInteger),
    calendar_day_t(AllInteger, CalendarYear, CalendarMonth, CalendarDay, Truth).
date_term_t(DateArgument, false) :-
    DateArgument \= date(_, _, _).

integer_value_t(Value, true) :-
    integer(Value).
integer_value_t(Value, false) :-
    float(Value).
integer_value_t(Value, false) :-
    atom(Value).
integer_value_t(Value, false) :-
    compound(Value).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, CalendarYear, CalendarMonth, CalendarDay, Truth) :-
    calendar_range_t(CalendarYear, CalendarMonth, InRange),
    day_in_month_t(InRange, CalendarYear, CalendarMonth, CalendarDay, Truth).

calendar_range_t(CalendarYear, CalendarMonth, Truth) :-
    ReifiedBit #<==> CalendarYear #>= 1 #/\ CalendarYear #=< 9999 #/\ CalendarMonth #>= 1 #/\ CalendarMonth #=< 12,
    bit_truth(ReifiedBit, Truth).

day_in_month_t(false, _, _, _, false).
day_in_month_t(true, CalendarYear, CalendarMonth, CalendarDay, Truth) :-
    month_last_day_number(CalendarYear, CalendarMonth, LastDay),
    ReifiedBit #<==> CalendarDay #>= 1 #/\ CalendarDay #=< LastDay,
    bit_truth(ReifiedBit, Truth).

bit_truth(1, true).
bit_truth(0, false).

month_last_day_number(CalendarYear, CalendarMonth, LastDay) :-
    month_length(CalendarMonth, Length),
    resolved_month_length(Length, CalendarYear, LastDay).

resolved_month_length(Length, _, Length) :-
    integer(Length).
resolved_month_length(leap_dependent, CalendarYear, LastDay) :-
    leap_year_t(CalendarYear, Leap),
    february_length(Leap, LastDay).

february_length(true, 29).
february_length(false, 28).

leap_year_t(CalendarYear, true) :-
    0 #= CalendarYear mod 400.
leap_year_t(CalendarYear, true) :-
    0 #= CalendarYear mod 4,
    0 #\= CalendarYear mod 100.
leap_year_t(CalendarYear, false) :-
    0 #\= CalendarYear mod 4.
leap_year_t(CalendarYear, false) :-
    0 #= CalendarYear mod 100,
    0 #\= CalendarYear mod 400.

months_added(Months, date(CalendarYear, CalendarMonth, CalendarDay), date(ResultYear, ResultMonth, ResultDay)) :-
    ShiftedMonth #= CalendarMonth + Months,
    month_carry(CalendarYear, ShiftedMonth, ResultYear, ResultMonth),
    month_last_day_number(ResultYear, ResultMonth, LastDay),
    clamped_day(CalendarDay, LastDay, ResultDay).

month_carry(CalendarYear, ShiftedMonth, CalendarYear, ShiftedMonth) :-
    ShiftedMonth #< 13.
month_carry(CalendarYear, ShiftedMonth, NextYear, CarriedMonth) :-
    ShiftedMonth #> 12,
    NextYear #= CalendarYear + 1,
    CarriedMonth #= ShiftedMonth - 12.

clamped_day(CalendarDay, LastDay, CalendarDay) :-
    CalendarDay #=< LastDay.
clamped_day(CalendarDay, LastDay, LastDay) :-
    CalendarDay #> LastDay.

days_added(Days, date(CalendarYear, CalendarMonth, CalendarDay), ResultDate) :-
    DaySum #= CalendarDay + Days,
    month_last_day_number(CalendarYear, CalendarMonth, LastDay),
    day_carry(DaySum, LastDay, CalendarYear, CalendarMonth, ResultDate).

day_carry(DaySum, LastDay, CalendarYear, CalendarMonth, date(CalendarYear, CalendarMonth, DaySum)) :-
    DaySum #=< LastDay.
day_carry(DaySum, LastDay, CalendarYear, CalendarMonth, date(ResultYear, ResultMonth, ResultDay)) :-
    DaySum #> LastDay,
    ResultDay #= DaySum - LastDay,
    NextMonth #= CalendarMonth + 1,
    month_carry(CalendarYear, NextMonth, ResultYear, ResultMonth).

length_added(months(Months), StartDate, EndDate) :-
    months_added(Months, StartDate, EndDate).
length_added(days(Days), StartDate, EndDate) :-
    days_added(Days, StartDate, EndDate).

period_end(section_33, registration, StartDate, EndDate) :-
    implements(de_bsig_33_1_1),
    statutory_period(section_33, registration, Length, cite(de_bsig_33_1_1)),
    length_added(Length, StartDate, EndDate).
period_end(section_34, registration, StartDate, EndDate) :-
    implements(de_bsig_34_1_1),
    statutory_period(section_34, registration, Length, cite(de_bsig_34_1_1)),
    length_added(Length, StartDate, EndDate).
period_end(section_33, change, EventDate, EndDate) :-
    implements(de_bsig_33_5_1),
    statutory_period(section_33, change, Length, cite(de_bsig_33_5_1)),
    length_added(Length, EventDate, EndDate).
period_end(section_34, change, EventDate, EndDate) :-
    implements(de_bsig_34_2_1),
    statutory_period(section_34, change, Length, cite(de_bsig_34_2_1)),
    length_added(Length, EventDate, EndDate).

bsig_entity_class(Profile, Result, Citations) :-
    bsig_entities_and_registration_input_problems(Profile, Problems),
    class_answer(Problems, Profile, Result, Citations).

class_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
class_answer([], Profile, Result, Citations) :-
    partial_answer(class, Profile, Answer),
    class_outcome(Answer, Result, Citations).

class_outcome(settled(ClassResult), ClassResult, Citations) :-
    implements(de_bsig_28_1_1),
    class_citations(ClassResult, Citations).
class_outcome(missing(MissingKey), indeterminate([MissingKey]), []).
class_outcome(review, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []) :-
    implements(de_bsig_28_3_1).

bsig_registration_duty(Profile, Result, Citations) :-
    bsig_entities_and_registration_input_problems(Profile, Problems),
    duty_answer(Problems, Profile, Result, Citations).

duty_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
duty_answer([], Profile, Result, Citations) :-
    partial_answer(duty, Profile, Answer),
    duty_outcome(Answer, Result, Citations).

duty_outcome(settled(DutyResult), DutyResult, Citations) :-
    implements(de_bsig_33_1_1),
    duty_citations(DutyResult, Citations).
duty_outcome(missing(MissingKey), indeterminate([MissingKey]), []).
duty_outcome(review, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []) :-
    implements(de_bsig_28_3_1).

bsig_registration_deadline(Profile, Registration, StartDate, Result, Citations) :-
    bsig_entities_and_registration_input_problems(Profile, ProfileProblems),
    registration_problems(Registration, RegistrationProblems),
    date_problems(StartDate, start_date, DateProblems),
    append([ProfileProblems, RegistrationProblems, DateProblems], Problems),
    deadline_answer(Problems, Profile, Registration, StartDate, Result, Citations).

deadline_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
deadline_answer([], Profile, Registration, StartDate, Result, Citations) :-
    partial_answer(Registration, Profile, Answer),
    deadline_outcome(Answer, Registration, StartDate, Result, Citations).

deadline_outcome(settled(met), Registration, StartDate, register_by(EndDate), Citations) :-
    period_end(Registration, registration, StartDate, EndDate),
    registration_citations(Registration, Citations).
deadline_outcome(settled(not_met), Registration, _, no_registration_duty, Citations) :-
    registration_citations(Registration, Citations).
deadline_outcome(missing(MissingKey), _, _, indeterminate([MissingKey]), []).
deadline_outcome(review, _, _, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []) :-
    implements(de_bsig_28_3_1).

bsig_registration_change_deadline(Profile, Registration, EventDate, Result, Citations) :-
    bsig_entities_and_registration_input_problems(Profile, ProfileProblems),
    registration_problems(Registration, RegistrationProblems),
    date_problems(EventDate, event_date, DateProblems),
    append([ProfileProblems, RegistrationProblems, DateProblems], Problems),
    change_answer(Problems, Profile, Registration, EventDate, Result, Citations).

change_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
change_answer([], Profile, Registration, EventDate, Result, Citations) :-
    partial_answer(Registration, Profile, Answer),
    change_outcome(Answer, Registration, EventDate, Result, Citations).

change_outcome(settled(met), Registration, EventDate, notify_without_undue_delay_and_at_the_latest_by(EndDate), Citations) :-
    period_end(Registration, change, EventDate, EndDate),
    change_citations(Registration, Citations).
change_outcome(settled(not_met), Registration, _, no_registration_duty, Citations) :-
    registration_citations(Registration, Citations).
change_outcome(missing(MissingKey), _, _, indeterminate([MissingKey]), []).
change_outcome(review, _, _, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []) :-
    implements(de_bsig_28_3_1).

bsig_registration_content(Profile, Registration, Result, Citations) :-
    bsig_entities_and_registration_input_problems(Profile, ProfileProblems),
    registration_problems(Registration, RegistrationProblems),
    append(ProfileProblems, RegistrationProblems, Problems),
    content_answer(Problems, Profile, Registration, Result, Citations).

content_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
content_answer([], Profile, Registration, Result, Citations) :-
    partial_answer(Registration, Profile, Answer),
    content_outcome(Answer, Registration, Result, Citations).

content_outcome(settled(met), section_33, content(Items), Citations) :-
    implements(de_bsig_33_1_1),
    registration_items(section_33, Items, cite(de_bsig_33_1_1)),
    registration_citations(section_33, Citations).
content_outcome(settled(met), section_34, content(Items), Citations) :-
    implements(de_bsig_34_1_1),
    registration_items(section_34, Items, cite(de_bsig_34_1_1)),
    registration_citations(section_34, Citations).
content_outcome(settled(not_met), Registration, no_registration_duty, Citations) :-
    registration_citations(Registration, Citations).
content_outcome(missing(MissingKey), _, indeterminate([MissingKey]), []).
content_outcome(review, _, needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []) :-
    implements(de_bsig_28_3_1).

decide_bsig_entities_and_registration(Profile, bsig_entities_and_registration_verdict(Status, Citations)) :-
    bsig_entity_class(Profile, Status, Citations).

bsig_entities_and_registration_status(Profile, Status) :-
    decide_bsig_entities_and_registration(Profile, bsig_entities_and_registration_verdict(Status, _Citations)).

bsig_entities_and_registration_checklist(Profile, [item(entity_class, ClassResult, ClassCitations), item(registration_duty, DutyResult, DutyCitations)]) :-
    bsig_entity_class(Profile, ClassResult, ClassCitations),
    bsig_registration_duty(Profile, DutyResult, DutyCitations).

bsig_entities_and_registration_decision_resolvable(Profile) :-
    decide_bsig_entities_and_registration(Profile, _Verdict).

test(an_anlage_1_entity_with_250_employees_is_besonders_wichtig) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_1_1_1), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 250)], besonders_wichtige_einrichtung, [cite(de_bsig_28_1_1)]).
test(the_empty_profile_names_section_28_absatz_8) :-
    bsig_entity_class([], indeterminate([excluded_under_section_28_absatz_8]), []).
test(a_telecommunications_provider_needs_its_balance_sheet_total) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_6_1_9), attribute(employee_count, 49), attribute(annual_turnover_euro, 20000000)], indeterminate([annual_balance_sheet_total_euro]), []).
test(a_telecommunications_provider_above_ten_million_is_besonders_wichtig) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_6_1_9), attribute(employee_count, 49), attribute(annual_turnover_euro, 10000001), attribute(annual_balance_sheet_total_euro, 10000001)], besonders_wichtige_einrichtung, [cite(de_bsig_28_1_1)]).
test(a_telecommunications_provider_at_ten_million_is_wichtig) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_6_1_9), attribute(employee_count, 49), attribute(annual_turnover_euro, 10000001), attribute(annual_balance_sheet_total_euro, 10000000)], wichtige_einrichtung, [cite(de_bsig_28_2_1)]).
test(an_unsure_negligible_judgement_goes_to_a_lawyer) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_2_nummer_7_1_1), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, unsure), attribute(employee_count, 60)], needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]), []).
test(the_federal_administration_key_is_named_before_the_operator_key) :-
    bsig_registration_duty([attribute(excluded_under_section_28_absatz_8, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)], indeterminate([entity_of_the_federal_administration]), []).
test(a_federal_intelligence_body_registers_only_under_section_34) :-
    bsig_registration_duty([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, true), attribute(federal_body_named_in_section_29_absatz_3, true), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)], registration_duty_section_34, [cite(de_bsig_34_1_1)]).
test(an_entity_outside_the_act_has_no_registration_duty) :-
    bsig_registration_duty([attribute(excluded_under_section_28_absatz_8, true)], no_registration_duty, [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]).
test(an_operator_registers_three_months_on_at_the_end_of_february) :-
    bsig_registration_deadline([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, true), attribute(entity_of_the_federal_administration, false)], section_33, date(2026, 11, 30), register_by(date(2027, 2, 28)), [cite(de_bsig_33_1_1)]).
test(three_months_reach_a_leap_day) :-
    months_added(3, date(2027, 11, 30), date(2028, 2, 29)).
test(a_change_is_reported_within_fourteen_days_over_the_year_end) :-
    bsig_registration_change_deadline([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, true), attribute(entity_of_the_federal_administration, false)], section_33, date(2026, 12, 25), notify_without_undue_delay_and_at_the_latest_by(date(2027, 1, 8)), [cite(de_bsig_33_5_1)]).
test(the_special_registration_holds_six_items) :-
    bsig_registration_content([attribute(excluded_under_section_28_absatz_8, false), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)], section_34, content([name_of_the_einrichtung, sector_branche_and_einrichtungsart_as_in_anlage_1, address_of_main_establishment_and_other_establishments_or_of_representative, current_contact_details_of_the_einrichtung_and_of_its_representative, member_states_in_which_the_einrichtung_provides_services, public_ip_address_ranges_of_the_einrichtung]), [cite(de_bsig_34_1_1)]).
test(the_special_registration_needs_section_28_absatz_8) :-
    bsig_registration_content([attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, true)], section_34, indeterminate([excluded_under_section_28_absatz_8]), []).
test(profile_problems_come_in_contract_order_then_unknown_keys) :-
    bsig_entity_class([attribute(employee_count, -1), attribute(color, red)], input_problems([wrong_type(employee_count), unknown_key(color)]), []).
test(a_wrong_registration_name_is_an_input_problem) :-
    bsig_registration_content([], section_35, input_problems([wrong_type(registration)]), []).
test(a_wrong_start_date_is_an_input_problem) :-
    bsig_registration_deadline([], section_33, tomorrow, input_problems([wrong_type(start_date)]), []).
test(each_query_answers_once) :-
    findall(Result, bsig_entity_class([attribute(excluded_under_section_28_absatz_8, true)], Result, _), Results),
    Results == [outside_the_act].

test(an_anlage_1_entity_with_250_employees_is_not_wichtig, fail) :-
    bsig_entity_class([attribute(excluded_under_section_28_absatz_8, false), attribute(operator_of_critical_facility, false), attribute(entity_of_the_federal_administration, false), attribute(einrichtungsart, anlage_1_nummer_1_1_1), attribute(offers_goods_or_services_for_payment, true), attribute(activities_of_the_einrichtungsart_negligible, false), attribute(employee_count, 250)], wichtige_einrichtung, _).
test(the_operator_key_is_not_named_while_the_federal_key_is_absent, fail) :-
    bsig_registration_duty([attribute(excluded_under_section_28_absatz_8, false), attribute(einrichtungsart, none_of_the_listed_einrichtungsarten), attribute(einrichtungsart_named_in_section_60_absatz_1_satz_1, false)], indeterminate([operator_of_critical_facility]), _).
test(three_months_do_not_give_the_first_of_march, fail) :-
    months_added(3, date(2027, 11, 30), date(2028, 3, 1)).
