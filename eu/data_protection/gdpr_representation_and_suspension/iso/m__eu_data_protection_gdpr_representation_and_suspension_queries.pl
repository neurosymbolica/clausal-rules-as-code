% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_queries, [gdpr_representation_and_suspension_profile_keys/1, gdpr_representation_and_suspension_what_if/4, may_act_on_mandate/0, may_not_act_on_mandate/0, may_act_without_mandate/0, may_not_act_without_mandate/0, contact_duty_applies/0, contact_duty_does_not_apply/0, may_suspend_proceedings/0, suspension_not_available/0, may_decline_jurisdiction/0, declining_jurisdiction_not_available/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_kernel, [gdpr_representation_and_suspension_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [gdpr_representation_and_suspension_status/2]).

gdpr_representation_and_suspension_profile_keys([body_is_not_for_profit, body_properly_constituted_under_member_state_law, body_statutory_objectives_in_public_interest, body_active_in_protection_of_data_subjects_rights_and_freedoms, data_subject_mandated_the_body, member_state_law_provides_for_mandated_compensation_claims, member_state_law_provides_for_the_action_without_mandate, body_considers_data_subject_rights_infringed_by_processing, court_is_competent_court, court_has_information_on_proceedings_pending_in_another_member_state, other_proceedings_pending_in_court_of_another_member_state, other_proceedings_concern_same_controller_or_processor, other_proceedings_concern_same_subject_matter, court_is_court_first_seized, other_proceedings_pending_at_first_instance, party_applied_for_court_to_decline_jurisdiction, court_first_seized_has_jurisdiction_over_the_actions, law_of_court_first_seized_permits_consolidation]).

gdpr_representation_and_suspension_what_if(Request, OverriddenKey, NewValue, NewStatus) :-
    request_profile(Request, Profile, Hypothesis, NewProfile),
    replace_attribute(Profile, OverriddenKey, NewValue, NewProfile),
    gdpr_representation_and_suspension_status(Hypothesis, NewStatus).

request_profile(mandated_representation(Profile, Action), Profile, mandated_representation(NewProfile, Action), NewProfile).
request_profile(representation_without_mandate(Profile, Action), Profile, representation_without_mandate(NewProfile, Action), NewProfile).
request_profile(court_contact_duty(Profile), Profile, court_contact_duty(NewProfile), NewProfile).
request_profile(court_suspension_option(Profile), Profile, court_suspension_option(NewProfile), NewProfile).
request_profile(court_declining_jurisdiction_option(Profile), Profile, court_declining_jurisdiction_option(NewProfile), NewProfile).

replace_attribute(Profile, Key, Value, NewProfile) :-
    drop_attribute(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], NewProfile).

drop_attribute([], _, []).
drop_attribute([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    drop_attribute(Elements, Key, Kept).
drop_attribute([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Kept).

may_act_on_mandate.

may_not_act_on_mandate.

may_act_without_mandate.

may_not_act_without_mandate.

contact_duty_applies.

contact_duty_does_not_apply.

may_suspend_proceedings.

suspension_not_available.

may_decline_jurisdiction.

declining_jurisdiction_not_available.
