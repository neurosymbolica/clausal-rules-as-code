% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2, uk_pecr_breach_notification_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2]).

uk_pecr_breach_notification_subject(not_a_provider).
uk_pecr_breach_notification_subject(provider_with_no_breach).
uk_pecr_breach_notification_subject(breach_confirmed_at_10_hours).
uk_pecr_breach_notification_subject(in_time_unduly_delayed).
uk_pecr_breach_notification_subject(in_time_at_72_hours).
uk_pecr_breach_notification_subject(late_at_73_hours_without_reasons).
uk_pecr_breach_notification_subject(late_with_justified_reasons).
uk_pecr_breach_notification_subject(late_with_unjustified_reasons).
uk_pecr_breach_notification_subject(commission_required_individual_notification).
uk_pecr_breach_notification_subject(no_adverse_effect_commission_only).
uk_pecr_breach_notification_subject(adverse_effect_without_protection).
uk_pecr_breach_notification_subject(adverse_effect_with_demonstrated_protection).
uk_pecr_breach_notification_subject(authority_notification_missing_consequences).
uk_pecr_breach_notification_subject(subscriber_notification_missing_contact_point).
uk_pecr_breach_notification_subject(contradictory_reasons_pair).
uk_pecr_breach_notification_subject(duplicate_breach_key).
uk_pecr_breach_notification_subject(missing_provider).
uk_pecr_breach_notification_subject(unsure_breach).
uk_pecr_breach_notification_subject(negative_hours).

uk_pecr_breach_notification_profile_for(not_a_provider, case([attribute(breach_provider_of_public_electronic_communications_service, false)], 10)).
uk_pecr_breach_notification_profile_for(provider_with_no_breach, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, false)], 10)).
uk_pecr_breach_notification_profile_for(breach_confirmed_at_10_hours, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true)], 10)).
uk_pecr_breach_notification_profile_for(in_time_unduly_delayed, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, false)], 10)).
uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false), attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], 72)).
uk_pecr_breach_notification_profile_for(late_at_73_hours_without_reasons, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false), attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], 73)).
uk_pecr_breach_notification_profile_for(late_with_justified_reasons, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 80)).
uk_pecr_breach_notification_profile_for(late_with_unjustified_reasons, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 80)).
uk_pecr_breach_notification_profile_for(commission_required_individual_notification, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, true), attribute(notification_made_without_undue_delay, true)], 24)).
uk_pecr_breach_notification_profile_for(no_adverse_effect_commission_only, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, false), attribute(notification_made_without_undue_delay, true)], 24)).
uk_pecr_breach_notification_profile_for(adverse_effect_without_protection, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, false), attribute(notification_made_without_undue_delay, true)], 24)).
uk_pecr_breach_notification_profile_for(adverse_effect_with_demonstrated_protection, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true), attribute(notification_made_without_undue_delay, true)], 24)).
uk_pecr_breach_notification_profile_for(authority_notification_missing_consequences, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false), attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, false), attribute(notification_describes_measures_taken_or_proposed, true), attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], 72)).
uk_pecr_breach_notification_profile_for(subscriber_notification_missing_contact_point, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false), attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, false), attribute(communication_recommends_mitigation_measures, true)], 72)).
uk_pecr_breach_notification_profile_for(contradictory_reasons_pair, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, false), attribute(delay_justified_by_reasons, true)], 80)).
uk_pecr_breach_notification_profile_for(duplicate_breach_key, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, true)], 10)).
uk_pecr_breach_notification_profile_for(missing_provider, case([], 10)).
uk_pecr_breach_notification_profile_for(unsure_breach, case([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, unsure), attribute(notification_made_without_undue_delay, true)], 10)).
uk_pecr_breach_notification_profile_for(negative_hours, case([], -1)).

uk_pecr_breach_notification_assess(Subject, Result) :-
    uk_pecr_breach_notification_profile_for(Subject, Case),
    decide_uk_pecr_breach_notification(Case, Result).
