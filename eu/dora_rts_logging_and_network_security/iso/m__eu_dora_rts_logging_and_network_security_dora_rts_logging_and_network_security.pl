% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [rts_logging_and_network_security_duties_required/3, rts_logging_and_network_security_duties_complete/3, rts_logging_and_network_security_duties_outstanding/3, decide_dora_rts_logging_and_network_security/2, dora_rts_logging_and_network_security_status/2, dora_rts_logging_and_network_security_checklist/2, dora_rts_logging_and_network_security_decision_resolvable/1, dora_rts_logging_and_network_security_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_kernel, [dora_rts_logging_and_network_security_input_problems/2, dora_rts_logging_and_network_security_contract_key/2, dora_rts_logging_and_network_security_pairs/2]).
:- use_module(m__eu_dora_rts_logging_and_network_security_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).

duty_row(logging_procedures_protocols_and_tools, logging_procedures_protocols_and_tools_developed_documented_and_implemented, [cite(eu_reg_2024_1774_art_12_1)], always).
duty_row(logged_events_retention_and_log_data_security, logging_procedures_identify_logged_events_retention_and_log_data_security, [cite(eu_reg_2024_1774_art_12_2_a)], always).
duty_row(log_detail_aligned_with_purpose, logging_detail_aligned_with_purpose_and_usage, [cite(eu_reg_2024_1774_art_12_2_b)], always).
duty_row(logging_of_access_control_and_identity_management_events, logging_covers_access_control_and_identity_management_events, [cite(eu_reg_2024_1774_art_12_2_c_i)], always).
duty_row(logging_of_capacity_management_events, logging_covers_capacity_management_events, [cite(eu_reg_2024_1774_art_12_2_c_ii)], always).
duty_row(logging_of_change_management_events, logging_covers_change_management_events, [cite(eu_reg_2024_1774_art_12_2_c_iii)], always).
duty_row(logging_of_ict_operations_events, logging_covers_ict_operations_events, [cite(eu_reg_2024_1774_art_12_2_c_iv)], always).
duty_row(logging_of_network_traffic_events, logging_covers_network_traffic_events, [cite(eu_reg_2024_1774_art_12_2_c_v)], always).
duty_row(protection_of_logging_systems_and_log_information, logging_systems_and_log_information_protected, [cite(eu_reg_2024_1774_art_12_2_d)], always).
duty_row(detection_of_logging_system_failure, logging_system_failure_detection_measures_in_place, [cite(eu_reg_2024_1774_art_12_2_e)], always).
duty_row(clock_synchronisation, ict_system_clocks_synchronised_to_reliable_reference_time_source, [cite(eu_reg_2024_1774_art_12_2_f)], always).
duty_row(log_retention_period, log_retention_period_established_taking_into_account_required_considerations, [cite(eu_reg_2024_1774_art_12_2)], always).
duty_row(network_security_management_policies_procedures_protocols_and_tools, network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented, [cite(eu_reg_2024_1774_art_13)], always).
duty_row(network_segregation_and_segmentation, network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile, [cite(eu_reg_2024_1774_art_13_a), cite(eu_reg_2024_1774_art_13_a_i), cite(eu_reg_2024_1774_art_13_a_ii), cite(eu_reg_2024_1774_art_13_a_iii)], always).
duty_row(documentation_of_network_connections_and_data_flows, network_connections_and_data_flows_documented, [cite(eu_reg_2024_1774_art_13_b)], always).
duty_row(separate_administration_network, separate_dedicated_administration_network_used, [cite(eu_reg_2024_1774_art_13_c)], always).
duty_row(network_access_controls, network_access_controls_identified_and_implemented, [cite(eu_reg_2024_1774_art_13_d)], always).
duty_row(encryption_of_network_connections, network_connections_encrypted, [cite(eu_reg_2024_1774_art_13_e)], always).
duty_row(network_design, networks_designed_in_line_with_ict_security_requirements, [cite(eu_reg_2024_1774_art_13_f)], always).
duty_row(securing_of_external_network_traffic, traffic_to_internet_and_external_connections_secured, [cite(eu_reg_2024_1774_art_13_g)], always).
duty_row(firewall_rule_roles_responsibilities_and_steps, firewall_rules_roles_responsibilities_and_steps_identified, [cite(eu_reg_2024_1774_art_13_h)], always).
duty_row(yearly_network_architecture_review, network_architecture_and_security_design_reviewed_once_a_year, [cite(eu_reg_2024_1774_art_13_i)], microenterprise(false)).
duty_row(periodic_network_architecture_review, network_architecture_and_security_design_reviewed_periodically, [cite(eu_reg_2024_1774_art_13_i)], microenterprise(true)).
duty_row(network_isolation_measures, subnetworks_and_network_components_isolation_measures_in_place, [cite(eu_reg_2024_1774_art_13_j)], always).
duty_row(secure_configuration_baseline_and_hardening, secure_network_configuration_baseline_and_hardening_implemented, [cite(eu_reg_2024_1774_art_13_k)], always).
duty_row(inactive_session_limitation, inactive_system_and_remote_sessions_limited_locked_and_terminated, [cite(eu_reg_2024_1774_art_13_l)], always).
duty_row(network_services_security_measures_and_service_levels, network_services_security_measures_and_service_levels_specified, [cite(eu_reg_2024_1774_art_13_m_i)], always).
duty_row(network_services_provider_identification, network_services_provider_type_identified, [cite(eu_reg_2024_1774_art_13_m_ii)], always).
duty_row(regular_firewall_rule_review, firewall_rules_and_connection_filters_reviewed_on_a_regular_basis, [cite(eu_reg_2024_1774_art_13)], always).
duty_row(six_monthly_firewall_rule_verification, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months, [cite(eu_reg_2024_1774_art_13)], critical_or_important_functions(true)).
duty_row(information_in_transit_policies_procedures_protocols_and_tools, information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented, [cite(eu_reg_2024_1774_art_14_1)], always).
duty_row(data_security_during_network_transmission, data_protected_during_network_transmission_with_compliance_assessment, [cite(eu_reg_2024_1774_art_14_1_a)], always).
duty_row(data_leakage_prevention_and_secure_external_transfer, data_leakage_prevented_and_detected_and_external_transfer_secured, [cite(eu_reg_2024_1774_art_14_1_b)], always).
duty_row(confidentiality_and_non_disclosure_requirements, confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed, [cite(eu_reg_2024_1774_art_14_1_c)], always).
duty_row(information_in_transit_design_basis, information_in_transit_policies_designed_on_classification_and_risk_assessment, [cite(eu_reg_2024_1774_art_14_2)], always).

dora_rts_logging_and_network_security_status_values([complete, incomplete, simplified_framework_entity]).

article_16_1_gate_reading :-
    implements(eu_reg_2022_2554_art_16_1),
    implements(eu_reg_2022_2554_art_15),
    implements(eu_reg_2024_1774_art_28_1),
    implements(eu_reg_2024_1774_art_28_2),
    implements(eu_reg_2024_1774_art_1).

key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_value(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

trigger_state(_, always, applies).
trigger_state(Profile, microenterprise(Wanted), State) :-
    implements(eu_reg_2024_1774_art_13_i),
    key_value(Profile, financial_entity_is_microenterprise, Value),
    trigger_value_state(Value, Wanted, State).
trigger_state(Profile, critical_or_important_functions(Wanted), State) :-
    implements(eu_reg_2024_1774_art_13),
    key_value(Profile, financial_entity_has_ict_systems_supporting_critical_or_important_functions, Value),
    trigger_value_state(Value, Wanted, State).

trigger_value_state(absent, _, undecided).
trigger_value_state(Value, Wanted, applies) :-
    dif(Value, absent),
    Value == Wanted.
trigger_value_state(Value, Wanted, not_applies) :-
    dif(Value, absent),
    Value \== Wanted.

duty_records(Profile, Records) :-
    findall(d(Duty, Key, Citations, State, Value), duty_record(Profile, Duty, Key, Citations, State, Value), Records).

duty_record(Profile, Duty, Key, Citations, State, Value) :-
    duty_row(Duty, Key, Citations, Trigger),
    trigger_state(Profile, Trigger, State),
    key_value(Profile, Key, Value).

open_t(applies, true).
open_t(undecided, true).
open_t(not_applies, false).

decides_alone_t(applies, true).
decides_alone_t(undecided, false).
decides_alone_t(not_applies, false).

applies_t(applies, true).
applies_t(undecided, false).
applies_t(not_applies, false).

fails_t(applies, false, true).
fails_t(State, Value, false) :-
    dif(State - Value, applies - false).

is_absent_t(absent, true).
is_absent_t(Value, false) :-
    dif(Value, absent).

is_unsure_t(unsure, true).
is_unsure_t(Value, false) :-
    dif(Value, unsure).

is_true_t(true, true).
is_true_t(Value, false) :-
    dif(Value, true).

is_false_t(false, true).
is_false_t(Value, false) :-
    dif(Value, false).

both_true_t(true, true, true).
both_true_t(Yearly, Periodic, false) :-
    dif(Yearly - Periodic, true - true).

both_false_t(false, false, true).
both_false_t(Yearly, Periodic, false) :-
    dif(Yearly - Periodic, false - false).

exactly_one_false_t(false, Periodic, true) :-
    dif(Periodic, false).
exactly_one_false_t(Yearly, false, true) :-
    dif(Yearly, false).
exactly_one_false_t(Yearly, Periodic, false) :-
    dif(Yearly, false),
    dif(Periodic, false).
exactly_one_false_t(false, false, false).

nonempty_t([], false).
nonempty_t([_|_], true).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

keep(true, Element, Rest, [Element|Rest]).
keep(false, _, Rest, Rest).

failing_duties([], []).
failing_duties([d(Duty, _, _, State, Value)|Records], Failing) :-
    fails_t(State, Value, Fails),
    failing_duties(Records, Rest),
    keep(Fails, Duty, Rest, Failing).

applying_duties([], []).
applying_duties([d(Duty, _, _, State, _)|Records], Applying) :-
    applies_t(State, Applies),
    applying_duties(Records, Rest),
    keep(Applies, Duty, Rest, Applying).

unsure_keys([], []).
unsure_keys([d(_, Key, _, State, Value)|Records], UnsureKeys) :-
    open_t(State, Open),
    is_unsure_t(Value, Unsure),
    truth_and(Open, Unsure, Keep),
    unsure_keys(Records, Rest),
    keep(Keep, Key, Rest, UnsureKeys).

duty_candidates([], []).
duty_candidates([d(_, Key, _, State, Value)|Records], Candidates) :-
    open_t(State, Open),
    is_absent_t(Value, Absent),
    truth_and(Open, Absent, Keep),
    decides_alone_t(State, Decides),
    duty_candidates(Records, Rest),
    keep(Keep, candidate(Key, Decides), Rest, Candidates).

absent_candidates(Profile, Records, Candidates) :-
    key_value(Profile, financial_entity_is_microenterprise, Microenterprise),
    key_value(Profile, financial_entity_has_ict_systems_supporting_critical_or_important_functions, Critical),
    key_value(Profile, network_architecture_and_security_design_reviewed_once_a_year, Yearly),
    key_value(Profile, network_architecture_and_security_design_reviewed_periodically, Periodic),
    key_value(Profile, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months, SixMonthly),
    microenterprise_candidates(Microenterprise, Yearly, Periodic, MicroenterpriseCandidates),
    critical_candidates(Critical, SixMonthly, CriticalCandidates),
    duty_candidates(Records, DutyCandidates),
    append([MicroenterpriseCandidates, CriticalCandidates, DutyCandidates], Candidates).

microenterprise_candidates(absent, Yearly, Periodic, Candidates) :-
    implements(eu_reg_2024_1774_art_13_i),
    both_true_t(Yearly, Periodic, BothTrue),
    microenterprise_candidate(BothTrue, Yearly, Periodic, Candidates).
microenterprise_candidates(Value, _, _, []) :-
    dif(Value, absent).

microenterprise_candidate(true, _, _, []).
microenterprise_candidate(false, Yearly, Periodic, [candidate(financial_entity_is_microenterprise, Decides)]) :-
    exactly_one_false_t(Yearly, Periodic, Decides).

critical_candidates(absent, SixMonthly, Candidates) :-
    implements(eu_reg_2024_1774_art_13),
    is_true_t(SixMonthly, SixMonthlyTrue),
    critical_candidate(SixMonthlyTrue, SixMonthly, Candidates).
critical_candidates(Value, _, []) :-
    dif(Value, absent).

critical_candidate(true, _, []).
critical_candidate(false, SixMonthly, [candidate(financial_entity_has_ict_systems_supporting_critical_or_important_functions, Decides)]) :-
    is_false_t(SixMonthly, Decides).

named_candidate(Candidates, Key) :-
    deciding_keys(Candidates, Deciders),
    first_named(Deciders, Candidates, Key).

deciding_keys([], []).
deciding_keys([candidate(Key, Decides)|Candidates], Deciders) :-
    deciding_keys(Candidates, Rest),
    keep(Decides, Key, Rest, Deciders).

first_named([Key|_], _, Key).
first_named([], [candidate(Key, _)|_], Key).

all_duty_citations(Citations) :-
    findall(Citation, duty_row_citation(_, Citation), AllCitations),
    sort(AllCitations, Citations).

duty_row_citation(Duty, Citation) :-
    duty_row(Duty, _, Citations, _),
    member(Citation, Citations).

duties_citations(Duties, Citations) :-
    findall(Citation, listed_duty_citation(Duties, Citation), AllCitations),
    sort(AllCitations, Citations).

listed_duty_citation(Duties, Citation) :-
    member(Duty, Duties),
    duty_row_citation(Duty, Citation).

referral_citation(Key, Citation) :-
    duty_row(_, Key, [Citation|_], _).

referral(Profile, Key, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    referral_citation(Key, Citation),
    dora_rts_logging_and_network_security_pairs(Profile, Pairs).

rts_logging_and_network_security_duties_required(Profile, Result, Citations) :-
    dora_rts_logging_and_network_security_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, Gate),
    required_after_gate(Gate, Profile, Result, Citations).

required_after_gate(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    article_16_1_gate_reading.
required_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    key_value(Profile, financial_entity_is_microenterprise, Microenterprise),
    key_value(Profile, financial_entity_has_ict_systems_supporting_critical_or_important_functions, Critical),
    required_after_triggers(Microenterprise, Critical, Profile, Result, Citations).

required_after_triggers(absent, _, _, indeterminate([financial_entity_is_microenterprise]), []).
required_after_triggers(Microenterprise, absent, _, indeterminate([financial_entity_has_ict_systems_supporting_critical_or_important_functions]), []) :-
    dif(Microenterprise, absent).
required_after_triggers(Microenterprise, Critical, Profile, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_12_1),
    dif(Microenterprise, absent),
    dif(Critical, absent),
    duty_records(Profile, Records),
    applying_duties(Records, Duties),
    duties_citations(Duties, Citations).

rts_logging_and_network_security_duties_complete(Profile, Result, Citations) :-
    dora_rts_logging_and_network_security_input_problems(Profile, Problems),
    completeness_after_check(Problems, Profile, Result, Citations).

completeness_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
completeness_after_check([], Profile, Result, Citations) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, Gate),
    completeness_after_gate(Gate, Profile, Result, Citations).

completeness_after_gate(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    article_16_1_gate_reading.
completeness_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
completeness_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_records(Profile, Records),
    failing_duties(Records, Failing),
    nonempty_t(Failing, AnyFailing),
    key_value(Profile, network_architecture_and_security_design_reviewed_once_a_year, Yearly),
    key_value(Profile, network_architecture_and_security_design_reviewed_periodically, Periodic),
    both_false_t(Yearly, Periodic, BothReviewsFalse),
    truth_or(AnyFailing, BothReviewsFalse, Incomplete),
    completeness_after_failures(Incomplete, Profile, Records, Result, Citations).

completeness_after_failures(true, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_12_1),
    all_duty_citations(Citations).
completeness_after_failures(false, Profile, Records, Result, Citations) :-
    absent_candidates(Profile, Records, Candidates),
    completeness_after_absent(Candidates, Profile, Records, Result, Citations).

completeness_after_absent([Candidate|Candidates], _, _, indeterminate([Key]), []) :-
    named_candidate([Candidate|Candidates], Key).
completeness_after_absent([], Profile, Records, Result, Citations) :-
    unsure_keys(Records, UnsureKeys),
    completeness_after_unsure(UnsureKeys, Profile, Result, Citations).

completeness_after_unsure([Key|_], Profile, Referral, []) :-
    referral(Profile, Key, Referral).
completeness_after_unsure([], _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_12_1),
    all_duty_citations(Citations).

rts_logging_and_network_security_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_logging_and_network_security_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    key_value(Profile, financial_entity_is_article_16_1_entity, Gate),
    outstanding_after_gate(Gate, Profile, Result, Citations).

outstanding_after_gate(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    article_16_1_gate_reading.
outstanding_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_records(Profile, Records),
    absent_candidates(Profile, Records, Candidates),
    outstanding_after_absent(Candidates, Profile, Records, Result, Citations).

outstanding_after_absent([candidate(Key, _)|_], _, _, indeterminate([Key]), []).
outstanding_after_absent([], Profile, Records, Result, Citations) :-
    unsure_keys(Records, UnsureKeys),
    outstanding_after_unsure(UnsureKeys, Profile, Records, Result, Citations).

outstanding_after_unsure([Key|_], Profile, _, Referral, []) :-
    referral(Profile, Key, Referral).
outstanding_after_unsure([], _, Records, Result, Citations) :-
    failing_duties(Records, Failing),
    outstanding_final(Failing, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_12_1),
    all_duty_citations(Citations).
outstanding_final([Duty|Duties], outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_12_1),
    duties_citations([Duty|Duties], Citations).

decide_dora_rts_logging_and_network_security(Profile, dora_rts_logging_and_network_security_verdict(Status, Citations)) :-
    rts_logging_and_network_security_duties_complete(Profile, Status, Citations).

dora_rts_logging_and_network_security_status(Profile, Status) :-
    decide_dora_rts_logging_and_network_security(Profile, dora_rts_logging_and_network_security_verdict(Status, _Citations)).

dora_rts_logging_and_network_security_checklist(Profile, Items) :-
    dora_rts_logging_and_network_security_input_problems(Profile, []),
    duty_records(Profile, Records),
    findall(item(Duty, Status, Citation), record_item(Records, Duty, Status, Citation), Items).

record_item(Records, Duty, Status, Citation) :-
    member(d(Duty, Key, [Citation|_], State, Value), Records),
    item_status(State, Value, Key, Status).

item_status(applies, true, _, met).
item_status(applies, false, _, unmet(duty_not_performed)).
item_status(applies, unsure, Key, unknown([Key])).
item_status(applies, absent, Key, unknown([Key])).
item_status(undecided, _, Key, unknown([Key])).
item_status(not_applies, _, _, inapplicable).

dora_rts_logging_and_network_security_decision_resolvable(Profile) :-
    decide_dora_rts_logging_and_network_security(Profile, _Verdict).

test_profile(Overrides, Profile) :-
    findall(Key, dora_rts_logging_and_network_security_contract_key(Key, _), Keys),
    build_profile(Keys, Overrides, Profile).

build_profile([], _, []).
build_profile([Key|Keys], Overrides, Profile) :-
    findall(Given, member(Key - Given, Overrides), GivenValues),
    default_or_given(GivenValues, Key, Value),
    build_profile(Keys, Overrides, Rest),
    add_attribute(Value, Key, Rest, Profile).

default_or_given([], Key, Value) :-
    default_value(Key, Value).
default_or_given([Value|_], _, Value).

default_value(financial_entity_is_article_16_1_entity, false).
default_value(financial_entity_is_microenterprise, false).
default_value(financial_entity_has_ict_systems_supporting_critical_or_important_functions, true).
default_value(Key, true) :-
    dora_rts_logging_and_network_security_contract_key(Key, judgement).

add_attribute(absent, _, Rest, Rest).
add_attribute(Value, Key, Rest, [attribute(Key, Value)|Rest]) :-
    dif(Value, absent).

test(all_performed_is_complete_once) :-
    test_profile([], Profile),
    findall(Result, rts_logging_and_network_security_duties_complete(Profile, Result, _), Results),
    Results == [complete].
test(complete_cites_thirty_five_keys) :-
    test_profile([], Profile),
    rts_logging_and_network_security_duties_complete(Profile, complete, Citations),
    length(Citations, 35).
test(all_performed_has_none_outstanding) :-
    test_profile([], Profile),
    findall(Result, rts_logging_and_network_security_duties_outstanding(Profile, Result, _), Results),
    Results == [none_outstanding].
test(gate_true_is_simplified_framework_entity) :-
    test_profile([financial_entity_is_article_16_1_entity - true], Profile),
    rts_logging_and_network_security_duties_complete(Profile, simplified_framework_entity, Citations),
    Citations == [cite(eu_reg_2022_2554_art_16_1)],
    rts_logging_and_network_security_duties_required(Profile, simplified_framework_entity, _),
    rts_logging_and_network_security_duties_outstanding(Profile, simplified_framework_entity, _).
test(empty_profile_asks_for_the_gate) :-
    rts_logging_and_network_security_duties_required([], Required, []),
    Required == indeterminate([financial_entity_is_article_16_1_entity]),
    rts_logging_and_network_security_duties_complete([], Complete, []),
    Complete == indeterminate([financial_entity_is_article_16_1_entity]),
    rts_logging_and_network_security_duties_outstanding([], Outstanding, []),
    Outstanding == indeterminate([financial_entity_is_article_16_1_entity]).
test(input_problems_come_first) :-
    rts_logging_and_network_security_duties_complete([attribute(made_up_key, 1)], Result, Citations),
    Result == input_problems([unknown_key(made_up_key)]),
    Citations == [].
test(required_lists_thirty_four_duties_for_a_large_entity) :-
    test_profile([], Profile),
    rts_logging_and_network_security_duties_required(Profile, required(Duties), Citations),
    length(Duties, 34),
    length(Citations, 35),
    member(yearly_network_architecture_review, Duties),
    member(six_monthly_firewall_rule_verification, Duties).
test(required_asks_for_the_microenterprise_fact) :-
    test_profile([financial_entity_is_microenterprise - absent], Profile),
    rts_logging_and_network_security_duties_required(Profile, Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).
test(a_false_duty_decides_incomplete_before_absent_keys) :-
    test_profile([network_connections_encrypted - false, logging_procedures_protocols_and_tools_developed_documented_and_implemented - absent], Profile),
    rts_logging_and_network_security_duties_complete(Profile, incomplete, Citations),
    length(Citations, 35).
test(both_reviews_false_is_incomplete_whatever_the_size) :-
    test_profile([financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_once_a_year - false, network_architecture_and_security_design_reviewed_periodically - false], Profile),
    rts_logging_and_network_security_duties_complete(Profile, incomplete, _).
test(microenterprise_decides_alone_when_one_review_is_false) :-
    test_profile([financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_once_a_year - false, network_architecture_and_security_design_reviewed_periodically - absent, logging_procedures_protocols_and_tools_developed_documented_and_implemented - absent], Profile),
    rts_logging_and_network_security_duties_complete(Profile, Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).
test(microenterprise_is_behind_an_absent_always_duty) :-
    test_profile([financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_periodically - absent, logging_procedures_protocols_and_tools_developed_documented_and_implemented - absent], Profile),
    rts_logging_and_network_security_duties_complete(Profile, Result, []),
    Result == indeterminate([logging_procedures_protocols_and_tools_developed_documented_and_implemented]).
test(outstanding_names_the_trigger_first) :-
    test_profile([financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_once_a_year - false, network_architecture_and_security_design_reviewed_periodically - absent, logging_procedures_protocols_and_tools_developed_documented_and_implemented - absent], Profile),
    rts_logging_and_network_security_duties_outstanding(Profile, Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).
test(outstanding_lists_failing_duties_in_duty_order) :-
    test_profile([network_connections_encrypted - false, logging_detail_aligned_with_purpose_and_usage - false], Profile),
    findall(Result - Citations, rts_logging_and_network_security_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([log_detail_aligned_with_purpose, encryption_of_network_connections]) - [cite(eu_reg_2024_1774_art_12_2_b), cite(eu_reg_2024_1774_art_13_e)]].
test(an_unsure_duty_goes_to_a_lawyer) :-
    test_profile([network_connections_encrypted - unsure], Profile),
    rts_logging_and_network_security_duties_complete(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Reason == open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)),
    length(Pairs, 38).
test(an_unsure_duty_that_does_not_apply_is_not_referred) :-
    test_profile([network_architecture_and_security_design_reviewed_periodically - unsure], Profile),
    rts_logging_and_network_security_duties_complete(Profile, complete, _).
test(six_monthly_key_unread_without_critical_systems) :-
    test_profile([financial_entity_has_ict_systems_supporting_critical_or_important_functions - false, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months - false], Profile),
    rts_logging_and_network_security_duties_outstanding(Profile, none_outstanding, _).
test(checklist_has_one_row_per_duty) :-
    test_profile([], Profile),
    dora_rts_logging_and_network_security_checklist(Profile, Items),
    length(Items, 35),
    member(item(periodic_network_architecture_review, inapplicable, cite(eu_reg_2024_1774_art_13_i)), Items).

test(all_performed_is_not_incomplete, fail) :-
    test_profile([], Profile),
    rts_logging_and_network_security_duties_complete(Profile, incomplete, _).
test(required_for_a_large_entity_omits_periodic_review, fail) :-
    test_profile([], Profile),
    rts_logging_and_network_security_duties_required(Profile, required(Duties), _),
    member(periodic_network_architecture_review, Duties).
