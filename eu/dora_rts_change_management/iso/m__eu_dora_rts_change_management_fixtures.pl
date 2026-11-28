% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_subject/1, dora_rts_change_management_profile_for/2, dora_rts_change_management_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [decide_dora_rts_change_management/2]).

dora_rts_change_management_subject(article_16_1_entity).
dora_rts_change_management_subject(article_16_1_entity_control).
dora_rts_change_management_subject(gate_absent).
dora_rts_change_management_subject(credit_institution_all_performed).
dora_rts_change_management_subject(credit_institution_one_not_performed).
dora_rts_change_management_subject(central_counterparty_tested_after_significant_changes).
dora_rts_change_management_subject(central_counterparty_parties_not_involved).
dora_rts_change_management_subject(central_securities_depository_testing_not_performed).
dora_rts_change_management_subject(central_securities_depository_testing_performed).
dora_rts_change_management_subject(central_counterparty_no_significant_changes).
dora_rts_change_management_subject(central_counterparty_significant_changes_untested).
dora_rts_change_management_subject(entity_type_absent_no_significant_changes).
dora_rts_change_management_subject(entity_type_absent_significant_changes).
dora_rts_change_management_subject(quality_assurance_unsure).
dora_rts_change_management_subject(false_testing_with_entity_type_absent).
dora_rts_change_management_subject(false_testing_without_significant_changes).
dora_rts_change_management_subject(duplicate_and_unknown_keys).
dora_rts_change_management_subject(not_an_attribute_list).

article_17_1_keys([change_procedures_verify_whether_ict_security_requirements_met, change_procedures_ensure_independence_of_approving_functions, change_roles_described_for_specifying_and_planning, change_roles_described_for_designing_adequate_transition, change_roles_described_for_controlled_testing_and_finalisation, change_roles_described_for_effective_quality_assurance, change_purpose_and_scope_documented_and_communicated, change_implementation_timeline_documented_and_communicated, change_expected_outcomes_documented_and_communicated, change_fall_back_procedures_and_responsibilities_identified, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, change_impact_on_ict_security_measures_identified_and_assessed]).

article_17_1_attributes(Override, Attributes) :-
    article_17_1_keys(ProfileKeys),
    maplist(article_17_1_attribute(Override), ProfileKeys, Attributes).

article_17_1_attribute(none, ProfileKey, attribute(ProfileKey, true)).
article_17_1_attribute(ProfileKey - Value, ProfileKey, attribute(ProfileKey, Value)).
article_17_1_attribute(OverriddenKey - _, ProfileKey, attribute(ProfileKey, true)) :-
    dif(OverriddenKey, ProfileKey).

article_17_1_attributes_without(OmittedKey, Attributes) :-
    article_17_1_keys(ProfileKeys),
    findall(attribute(ProfileKey, true), (member(ProfileKey, ProfileKeys), dif(ProfileKey, OmittedKey)), Attributes).

assemble(Leading, Middle, Trailing, Profile) :-
    append(Leading, Middle, Front),
    append(Front, Trailing, Profile).

dora_rts_change_management_profile_for(article_16_1_entity, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, true), attribute(dora_entity_type, investment_firm)], Performed, [], Profile).
dora_rts_change_management_profile_for(article_16_1_entity_control, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, investment_firm)], Performed, [], Profile).
dora_rts_change_management_profile_for(gate_absent, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(dora_entity_type, credit_institution)], Performed, [], Profile).
dora_rts_change_management_profile_for(credit_institution_all_performed, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], Performed, [], Profile).
dora_rts_change_management_profile_for(credit_institution_one_not_performed, Profile) :-
    article_17_1_attributes(change_procedures_ensure_independence_of_approving_functions - false, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], Performed, [], Profile).
dora_rts_change_management_profile_for(central_counterparty_tested_after_significant_changes, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, true)], Performed, [attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, true), attribute(clearing_members_clients_and_other_parties_involved_in_testing, true)], Profile).
dora_rts_change_management_profile_for(central_counterparty_parties_not_involved, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, true)], Performed, [attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, true), attribute(clearing_members_clients_and_other_parties_involved_in_testing, false)], Profile).
dora_rts_change_management_profile_for(central_securities_depository_testing_not_performed, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_securities_depository), attribute(significant_changes_made_to_ict_systems, true)], Performed, [attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, false), attribute(users_service_providers_and_other_parties_involved_in_testing, true)], Profile).
dora_rts_change_management_profile_for(central_securities_depository_testing_performed, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_securities_depository), attribute(significant_changes_made_to_ict_systems, true)], Performed, [attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, true), attribute(users_service_providers_and_other_parties_involved_in_testing, true)], Profile).
dora_rts_change_management_profile_for(central_counterparty_no_significant_changes, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, false)], Performed, [], Profile).
dora_rts_change_management_profile_for(central_counterparty_significant_changes_untested, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, true)], Performed, [], Profile).
dora_rts_change_management_profile_for(entity_type_absent_no_significant_changes, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(significant_changes_made_to_ict_systems, false)], Performed, [], Profile).
dora_rts_change_management_profile_for(entity_type_absent_significant_changes, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(significant_changes_made_to_ict_systems, true)], Performed, [], Profile).
dora_rts_change_management_profile_for(quality_assurance_unsure, Profile) :-
    article_17_1_attributes(change_roles_described_for_effective_quality_assurance - unsure, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution)], Performed, [], Profile).
dora_rts_change_management_profile_for(false_testing_with_entity_type_absent, Profile) :-
    article_17_1_attributes_without(change_procedures_verify_whether_ict_security_requirements_met, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(significant_changes_made_to_ict_systems, true)], Performed, [attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, false)], Profile).
dora_rts_change_management_profile_for(false_testing_without_significant_changes, Profile) :-
    article_17_1_attributes_without(change_procedures_verify_whether_ict_security_requirements_met, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(significant_changes_made_to_ict_systems, false)], Performed, [attribute(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, false)], Profile).
dora_rts_change_management_profile_for(duplicate_and_unknown_keys, Profile) :-
    article_17_1_attributes(none, Performed),
    assemble([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(dora_entity_type, central_counterparty)], Performed, [attribute(entity_size_band, small)], Profile).
dora_rts_change_management_profile_for(not_an_attribute_list, Profile) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), dora_entity_type - credit_institution].

dora_rts_change_management_assess(Subject, Result) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    decide_dora_rts_change_management(Profile, Result).
