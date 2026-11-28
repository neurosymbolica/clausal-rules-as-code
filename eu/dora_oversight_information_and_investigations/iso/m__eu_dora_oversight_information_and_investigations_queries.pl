% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_queries, [dora_oversight_information_and_investigations_profile_keys/1, dora_oversight_information_and_investigations_what_if/4, provider_designated_as_critical/0, oversight_activity/0, exercise_location/0, oversight_objectives_not_attainable_in_union/0, third_country_premises_serve_union_financial_entities/0, lead_overseer_deems_third_country_inspection_necessary/0, third_country_inspection_directly_related_to_union_services/0, provider_consents_to_third_country_inspection/0, third_country_authority_notified_and_not_objecting/0, oversight_act/0, act_refers_to_article_37_as_legal_basis/0, act_states_purpose/0, act_specifies_information_required/0, act_sets_time_limit/0, act_informs_no_obligation_to_provide_information/0, act_specifies_subject_matter_and_purpose/0, act_fixes_inspection_start_date/0, act_indicates_periodic_penalty_payments/0, act_indicates_right_of_appeal_and_court_review/0, act_indicates_legal_remedies_and_court_review/0, simple_request_for_information_received/0, voluntary_reply_given/0, decision_to_supply_information_received/0, investigation_decision_received/0, on_site_inspection_decision_received/0, information_time_limit_last_day/0, information_supply/0, information_supplied_on/0, on_site_inspection_planned/0, notice_impossible_due_to_emergency_or_crisis/0, notice_would_make_inspection_ineffective/0, provider_opposes_ordered_inspection/0, recommendations_adopted/0, investigation_or_inspection_completed_on/0, assessment_date/0, information_request/0, general_investigation/0, inspection/0, union/0, third_country/0, simple_information_request/0, information_decision/0, investigation_authorisation/0, investigation_decision/0, inspection_authorisation/0, inspection_decision/0, complete/0, incomplete/0, not_supplied/0, not_designated_as_critical/0, third_country_powers_not_available/0, content_complete/0, no_duty_under_articles_37_to_39/0, information_supplied_within_time_limit/0, information_incomplete/0, information_not_supplied_within_time_limit/0, no_lead_overseer_duty_to_provider/0, request_information_by_simple_request/0, require_information_by_decision/0, examine_records/0, take_certified_copies_or_extracts/0, summon_representatives_for_explanations/0, interview_consenting_persons/0, request_telephone_and_data_traffic_records/0, conduct_on_site_inspections/0, conduct_off_site_inspections/0, enter_business_premises/0, seal_premises_books_or_records/0, refer_to_article_37_as_legal_basis/0, state_purpose/0, specify_information_required/0, set_time_limit/0, inform_no_obligation_to_provide_information/0, specify_subject_matter_and_purpose/0, fix_inspection_start_date/0, indicate_periodic_penalty_payments/0, indicate_right_of_appeal_and_court_review/0, indicate_legal_remedies_and_court_review/0, provide_no_incorrect_or_misleading_information/0, supply_requested_information/0, submit_to_investigation/0, submit_to_on_site_inspection/0, give_reasonable_notice_of_on_site_inspection/0, inform_of_consequences_of_opposition/0, communicate_recommendations_immediately/0, powers/1, content_lacking/1, required/1, time_limit_running/1, lead_overseer_duties/1, recommendation_period_running/1, recommendation_period_ended/1, recommendation_period_not_started/1, date/3, indeterminate/1, input_problems/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [dora_oversight_information_and_investigations_status/2]).

dora_oversight_information_and_investigations_profile_keys([provider_designated_as_critical, oversight_activity, exercise_location, oversight_objectives_not_attainable_in_union, third_country_premises_serve_union_financial_entities, lead_overseer_deems_third_country_inspection_necessary, third_country_inspection_directly_related_to_union_services, provider_consents_to_third_country_inspection, third_country_authority_notified_and_not_objecting, oversight_act, act_refers_to_article_37_as_legal_basis, act_states_purpose, act_specifies_information_required, act_sets_time_limit, act_informs_no_obligation_to_provide_information, act_specifies_subject_matter_and_purpose, act_fixes_inspection_start_date, act_indicates_periodic_penalty_payments, act_indicates_right_of_appeal_and_court_review, act_indicates_legal_remedies_and_court_review, simple_request_for_information_received, voluntary_reply_given, decision_to_supply_information_received, investigation_decision_received, on_site_inspection_decision_received, information_time_limit_last_day, information_supply, information_supplied_on, on_site_inspection_planned, notice_impossible_due_to_emergency_or_crisis, notice_would_make_inspection_ineffective, provider_opposes_ordered_inspection, recommendations_adopted, investigation_or_inspection_completed_on, assessment_date]).

dora_oversight_information_and_investigations_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    attribute_overridden(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_oversight_information_and_investigations_status(Hypothesis, NewStatus).

attribute_overridden([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
attribute_overridden([attribute(ElementKey, ElementValue)|Remaining], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Replaced]) :-
    ElementKey \== OverriddenKey,
    attribute_overridden(Remaining, OverriddenKey, NewValue, Replaced).
attribute_overridden([attribute(ElementKey, _)|Remaining], OverriddenKey, NewValue, Replaced) :-
    ElementKey == OverriddenKey,
    attribute_overridden(Remaining, OverriddenKey, NewValue, Replaced).

provider_designated_as_critical.

oversight_activity.

exercise_location.

oversight_objectives_not_attainable_in_union.

third_country_premises_serve_union_financial_entities.

lead_overseer_deems_third_country_inspection_necessary.

third_country_inspection_directly_related_to_union_services.

provider_consents_to_third_country_inspection.

third_country_authority_notified_and_not_objecting.

oversight_act.

act_refers_to_article_37_as_legal_basis.

act_states_purpose.

act_specifies_information_required.

act_sets_time_limit.

act_informs_no_obligation_to_provide_information.

act_specifies_subject_matter_and_purpose.

act_fixes_inspection_start_date.

act_indicates_periodic_penalty_payments.

act_indicates_right_of_appeal_and_court_review.

act_indicates_legal_remedies_and_court_review.

simple_request_for_information_received.

voluntary_reply_given.

decision_to_supply_information_received.

investigation_decision_received.

on_site_inspection_decision_received.

information_time_limit_last_day.

information_supply.

information_supplied_on.

on_site_inspection_planned.

notice_impossible_due_to_emergency_or_crisis.

notice_would_make_inspection_ineffective.

provider_opposes_ordered_inspection.

recommendations_adopted.

investigation_or_inspection_completed_on.

assessment_date.

information_request.

general_investigation.

inspection.

union.

third_country.

simple_information_request.

information_decision.

investigation_authorisation.

investigation_decision.

inspection_authorisation.

inspection_decision.

complete.

incomplete.

not_supplied.

not_designated_as_critical.

third_country_powers_not_available.

content_complete.

no_duty_under_articles_37_to_39.

information_supplied_within_time_limit.

information_incomplete.

information_not_supplied_within_time_limit.

no_lead_overseer_duty_to_provider.

request_information_by_simple_request.

require_information_by_decision.

examine_records.

take_certified_copies_or_extracts.

summon_representatives_for_explanations.

interview_consenting_persons.

request_telephone_and_data_traffic_records.

conduct_on_site_inspections.

conduct_off_site_inspections.

enter_business_premises.

seal_premises_books_or_records.

refer_to_article_37_as_legal_basis.

state_purpose.

specify_information_required.

set_time_limit.

inform_no_obligation_to_provide_information.

specify_subject_matter_and_purpose.

fix_inspection_start_date.

indicate_periodic_penalty_payments.

indicate_right_of_appeal_and_court_review.

indicate_legal_remedies_and_court_review.

provide_no_incorrect_or_misleading_information.

supply_requested_information.

submit_to_investigation.

submit_to_on_site_inspection.

give_reasonable_notice_of_on_site_inspection.

inform_of_consequences_of_opposition.

communicate_recommendations_immediately.

powers(Powers) :-
    clausal_is_list(Powers).

content_lacking(Elements) :-
    clausal_is_list(Elements).

required(Duties) :-
    clausal_is_list(Duties).

time_limit_running(LastDay) :-
    nonvar(LastDay).

lead_overseer_duties(Duties) :-
    clausal_is_list(Duties).

recommendation_period_running(LastDay) :-
    nonvar(LastDay).

recommendation_period_ended(LastDay) :-
    nonvar(LastDay).

recommendation_period_not_started(LastDay) :-
    nonvar(LastDay).

date(Year, Month, Day) :-
    integer(Year),
    integer(Month),
    integer(Day).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

input_problems(Problems) :-
    clausal_is_list(Problems).

consent_withheld_profile([attribute(provider_designated_as_critical, true), attribute(oversight_activity, inspection), attribute(exercise_location, third_country), attribute(oversight_objectives_not_attainable_in_union, true), attribute(third_country_premises_serve_union_financial_entities, true), attribute(lead_overseer_deems_third_country_inspection_necessary, true), attribute(third_country_inspection_directly_related_to_union_services, true), attribute(provider_consents_to_third_country_inspection, false), attribute(third_country_authority_notified_and_not_objecting, true)]).

test(the_withheld_consent_makes_the_powers_unavailable) :-
    consent_withheld_profile(Profile),
    dora_oversight_information_and_investigations_status(Profile, oversight_powers_unavailable).
test(what_if_consent_is_given_makes_the_powers_available) :-
    consent_withheld_profile(Profile),
    dora_oversight_information_and_investigations_what_if(Profile, provider_consents_to_third_country_inspection, true, oversight_powers_available).
test(what_if_gives_exactly_one_solution) :-
    consent_withheld_profile(Profile),
    findall(NewStatus, dora_oversight_information_and_investigations_what_if(Profile, provider_designated_as_critical, false, NewStatus), Statuses),
    Statuses == [provider_not_designated].
test(what_if_adds_an_absent_key) :-
    dora_oversight_information_and_investigations_what_if([], provider_designated_as_critical, false, provider_not_designated).
test(the_profile_keys_are_thirty_five) :-
    dora_oversight_information_and_investigations_profile_keys(ProfileKeys),
    length(ProfileKeys, 35).
test(the_input_check_is_re_exported) :-
    dora_oversight_information_and_investigations_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_root_atoms_are_declared) :-
    not_designated_as_critical,
    third_country_powers_not_available,
    assessment_date,
    seal_premises_books_or_records,
    communicate_recommendations_immediately.
test(the_constructors_are_declared) :-
    powers([examine_records]),
    content_lacking([state_purpose]),
    indeterminate([oversight_act]),
    input_problems([unknown_key(colour)]).

test(what_if_consent_is_given_is_not_unavailable, fail) :-
    consent_withheld_profile(Profile),
    dora_oversight_information_and_investigations_what_if(Profile, provider_consents_to_third_country_inspection, true, oversight_powers_unavailable).
