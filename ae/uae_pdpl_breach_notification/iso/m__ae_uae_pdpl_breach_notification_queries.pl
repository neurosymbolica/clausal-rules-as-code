% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_queries, [uae_pdpl_breach_notification_profile_keys/1, uae_pdpl_breach_notification_what_if/4, none_required/0, processor_notifies_controller/0, controller_notifies_bureau/0, controller_notifies_data_subject/0, complete/0, item_a_nature_of_breach/0, item_b_data_protection_officer_details/0, item_c_effects_of_breach/0, item_d_corrective_measures/0, item_e_documents_of_violation_and_corrective_actions/0, item_f_other_bureau_requirements/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [uae_pdpl_breach_notification_status/2]).

uae_pdpl_breach_notification_profile_keys([actor_aware_of_breach, breach_or_violation_of_personal_data, actor_role, breach_would_prejudice_privacy_confidentiality_and_security_of_data, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, notice_describes_nature_form_causes_approximate_number_and_records, data_protection_officer_appointed, notice_gives_data_protection_officer_details, notice_gives_potential_and_expected_effects, notice_gives_corrective_measures_taken_or_suggested, notice_attaches_documents_of_violation_and_corrective_actions, notice_meets_other_bureau_requirements]).

uae_pdpl_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    uae_pdpl_breach_notification_input_problems(Profile, Problems),
    what_if_on(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_on([wrong_type(profile)], Profile, _, _, NewStatus) :-
    uae_pdpl_breach_notification_status(Profile, NewStatus).
what_if_on(Problems, Profile, OverriddenKey, NewValue, NewStatus) :-
    dif(Problems, [wrong_type(profile)]),
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    uae_pdpl_breach_notification_status(Hypothesis, NewStatus).

override_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
override_attribute([attribute(ElementKey, _)|Elements], OverriddenKey, NewValue, Hypothesis) :-
    ElementKey == OverriddenKey,
    override_attribute(Elements, OverriddenKey, NewValue, Hypothesis).
override_attribute([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== OverriddenKey,
    override_attribute(Elements, OverriddenKey, NewValue, Hypothesis).

none_required.

processor_notifies_controller.

controller_notifies_bureau.

controller_notifies_data_subject.

complete.

item_a_nature_of_breach.

item_b_data_protection_officer_details.

item_c_effects_of_breach.

item_d_corrective_measures.

item_e_documents_of_violation_and_corrective_actions.

item_f_other_bureau_requirements.
