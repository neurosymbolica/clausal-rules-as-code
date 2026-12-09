% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_tlpt_identification_and_organisation_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [dora_entity_type, credit_institution_is_or_is_part_of_g_sii_or_o_sii, payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year, trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_eur, member_state_insurance_sector_total_assets_eur, tlpt_authority_assessment_indicates_tlpt_not_justified, several_group_entities_meet_article_2_2_criteria, tlpt_authorities_decision_on_individual_requirement, tlpt_form, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, lead_tlpt_authority_decided_otherwise_on_following_each_step, external_testers_used, several_tlpt_authorities_involved, control_team_lead_appointed, measures_ensure_access_to_tlpt_information_limited_on_need_to_know_basis, measures_ensure_control_team_consults_test_managers_before_involving_blue_team, measures_ensure_control_team_informed_of_detection_and_contains_escalation, measures_ensure_secrecy_arrangements_in_place, measures_ensure_control_team_provides_information_to_test_managers_on_request, measures_ensure_tlpt_referred_to_by_code_name_where_possible, risks_of_testing_live_production_systems_assessed, potential_impacts_reviewed_throughout_testing, risk_type_taken_into_account_access_to_sensitive_information, risk_type_taken_into_account_non_compliance_resulting_in_lack_of_attestation, risk_type_taken_into_account_crisis_and_incident_escalation, risk_type_taken_into_account_active_red_team_phase, risk_type_taken_into_account_blue_team_activity, risk_type_taken_into_account_incomplete_restoration_of_systems, own_risk_assessment_conducted, own_risk_management_measures_established, risks_of_involving_multiple_financial_entities_assessed, control_team_cooperates_with_control_team_of_designated_financial_entity, measures_taken_to_manage_tlpt_risks, restoration_procedures_by_testers_and_threat_intelligence_provider_ensured, additional_restoration_procedures_by_testers_ensured, prohibited_activities_not_performed_ensured, record_of_provider_documentation_kept, each_step_of_articles_9_to_15_followed, threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, external_testers_provided_curriculum_vitae_and_appropriate_certifications, threat_intelligence_provider_covered_by_professional_indemnity_insurance, external_testers_covered_by_professional_indemnity_insurance, threat_intelligence_provider_references_number, external_testers_references_number, threat_intelligence_manager_experience_years, threat_intelligence_additional_members_with_at_least_two_years_experience_number, threat_intelligence_staff_displays_appropriate_knowledge_and_skills, threat_intelligence_staff_combined_previous_assignments_number, threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, red_team_manager_experience_years, red_team_additional_testers_with_at_least_two_years_experience_number, red_team_displays_appropriate_knowledge_and_skills, red_team_combined_previous_assignments_number, red_team_not_employed_by_or_serving_threat_intelligence_provider_performing_blue_team_tasks, red_team_separated_from_threat_intelligence_staff_of_same_provider, exceptional_circumstances_for_contracting, appropriate_risk_mitigation_measures_adopted, risk_mitigation_measures_recorded],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(dora_entity_type, enum([credit_institution, institution_exempted_pursuant_to_directive_2013_36, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types])).
key_type(credit_institution_is_or_is_part_of_g_sii_or_o_sii, fact).
key_type(payment_transactions_total_value_eur_first_preceding_calendar_year, non_negative_integer).
key_type(payment_transactions_total_value_eur_second_preceding_calendar_year, non_negative_integer).
key_type(outstanding_electronic_money_eur_first_preceding_calendar_year, non_negative_integer).
key_type(outstanding_electronic_money_eur_second_preceding_calendar_year, non_negative_integer).
key_type(trading_venue_has_electronic_trading_system, fact).
key_type(trading_venue_has_highest_national_turnover_share_in_both_preceding_years, fact).
key_type(trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, fact).
key_type(insurance_undertaking_activities, enum([life_only, life_and_non_life, non_life_only])).
key_type(gross_written_premium_eur, non_negative_integer).
key_type(technical_provisions_eur, non_negative_integer).
key_type(total_assets_eur, non_negative_integer).
key_type(member_state_insurance_sector_total_assets_eur, non_negative_integer).
key_type(tlpt_authority_assessment_indicates_tlpt_not_justified, fact).
key_type(several_group_entities_meet_article_2_2_criteria, fact).
key_type(tlpt_authorities_decision_on_individual_requirement, enum([individual_requirement_relevant, individual_requirement_not_relevant, not_yet_decided])).
key_type(tlpt_form, enum([individual, pooled, joint])).
key_type(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, fact).
key_type(lead_tlpt_authority_decided_otherwise_on_following_each_step, fact).
key_type(external_testers_used, fact).
key_type(several_tlpt_authorities_involved, fact).
key_type(control_team_lead_appointed, judgement).
key_type(measures_ensure_access_to_tlpt_information_limited_on_need_to_know_basis, judgement).
key_type(measures_ensure_control_team_consults_test_managers_before_involving_blue_team, judgement).
key_type(measures_ensure_control_team_informed_of_detection_and_contains_escalation, judgement).
key_type(measures_ensure_secrecy_arrangements_in_place, judgement).
key_type(measures_ensure_control_team_provides_information_to_test_managers_on_request, judgement).
key_type(measures_ensure_tlpt_referred_to_by_code_name_where_possible, judgement).
key_type(risks_of_testing_live_production_systems_assessed, judgement).
key_type(potential_impacts_reviewed_throughout_testing, judgement).
key_type(risk_type_taken_into_account_access_to_sensitive_information, judgement).
key_type(risk_type_taken_into_account_non_compliance_resulting_in_lack_of_attestation, judgement).
key_type(risk_type_taken_into_account_crisis_and_incident_escalation, judgement).
key_type(risk_type_taken_into_account_active_red_team_phase, judgement).
key_type(risk_type_taken_into_account_blue_team_activity, judgement).
key_type(risk_type_taken_into_account_incomplete_restoration_of_systems, judgement).
key_type(own_risk_assessment_conducted, judgement).
key_type(own_risk_management_measures_established, judgement).
key_type(risks_of_involving_multiple_financial_entities_assessed, judgement).
key_type(control_team_cooperates_with_control_team_of_designated_financial_entity, judgement).
key_type(measures_taken_to_manage_tlpt_risks, judgement).
key_type(restoration_procedures_by_testers_and_threat_intelligence_provider_ensured, judgement).
key_type(additional_restoration_procedures_by_testers_ensured, judgement).
key_type(prohibited_activities_not_performed_ensured, judgement).
key_type(record_of_provider_documentation_kept, judgement).
key_type(each_step_of_articles_9_to_15_followed, judgement).
key_type(threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, judgement).
key_type(external_testers_provided_curriculum_vitae_and_appropriate_certifications, judgement).
key_type(threat_intelligence_provider_covered_by_professional_indemnity_insurance, judgement).
key_type(external_testers_covered_by_professional_indemnity_insurance, judgement).
key_type(threat_intelligence_provider_references_number, non_negative_integer).
key_type(external_testers_references_number, non_negative_integer).
key_type(threat_intelligence_manager_experience_years, non_negative_integer).
key_type(threat_intelligence_additional_members_with_at_least_two_years_experience_number, non_negative_integer).
key_type(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, judgement).
key_type(threat_intelligence_staff_combined_previous_assignments_number, non_negative_integer).
key_type(threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, judgement).
key_type(threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, judgement).
key_type(red_team_manager_experience_years, non_negative_integer).
key_type(red_team_additional_testers_with_at_least_two_years_experience_number, non_negative_integer).
key_type(red_team_displays_appropriate_knowledge_and_skills, judgement).
key_type(red_team_combined_previous_assignments_number, non_negative_integer).
key_type(red_team_not_employed_by_or_serving_threat_intelligence_provider_performing_blue_team_tasks, judgement).
key_type(red_team_separated_from_threat_intelligence_staff_of_same_provider, judgement).
key_type(exceptional_circumstances_for_contracting, judgement).
key_type(appropriate_risk_mitigation_measures_adopted, judgement).
key_type(risk_mitigation_measures_recorded, fact).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(fact, Value, T) :-
    in_type_t(boolean, Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.
