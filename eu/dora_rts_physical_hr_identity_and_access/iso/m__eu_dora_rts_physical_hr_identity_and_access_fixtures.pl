% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_subject/1, dora_rts_physical_hr_identity_and_access_profile_for/2, dora_rts_physical_hr_identity_and_access_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [decide_dora_rts_physical_hr_identity_and_access/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_contract_keys/1]).

dora_rts_physical_hr_identity_and_access_subject(every_duty_performed).
dora_rts_physical_hr_identity_and_access_subject(clear_desk_policy_not_performed).
dora_rts_physical_hr_identity_and_access_subject(reporting_channels_not_performed).
dora_rts_physical_hr_identity_and_access_subject(identity_records_not_performed).
dora_rts_physical_hr_identity_and_access_subject(segregation_of_duties_not_performed).
dora_rts_physical_hr_identity_and_access_subject(several_duties_not_performed).
dora_rts_physical_hr_identity_and_access_subject(every_duty_not_performed).
dora_rts_physical_hr_identity_and_access_subject(simplified_framework_entity_with_duties).
dora_rts_physical_hr_identity_and_access_subject(simplified_framework_entity_alone).
dora_rts_physical_hr_identity_and_access_subject(gate_not_stated).
dora_rts_physical_hr_identity_and_access_subject(first_duty_not_stated).
dora_rts_physical_hr_identity_and_access_subject(last_duty_not_stated).
dora_rts_physical_hr_identity_and_access_subject(first_duty_not_stated_and_segregation_not_performed).
dora_rts_physical_hr_identity_and_access_subject(segregation_of_duties_unsure).
dora_rts_physical_hr_identity_and_access_subject(segregation_unsure_and_retention_not_stated).
dora_rts_physical_hr_identity_and_access_subject(segregation_unsure_and_clear_desk_not_performed).
dora_rts_physical_hr_identity_and_access_subject(repeated_gate_key).
dora_rts_physical_hr_identity_and_access_subject(unsure_gate_value).
dora_rts_physical_hr_identity_and_access_subject(numeric_duty_value).
dora_rts_physical_hr_identity_and_access_subject(unknown_colour_key).
dora_rts_physical_hr_identity_and_access_subject(profile_not_a_list).

dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile) :-
    stated_gate_profile(false, true, [], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(clear_desk_policy_not_performed, Profile) :-
    stated_gate_profile(false, true, [physical_security_policy_contains_clear_desk_policy_for_papers - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(reporting_channels_not_performed, Profile) :-
    stated_gate_profile(false, true, [human_resource_policy_requires_staff_to_be_aware_of_reporting_channels - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(identity_records_not_performed, Profile) :-
    stated_gate_profile(false, true, [records_of_all_identity_assignments_maintained_and_kept - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_not_performed, Profile) :-
    stated_gate_profile(false, true, [access_control_policy_contains_segregation_of_duties - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(several_duties_not_performed, Profile) :-
    stated_gate_profile(false, true, [physical_security_policy_contains_clear_desk_policy_for_papers - false, access_control_policy_contains_segregation_of_duties - false, retention_period_for_the_purposes_of_point_e_i_established - false, dedicated_accounts_used_for_administrative_tasks_where_possible - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(every_duty_not_performed, Profile) :-
    stated_gate_profile(false, false, [], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(simplified_framework_entity_with_duties, Profile) :-
    stated_gate_profile(true, true, [access_control_policy_contains_segregation_of_duties - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(simplified_framework_entity_alone, Profile) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, true)].
dora_rts_physical_hr_identity_and_access_profile_for(gate_not_stated, Profile) :-
    duty_attributes(true, [], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(first_duty_not_stated, Profile) :-
    stated_gate_profile(false, true, [physical_and_environmental_security_policy_specified_documented_and_implemented - dropped], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(last_duty_not_stated, Profile) :-
    stated_gate_profile(false, true, [automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate - dropped], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(first_duty_not_stated_and_segregation_not_performed, Profile) :-
    stated_gate_profile(false, true, [physical_and_environmental_security_policy_specified_documented_and_implemented - dropped, access_control_policy_contains_segregation_of_duties - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_unsure, Profile) :-
    stated_gate_profile(false, true, [access_control_policy_contains_segregation_of_duties - unsure], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(segregation_unsure_and_retention_not_stated, Profile) :-
    stated_gate_profile(false, true, [access_control_policy_contains_segregation_of_duties - unsure, retention_period_for_the_purposes_of_point_e_i_established - dropped], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(segregation_unsure_and_clear_desk_not_performed, Profile) :-
    stated_gate_profile(false, true, [access_control_policy_contains_segregation_of_duties - unsure, physical_security_policy_contains_clear_desk_policy_for_papers - false], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(repeated_gate_key, Profile) :-
    stated_gate_profile(false, true, [], BaseProfile),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false)|BaseProfile].
dora_rts_physical_hr_identity_and_access_profile_for(unsure_gate_value, Profile) :-
    stated_gate_profile(unsure, true, [], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(numeric_duty_value, Profile) :-
    stated_gate_profile(false, true, [access_control_policy_contains_segregation_of_duties - 1], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(unknown_colour_key, Profile) :-
    stated_gate_profile(false, true, [], BaseProfile),
    append(BaseProfile, [attribute(colour, red)], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(profile_not_a_list, not_an_attribute_list).

stated_gate_profile(GateValue, DefaultValue, Changes, [attribute(financial_entity_is_article_16_1_entity, GateValue)|Attributes]) :-
    duty_attributes(DefaultValue, Changes, Attributes).

duty_attributes(DefaultValue, Changes, Attributes) :-
    dora_rts_physical_hr_identity_and_access_contract_keys([_GateKey|DutyKeys]),
    changed_attributes(DutyKeys, DefaultValue, Changes, Attributes).

changed_attributes([], _, _, []).
changed_attributes([Key|Keys], DefaultValue, Changes, Attributes) :-
    findall(Value, member(Key - Value, Changes), Values),
    chosen_value(Values, DefaultValue, Chosen),
    changed_attributes(Keys, DefaultValue, Changes, LaterAttributes),
    add_attribute(Chosen, Key, LaterAttributes, Attributes).

chosen_value([], DefaultValue, DefaultValue).
chosen_value([Value|_], _, Value).

add_attribute(dropped, _, Attributes, Attributes).
add_attribute(Value, Key, Attributes, [attribute(Key, Value)|Attributes]) :-
    dif(Value, dropped).

dora_rts_physical_hr_identity_and_access_assess(Subject, Result) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, Result).
