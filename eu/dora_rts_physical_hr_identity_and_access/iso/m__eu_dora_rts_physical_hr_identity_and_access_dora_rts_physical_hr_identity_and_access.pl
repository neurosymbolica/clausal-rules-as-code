% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_checklist/2, dora_rts_physical_hr_identity_and_access_decision_resolvable/1, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, eval_requirements/4]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_citations, [implements/1]).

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

gate_citations([cite(eu_reg_2022_2554_art_16_1)]).

dora_rts_physical_hr_identity_and_access_status_values([complete, incomplete, simplified_framework_entity]).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_get(Profile, ProfileKey, Value).

contract_keys([financial_entity_is_article_16_1_entity|DutyKeys]) :-
    findall(ProfileKey, duty(_, ProfileKey, _, _), DutyKeys).

inputs_relied_on_pairs(Profile, Pairs) :-
    contract_keys(Keys),
    findall(ProfileKey - Value, (member(ProfileKey, Keys), profile_get(Profile, ProfileKey, Value)), Pairs).

gate_reading(Profile, Reading) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, State),
    gate_reading_of_state(State, Reading).

gate_reading_of_state(true, simplified_framework) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_reading_of_state(false, title_two_applies) :-
    implements(eu_reg_2024_1774_art_1).
gate_reading_of_state(absent, gate_absent) :-
    implements(eu_reg_2024_1774_art_28_1).

all_duties(DutyNames) :-
    implements(eu_reg_2024_1774_art_18_1),
    findall(DutyName, duty(DutyName, _, _, _), DutyNames).

duty_states(Profile, States) :-
    implements(eu_reg_2024_1774_art_18_1),
    findall(state(DutyName, ProfileKey, State), (duty(DutyName, ProfileKey, _, _), key_state(Profile, ProfileKey, State)), States).

first_in_state([], _, none).
first_in_state([state(DutyName, ProfileKey, State)|_], Wanted, found(DutyName, ProfileKey)) :-
    State == Wanted.
first_in_state([state(_, _, State)|Remaining], Wanted, First) :-
    dif(State, Wanted),
    first_in_state(Remaining, Wanted, First).

failing_duties(States, Failing) :-
    implements(eu_reg_2024_1774_art_21),
    findall(DutyName, member(state(DutyName, _, false), States), Failing).

paragraph_citations(Citations) :-
    findall(Paragraph, duty(_, _, _, Paragraph), AllParagraphs),
    sort(AllParagraphs, Citations).

duty_citations(DutyNames, Citations) :-
    findall(Citation, (member(DutyName, DutyNames), duty(DutyName, _, Citation, _)), AllCitations),
    sort(AllCitations, Citations).

physical_hr_identity_and_access_duties_required(Profile, Result, Citations) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems),
    required_answer(Problems, Profile, Result, Citations).

required_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_answer([], Profile, Result, Citations) :-
    gate_reading(Profile, Reading),
    required_for_reading(Reading, Result, Citations).

required_for_reading(simplified_framework, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
required_for_reading(gate_absent, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_for_reading(title_two_applies, required(DutyNames), Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    all_duties(DutyNames),
    paragraph_citations(Citations).

physical_hr_identity_and_access_duties_complete(Profile, Result, Citations) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems),
    complete_answer(Problems, Profile, Result, Citations).

complete_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_answer([], Profile, Result, Citations) :-
    gate_reading(Profile, Reading),
    complete_for_reading(Reading, Profile, Result, Citations).

complete_for_reading(simplified_framework, _, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
complete_for_reading(gate_absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_for_reading(title_two_applies, Profile, Result, Citations) :-
    duty_states(Profile, States),
    first_in_state(States, false, FirstFalse),
    first_in_state(States, absent, FirstAbsent),
    first_in_state(States, unsure, FirstUnsure),
    complete_outcome(FirstFalse, FirstAbsent, FirstUnsure, Profile, Result, Citations).

complete_outcome(found(_, _), _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_21),
    fixed_citations(Citations).
complete_outcome(none, none, none, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    fixed_citations(Citations).
complete_outcome(none, found(_, ProfileKey), _, _, indeterminate([ProfileKey]), []).
complete_outcome(none, none, found(DutyName, ProfileKey), Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    duty(DutyName, ProfileKey, Citation, _),
    inputs_relied_on_pairs(Profile, Pairs).

physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems),
    outstanding_answer(Problems, Profile, Result, Citations).

outstanding_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_answer([], Profile, Result, Citations) :-
    gate_reading(Profile, Reading),
    outstanding_for_reading(Reading, Profile, Result, Citations).

outstanding_for_reading(simplified_framework, _, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
outstanding_for_reading(gate_absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_for_reading(title_two_applies, Profile, Result, Citations) :-
    duty_states(Profile, States),
    first_in_state(States, absent, FirstAbsent),
    first_in_state(States, unsure, FirstUnsure),
    failing_duties(States, Failing),
    outstanding_outcome(FirstAbsent, FirstUnsure, Failing, Profile, Result, Citations).

outstanding_outcome(found(_, ProfileKey), _, _, _, indeterminate([ProfileKey]), []).
outstanding_outcome(none, found(DutyName, ProfileKey), _, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    duty(DutyName, ProfileKey, Citation, _),
    inputs_relied_on_pairs(Profile, Pairs).
outstanding_outcome(none, none, [], _, none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_18_1),
    fixed_citations(Citations).
outstanding_outcome(none, none, [DutyName|DutyNames], _, outstanding([DutyName|DutyNames]), Citations) :-
    implements(eu_reg_2024_1774_art_21),
    duty_citations([DutyName|DutyNames], Citations).

decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, Citations)) :-
    physical_hr_identity_and_access_duties_complete(Profile, Status, Citations).

dora_rts_physical_hr_identity_and_access_status(Profile, Status) :-
    decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, _Citations)).

dora_rts_physical_hr_identity_and_access_checklist(Profile, Items) :-
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []),
    all_duties(DutyNames),
    eval_requirements(DutyNames, Profile, duty_requirement, Items).

duty_requirement(DutyName, Profile, Status, Citation) :-
    duty(DutyName, ProfileKey, Citation, _),
    key_state(Profile, ProfileKey, State),
    requirement_status(State, ProfileKey, Status).

requirement_status(true, _, met).
requirement_status(false, _, unmet(not_performed)).
requirement_status(unsure, ProfileKey, unknown([ProfileKey])).
requirement_status(absent, ProfileKey, unknown([ProfileKey])).

dora_rts_physical_hr_identity_and_access_decision_resolvable(Profile) :-
    decide_dora_rts_physical_hr_identity_and_access(Profile, _Verdict).

complete_profile(Profile) :-
    findall(attribute(ProfileKey, true), duty(_, ProfileKey, _, _), DutyAttributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false)|DutyAttributes].

replace_value([], _, _, []).
replace_value([attribute(ProfileKey, _)|Remaining], ProfileKey, Value, [attribute(ProfileKey, Value)|Replaced]) :-
    replace_value(Remaining, ProfileKey, Value, Replaced).
replace_value([attribute(OtherKey, OtherValue)|Remaining], ProfileKey, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, ProfileKey),
    replace_value(Remaining, ProfileKey, Value, Replaced).

without_key([], _, []).
without_key([attribute(ProfileKey, _)|Remaining], ProfileKey, Kept) :-
    without_key(Remaining, ProfileKey, Kept).
without_key([attribute(OtherKey, OtherValue)|Remaining], ProfileKey, [attribute(OtherKey, OtherValue)|Kept]) :-
    dif(OtherKey, ProfileKey),
    without_key(Remaining, ProfileKey, Kept).

test(thirty_six_duties_in_order) :-
    all_duties(DutyNames),
    length(DutyNames, 36),
    DutyNames = [physical_and_environmental_security_policy|_],
    last(DutyNames, automated_privileged_access_management).
test(required_lists_every_duty_with_the_fixed_citations) :-
    complete_profile(Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(DutyNames), Citations),
    length(DutyNames, 36),
    fixed_citations(Fixed),
    sort(Fixed, SortedFixed),
    sort(Citations, SortedFixed).
test(required_gate_true_is_simplified_framework_entity) :-
    complete_profile(Profile),
    replace_value(Profile, financial_entity_is_article_16_1_entity, true, GateProfile),
    physical_hr_identity_and_access_duties_required(GateProfile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(required_gate_absent_asks_the_gate) :-
    physical_hr_identity_and_access_duties_required([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(complete_when_every_duty_true) :-
    complete_profile(Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Answers),
    Answers = [complete - Citations],
    length(Citations, 6).
test(a_false_duty_decides_before_an_absent_key) :-
    complete_profile(Profile),
    replace_value(Profile, physical_access_controls_identify_and_log_persons_authorised_to_access_premises, false, FalseProfile),
    without_key(FalseProfile, physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, MixedProfile),
    physical_hr_identity_and_access_duties_complete(MixedProfile, incomplete, Citations),
    length(Citations, 6).
test(complete_names_the_first_absent_key) :-
    complete_profile(Profile),
    without_key(Profile, physical_security_policy_contains_measures_protecting_unattended_ict_assets, FirstRemoved),
    without_key(FirstRemoved, physical_security_policy_contains_measures_securing_ict_assets_within_and_outside_premises, BothRemoved),
    physical_hr_identity_and_access_duties_complete(BothRemoved, indeterminate([physical_security_policy_contains_measures_securing_ict_assets_within_and_outside_premises]), []).
test(complete_refers_an_unsure_judgement) :-
    complete_profile(Profile),
    replace_value(Profile, records_of_all_identity_assignments_maintained_and_kept, unsure, UnsureProfile),
    physical_hr_identity_and_access_duties_complete(UnsureProfile, needs_legal_review(open_textured(records_of_all_identity_assignments_maintained_and_kept, cite(eu_reg_2024_1774_art_20_2)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 37),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(outstanding_lists_the_failing_duties_in_order) :-
    complete_profile(Profile),
    replace_value(Profile, automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate, false, FirstFalse),
    replace_value(FirstFalse, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, false, BothFalse),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(BothFalse, Result, Citations), Answers),
    Answers = [outstanding([protection_of_premises_data_centres_and_sensitive_areas, automated_privileged_access_management]) - Citations],
    sort(Citations, [cite(eu_reg_2024_1774_art_18_2_b), cite(eu_reg_2024_1774_art_21)]).
test(outstanding_none_when_every_duty_true) :-
    complete_profile(Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 6).
test(outstanding_asks_an_absent_key_despite_a_false_one) :-
    complete_profile(Profile),
    replace_value(Profile, access_control_policy_contains_segregation_of_duties, false, FalseProfile),
    without_key(FalseProfile, dedicated_accounts_used_for_administrative_tasks_where_possible, MixedProfile),
    physical_hr_identity_and_access_duties_outstanding(MixedProfile, indeterminate([dedicated_accounts_used_for_administrative_tasks_where_possible]), []).
test(outstanding_refers_an_unsure_judgement) :-
    complete_profile(Profile),
    replace_value(Profile, access_control_policy_developed_documented_and_implemented, unsure, UnsureProfile),
    physical_hr_identity_and_access_duties_outstanding(UnsureProfile, needs_legal_review(open_textured(access_control_policy_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_21)), [inputs_relied_on(_)]), []).
test(an_unknown_key_is_an_input_problem) :-
    physical_hr_identity_and_access_duties_complete([attribute(turnover, true)], input_problems([unknown_key(turnover)]), []).
test(the_verdict_is_the_complete_result) :-
    complete_profile(Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).

test(required_gate_true_is_not_required, fail) :-
    complete_profile(Profile),
    replace_value(Profile, financial_entity_is_article_16_1_entity, true, GateProfile),
    physical_hr_identity_and_access_duties_required(GateProfile, required(_), _).
test(a_false_duty_is_not_complete, fail) :-
    complete_profile(Profile),
    replace_value(Profile, access_control_policy_contains_segregation_of_duties, false, FalseProfile),
    physical_hr_identity_and_access_duties_complete(FalseProfile, complete, _).
test(an_unknown_key_gets_no_final_answer, fail) :-
    physical_hr_identity_and_access_duties_complete([attribute(turnover, true)], complete, _).
