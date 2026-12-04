% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_cbw_incident_reporting, [decide_cbw_incident_reporting/2, cbw_incident_reporting_status/2, cbw_incident_reporting_checklist/2, cbw_incident_reporting_decision_resolvable/1, cbw_incident_reporting_status_values/1, incident_significance/4, incident_reporting_duty/4, incident_reporting_steps/3, report_content/4, reporting_step_timeliness/5, report_period_end/5, report_deadline_met/6, recipient_incident_information_duty/4, recipient_threat_information_duty/4, voluntary_report_possible/4, significant/0, not_significant/0, reportable/0, no_reporting_duty/0, on_time/0, no_representable_end/0, met/0, not_met/0, must_inform_recipients_without_delay/0, no_duty/0, not_in_class/0, out_of_scope_article_4/0, excluded_article_5/0, excluded_article_6/0, excluded_article_7/0, exempted_article_32/0, sector_specific_act_article_31/0, not_an_incident/0, early_warning/0, incident_notification/0, interim_report/0, final_report/0, progress_report/0, final_report_after_handling/0, given_by_wbni_notification/0, no_limit_stated_in_pinned_text/0, at_final_report_due/0, csirt/0, competent_authority/0, always/0, if_applicable/0, if_applicable_and_available/0, where_possible/0, where_relevant/0, suspected_unlawful_or_malicious_cause/0, possible_cross_border_impact/0, contact_details_of_responsible_officer/0, presumed_start_time_of_incident/0, nature_and_noticeable_effects_of_incident/0, forecast_of_recovery_time/0, measures_to_limit_effects_or_prevent_recurrence/0, update_of_early_warning_information/0, initial_assessment_with_severity_and_impact/0, indicators_of_compromise/0, available_information_on_cross_border_impact/0, relevant_updates_of_the_situation/0, detailed_description_with_severity_and_impact/0, type_of_threat_or_root_cause/0, mitigation_measures_applied_and_ongoing/0, cross_border_impact/0, hour_limit/0, without_delay/0, measures_recipients_can_take/0, the_threat_itself/0, nature_of_threat_and_protective_measures_as_ordered/0, its_own_csirt/0, any_csirt/0, significant_incident/0, incident/0, near_incident/0, cyber_threat/0, not_reportable/1, steps/1, step_due/4, hours_after_awareness/1, months_after_notification/1, months_after_handling/1, items/1, item/3, late/1, ends/1, must_inform_recipients/1, possible/1, outside_fact/2, attested/2, attestation/4, url/2, document/2, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [intersection/3, clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_citations, [implements/1]).

statutory_limit(early_warning, hours_after_awareness, cite(nl_cbw_26_1)).
statutory_limit(incident_notification, hours_after_awareness, cite(nl_cbw_27_1)).
statutory_limit(trust_service_notification, hours_after_awareness, cite(nl_cbw_27_2)).
statutory_limit(final_report, months_after_notification, cite(nl_cbw_29_1)).
statutory_limit(final_report_after_handling, months_after_handling, cite(nl_cbw_29_2)).

significant.

not_significant.

reportable.

no_reporting_duty.

on_time.

no_representable_end.

met.

not_met.

must_inform_recipients_without_delay.

no_duty.

not_in_class.

out_of_scope_article_4.

excluded_article_5.

excluded_article_6.

excluded_article_7.

exempted_article_32.

sector_specific_act_article_31.

not_an_incident.

early_warning.

incident_notification.

interim_report.

final_report.

progress_report.

final_report_after_handling.

given_by_wbni_notification.

no_limit_stated_in_pinned_text.

at_final_report_due.

csirt.

competent_authority.

always.

if_applicable.

if_applicable_and_available.

where_possible.

where_relevant.

suspected_unlawful_or_malicious_cause.

possible_cross_border_impact.

contact_details_of_responsible_officer.

presumed_start_time_of_incident.

nature_and_noticeable_effects_of_incident.

forecast_of_recovery_time.

measures_to_limit_effects_or_prevent_recurrence.

update_of_early_warning_information.

initial_assessment_with_severity_and_impact.

indicators_of_compromise.

available_information_on_cross_border_impact.

relevant_updates_of_the_situation.

detailed_description_with_severity_and_impact.

type_of_threat_or_root_cause.

mitigation_measures_applied_and_ongoing.

cross_border_impact.

hour_limit.

without_delay.

measures_recipients_can_take.

the_threat_itself.

nature_of_threat_and_protective_measures_as_ordered.

its_own_csirt.

any_csirt.

significant_incident.

incident.

near_incident.

cyber_threat.

not_reportable(not_in_class).
not_reportable(out_of_scope_article_4).
not_reportable(excluded_article_5).
not_reportable(excluded_article_6).
not_reportable(excluded_article_7).
not_reportable(exempted_article_32).
not_reportable(sector_specific_act_article_31).
not_reportable(not_an_incident).
not_reportable(not_significant).

steps(StepList) :-
    clausal_is_list(StepList).

step_due(Step, Limit, Recipients, cite(CitationKey)) :-
    atom(Step),
    nonvar(Limit),
    clausal_is_list(Recipients),
    atom(CitationKey).

hours_after_awareness(24).
hours_after_awareness(72).

months_after_notification(1).

months_after_handling(1).

items(ItemList) :-
    clausal_is_list(ItemList).

item(Name, Qualifier, cite(CitationKey)) :-
    atom(Name),
    atom(Qualifier),
    atom(CitationKey).

late(hour_limit).
late(without_delay).

ends(date(Year, Month, Day)) :-
    integer(Year),
    integer(Month),
    integer(Day).

must_inform_recipients(InformationItems) :-
    clausal_is_list(InformationItems).

possible([its_own_csirt, any_csirt]).
possible([any_csirt]).

outside_fact(equivalent_sector_specific_union_reporting_act, attested(Value, Attestation)) :-
    attested(Value, Attestation).
outside_fact(significance_criteria_not_pinned_apply, attested(Value, Attestation)) :-
    attested(Value, Attestation).

attested(true, attestation(AttestedBy, AttestedAt, Reason, Evidence)) :-
    attestation(AttestedBy, AttestedAt, Reason, Evidence).
attested(false, attestation(AttestedBy, AttestedAt, Reason, Evidence)) :-
    attestation(AttestedBy, AttestedAt, Reason, Evidence).

attestation(AttestedBy, AttestedAt, Reason, Evidence) :-
    ground(AttestedBy),
    ground(AttestedAt),
    ground(Reason),
    ground(Evidence).

url(Address, RetrievedAt) :-
    ground(Address),
    ground(RetrievedAt).

document(UploadIdentifier, Checksum) :-
    ground(UploadIdentifier),
    ground(Checksum).

indeterminate([MissingKey]) :-
    atom(MissingKey).

needs_legal_review(Reason, Context) :-
    compound(Reason),
    clausal_is_list(Context).

open_textured(JudgementKey, cite(Citation)) :-
    judgement_citation(JudgementKey, Citation).

cross_reference_unresolved(cite(nl_cbw_31_1), cite(nl_cbw_31_equivalent_union_reporting_act_statement)).
cross_reference_unresolved(cite(nl_cbw_25_3), cite(nl_cbw_25_significance_criteria_statement)).

resolution(cite(Target), not_attempted) :-
    atom(Target).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    ground(Clause),
    clausal_is_list(Citations).

input_problems([Problem|Problems]) :-
    compound(Problem),
    clausal_is_list(Problems).

unknown_key(UnknownKey) :-
    nonvar(UnknownKey).

wrong_type(Name) :-
    atom(Name).

duplicate_key(ContractKey) :-
    key_kind(ContractKey, Kind),
    dif(Kind, referral_question).

key_kind(entity_class, enumeration).
key_kind(within_dutch_scope_under_article_4, crisp).
key_kind(public_body_excluded_by_article_5, crisp).
key_kind(root_name_server, crisp).
key_kind(excluded_from_regulation_2022_2554_by_article_2_4, crisp).
key_kind(exempted_by_ministerial_decision_under_article_32, crisp).
key_kind(acts_as_open_trust_service_provider, crisp).
key_kind(event_is_incident, crisp).
key_kind(severe_operational_disruption_or_financial_loss, judgement).
key_kind(considerable_damage_to_other_entities, judgement).
key_kind(wbni_notification_made_before_article_106, crisp).
key_kind(provides_trust_service, crisp).
key_kind(incident_affects_trust_service_provision, judgement).
key_kind(interim_report_requested, crisp).
key_kind(incident_ongoing_when_final_report_due, crisp).
key_kind(early_warning_without_delay_or_not_possible_earlier, judgement).
key_kind(notification_without_delay_or_not_possible_earlier, judgement).
key_kind(incident_may_adversely_affect_service_provision, judgement).
key_kind(significant_cyber_threat, judgement).
key_kind(recipients_possibly_affected_by_threat, judgement).
key_kind(threat_notice_needed, judgement).
key_kind(competent_authority_ordered_threat_information, crisp).
key_kind(equivalent_sector_specific_union_reporting_act, outside_fact).
key_kind(significance_criteria_not_pinned_apply, outside_fact).
key_kind(referral_way, referral_question).

kind_domain(enumeration, [essential_entity, important_entity, neither]).
kind_domain(crisp, [false, true]).
kind_domain(judgement, [false, true]).
kind_domain(outside_fact, [false, true]).
kind_domain(referral_question, [way_not_significant, way_points_a_and_b, way_significant]).

kind_partition(enumeration, [neither - [neither], in_class - [essential_entity, important_entity]]).
kind_partition(crisp, [true - [true], false - [false]]).
kind_partition(judgement, [true - [true], false - [false]]).
kind_partition(outside_fact, [true - [true], false - [false]]).
kind_partition(referral_question, [way_significant - [way_significant], way_not_significant - [way_not_significant], way_points_a_and_b - [way_points_a_and_b]]).

present_set(enumeration, Value, [Value]).
present_set(crisp, Value, [Value]).
present_set(judgement, Value, Set) :-
    judgement_set(Value, Set).
present_set(outside_fact, attested(Value, _), [Value]).

judgement_set(true, [true]).
judgement_set(false, [false]).
judgement_set(unsure, [false, true]).

judgement_citation(severe_operational_disruption_or_financial_loss, nl_cbw_25_2_a).
judgement_citation(considerable_damage_to_other_entities, nl_cbw_25_2_b).
judgement_citation(incident_affects_trust_service_provision, nl_cbw_27_2).
judgement_citation(early_warning_without_delay_or_not_possible_earlier, nl_cbw_26_1).
judgement_citation(notification_without_delay_or_not_possible_earlier, nl_cbw_27_1).
judgement_citation(incident_may_adversely_affect_service_provision, nl_cbw_30_1).
judgement_citation(significant_cyber_threat, nl_cbw_1_significant_cyber_threat).
judgement_citation(recipients_possibly_affected_by_threat, nl_cbw_30_2).
judgement_citation(threat_notice_needed, nl_cbw_30_2).

read_list(significance, [event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, significance_criteria_not_pinned_apply]).
read_list(duty, [entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, equivalent_sector_specific_union_reporting_act, significance_criteria_not_pinned_apply]).
read_list(reportability, [entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, equivalent_sector_specific_union_reporting_act, significance_criteria_not_pinned_apply]).
read_list(step_factors, [wbni_notification_made_before_article_106, provides_trust_service, incident_affects_trust_service_provision, interim_report_requested, incident_ongoing_when_final_report_due]).
read_list(steps, [entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, wbni_notification_made_before_article_106, provides_trust_service, incident_affects_trust_service_provision, interim_report_requested, incident_ongoing_when_final_report_due, equivalent_sector_specific_union_reporting_act, significance_criteria_not_pinned_apply]).
read_list(recipient_incident, [entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, event_is_incident, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_entities, incident_may_adversely_affect_service_provision, equivalent_sector_specific_union_reporting_act, significance_criteria_not_pinned_apply]).
read_list(recipient_threat, [entity_class, within_dutch_scope_under_article_4, public_body_excluded_by_article_5, root_name_server, excluded_from_regulation_2022_2554_by_article_2_4, exempted_by_ministerial_decision_under_article_32, acts_as_open_trust_service_provider, significant_cyber_threat, recipients_possibly_affected_by_threat, threat_notice_needed, competent_authority_ordered_threat_information, equivalent_sector_specific_union_reporting_act]).
read_list(timeliness(early_warning, _), [early_warning_without_delay_or_not_possible_earlier]).
read_list(timeliness(incident_notification, _), [provides_trust_service, incident_affects_trust_service_provision, notification_without_delay_or_not_possible_earlier]).
read_list(voluntary(_), [entity_class]).

query_citations(significance, [cite(nl_cbw_1_incident), cite(nl_cbw_1_near_incident), cite(nl_cbw_1_significant_incident), cite(nl_cbw_25_2), cite(nl_cbw_25_2_a), cite(nl_cbw_25_2_b), cite(nl_cbw_25_3), cite(nl_cbw_25_4), cite(nl_cbesluit_23_1), cite(nl_cbesluit_23_2)]).
query_citations(duty, [cite(nl_cbw_25_1), cite(nl_cbw_1_incident), cite(nl_cbw_1_near_incident), cite(nl_cbw_1_significant_incident), cite(nl_cbw_25_2), cite(nl_cbw_25_2_a), cite(nl_cbw_25_2_b), cite(nl_cbw_25_3), cite(nl_cbw_25_4), cite(nl_cbesluit_23_1), cite(nl_cbesluit_23_2), cite(nl_cbw_1_essential_entity), cite(nl_cbw_1_important_entity), cite(nl_cbw_4), cite(nl_cbw_5_1), cite(nl_cbw_5_2), cite(nl_cbw_6), cite(nl_cbw_7), cite(nl_cbw_31_1), cite(nl_cbw_31_2), cite(nl_cbw_32_1), cite(nl_cbw_32_2), cite(nl_cbw_107), cite(nl_cbesluit_35)]).
query_citations(steps, [cite(nl_cbw_25_1), cite(nl_cbw_1_incident), cite(nl_cbw_1_near_incident), cite(nl_cbw_1_significant_incident), cite(nl_cbw_25_2), cite(nl_cbw_25_2_a), cite(nl_cbw_25_2_b), cite(nl_cbw_25_3), cite(nl_cbw_25_4), cite(nl_cbesluit_23_1), cite(nl_cbesluit_23_2), cite(nl_cbw_1_essential_entity), cite(nl_cbw_1_important_entity), cite(nl_cbw_4), cite(nl_cbw_5_1), cite(nl_cbw_5_2), cite(nl_cbw_6), cite(nl_cbw_7), cite(nl_cbw_31_1), cite(nl_cbw_31_2), cite(nl_cbw_32_1), cite(nl_cbw_32_2), cite(nl_cbw_107), cite(nl_cbesluit_35), cite(nl_cbw_26_1), cite(nl_cbw_27_1), cite(nl_cbw_27_2), cite(nl_cbw_28), cite(nl_cbw_29_1), cite(nl_cbw_29_2), cite(nl_cbw_95_2), cite(nl_cbw_1_csirt), cite(nl_cbw_1_competent_authority), cite(nl_cbw_16_1), cite(nl_cbesluit_2_1), cite(nl_cbesluit_25), cite(nl_cbw_1_trust_service), cite(nl_cbw_1_trust_service_provider)]).
query_citations(recipient_incident, [cite(nl_cbw_30_1), cite(nl_cbw_25_1), cite(nl_cbw_1_incident), cite(nl_cbw_1_near_incident), cite(nl_cbw_1_significant_incident), cite(nl_cbw_25_2), cite(nl_cbw_25_2_a), cite(nl_cbw_25_2_b), cite(nl_cbw_25_3), cite(nl_cbw_25_4), cite(nl_cbesluit_23_1), cite(nl_cbesluit_23_2), cite(nl_cbw_1_essential_entity), cite(nl_cbw_1_important_entity), cite(nl_cbw_4), cite(nl_cbw_5_1), cite(nl_cbw_5_2), cite(nl_cbw_6), cite(nl_cbw_7), cite(nl_cbw_31_1), cite(nl_cbw_31_2), cite(nl_cbw_32_1), cite(nl_cbw_32_2), cite(nl_cbw_107), cite(nl_cbesluit_35)]).
query_citations(recipient_threat, [cite(nl_cbw_30_2), cite(nl_cbw_38), cite(nl_cbw_1_cyber_threat), cite(nl_cbw_1_significant_cyber_threat), cite(nl_cbw_1_essential_entity), cite(nl_cbw_1_important_entity), cite(nl_cbw_4), cite(nl_cbw_5_1), cite(nl_cbw_5_2), cite(nl_cbw_6), cite(nl_cbw_7), cite(nl_cbw_31_1), cite(nl_cbw_31_2), cite(nl_cbw_32_1), cite(nl_cbw_32_2), cite(nl_cbw_107), cite(nl_cbesluit_35)]).
query_citations(timeliness(early_warning, _), [cite(nl_cbw_26_1)]).
query_citations(timeliness(incident_notification, _), [cite(nl_cbw_27_1), cite(nl_cbw_27_2), cite(nl_cbw_1_trust_service)]).
query_citations(voluntary(_), [cite(nl_cbw_33_1), cite(nl_cbw_33_1_a), cite(nl_cbw_33_1_b), cite(nl_cbw_1_essential_entity), cite(nl_cbw_1_important_entity), cite(nl_cbw_1_incident), cite(nl_cbw_1_near_incident), cite(nl_cbw_1_significant_incident), cite(nl_cbw_1_cyber_threat)]).

month_step_citations(final_report, [cite(nl_cbw_29_1)]).
month_step_citations(progress_report, [cite(nl_cbw_29_1), cite(nl_cbw_29_2)]).
month_step_citations(final_report_after_handling, [cite(nl_cbw_29_2)]).

query_pairs_prefix(significance, []).
query_pairs_prefix(duty, []).
query_pairs_prefix(steps, []).
query_pairs_prefix(recipient_incident, []).
query_pairs_prefix(recipient_threat, []).
query_pairs_prefix(voluntary(_), []).
query_pairs_prefix(timeliness(Step, Hours), [timed_step - Step, hours_elapsed - Hours]).

assignment_get([Key - Set|_], Key, Set).
assignment_get([Other - _|Rest], Key, Set) :-
    dif(Other, Key),
    assignment_get(Rest, Key, Set).

assignment_put([Key - _|Rest], Key, Set, [Key - Set|Rest]).
assignment_put([Other - OtherSet|Rest], Key, Set, [Other - OtherSet|Later]) :-
    dif(Other, Key),
    assignment_put(Rest, Key, Set, Later).

read_key(Key, Before, After, Class) :-
    key_kind(Key, Kind),
    kind_partition(Kind, Partition),
    member(Class - PartSet, Partition),
    assignment_get(Before, Key, Current),
    intersection(Current, PartSet, Narrowed),
    Narrowed = [_|_],
    assignment_put(Before, Key, Narrowed, After).

initial_assignment(Keys, Profile, Assignment) :-
    maplist(key_entry(Profile), Keys, Entries),
    memberd_t(significance_criteria_not_pinned_apply, Keys, HasCriteria),
    with_referral_question(HasCriteria, Entries, Assignment).

with_referral_question(true, Entries, Assignment) :-
    kind_domain(referral_question, Ways),
    append(Entries, [referral_way - Ways], Assignment).
with_referral_question(false, Entries, Entries).

key_entry(Profile, Key, Key - Set) :-
    profile_lacks(Profile, Key),
    key_kind(Key, Kind),
    kind_domain(Kind, Set).
key_entry(Profile, Key, Key - Set) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    key_kind(Key, Kind),
    present_set(Kind, Value, Set).

scope_grounds(Before, After, Result) :-
    implements(nl_cbw_1_essential_entity),
    read_key(entity_class, Before, Middle, Class),
    class_ground(Class, Middle, After, Result).

class_ground(neither, Same, Same, ground(not_in_class)) :-
    implements(nl_cbw_1_important_entity).
class_ground(in_class, Before, After, Result) :-
    implements(nl_cbw_4),
    read_key(within_dutch_scope_under_article_4, Before, Middle, WithinScope),
    territorial_ground(WithinScope, Middle, After, Result).

territorial_ground(false, Same, Same, ground(out_of_scope_article_4)) :-
    implements(nl_cbw_4).
territorial_ground(true, Before, After, Result) :-
    implements(nl_cbw_5_1),
    read_key(public_body_excluded_by_article_5, Before, Middle, PublicBody),
    public_body_ground(PublicBody, Middle, After, Result).

public_body_ground(true, Before, After, Result) :-
    implements(nl_cbw_5_2),
    read_key(acts_as_open_trust_service_provider, Before, Middle, OpenProvider),
    open_provider_ground(OpenProvider, Middle, After, Result).
public_body_ground(false, Before, After, Result) :-
    implements(nl_cbw_5_1),
    root_ground(exemption_possible, Before, After, Result).

open_provider_ground(false, Same, Same, ground(excluded_article_5)) :-
    implements(nl_cbw_5_1).
open_provider_ground(true, Before, After, Result) :-
    implements(nl_cbw_5_2),
    root_ground(exemption_barred, Before, After, Result).

root_ground(Exemption, Before, After, Result) :-
    implements(nl_cbw_6),
    read_key(root_name_server, Before, Middle, RootServer),
    root_name_server_ground(RootServer, Exemption, Middle, After, Result).

root_name_server_ground(true, _, Same, Same, ground(excluded_article_6)) :-
    implements(nl_cbw_6).
root_name_server_ground(false, Exemption, Before, After, Result) :-
    implements(nl_cbw_7),
    read_key(excluded_from_regulation_2022_2554_by_article_2_4, Before, Middle, Excluded),
    regulation_ground(Excluded, Exemption, Middle, After, Result).

regulation_ground(true, _, Same, Same, ground(excluded_article_7)) :-
    implements(nl_cbw_7).
regulation_ground(false, exemption_barred, Before, After, Result) :-
    implements(nl_cbw_32_2),
    sector_act_ground(Before, After, Result).
regulation_ground(false, exemption_possible, Before, After, Result) :-
    implements(nl_cbw_32_1),
    read_key(exempted_by_ministerial_decision_under_article_32, Before, Middle, Exempted),
    ministerial_ground(Exempted, Middle, After, Result).

ministerial_ground(false, Before, After, Result) :-
    implements(nl_cbw_32_1),
    sector_act_ground(Before, After, Result).
ministerial_ground(true, Before, After, Result) :-
    implements(nl_cbw_32_2),
    read_key(acts_as_open_trust_service_provider, Before, Middle, OpenProvider),
    exemption_open_ground(OpenProvider, Middle, After, Result).

exemption_open_ground(false, Same, Same, ground(exempted_article_32)) :-
    implements(nl_cbw_32_1).
exemption_open_ground(true, Before, After, Result) :-
    implements(nl_cbw_32_2),
    sector_act_ground(Before, After, Result).

sector_act_ground(Before, After, Result) :-
    implements(nl_cbw_31_1),
    read_key(equivalent_sector_specific_union_reporting_act, Before, Middle, Equivalent),
    sector_act_result(Equivalent, Middle, After, Result).

sector_act_result(true, Same, Same, ground(sector_specific_act_article_31)) :-
    implements(nl_cbw_31_2).
sector_act_result(false, Same, Same, pass) :-
    implements(nl_cbw_31_1).

duty_ground(Before, After, Result) :-
    implements(nl_cbw_25_1),
    scope_grounds(Before, Middle, Scope),
    after_scope(Scope, Middle, After, Result).

after_scope(ground(Ground), Same, Same, ground(Ground)).
after_scope(pass, Before, After, Result) :-
    incident_grounds(Before, After, Result).

incident_grounds(Before, After, Result) :-
    implements(nl_cbw_1_incident),
    read_key(event_is_incident, Before, Middle, IsIncident),
    incident_ground(IsIncident, Middle, After, Result).

incident_ground(false, Same, Same, ground(not_an_incident)) :-
    implements(nl_cbw_1_near_incident).
incident_ground(true, Before, After, Result) :-
    implements(nl_cbw_1_significant_incident),
    significance_value(Before, After, Significant),
    significance_ground(Significant, Result).

significance_ground(true, pass) :-
    implements(nl_cbw_25_1).
significance_ground(false, ground(not_significant)) :-
    implements(nl_cbw_25_2).

significance_value(Before, After, Significant) :-
    implements(nl_cbw_25_3),
    read_key(significance_criteria_not_pinned_apply, Before, Middle, CriteriaApply),
    criteria_route(CriteriaApply, Middle, After, Significant).

criteria_route(false, Before, After, Significant) :-
    implements(nl_cbw_25_2),
    points_test(Before, After, Significant).
criteria_route(true, Before, After, Significant) :-
    implements(nl_cbw_25_4),
    read_key(referral_way, Before, Middle, Way),
    referral_way_route(Way, Middle, After, Significant).

referral_way_route(way_significant, Same, Same, true) :-
    implements(nl_cbesluit_23_1).
referral_way_route(way_not_significant, Same, Same, false) :-
    implements(nl_cbesluit_23_2).
referral_way_route(way_points_a_and_b, Before, After, Significant) :-
    implements(nl_cbw_25_2),
    points_test(Before, After, Significant).

points_test(Before, After, Significant) :-
    implements(nl_cbw_25_2_a),
    read_key(severe_operational_disruption_or_financial_loss, Before, Middle, Severe),
    point_a_route(Severe, Middle, After, Significant).

point_a_route(true, Same, Same, true) :-
    implements(nl_cbw_25_2_a).
point_a_route(false, Before, After, Significant) :-
    implements(nl_cbw_25_2_b),
    read_key(considerable_damage_to_other_entities, Before, After, Significant).

outcome(significance, Before, After, Result) :-
    implements(nl_cbw_1_incident),
    read_key(event_is_incident, Before, Middle, IsIncident),
    significance_outcome(IsIncident, Middle, After, Result).
outcome(duty, Before, After, Result) :-
    implements(nl_cbw_25_1),
    duty_ground(Before, After, Ground),
    duty_result(Ground, Result).
outcome(reportability, Before, After, Result) :-
    implements(nl_cbw_25_1),
    duty_ground(Before, After, Ground),
    reportability_result(Ground, Result).
outcome(step_factors, Before, After, steps(Steps)) :-
    implements(nl_cbesluit_25),
    early_warning_step(Before, First, EarlyWarning),
    notification_step(First, Second, Notification),
    interim_steps(Second, Third, Interim),
    closing_steps(Third, After, Closing),
    append([[EarlyWarning, Notification], Interim, Closing], Steps).
outcome(recipient_incident, Before, After, Result) :-
    implements(nl_cbw_30_1),
    duty_ground(Before, Middle, Ground),
    recipient_incident_outcome(Ground, Middle, After, Result).
outcome(recipient_threat, Before, After, Result) :-
    implements(nl_cbw_30_2),
    scope_grounds(Before, Middle, Ground),
    threat_outcome(Ground, Middle, After, Result).
outcome(timeliness(early_warning, Hours), Same, Same, late(hour_limit)) :-
    implements(nl_cbw_26_1),
    Hours #> 24.
outcome(timeliness(early_warning, Hours), Before, After, Result) :-
    implements(nl_cbw_26_1),
    Hours #< 25,
    read_key(early_warning_without_delay_or_not_possible_earlier, Before, After, WithoutDelay),
    without_delay_result(WithoutDelay, Result).
outcome(timeliness(incident_notification, Hours), Same, Same, late(hour_limit)) :-
    implements(nl_cbw_27_1),
    Hours #> 72.
outcome(timeliness(incident_notification, Hours), Before, After, Result) :-
    implements(nl_cbw_27_2),
    Hours #< 25,
    read_key(notification_without_delay_or_not_possible_earlier, Before, After, WithoutDelay),
    without_delay_result(WithoutDelay, Result).
outcome(timeliness(incident_notification, Hours), Before, After, Result) :-
    implements(nl_cbw_27_2),
    Hours #> 24,
    Hours #< 73,
    read_key(provides_trust_service, Before, Middle, Provides),
    notification_window(Provides, Middle, After, Result).
outcome(voluntary(significant_incident), Same, Same, possible([any_csirt])) :-
    implements(nl_cbw_33_1_b).
outcome(voluntary(Subject), Before, After, Result) :-
    implements(nl_cbw_33_1_a),
    member(Subject, [incident, near_incident, cyber_threat]),
    read_key(entity_class, Before, After, Class),
    voluntary_recipients(Class, Result).

significance_outcome(false, Same, Same, not_significant) :-
    implements(nl_cbw_1_significant_incident).
significance_outcome(true, Before, After, Result) :-
    implements(nl_cbw_25_2),
    significance_value(Before, After, Significant),
    significance_result(Significant, Result).

significance_result(true, significant) :-
    implements(nl_cbw_25_2).
significance_result(false, not_significant) :-
    implements(nl_cbw_25_2).

duty_result(pass, reportable) :-
    implements(nl_cbw_25_1).
duty_result(ground(Ground), not_reportable(Ground)) :-
    implements(nl_cbw_25_1).

reportability_result(pass, reportable) :-
    implements(nl_cbw_25_1).
reportability_result(ground(_), no_reporting_duty) :-
    implements(nl_cbw_25_1).

early_warning_step(Before, After, Step) :-
    implements(nl_cbw_95_2),
    read_key(wbni_notification_made_before_article_106, Before, After, Wbni),
    early_warning_due(Wbni, Step).

early_warning_due(true, step_due(early_warning, given_by_wbni_notification, [csirt, competent_authority], cite(nl_cbw_95_2))) :-
    implements(nl_cbw_95_2).
early_warning_due(false, step_due(early_warning, hours_after_awareness(LimitHours), [csirt, competent_authority], cite(nl_cbw_26_1))) :-
    implements(nl_cbw_26_1),
    LimitHours #= 24.

notification_step(Before, After, Step) :-
    implements(nl_cbw_1_trust_service),
    read_key(provides_trust_service, Before, Middle, Provides),
    notification_route(Provides, Middle, After, Step).

notification_route(false, Same, Same, Step) :-
    implements(nl_cbw_27_1),
    standard_notification(Step).
notification_route(true, Before, After, Step) :-
    implements(nl_cbw_27_2),
    read_key(incident_affects_trust_service_provision, Before, After, Affects),
    trust_notification(Affects, Step).

trust_notification(true, step_due(incident_notification, hours_after_awareness(LimitHours), [csirt, competent_authority], cite(nl_cbw_27_2))) :-
    implements(nl_cbw_27_2),
    LimitHours #= 24.
trust_notification(false, Step) :-
    implements(nl_cbw_27_1),
    standard_notification(Step).

standard_notification(step_due(incident_notification, hours_after_awareness(LimitHours), [csirt, competent_authority], cite(nl_cbw_27_1))) :-
    implements(nl_cbw_27_1),
    LimitHours #= 72.

interim_steps(Before, After, Steps) :-
    implements(nl_cbw_28),
    read_key(interim_report_requested, Before, After, Requested),
    interim_due(Requested, Steps).

interim_due(true, [step_due(interim_report, no_limit_stated_in_pinned_text, [csirt, competent_authority], cite(nl_cbw_28))]) :-
    implements(nl_cbw_28).
interim_due(false, []) :-
    implements(nl_cbw_28).

closing_steps(Before, After, Steps) :-
    implements(nl_cbw_29_2),
    read_key(incident_ongoing_when_final_report_due, Before, After, Ongoing),
    closing_due(Ongoing, Steps).

closing_due(false, [step_due(final_report, months_after_notification(Months), [csirt, competent_authority], cite(nl_cbw_29_1))]) :-
    implements(nl_cbw_29_1),
    Months #= 1.
closing_due(true, [step_due(progress_report, at_final_report_due, [csirt, competent_authority], cite(nl_cbw_29_2)), step_due(final_report_after_handling, months_after_handling(Months), [csirt, competent_authority], cite(nl_cbw_29_2))]) :-
    implements(nl_cbw_29_2),
    Months #= 1.

recipient_incident_outcome(ground(_), Same, Same, no_duty) :-
    implements(nl_cbw_30_1).
recipient_incident_outcome(pass, Before, After, Result) :-
    implements(nl_cbw_30_1),
    read_key(incident_may_adversely_affect_service_provision, Before, After, Adverse),
    adverse_effect_result(Adverse, Result).

adverse_effect_result(true, must_inform_recipients_without_delay) :-
    implements(nl_cbw_30_1).
adverse_effect_result(false, no_duty) :-
    implements(nl_cbw_30_1).

threat_outcome(ground(_), Same, Same, no_duty) :-
    implements(nl_cbw_30_2).
threat_outcome(pass, Before, After, Result) :-
    implements(nl_cbw_1_significant_cyber_threat),
    read_key(significant_cyber_threat, Before, Middle, Significant),
    threat_significance(Significant, Middle, After, Result).

threat_significance(false, Same, Same, no_duty) :-
    implements(nl_cbw_1_significant_cyber_threat).
threat_significance(true, Before, After, Result) :-
    implements(nl_cbw_30_2),
    read_key(recipients_possibly_affected_by_threat, Before, Middle, Affected),
    threat_recipients(Affected, Middle, After, Result).

threat_recipients(false, Same, Same, no_duty) :-
    implements(nl_cbw_30_2).
threat_recipients(true, Before, After, must_inform_recipients([measures_recipients_can_take|Further])) :-
    implements(nl_cbw_30_2),
    read_key(threat_notice_needed, Before, Middle, NoticeNeeded),
    read_key(competent_authority_ordered_threat_information, Middle, After, Ordered),
    threat_notice_items(NoticeNeeded, NoticeItems),
    ordered_items(Ordered, OrderedItems),
    append(NoticeItems, OrderedItems, Further).

threat_notice_items(true, [the_threat_itself]) :-
    implements(nl_cbw_30_2).
threat_notice_items(false, []) :-
    implements(nl_cbw_30_2).

ordered_items(true, [nature_of_threat_and_protective_measures_as_ordered]) :-
    implements(nl_cbw_38).
ordered_items(false, []) :-
    implements(nl_cbw_38).

without_delay_result(true, on_time) :-
    implements(nl_cbw_27_1).
without_delay_result(false, late(without_delay)) :-
    implements(nl_cbw_27_1).

notification_window(false, Before, After, Result) :-
    implements(nl_cbw_27_1),
    read_key(notification_without_delay_or_not_possible_earlier, Before, After, WithoutDelay),
    without_delay_result(WithoutDelay, Result).
notification_window(true, Before, After, Result) :-
    implements(nl_cbw_27_2),
    read_key(incident_affects_trust_service_provision, Before, Middle, Affects),
    affected_window(Affects, Middle, After, Result).

affected_window(true, Same, Same, late(hour_limit)) :-
    implements(nl_cbw_27_2).
affected_window(false, Before, After, Result) :-
    implements(nl_cbw_27_1),
    read_key(notification_without_delay_or_not_possible_earlier, Before, After, WithoutDelay),
    without_delay_result(WithoutDelay, Result).

voluntary_recipients(in_class, possible([its_own_csirt, any_csirt])) :-
    implements(nl_cbw_33_1_a).
voluntary_recipients(neither, possible([any_csirt])) :-
    implements(nl_cbw_33_1_b).

completion_outcomes(Query, Assignment, Distinct) :-
    findall(Outcome, outcome(Query, Assignment, _, Outcome), Outcomes),
    sort(Outcomes, Distinct).

ruled(Query, Profile, Answer) :-
    read_list(Query, Keys),
    initial_assignment(Keys, Profile, Initial),
    findall(After - Outcome, outcome(Query, Initial, After, Outcome), Leaves),
    pairs_values(Leaves, Outcomes),
    sort(Outcomes, Distinct),
    settle(Distinct, Query, Profile, Keys, search(Initial, Leaves), Answer).

settle([Outcome], _, _, _, _, final(Outcome)).
settle([_, _|_], Query, Profile, Keys, Search, open(Status)) :-
    unsettled_status(Query, Profile, Keys, Search, Status).

witness(Query, search(Initial, Leaves), Key, Shared) :-
    assignment_get(Initial, Key, KeyDomain),
    member(FirstAssignment - FirstOutcome, Leaves),
    assignment_get(FirstAssignment, Key, LeafSet),
    dif(LeafSet, KeyDomain),
    assignment_put(FirstAssignment, Key, KeyDomain, Reset),
    outcome(Query, Reset, Shared, SecondOutcome),
    dif(FirstOutcome, SecondOutcome).

key_witnesses(Query, Search, Key, Witnesses) :-
    findall(Shared, witness(Query, Search, Key, Shared), All),
    sort(All, Witnesses).

matters_t(Query, Search, Key, Truth) :-
    key_witnesses(Query, Search, Key, Witnesses),
    nonempty_t(Witnesses, Truth).

query_matters_t(Query, search(Initial, Leaves), Key, Truth) :-
    matters_t(Query, search(Initial, Leaves), Key, Truth).
query_matters_t(_, parts(DutySearch, FactorSearch), Key, Truth) :-
    read_list(step_factors, FactorKeys),
    memberd_t(Key, FactorKeys, IsFactor),
    part_matters_t(IsFactor, DutySearch, FactorSearch, Key, Truth).

part_matters_t(false, DutySearch, _, Key, Truth) :-
    matters_t(reportability, DutySearch, Key, Truth).
part_matters_t(true, _, FactorSearch, Key, Truth) :-
    matters_t(step_factors, FactorSearch, Key, Truth).

nonempty_t([], false).
nonempty_t([_|_], true).

either_t(true, _, true).
either_t(false, Truth, Truth).

unsettled_status(Query, Profile, Keys, Search, Status) :-
    findall(Key, absent_plain_key(Profile, Keys, Key), Absent),
    first_unbehind(Absent, Absent, Query, Search, Named),
    named_status(Named, Query, Profile, Keys, Search, Status).

absent_plain_key(Profile, Keys, Key) :-
    member(Key, Keys),
    key_kind(Key, Kind),
    dif(Kind, outside_fact),
    profile_lacks(Profile, Key).

first_unbehind([], _, _, _, none).
first_unbehind([Key|Keys], Absent, Query, Search, Named) :-
    key_witnesses(Query, Search, Key, Witnesses),
    candidate_choice(Witnesses, Key, Keys, Absent, Query, Search, Named).

candidate_choice([], _, Keys, Absent, Query, Search, Named) :-
    first_unbehind(Keys, Absent, Query, Search, Named).
candidate_choice([Witness|Witnesses], Key, Keys, Absent, Query, Search, Named) :-
    behind_any_t(Key, [Witness|Witnesses], Absent, Query, Search, Behind),
    unbehind_choice(Behind, Key, Keys, Absent, Query, Search, Named).

unbehind_choice(false, Key, _, _, _, _, some(Key)).
unbehind_choice(true, _, Keys, Absent, Query, Search, Named) :-
    first_unbehind(Keys, Absent, Query, Search, Named).

behind_any_t(_, _, [], _, _, false).
behind_any_t(Key, Witnesses, [Other|Others], Query, Search, Truth) :-
    behind_one_t(Key, Witnesses, Other, Query, Search, OneTruth),
    behind_rest_t(OneTruth, Key, Witnesses, Others, Query, Search, Truth).

behind_rest_t(true, _, _, _, _, _, true).
behind_rest_t(false, Key, Witnesses, Others, Query, Search, Truth) :-
    behind_any_t(Key, Witnesses, Others, Query, Search, Truth).

behind_one_t(Key, _, Key, _, _, false).
behind_one_t(Key, Witnesses, Other, Query, Search, Truth) :-
    dif(Key, Other),
    Search = search(Initial, _),
    values_union(Witnesses, Other, OtherValues),
    assignment_get(Initial, Other, OtherDomain),
    same_list_t(OtherValues, OtherDomain, KeyMattersForAllOther),
    partial_behind_t(KeyMattersForAllOther, Key, Other, Query, Search, Truth).

partial_behind_t(true, _, _, _, _, false).
partial_behind_t(false, Key, Other, Query, Search, Truth) :-
    key_witnesses(Query, Search, Other, OtherWitnesses),
    other_matters_whatever_t(OtherWitnesses, Key, Search, Truth).

other_matters_whatever_t([], _, _, false).
other_matters_whatever_t([Witness|Witnesses], Key, search(Initial, _), Truth) :-
    values_union([Witness|Witnesses], Key, KeyValues),
    assignment_get(Initial, Key, KeyDomain),
    same_list_t(KeyValues, KeyDomain, Truth).

values_union(Witnesses, Key, Values) :-
    findall(Value, witness_value(Witnesses, Key, Value), All),
    sort(All, Values).

witness_value(Witnesses, Key, Value) :-
    member(Shared, Witnesses),
    assignment_get(Shared, Key, Set),
    member(Value, Set).

same_list_t(Left, Right, true) :-
    Left == Right.
same_list_t(Left, Right, false) :-
    dif(Left, Right).

steps_ruled(Profile, Answer) :-
    read_list(reportability, DutyKeys),
    read_list(step_factors, FactorKeys),
    part_search(reportability, DutyKeys, Profile, DutySearch, DutyDistinct),
    part_search(step_factors, FactorKeys, Profile, FactorSearch, FactorDistinct),
    steps_settle(DutyDistinct, FactorDistinct, Profile, parts(DutySearch, FactorSearch), Answer).

part_search(Query, Keys, Profile, search(Initial, Leaves), Distinct) :-
    initial_assignment(Keys, Profile, Initial),
    findall(After - Outcome, outcome(Query, Initial, After, Outcome), Leaves),
    pairs_values(Leaves, Outcomes),
    sort(Outcomes, Distinct).

steps_settle([no_reporting_duty], _, _, _, final(no_reporting_duty)).
steps_settle([reportable], [Outcome], _, _, final(Outcome)).
steps_settle([reportable], [_, _|_], Profile, Parts, open(Status)) :-
    steps_unsettled(Profile, Parts, Status).
steps_settle([no_reporting_duty, reportable], _, Profile, Parts, open(Status)) :-
    steps_unsettled(Profile, Parts, Status).

steps_unsettled(Profile, Parts, Status) :-
    read_list(steps, Keys),
    steps_missing(Profile, Parts, Named),
    named_status(Named, steps, Profile, Keys, Parts, Status).

steps_missing(Profile, parts(DutySearch, FactorSearch), Named) :-
    read_list(reportability, DutyKeys),
    findall(Key, absent_plain_key(Profile, DutyKeys, Key), DutyAbsent),
    first_unbehind(DutyAbsent, DutyAbsent, reportability, DutySearch, DutyNamed),
    factor_missing(DutyNamed, Profile, DutyAbsent, DutySearch, FactorSearch, Named).

factor_missing(some(Key), _, _, _, _, some(Key)).
factor_missing(none, Profile, DutyAbsent, DutySearch, FactorSearch, Named) :-
    read_list(step_factors, FactorKeys),
    findall(Key, absent_plain_key(Profile, FactorKeys, Key), FactorAbsent),
    behind_duty_any_t(DutyAbsent, DutySearch, BehindDuty),
    first_factor_unbehind(FactorAbsent, FactorAbsent, BehindDuty, FactorSearch, Named).

first_factor_unbehind([], _, _, _, none).
first_factor_unbehind([Key|Keys], FactorAbsent, BehindDuty, FactorSearch, Named) :-
    key_witnesses(step_factors, FactorSearch, Key, Witnesses),
    factor_candidate(Witnesses, Key, Keys, FactorAbsent, BehindDuty, FactorSearch, Named).

factor_candidate([], _, Keys, FactorAbsent, BehindDuty, FactorSearch, Named) :-
    first_factor_unbehind(Keys, FactorAbsent, BehindDuty, FactorSearch, Named).
factor_candidate([Witness|Witnesses], Key, Keys, FactorAbsent, BehindDuty, FactorSearch, Named) :-
    behind_any_t(Key, [Witness|Witnesses], FactorAbsent, step_factors, FactorSearch, BehindFactor),
    either_t(BehindDuty, BehindFactor, Behind),
    factor_choice(Behind, Key, Keys, FactorAbsent, BehindDuty, FactorSearch, Named).

factor_choice(false, Key, _, _, _, _, some(Key)).
factor_choice(true, _, Keys, FactorAbsent, BehindDuty, FactorSearch, Named) :-
    first_factor_unbehind(Keys, FactorAbsent, BehindDuty, FactorSearch, Named).

behind_duty_any_t([], _, false).
behind_duty_any_t([Other|Others], DutySearch, Truth) :-
    behind_duty_t(Other, DutySearch, OneTruth),
    behind_duty_rest_t(OneTruth, Others, DutySearch, Truth).

behind_duty_rest_t(true, _, _, true).
behind_duty_rest_t(false, Others, DutySearch, Truth) :-
    behind_duty_any_t(Others, DutySearch, Truth).

behind_duty_t(Other, search(Initial, Leaves), Truth) :-
    reportable_values(Leaves, Other, Values),
    assignment_get(Initial, Other, Domain),
    same_list_t(Values, Domain, AllValues),
    duty_partial_t(AllValues, Other, search(Initial, Leaves), Truth).

duty_partial_t(true, _, _, false).
duty_partial_t(false, Other, DutySearch, Truth) :-
    matters_t(reportability, DutySearch, Other, Truth).

reportable_values(Leaves, Key, Values) :-
    findall(Value, reportable_value(Leaves, Key, Value), All),
    sort(All, Values).

reportable_value(Leaves, Key, Value) :-
    member(Assignment - reportable, Leaves),
    assignment_get(Assignment, Key, Set),
    member(Value, Set).

named_status(some(Key), _, _, _, _, indeterminate([Key])).
named_status(none, Query, Profile, Keys, Search, Status) :-
    article_31_t(Query, Profile, Keys, Search, Article31),
    after_article_31(Article31, Query, Profile, Keys, Search, Status).

after_article_31(true, Query, Profile, Keys, _, needs_legal_review(cross_reference_unresolved(cite(nl_cbw_31_1), cite(nl_cbw_31_equivalent_union_reporting_act_statement)), [resolution(cite(nl_cbw_31_equivalent_union_reporting_act_statement), not_attempted), inputs_relied_on(Pairs)])) :-
    implements(nl_cbw_31_1),
    relied_pairs(Query, Profile, Keys, Pairs).
after_article_31(false, Query, Profile, Keys, Search, Status) :-
    criteria_t(Query, Profile, Keys, Search, Criteria),
    after_criteria(Criteria, Query, Profile, Keys, Search, Status).

after_criteria(true, Query, Profile, Keys, _, needs_legal_review(cross_reference_unresolved(cite(nl_cbw_25_3), cite(nl_cbw_25_significance_criteria_statement)), [resolution(cite(nl_cbw_25_significance_criteria_statement), not_attempted), inputs_relied_on(Pairs)])) :-
    implements(nl_cbw_25_3),
    relied_pairs(Query, Profile, Keys, Pairs).
after_criteria(false, Query, Profile, Keys, Search, needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])) :-
    findall(Unsure, unsure_judgement(Profile, Keys, Unsure), UnsureKeys),
    first_mattering(UnsureKeys, Query, Search, Key),
    judgement_citation(Key, Citation),
    relied_pairs(Query, Profile, Keys, Pairs).

unsure_judgement(Profile, Keys, Key) :-
    member(Key, Keys),
    key_kind(Key, judgement),
    profile_has(Profile, Key),
    profile_get(Profile, Key, unsure).

first_mattering([Key|Rest], Query, Search, Found) :-
    query_matters_t(Query, Search, Key, Truth),
    mattering_choice(Truth, Key, Rest, Query, Search, Found).

mattering_choice(true, Key, _, _, _, Key).
mattering_choice(false, _, Rest, Query, Search, Found) :-
    first_mattering(Rest, Query, Search, Found).

fact_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
fact_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, attested(Value, _)),
    attested_state(Value, State).

attested_state(true, attested_true).
attested_state(false, attested_false).

article_31_t(Query, Profile, Keys, Search, Truth) :-
    memberd_t(equivalent_sector_specific_union_reporting_act, Keys, Listed),
    article_31_listed_t(Listed, Query, Profile, Search, Truth).

article_31_listed_t(false, _, _, _, false).
article_31_listed_t(true, Query, Profile, Search, Truth) :-
    fact_state(Profile, equivalent_sector_specific_union_reporting_act, State),
    article_31_state_t(State, Query, Search, Truth).

article_31_state_t(absent, Query, Search, Truth) :-
    query_matters_t(Query, Search, equivalent_sector_specific_union_reporting_act, Truth).
article_31_state_t(attested_true, _, _, false).
article_31_state_t(attested_false, _, _, false).

criteria_t(Query, Profile, Keys, Search, Truth) :-
    memberd_t(significance_criteria_not_pinned_apply, Keys, Listed),
    criteria_listed_t(Listed, Query, Profile, Search, Truth).

criteria_listed_t(false, _, _, _, false).
criteria_listed_t(true, Query, Profile, Search, Truth) :-
    fact_state(Profile, significance_criteria_not_pinned_apply, State),
    criteria_state_t(State, Query, Search, Truth).

criteria_state_t(absent, Query, Search, Truth) :-
    query_matters_t(Query, Search, significance_criteria_not_pinned_apply, Truth).
criteria_state_t(attested_true, Query, Search, Truth) :-
    query_matters_t(Query, Search, referral_way, Truth).
criteria_state_t(attested_false, _, _, false).

relied_pairs(Query, Profile, Keys, Pairs) :-
    query_pairs_prefix(Query, Prefix),
    findall(Key - Value, present_plain_key(Profile, Keys, Key, Value), Plain),
    findall(Key - Value, listed_outside_fact(Profile, Keys, Key, Value), Facts),
    append([Prefix, Plain, Facts], Pairs).

present_plain_key(Profile, Keys, Key, Value) :-
    member(Key, Keys),
    key_kind(Key, Kind),
    dif(Kind, outside_fact),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

listed_outside_fact(Profile, Keys, Key, Value) :-
    member(Key, Keys),
    key_kind(Key, outside_fact),
    fact_state(Profile, Key, State),
    pair_value(State, Value).

pair_value(absent, absent).
pair_value(attested_true, true).
pair_value(attested_false, false).

answer_basis(Query, Profile, Basis) :-
    read_list(Query, Keys),
    initial_assignment(Keys, Profile, Initial),
    findall(outside_fact(Key, Term), relied_outside_fact(Query, Profile, Keys, Initial, Key, Term), Basis).

relied_outside_fact(Query, Profile, Keys, Initial, Key, Term) :-
    member(Key, Keys),
    key_kind(Key, outside_fact),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Term),
    assignment_put(Initial, Key, [false, true], Widened),
    completion_outcomes(Query, Widened, [_, _|_]).

based_answer([], Profile, Query, Result, Basis, Citations) :-
    ruled(Query, Profile, Answer),
    based_projection(Answer, Query, Profile, Result, Basis, Citations).
based_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).

based_projection(final(Outcome), Query, Profile, Outcome, Basis, Citations) :-
    answer_basis(Query, Profile, Basis),
    query_citations(Query, Citations).
based_projection(open(Status), _, _, Status, [], []).

plain_answer([], Profile, Query, Result, Citations) :-
    ruled(Query, Profile, Answer),
    plain_projection(Answer, Query, Result, Citations).
plain_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).

plain_projection(final(Outcome), Query, Outcome, Citations) :-
    query_citations(Query, Citations).
plain_projection(open(Status), _, Status, []).

steps_answer([], Profile, Result, Citations) :-
    steps_ruled(Profile, Answer),
    plain_projection(Answer, steps, Result, Citations).
steps_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).

enumerated_argument_problems(Value, Allowed, Name, Problems) :-
    argument_in_t(Value, Allowed, Truth),
    argument_problems(Truth, Name, Problems).

argument_in_t(Value, _, false) :-
    var(Value).
argument_in_t(Value, Allowed, Truth) :-
    nonvar(Value),
    memberd_t(Value, Allowed, Truth).

argument_problems(true, _, []).
argument_problems(false, Name, [wrong_type(Name)]).

hours_problems(Hours, Problems) :-
    findall(valid, valid_hours(Hours), Found),
    nonempty_t(Found, Truth),
    argument_problems(Truth, hours_elapsed, Problems).

valid_hours(Hours) :-
    integer(Hours),
    Hours #>= 0.

date_problems(Value, Name, Problems) :-
    findall(valid, valid_date(Value), Found),
    nonempty_t(Found, Truth),
    argument_problems(Truth, Name, Problems).

valid_date(Value) :-
    nonvar(Value),
    Value = date(Year, Month, Day),
    integer(Year),
    integer(Month),
    integer(Day),
    Year #>= 1,
    Year #< 10000,
    Month #>= 1,
    Month #< 13,
    month_days(Year, Month, LastDay),
    Day #>= 1,
    Day #=< LastDay.

calendar_month(1, 31).
calendar_month(2, february).
calendar_month(3, 31).
calendar_month(4, 30).
calendar_month(5, 31).
calendar_month(6, 30).
calendar_month(7, 31).
calendar_month(8, 31).
calendar_month(9, 30).
calendar_month(10, 31).
calendar_month(11, 30).
calendar_month(12, 31).

month_days(Year, Month, Days) :-
    calendar_month(Month, Length),
    length_in_year(Length, Year, Days).

length_in_year(Length, _, Length) :-
    integer(Length).
length_in_year(february, Year, Days) :-
    leap_year_t(Year, Leap),
    february_days(Leap, Days).

february_days(true, 29).
february_days(false, 28).

leap_year_t(Year, true) :-
    Year mod 400 #= 0.
leap_year_t(Year, false) :-
    Year mod 400 #\= 0,
    Year mod 100 #= 0.
leap_year_t(Year, true) :-
    Year mod 100 #\= 0,
    Year mod 4 #= 0.
leap_year_t(Year, false) :-
    Year mod 4 #\= 0.

period_end_result(date(Year, Month, Day), Result) :-
    implements(nl_cbw_29_1),
    MonthIndex #= Year * 12 + Month - 1 + 1,
    EndYear #= MonthIndex // 12,
    EndMonth #= MonthIndex mod 12 + 1,
    representable_end(EndYear, EndMonth, Day, Result).

representable_end(EndYear, _, _, no_representable_end) :-
    implements(nl_cbw_29_1),
    EndYear #> 9999.
representable_end(EndYear, EndMonth, Day, ends(date(EndYear, EndMonth, EndDay))) :-
    implements(nl_cbw_29_1),
    EndYear #< 10000,
    month_days(EndYear, EndMonth, LastDay),
    EndDay #= min(Day, LastDay).

deadline_result(no_representable_end, _, no_representable_end) :-
    implements(nl_cbw_29_1).
deadline_result(ends(EndDate), ActionDate, Result) :-
    implements(nl_cbw_29_1),
    date_number(EndDate, EndNumber),
    date_number(ActionDate, ActionNumber),
    met_result(ActionNumber, EndNumber, Result).

met_result(ActionNumber, EndNumber, met) :-
    implements(nl_cbw_29_1),
    ActionNumber #=< EndNumber.
met_result(ActionNumber, EndNumber, not_met) :-
    implements(nl_cbw_29_1),
    ActionNumber #> EndNumber.

date_number(date(Year, Month, Day), Number) :-
    Number #= Year * 10000 + Month * 100 + Day.

step_content(early_warning, items([item(suspected_unlawful_or_malicious_cause, always, cite(nl_cbw_26_2_a)), item(possible_cross_border_impact, always, cite(nl_cbw_26_2_b)), item(contact_details_of_responsible_officer, always, cite(nl_cbw_26_2_c)), item(presumed_start_time_of_incident, always, cite(nl_cbesluit_24_a)), item(nature_and_noticeable_effects_of_incident, where_possible, cite(nl_cbesluit_24_b)), item(forecast_of_recovery_time, where_possible, cite(nl_cbesluit_24_c)), item(measures_to_limit_effects_or_prevent_recurrence, where_possible, cite(nl_cbesluit_24_d))]), [cite(nl_cbw_26_2), cite(nl_cbw_26_2_a), cite(nl_cbw_26_2_b), cite(nl_cbw_26_2_c), cite(nl_cbesluit_24), cite(nl_cbesluit_24_a), cite(nl_cbesluit_24_b), cite(nl_cbesluit_24_c), cite(nl_cbesluit_24_d)]) :-
    implements(nl_cbw_26_2).
step_content(incident_notification, items([item(update_of_early_warning_information, if_applicable, cite(nl_cbw_27_1_a)), item(initial_assessment_with_severity_and_impact, if_applicable, cite(nl_cbw_27_1_b)), item(indicators_of_compromise, if_applicable_and_available, cite(nl_cbw_27_1_c)), item(available_information_on_cross_border_impact, always, cite(nl_cbw_27_1_d))]), [cite(nl_cbw_27_1), cite(nl_cbw_27_1_a), cite(nl_cbw_27_1_b), cite(nl_cbw_27_1_c), cite(nl_cbw_27_1_d), cite(nl_cbw_27_2)]) :-
    implements(nl_cbw_27_1).
step_content(interim_report, items([item(relevant_updates_of_the_situation, always, cite(nl_cbw_28))]), [cite(nl_cbw_28)]) :-
    implements(nl_cbw_28).
step_content(final_report, items([item(detailed_description_with_severity_and_impact, always, cite(nl_cbw_29_1_a)), item(type_of_threat_or_root_cause, always, cite(nl_cbw_29_1_b)), item(mitigation_measures_applied_and_ongoing, always, cite(nl_cbw_29_1_c)), item(cross_border_impact, where_relevant, cite(nl_cbw_29_1_d))]), [cite(nl_cbw_29_1), cite(nl_cbw_29_1_a), cite(nl_cbw_29_1_b), cite(nl_cbw_29_1_c), cite(nl_cbw_29_1_d)]) :-
    implements(nl_cbw_29_1).
step_content(progress_report, items([item(detailed_description_with_severity_and_impact, always, cite(nl_cbw_29_1_a)), item(type_of_threat_or_root_cause, always, cite(nl_cbw_29_1_b)), item(mitigation_measures_applied_and_ongoing, always, cite(nl_cbw_29_1_c)), item(cross_border_impact, where_relevant, cite(nl_cbw_29_1_d))]), [cite(nl_cbw_29_1), cite(nl_cbw_29_1_a), cite(nl_cbw_29_1_b), cite(nl_cbw_29_1_c), cite(nl_cbw_29_1_d), cite(nl_cbw_29_2)]) :-
    implements(nl_cbw_29_2).
step_content(final_report_after_handling, items([item(detailed_description_with_severity_and_impact, always, cite(nl_cbw_29_1_a)), item(type_of_threat_or_root_cause, always, cite(nl_cbw_29_1_b)), item(mitigation_measures_applied_and_ongoing, always, cite(nl_cbw_29_1_c)), item(cross_border_impact, where_relevant, cite(nl_cbw_29_1_d))]), [cite(nl_cbw_29_1), cite(nl_cbw_29_1_a), cite(nl_cbw_29_1_b), cite(nl_cbw_29_1_c), cite(nl_cbw_29_1_d), cite(nl_cbw_29_2)]) :-
    implements(nl_cbw_29_2).

incident_significance(Profile, Result, Basis, Citations) :-
    cbw_incident_reporting_input_problems(Profile, Problems),
    based_answer(Problems, Profile, significance, Result, Basis, Citations).

incident_reporting_duty(Profile, Result, Basis, Citations) :-
    cbw_incident_reporting_input_problems(Profile, Problems),
    based_answer(Problems, Profile, duty, Result, Basis, Citations).

incident_reporting_steps(Profile, Result, Citations) :-
    cbw_incident_reporting_input_problems(Profile, Problems),
    steps_answer(Problems, Profile, Result, Citations).

recipient_incident_information_duty(Profile, Result, Basis, Citations) :-
    cbw_incident_reporting_input_problems(Profile, Problems),
    based_answer(Problems, Profile, recipient_incident, Result, Basis, Citations).

recipient_threat_information_duty(Profile, Result, Basis, Citations) :-
    cbw_incident_reporting_input_problems(Profile, Problems),
    based_answer(Problems, Profile, recipient_threat, Result, Basis, Citations).

reporting_step_timeliness(Profile, TimedStep, HoursElapsed, Result, Citations) :-
    cbw_incident_reporting_input_problems(Profile, ProfileProblems),
    enumerated_argument_problems(TimedStep, [early_warning, incident_notification], timed_step, StepProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append([ProfileProblems, StepProblems, HoursProblems], Problems),
    plain_answer(Problems, Profile, timeliness(TimedStep, HoursElapsed), Result, Citations).

voluntary_report_possible(Profile, Subject, Result, Citations) :-
    cbw_incident_reporting_input_problems(Profile, ProfileProblems),
    enumerated_argument_problems(Subject, [significant_incident, incident, near_incident, cyber_threat], subject, SubjectProblems),
    append(ProfileProblems, SubjectProblems, Problems),
    plain_answer(Problems, Profile, voluntary(Subject), Result, Citations).

report_content(Profile, ReportStep, Result, Citations) :-
    cbw_incident_reporting_input_problems(Profile, ProfileProblems),
    enumerated_argument_problems(ReportStep, [early_warning, incident_notification, interim_report, final_report, progress_report, final_report_after_handling], report_step, StepProblems),
    append(ProfileProblems, StepProblems, Problems),
    content_answer(Problems, ReportStep, Result, Citations).

content_answer([], ReportStep, Items, Citations) :-
    step_content(ReportStep, Items, Citations).
content_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).

report_period_end(Profile, MonthStep, StartDate, Result, Citations) :-
    cbw_incident_reporting_input_problems(Profile, ProfileProblems),
    enumerated_argument_problems(MonthStep, [final_report, progress_report, final_report_after_handling], month_step, StepProblems),
    date_problems(StartDate, start_date, StartProblems),
    append([ProfileProblems, StepProblems, StartProblems], Problems),
    period_answer(Problems, MonthStep, StartDate, Result, Citations).

period_answer([], MonthStep, StartDate, Result, Citations) :-
    period_end_result(StartDate, Result),
    month_step_citations(MonthStep, Citations).
period_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).

report_deadline_met(Profile, MonthStep, StartDate, ActionDate, Result, Citations) :-
    cbw_incident_reporting_input_problems(Profile, ProfileProblems),
    enumerated_argument_problems(MonthStep, [final_report, progress_report, final_report_after_handling], month_step, StepProblems),
    date_problems(StartDate, start_date, StartProblems),
    date_problems(ActionDate, action_date, ActionProblems),
    append([ProfileProblems, StepProblems, StartProblems, ActionProblems], Problems),
    deadline_answer(Problems, MonthStep, StartDate, ActionDate, Result, Citations).

deadline_answer([], MonthStep, StartDate, ActionDate, Result, Citations) :-
    period_end_result(StartDate, End),
    deadline_result(End, ActionDate, Result),
    month_step_citations(MonthStep, Citations).
deadline_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).

cbw_incident_reporting_status_values([report_required, report_not_required, facts_missing, referred_to_lawyer, input_rejected]).

decide_cbw_incident_reporting(Profile, Verdict) :-
    incident_reporting_duty(Profile, Result, _, Citations),
    duty_verdict(Result, Citations, Verdict).

duty_verdict(reportable, Citations, cbw_incident_reporting_verdict(report_required, Citations)).
duty_verdict(not_reportable(_), Citations, cbw_incident_reporting_verdict(report_not_required, Citations)).
duty_verdict(indeterminate(_), _, cbw_incident_reporting_verdict(facts_missing, [])).
duty_verdict(needs_legal_review(_, _), _, cbw_incident_reporting_verdict(referred_to_lawyer, [])).
duty_verdict(input_problems(_), _, cbw_incident_reporting_verdict(input_rejected, [])).

cbw_incident_reporting_status(Profile, Status) :-
    decide_cbw_incident_reporting(Profile, cbw_incident_reporting_verdict(Status, _)).

cbw_incident_reporting_checklist(Profile, [item(duty_to_report, Result, cite(nl_cbw_25_1))]) :-
    incident_reporting_duty(Profile, Result, _, _).

cbw_incident_reporting_decision_resolvable(Profile) :-
    decide_cbw_incident_reporting(Profile, _).

complete_duty_profile([attribute(entity_class, essential_entity), attribute(within_dutch_scope_under_article_4, true), attribute(public_body_excluded_by_article_5, false), attribute(root_name_server, false), attribute(excluded_from_regulation_2022_2554_by_article_2_4, false), attribute(exempted_by_ministerial_decision_under_article_32, false), attribute(acts_as_open_trust_service_provider, false), attribute(event_is_incident, true), attribute(severe_operational_disruption_or_financial_loss, true), attribute(considerable_damage_to_other_entities, false), attribute(equivalent_sector_specific_union_reporting_act, attested(false, attestation(host, moment, statement, none))), attribute(significance_criteria_not_pinned_apply, attested(false, attestation(host, moment, statement, none)))]).

test(a_complete_profile_is_reportable_with_both_facts_in_basis) :-
    complete_duty_profile(Profile),
    incident_reporting_duty(Profile, reportable, Basis, _),
    Basis = [outside_fact(equivalent_sector_specific_union_reporting_act, _), outside_fact(significance_criteria_not_pinned_apply, _)].
test(a_complete_profile_gives_one_answer) :-
    complete_duty_profile(Profile),
    findall(Result, incident_reporting_duty(Profile, Result, _, _), Results),
    length(Results, 1).
test(the_empty_profile_asks_for_the_class) :-
    incident_reporting_duty([], indeterminate([entity_class]), [], []).
test(the_empty_profile_steps_ask_for_the_class) :-
    incident_reporting_steps([], indeterminate([entity_class]), []).
test(an_unread_unsure_judgement_steps_ask_for_the_class) :-
    findall(Result, incident_reporting_steps([attribute(incident_may_adversely_affect_service_provision, unsure)], Result, _), Results),
    Results == [indeterminate([entity_class])].
test(a_reportable_incident_steps_ask_for_the_wbni_notification) :-
    complete_duty_profile(Profile),
    incident_reporting_steps(Profile, indeterminate([wbni_notification_made_before_article_106]), []).
test(neither_class_has_no_reporting_steps) :-
    incident_reporting_steps([attribute(entity_class, neither)], no_reporting_duty, _).
test(neither_class_is_not_in_class_with_empty_basis) :-
    incident_reporting_duty([attribute(entity_class, neither)], not_reportable(not_in_class), [], _).
test(a_near_miss_is_not_significant) :-
    incident_significance([attribute(event_is_incident, false)], not_significant, [], _).
test(unsure_point_a_is_referred) :-
    incident_significance([attribute(event_is_incident, true), attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(considerable_damage_to_other_entities, false), attribute(significance_criteria_not_pinned_apply, attested(false, attestation(host, moment, statement, none)))], needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(nl_cbw_25_2_a)), [inputs_relied_on(_)]), [], []).
test(the_steps_of_a_reportable_incident) :-
    complete_duty_profile(Profile),
    append(Profile, [attribute(wbni_notification_made_before_article_106, false), attribute(provides_trust_service, false), attribute(interim_report_requested, false), attribute(incident_ongoing_when_final_report_due, false)], StepsProfile),
    incident_reporting_steps(StepsProfile, steps([step_due(early_warning, hours_after_awareness(24), [csirt, competent_authority], cite(nl_cbw_26_1)), step_due(incident_notification, hours_after_awareness(72), [csirt, competent_authority], cite(nl_cbw_27_1)), step_due(final_report, months_after_notification(1), [csirt, competent_authority], cite(nl_cbw_29_1))]), _).
test(an_unsure_trust_service_effect_is_referred_in_the_steps) :-
    complete_duty_profile(Profile),
    append(Profile, [attribute(wbni_notification_made_before_article_106, false), attribute(provides_trust_service, true), attribute(incident_affects_trust_service_provision, unsure), attribute(interim_report_requested, false), attribute(incident_ongoing_when_final_report_due, false)], StepsProfile),
    incident_reporting_steps(StepsProfile, needs_legal_review(open_textured(incident_affects_trust_service_provision, cite(nl_cbw_27_2)), [inputs_relied_on(_)]), []).
test(an_early_warning_after_25_hours_is_late) :-
    reporting_step_timeliness([], early_warning, 25, late(hour_limit), [cite(nl_cbw_26_1)]).
test(an_early_warning_within_the_hours_needs_the_judgement) :-
    reporting_step_timeliness([], early_warning, 10, indeterminate([early_warning_without_delay_or_not_possible_earlier]), []).
test(a_notification_after_30_hours_asks_about_the_trust_service) :-
    reporting_step_timeliness([], incident_notification, 30, indeterminate([provides_trust_service]), []).
test(the_month_ends_on_the_last_day_of_february) :-
    report_period_end([], final_report, date(2027, 1, 31), ends(date(2027, 2, 28)), [cite(nl_cbw_29_1)]).
test(the_month_ends_on_a_leap_day) :-
    report_period_end([], final_report, date(2028, 1, 31), ends(date(2028, 2, 29)), _).
test(december_9999_has_no_end) :-
    report_period_end([], final_report, date(9999, 12, 5), no_representable_end, _).
test(the_end_day_is_met) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 15), met, _).
test(the_day_after_is_not_met) :-
    report_deadline_met([], final_report, date(2027, 3, 15), date(2027, 4, 16), not_met, _).
test(a_false_leap_day_is_not_a_date) :-
    report_period_end([], final_report, date(2027, 2, 29), input_problems([wrong_type(start_date)]), []).
test(anyone_may_notify_a_significant_incident) :-
    voluntary_report_possible([], significant_incident, possible([any_csirt]), _).
test(an_incident_needs_the_class) :-
    voluntary_report_possible([], incident, indeterminate([entity_class]), []).
test(an_essential_entity_may_notify_its_own_csirt) :-
    voluntary_report_possible([attribute(entity_class, essential_entity)], near_incident, possible([its_own_csirt, any_csirt]), _).
test(the_interim_report_content) :-
    report_content([], interim_report, items([item(relevant_updates_of_the_situation, always, cite(nl_cbw_28))]), [cite(nl_cbw_28)]).
test(a_bad_profile_is_rejected_first) :-
    report_content(nonsense, bogus, input_problems([wrong_type(profile), wrong_type(report_step)]), []).
test(a_threat_with_no_class_has_no_duty) :-
    recipient_threat_information_duty([attribute(entity_class, neither)], no_duty, [], _).
test(the_facade_maps_not_in_class) :-
    cbw_incident_reporting_status([attribute(entity_class, neither)], report_not_required).
test(a_ground_constructor_recognises_a_ground) :-
    not_reportable(excluded_article_7).
test(a_late_constructor_recognises_the_hour_limit) :-
    late(hour_limit).

test(neither_class_is_not_reportable, fail) :-
    incident_reporting_duty([attribute(entity_class, neither)], reportable, _, _).
test(a_ground_constructor_refuses_a_non_ground, fail) :-
    not_reportable(reportable).
test(a_late_constructor_refuses_on_time, fail) :-
    late(on_time).
