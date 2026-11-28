% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_checklist/2, dora_rts_physical_hr_identity_and_access_decision_resolvable/1, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_citations, [implements/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2, dora_rts_physical_hr_identity_and_access_contract_keys/1, dora_rts_physical_hr_identity_and_access_inputs_relied_on/2]).

dora_rts_physical_hr_identity_and_access_status_values([complete, incomplete, simplified_framework_entity]).

duty(physical_and_environmental_security_policy, physical_and_environmental_security_policy_specified_documented_and_implemented, cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_1)).
duty(physical_security_policy_design_basis, physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_1)).
duty(reference_to_physical_access_controls_section, physical_security_policy_refers_to_section_on_physical_access_controls, cite(eu_reg_2024_1774_art_18_2_a), cite(eu_reg_2024_1774_art_18_2)).
duty(protection_of_premises_data_centres_and_sensitive_areas, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b), cite(eu_reg_2024_1774_art_18_2)).
duty(securing_of_ict_assets_within_and_outside_premises, physical_security_policy_contains_measures_securing_ict_assets_within_and_outside_premises, cite(eu_reg_2024_1774_art_18_2_c), cite(eu_reg_2024_1774_art_18_2)).
duty(appropriate_maintenance_of_assets_and_access_control_devices, physical_security_policy_contains_measures_of_appropriate_maintenance, cite(eu_reg_2024_1774_art_18_2_d), cite(eu_reg_2024_1774_art_18_2)).
duty(clear_desk_policy_for_papers, physical_security_policy_contains_clear_desk_policy_for_papers, cite(eu_reg_2024_1774_art_18_2_e_i), cite(eu_reg_2024_1774_art_18_2)).
duty(clear_screen_policy, physical_security_policy_contains_clear_screen_policy_for_information_processing_facilities, cite(eu_reg_2024_1774_art_18_2_e_ii), cite(eu_reg_2024_1774_art_18_2)).
duty(protection_of_unattended_ict_assets, physical_security_policy_contains_measures_protecting_unattended_ict_assets, cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_18_2)).
duty(ict_security_responsibilities, human_resource_policy_identifies_and_assigns_ict_security_responsibilities, cite(eu_reg_2024_1774_art_19_a), cite(eu_reg_2024_1774_art_19)).
duty(staff_informed_of_and_adhering_to_ict_security_policies, human_resource_policy_requires_staff_to_be_informed_of_and_adhere_to_ict_security_policies, cite(eu_reg_2024_1774_art_19_b_i), cite(eu_reg_2024_1774_art_19)).
duty(staff_aware_of_reporting_channels, human_resource_policy_requires_staff_to_be_aware_of_reporting_channels, cite(eu_reg_2024_1774_art_19_b_ii), cite(eu_reg_2024_1774_art_19)).
duty(return_of_assets_upon_termination_of_employment, human_resource_policy_requires_staff_to_return_assets_upon_termination_of_employment, cite(eu_reg_2024_1774_art_19_b_iii), cite(eu_reg_2024_1774_art_19)).
duty(identity_management_policies_and_procedures, identity_management_policies_and_procedures_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_1)).
duty(unique_identity_for_each_user_account, identity_management_assigns_unique_identity_corresponding_to_unique_user_account, cite(eu_reg_2024_1774_art_20_2_a), cite(eu_reg_2024_1774_art_20_2)).
duty(identity_and_account_lifecycle_management_process, identity_management_contains_lifecycle_management_process_for_identities_and_accounts, cite(eu_reg_2024_1774_art_20_2_b), cite(eu_reg_2024_1774_art_20_2)).
duty(records_of_identity_assignments, records_of_all_identity_assignments_maintained_and_kept, cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_20_2)).
duty(automated_identity_lifecycle_solutions, automated_solutions_for_lifecycle_identity_management_deployed_where_feasible_and_appropriate, cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_20_2)).
duty(access_control_policy, access_control_policy_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_21), cite(eu_reg_2024_1774_art_21)).
duty(need_to_know_and_least_privilege_access_rights, access_control_policy_assigns_access_rights_on_need_to_know_need_to_use_and_least_privilege, cite(eu_reg_2024_1774_art_21_a), cite(eu_reg_2024_1774_art_21)).
duty(segregation_of_duties, access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b), cite(eu_reg_2024_1774_art_21)).
duty(user_accountability, access_control_policy_contains_provision_on_user_accountability, cite(eu_reg_2024_1774_art_21_c), cite(eu_reg_2024_1774_art_21)).
duty(restrictions_of_access_to_ict_assets, access_control_policy_contains_provision_on_restrictions_of_access_to_ict_assets, cite(eu_reg_2024_1774_art_21_d), cite(eu_reg_2024_1774_art_21)).
duty(roles_for_granting_reviewing_and_revoking_access, account_management_procedures_assign_roles_for_granting_reviewing_and_revoking_access_rights, cite(eu_reg_2024_1774_art_21_e_i), cite(eu_reg_2024_1774_art_21)).
duty(privileged_emergency_and_administrator_access, account_management_procedures_assign_privileged_emergency_and_administrator_access_on_need_to_use_or_ad_hoc_basis, cite(eu_reg_2024_1774_art_21_e_ii), cite(eu_reg_2024_1774_art_21)).
duty(withdrawal_of_access_rights, account_management_procedures_withdraw_access_rights_without_undue_delay, cite(eu_reg_2024_1774_art_21_e_iii), cite(eu_reg_2024_1774_art_21)).
duty(update_of_access_rights, account_management_procedures_update_access_rights_where_necessary_and_at_the_required_intervals, cite(eu_reg_2024_1774_art_21_e_iv), cite(eu_reg_2024_1774_art_21)).
duty(authentication_methods_commensurate_to_classification_and_risk, access_control_policy_uses_authentication_methods_commensurate_to_classification_and_risk_profile, cite(eu_reg_2024_1774_art_21_f_i), cite(eu_reg_2024_1774_art_21)).
duty(strong_authentication_methods, access_control_policy_uses_strong_authentication_methods_where_required, cite(eu_reg_2024_1774_art_21_f_ii), cite(eu_reg_2024_1774_art_21)).
duty(identification_and_logging_of_authorised_persons, physical_access_controls_identify_and_log_persons_authorised_to_access_premises, cite(eu_reg_2024_1774_art_21_g_i), cite(eu_reg_2024_1774_art_21)).
duty(physical_access_rights_to_critical_ict_assets, physical_access_rights_to_critical_ict_assets_granted_to_authorised_persons_only, cite(eu_reg_2024_1774_art_21_g_ii), cite(eu_reg_2024_1774_art_21)).
duty(monitoring_of_physical_access, physical_access_to_premises_data_centres_and_sensitive_areas_monitored, cite(eu_reg_2024_1774_art_21_g_iii), cite(eu_reg_2024_1774_art_21)).
duty(review_of_physical_access_rights, physical_access_rights_reviewed_and_unnecessary_rights_promptly_revoked, cite(eu_reg_2024_1774_art_21_g_iv), cite(eu_reg_2024_1774_art_21)).
duty(retention_period_for_point_e_i, retention_period_for_the_purposes_of_point_e_i_established, cite(eu_reg_2024_1774_art_21), cite(eu_reg_2024_1774_art_21)).
duty(dedicated_administrative_accounts, dedicated_accounts_used_for_administrative_tasks_where_possible, cite(eu_reg_2024_1774_art_21), cite(eu_reg_2024_1774_art_21)).
duty(automated_privileged_access_management, automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate, cite(eu_reg_2024_1774_art_21), cite(eu_reg_2024_1774_art_21)).

fixed_citations([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

gate_state(Profile, State) :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2024_1774_art_1),
    implements(eu_reg_2024_1774_art_28_1),
    key_state(Profile, financial_entity_is_article_16_1_entity, State).

all_duties(Duties) :-
    findall(Duty, duty(Duty, _, _, _), Duties).

duty_assessment(Profile, Duty, row(Duty, Key, Citation, State)) :-
    duty(Duty, Key, Citation, _),
    key_state(Profile, Key, State).

duty_rows(Profile, Rows) :-
    all_duties(Duties),
    maplist(duty_assessment(Profile), Duties, Rows).

state_t(State, Rows, Truth) :-
    findall(RowState, member(row(_, _, _, RowState), Rows), States),
    memberd_t(State, States, Truth).

first_row_in_state([Row|_], State, Row) :-
    Row = row(_, _, _, RowState),
    RowState == State.
first_row_in_state([row(_, _, _, RowState)|Rows], State, Row) :-
    RowState \== State,
    first_row_in_state(Rows, State, Row).

failing_duties(Rows, Duties) :-
    implements(eu_reg_2024_1774_art_21),
    findall(Duty, member(row(Duty, _, _, false), Rows), Duties).

failing_citations(Rows, Citations) :-
    findall(Citation, member(row(_, _, Citation, false), Rows), AllCitations),
    sort(AllCitations, Citations).

referral(Profile, Rows, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    first_row_in_state(Rows, unsure, row(_, Key, Citation, unsure)),
    dora_rts_physical_hr_identity_and_access_inputs_relied_on(Profile, Pairs).

first_absent_key(Rows, Key) :-
    first_row_in_state(Rows, absent, row(_, Key, _, absent)).

physical_hr_identity_and_access_duties_required(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [Problem|Problems]).
physical_hr_identity_and_access_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, true).
physical_hr_identity_and_access_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, absent).
physical_hr_identity_and_access_duties_required(Profile, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    all_duties(Duties),
    fixed_citations(Citations).

physical_hr_identity_and_access_duties_complete(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [Problem|Problems]).
physical_hr_identity_and_access_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, true).
physical_hr_identity_and_access_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, absent).
physical_hr_identity_and_access_duties_complete(Profile, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(false, Rows, true),
    fixed_citations(Citations).
physical_hr_identity_and_access_duties_complete(Profile, complete, Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(false, Rows, false),
    state_t(absent, Rows, false),
    state_t(unsure, Rows, false),
    fixed_citations(Citations).
physical_hr_identity_and_access_duties_complete(Profile, indeterminate([Key]), []) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(false, Rows, false),
    state_t(absent, Rows, true),
    first_absent_key(Rows, Key).
physical_hr_identity_and_access_duties_complete(Profile, Result, []) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(false, Rows, false),
    state_t(absent, Rows, false),
    state_t(unsure, Rows, true),
    referral(Profile, Rows, Result).

physical_hr_identity_and_access_duties_outstanding(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [Problem|Problems]).
physical_hr_identity_and_access_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, true).
physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, absent).
physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate([Key]), []) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(absent, Rows, true),
    first_absent_key(Rows, Key).
physical_hr_identity_and_access_duties_outstanding(Profile, Result, []) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(absent, Rows, false),
    state_t(unsure, Rows, true),
    referral(Profile, Rows, Result).
physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(absent, Rows, false),
    state_t(unsure, Rows, false),
    failing_duties(Rows, []),
    fixed_citations(Citations).
physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, false),
    duty_rows(Profile, Rows),
    state_t(absent, Rows, false),
    state_t(unsure, Rows, false),
    failing_duties(Rows, [Duty|Duties]),
    failing_citations(Rows, Citations).

decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, Citations)) :-
    physical_hr_identity_and_access_duties_complete(Profile, Status, Citations).

dora_rts_physical_hr_identity_and_access_status(Profile, Status) :-
    decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, _Citations)).

dora_rts_physical_hr_identity_and_access_checklist(Profile, [GateItem|DutyItems]) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    gate_state(Profile, GateState),
    gate_item(GateState, GateItem),
    duty_rows(Profile, Rows),
    maplist(row_item, Rows, DutyItems).

gate_item(false, item(simplified_framework_gate, met, cite(eu_reg_2022_2554_art_16_1))).
gate_item(true, item(simplified_framework_gate, unmet(simplified_framework_entity), cite(eu_reg_2022_2554_art_16_1))).
gate_item(absent, item(simplified_framework_gate, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))).

row_item(row(Duty, _, Citation, true), item(Duty, met, Citation)).
row_item(row(Duty, Key, Citation, false), item(Duty, unmet(Key), Citation)).
row_item(row(Duty, Key, Citation, unsure), item(Duty, unknown([Key]), Citation)).
row_item(row(Duty, Key, Citation, absent), item(Duty, unknown([Key]), Citation)).

dora_rts_physical_hr_identity_and_access_decision_resolvable(Profile) :-
    decide_dora_rts_physical_hr_identity_and_access(Profile, _Verdict).

profile_with_every_duty(Value, Profile) :-
    dora_rts_physical_hr_identity_and_access_contract_keys([GateKey|DutyKeys]),
    findall(attribute(DutyKey, Value), member(DutyKey, DutyKeys), Attributes),
    Profile = [attribute(GateKey, false)|Attributes].

profile_with_duty_value(TargetKey, TargetValue, Profile) :-
    dora_rts_physical_hr_identity_and_access_contract_keys([GateKey|DutyKeys]),
    maplist(attribute_for(TargetKey, TargetValue), DutyKeys, Attributes),
    Profile = [attribute(GateKey, false)|Attributes].

attribute_for(TargetKey, TargetValue, DutyKey, attribute(DutyKey, TargetValue)) :-
    DutyKey == TargetKey.
attribute_for(TargetKey, _, DutyKey, attribute(DutyKey, true)) :-
    DutyKey \== TargetKey.

test(there_are_thirty_six_duties) :-
    all_duties(Duties),
    length(Duties, 36).
test(required_lists_every_duty_with_the_fixed_citations) :-
    physical_hr_identity_and_access_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(Duties), Citations),
    all_duties(Duties),
    fixed_citations(Citations).
test(required_with_gate_true_is_simplified_framework_entity) :-
    physical_hr_identity_and_access_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(an_empty_profile_asks_for_the_gate) :-
    physical_hr_identity_and_access_duties_complete([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(every_duty_performed_is_complete) :-
    profile_with_every_duty(true, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Answers),
    fixed_citations(Fixed),
    Answers == [complete - Fixed].
test(every_duty_performed_has_none_outstanding) :-
    profile_with_every_duty(true, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, _).
test(one_false_duty_is_incomplete) :-
    profile_with_duty_value(access_control_policy_contains_segregation_of_duties, false, Profile),
    findall(Result, physical_hr_identity_and_access_duties_complete(Profile, Result, _), Results),
    Results == [incomplete].
test(one_false_duty_is_outstanding_with_its_point_citation) :-
    profile_with_duty_value(access_control_policy_contains_segregation_of_duties, false, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([segregation_of_duties]) - [cite(eu_reg_2024_1774_art_21_b)]].
test(a_false_duty_decides_complete_before_an_absent_key) :-
    physical_hr_identity_and_access_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(access_control_policy_contains_segregation_of_duties, false)], incomplete, _).
test(outstanding_asks_the_first_absent_duty_key_despite_a_false_one) :-
    physical_hr_identity_and_access_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false), attribute(access_control_policy_contains_segregation_of_duties, false)], indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented]), []).
test(an_unsure_duty_is_referred_with_its_citation) :-
    profile_with_duty_value(access_control_policy_contains_segregation_of_duties, unsure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 37).
test(the_gate_true_defeats_every_duty) :-
    physical_hr_identity_and_access_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, true), attribute(access_control_policy_contains_segregation_of_duties, false)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(an_input_problem_comes_first) :-
    physical_hr_identity_and_access_duties_complete([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(the_checklist_cites_every_row) :-
    profile_with_every_duty(true, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    length(Items, 37).
test(the_slice_status_projects_the_complete_query) :-
    profile_with_every_duty(true, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).

test(every_duty_performed_is_complete_not_incomplete, fail) :-
    profile_with_every_duty(true, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, incomplete, _).
