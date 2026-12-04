% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_checklist/2, incident_field_requirement/5, incident_report_duties/4, cyber_threat_field_requirement/4]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_subject/1, dora_incident_report_content_profile_for/2]).

incident_field_atoms([incident_field_1_1, incident_field_1_2, incident_field_1_3, incident_field_1_4, incident_field_1_5, incident_field_1_6, incident_field_1_7, incident_field_1_8, incident_field_1_9, incident_field_1_10, incident_field_1_11, incident_field_1_12, incident_field_1_13, incident_field_1_14, incident_field_1_15, incident_field_2_1, incident_field_2_2, incident_field_2_3, incident_field_2_4, incident_field_2_5, incident_field_2_6, incident_field_2_7, incident_field_2_8, incident_field_2_9, incident_field_2_10, incident_field_3_1, incident_field_3_2, incident_field_3_3, incident_field_3_4, incident_field_3_5, incident_field_3_6, incident_field_3_7, incident_field_3_8, incident_field_3_9, incident_field_3_10, incident_field_3_11, incident_field_3_12, incident_field_3_13, incident_field_3_14, incident_field_3_15, incident_field_3_16, incident_field_3_17, incident_field_3_18, incident_field_3_19, incident_field_3_20, incident_field_3_21, incident_field_3_22, incident_field_3_23, incident_field_3_24, incident_field_3_25, incident_field_3_26, incident_field_3_27, incident_field_3_28, incident_field_3_29, incident_field_3_30, incident_field_3_31, incident_field_3_32, incident_field_3_33, incident_field_3_34, incident_field_3_35, incident_field_4_1, incident_field_4_2, incident_field_4_3, incident_field_4_4, incident_field_4_5, incident_field_4_6, incident_field_4_7, incident_field_4_8, incident_field_4_9, incident_field_4_10, incident_field_4_11, incident_field_4_12, incident_field_4_13, incident_field_4_14, incident_field_4_15, incident_field_4_16]).

sample_field_atoms([incident_field_1_1, incident_field_1_5, incident_field_2_6, incident_field_2_10, incident_field_3_1, incident_field_3_2, incident_field_3_8, incident_field_3_26, incident_field_3_35, incident_field_4_1, incident_field_4_4, incident_field_4_10, incident_field_4_16]).

cyber_threat_field_atoms([cyber_threat_field_1, cyber_threat_field_2, cyber_threat_field_3, cyber_threat_field_4, cyber_threat_field_5, cyber_threat_field_6, cyber_threat_field_7, cyber_threat_field_8, cyber_threat_field_9, cyber_threat_field_10, cyber_threat_field_11, cyber_threat_field_12, cyber_threat_field_13, cyber_threat_field_14, cyber_threat_field_15, cyber_threat_field_16, cyber_threat_field_17, cyber_threat_field_18, cyber_threat_field_19, cyber_threat_field_20]).

report_type_atoms([initial_notification, intermediate_report, final_report, major_incident_reclassified_as_non_major]).

canonical_duties([use_annex_i_template, complete_required_fields, complete_reclassification_fields, ensure_complete_and_accurate, provide_estimated_values, update_previously_provided_information, follow_annex_ii_glossary, submit_individual_report_on_request]).

annex_two_condition_keys([affected_entity_differs_from_submitting_entity, financial_entity_belongs_to_group, geographical_spread_threshold_met, incident_originates_from_third_party_provider_or_other_financial_entity, other_information_not_covered_by_template, competent_authority_reference_code_provided, incident_caused_service_downtime, relevant_clients_or_financial_counterparts_threshold_met, transactions_affected, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, data_losses_threshold_met, other_incident_type_selected, cybersecurity_related_incident_type_selected, other_threat_technique_selected, infrastructure_components_affected, other_authorities_informed, temporary_actions_taken_or_planned, other_root_cause_type_selected, risk_to_critical_functions_for_resolution, resolvability_affected, major_incident_comprises_recurring_incidents]).

annex_four_condition_keys([report_not_provided_by_affected_entity_directly, notifying_entity_differs_from_submitting_entity, second_contact_name_available, second_contact_email_available, second_contact_telephone_available, other_stakeholders_informed_of_threat, indicators_of_compromise_available, other_threat_information_available]).

duty_profile_keys([accurate_data_available, previously_provided_information_changed, competent_authority_requested_individual_report]).

judgement_unsure_profile([attribute(geographical_spread_threshold_met, unsure), attribute(relevant_clients_or_financial_counterparts_threshold_met, unsure), attribute(reputational_impact_threshold_met, unsure), attribute(duration_and_service_downtime_threshold_met, unsure), attribute(data_losses_threshold_met, unsure), attribute(risk_to_critical_functions_for_resolution, unsure), attribute(resolvability_affected, unsure)]).

keys_profile(Keys, Value, Profile) :-
    maplist(key_attribute(Value), Keys, Profile).

key_attribute(Value, Key, attribute(Key, Value)).

annex_two_profile(Value, Profile) :-
    annex_two_condition_keys(Keys),
    keys_profile(Keys, Value, Profile).

annex_four_profile(Value, Profile) :-
    annex_four_condition_keys(Keys),
    keys_profile(Keys, Value, Profile).

duty_profile(Value, Profile) :-
    duty_profile_keys(Keys),
    keys_profile(Keys, Value, Profile).

answer_shape(indeterminate([Key]), []) :-
    atom(Key).
answer_shape(needs_legal_review(open_textured(Key, cite(_)), [inputs_relied_on([_|_])]), []) :-
    atom(Key).
answer_shape(input_problems([_|_]), []).
answer_shape(Result, [cite(_)|_]) :-
    final_answer(Result).

final_answer(required).
final_answer(may_complete_where_information_held).
final_answer(not_required).
final_answer(not_named_for_reclassification).
final_answer(may_combine).
final_answer(may_not_combine).
final_answer(provide_in_aggregated_form).
final_answer(no_aggregation_duty).
final_answer(use_secure_electronic_channel).
final_answer(inform_through_other_agreed_secure_means).
final_answer(resubmit_through_secure_electronic_channel).
final_answer(no_reclassification_notification).
final_answer(notify_reclassification(_)).
final_answer(inform_of_outsourcing(_)).
final_answer(inform_of_end_of_outsourcing).
final_answer(no_outsourcing_notification).
final_answer(may_aggregate).
final_answer(may_not_aggregate).
final_answer(duties(_)).
final_answer(no_cyber_threat_template_duty).

subject_well_formed(Subject) :-
    dora_incident_report_content_profile_for(Subject, Profile),
    findall(Verdict, decide_dora_incident_report_content(Profile, Verdict), [_]),
    findall(Items, dora_incident_report_content_checklist(Profile, Items), [Checklist]),
    maplist(item_well_formed, Checklist).

item_well_formed(item(_, Result, Citations)) :-
    answer_shape(Result, Citations).

single_field_answer(Profile, ReportType, Field) :-
    findall(Result - Citations, incident_field_requirement(Profile, ReportType, Field, Result, Citations), [OnlyResult - OnlyCitations]),
    answer_shape(OnlyResult, OnlyCitations).

fields_for_type(Profile, Fields, ReportType) :-
    maplist(single_field_answer(Profile, ReportType), Fields).

fields_over_types(Profile, Fields) :-
    report_type_atoms(ReportTypes),
    maplist(fields_for_type(Profile, Fields), ReportTypes).

single_cyber_answer(Profile, Field) :-
    findall(Result - Citations, cyber_threat_field_requirement(Profile, Field, Result, Citations), [OnlyResult - OnlyCitations]),
    answer_shape(OnlyResult, OnlyCitations).

same_citations(TrueProfile, FalseProfile, ReportType, Field) :-
    incident_field_requirement(TrueProfile, ReportType, Field, _, TrueCitations),
    incident_field_requirement(FalseProfile, ReportType, Field, _, FalseCitations),
    TrueCitations == FalseCitations.

citations_independent_for_report_type(ReportType) :-
    annex_two_profile(true, TrueProfile),
    annex_two_profile(false, FalseProfile),
    sample_field_atoms(Fields),
    maplist(same_citations(TrueProfile, FalseProfile, ReportType), Fields).

final_report_required(Profile, Field) :-
    incident_field_requirement(Profile, final_report, Field, required, _).

cyber_required(Profile, Field) :-
    cyber_threat_field_requirement(Profile, Field, required, _).

in_canonical_order([], _).
in_canonical_order([Duty|Duties], [Duty|Canonical]) :-
    in_canonical_order(Duties, Canonical).
in_canonical_order([Duty|Duties], [Other|Canonical]) :-
    dif(Duty, Other),
    in_canonical_order([Duty|Duties], Canonical).

duties_ordered(Profile, ReportType) :-
    incident_report_duties(Profile, ReportType, duties(Duties), _),
    canonical_duties(Canonical),
    in_canonical_order(Duties, Canonical).

test(totality_and_determinism_every_subject_has_one_well_formed_verdict) :-
    findall(Subject, dora_incident_report_content_subject(Subject), Subjects),
    maplist(subject_well_formed, Subjects).
test(every_field_answers_once_on_the_empty_profile) :-
    incident_field_atoms(Fields),
    fields_over_types([], Fields).
test(sample_fields_answer_once_with_every_condition_true) :-
    annex_two_profile(true, Profile),
    sample_field_atoms(Fields),
    fields_over_types(Profile, Fields).
test(sample_fields_answer_once_with_every_condition_false) :-
    annex_two_profile(false, Profile),
    sample_field_atoms(Fields),
    fields_over_types(Profile, Fields).
test(sample_fields_answer_once_with_every_judgement_unsure) :-
    judgement_unsure_profile(Profile),
    sample_field_atoms(Fields),
    fields_over_types(Profile, Fields).
test(every_cyber_threat_field_answers_once) :-
    cyber_threat_field_atoms(Fields),
    maplist(single_cyber_answer([]), Fields),
    annex_four_profile(false, FalseProfile),
    maplist(single_cyber_answer(FalseProfile), Fields).
test(final_citations_never_depend_on_a_key_initial_notification) :-
    citations_independent_for_report_type(initial_notification).
test(final_citations_never_depend_on_a_key_intermediate_report) :-
    citations_independent_for_report_type(intermediate_report).
test(final_citations_never_depend_on_a_key_final_report) :-
    citations_independent_for_report_type(final_report).
test(final_citations_never_depend_on_a_key_reclassification) :-
    citations_independent_for_report_type(major_incident_reclassified_as_non_major).
test(every_condition_true_makes_every_final_report_field_required) :-
    annex_two_profile(true, Profile),
    incident_field_atoms(Fields),
    maplist(final_report_required(Profile), Fields).
test(every_condition_true_makes_every_cyber_threat_field_required) :-
    annex_four_profile(true, Profile),
    cyber_threat_field_atoms(Fields),
    maplist(cyber_required(Profile), Fields).
test(duties_keep_the_fixed_order) :-
    duty_profile(true, TrueProfile),
    duty_profile(false, FalseProfile),
    report_type_atoms(ReportTypes),
    maplist(duties_ordered(TrueProfile), ReportTypes),
    maplist(duties_ordered(FalseProfile), ReportTypes).

test(a_misordered_duties_list_is_not_in_canonical_order, fail) :-
    canonical_duties(Canonical),
    in_canonical_order([follow_annex_ii_glossary, use_annex_i_template], Canonical).

cp_test_names([totality_and_determinism_every_subject_has_one_well_formed_verdict, every_field_answers_once_on_the_empty_profile, sample_fields_answer_once_with_every_condition_true, sample_fields_answer_once_with_every_condition_false, sample_fields_answer_once_with_every_judgement_unsure, every_cyber_threat_field_answers_once, final_citations_never_depend_on_a_key_initial_notification, final_citations_never_depend_on_a_key_intermediate_report, final_citations_never_depend_on_a_key_final_report, final_citations_never_depend_on_a_key_reclassification, every_condition_true_makes_every_final_report_field_required, every_condition_true_makes_every_cyber_threat_field_required, duties_keep_the_fixed_order]).
cp_test_fail_names([a_misordered_duties_list_is_not_in_canonical_order]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
