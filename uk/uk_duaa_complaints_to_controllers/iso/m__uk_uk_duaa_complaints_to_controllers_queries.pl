% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_queries, [uk_duaa_complaints_to_controllers_profile_keys/1, uk_duaa_complaints_to_controllers_what_if/4, not_a_controller/0, duty_met/0, duty_not_met/0, complaint_received_before_19_june_2026/0, not_a_complaint_under_section_164a/0, acknowledged_within_period/0, acknowledged_after_period/0, acknowledgement_period_running/0, acknowledgement_period_expired/0, is_a_controller/0, steps_taken_to_facilitate_complaints/0, complaint_received_under_section_164a/0, enquiries_made_to_extent_appropriate/0, complainant_informed_about_progress/0, appropriate_response_steps_taken_without_undue_delay/0, complainant_informed_of_outcome_without_undue_delay/0, not_acknowledged/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [uk_duaa_complaints_to_controllers_status/2]).

not_a_controller.

duty_met.

duty_not_met.

complaint_received_before_19_june_2026.

not_a_complaint_under_section_164a.

acknowledged_within_period.

acknowledged_after_period.

acknowledgement_period_running.

acknowledgement_period_expired.

is_a_controller.

steps_taken_to_facilitate_complaints.

complaint_received_under_section_164a.

enquiries_made_to_extent_appropriate.

complainant_informed_about_progress.

appropriate_response_steps_taken_without_undue_delay.

complainant_informed_of_outcome_without_undue_delay.

not_acknowledged.

unsure.

deferred_amending_provision(cite(uk_duaa_2025_s_103_1)).
deferred_amending_provision(cite(uk_duaa_2025_s_103_2)).
deferred_amending_provision(cite(uk_duaa_2025_s_103_3)).
deferred_amending_provision(cite(uk_duaa_2025_s_103_4)).
deferred_amending_provision(cite(uk_duaa_2025_s_103_5)).
deferred_amending_provision(cite(uk_duaa_2025_s_103_6)).
deferred_amending_provision(cite(uk_duaa_2025_s_103_7)).

uk_duaa_complaints_to_controllers_profile_keys([is_a_controller, steps_taken_to_facilitate_complaints, complaint_received_under_section_164a, enquiries_made_to_extent_appropriate, complainant_informed_about_progress, appropriate_response_steps_taken_without_undue_delay, complainant_informed_of_outcome_without_undue_delay]).

uk_duaa_complaints_to_controllers_what_if(Question, OverriddenKey, NewValue, NewStatus) :-
    question_override(Question, OverriddenKey, NewValue, Hypothesis),
    uk_duaa_complaints_to_controllers_status(Hypothesis, NewStatus).

question_override(Question, OverriddenKey, NewValue, Hypothesis) :-
    uk_duaa_complaints_to_controllers_profile_keys(ProfileKeys),
    memberd_t(OverriddenKey, ProfileKeys, IsProfileKey),
    override_by_kind(IsProfileKey, Question, OverriddenKey, NewValue, Hypothesis).

override_by_kind(true, Question, OverriddenKey, NewValue, Hypothesis) :-
    question_profile(Question, Profile, NewProfile, Hypothesis),
    profile_with_attribute(Profile, OverriddenKey, NewValue, NewProfile).
override_by_kind(false, Question, OverriddenKey, NewValue, Hypothesis) :-
    argument_override(Question, OverriddenKey, NewValue, Hypothesis).

question_profile(facilitation(Profile), Profile, NewProfile, facilitation(NewProfile)).
question_profile(acknowledgement(Profile, Receipt, Acknowledgement, Assessed), Profile, NewProfile, acknowledgement(NewProfile, Receipt, Acknowledgement, Assessed)).
question_profile(response_steps(Profile, Receipt), Profile, NewProfile, response_steps(NewProfile, Receipt)).
question_profile(outcome_information(Profile, Receipt), Profile, NewProfile, outcome_information(NewProfile, Receipt)).

argument_override(acknowledgement(Profile, _, Acknowledgement, Assessed), receipt_date, NewValue, acknowledgement(Profile, NewValue, Acknowledgement, Assessed)).
argument_override(acknowledgement(Profile, Receipt, _, Assessed), acknowledgement, NewValue, acknowledgement(Profile, Receipt, NewValue, Assessed)).
argument_override(acknowledgement(Profile, Receipt, Acknowledgement, _), assessment_date, NewValue, acknowledgement(Profile, Receipt, Acknowledgement, NewValue)).
argument_override(response_steps(Profile, _), receipt_date, NewValue, response_steps(Profile, NewValue)).
argument_override(outcome_information(Profile, _), receipt_date, NewValue, outcome_information(Profile, NewValue)).

profile_with_attribute(Profile, OverriddenKey, NewValue, NewProfile) :-
    profile_without_key(Profile, OverriddenKey, Kept),
    append(Kept, [attribute(OverriddenKey, NewValue)], NewProfile).

profile_without_key([], _, []).
profile_without_key([Element|Elements], OverriddenKey, Kept) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == OverriddenKey,
    profile_without_key(Elements, OverriddenKey, Kept).
profile_without_key([Element|Elements], OverriddenKey, [Element|Kept]) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== OverriddenKey,
    profile_without_key(Elements, OverriddenKey, Kept).
profile_without_key([Element|Elements], OverriddenKey, [Element|Kept]) :-
    nonvar(Element),
    Element \= attribute(_, _),
    profile_without_key(Elements, OverriddenKey, Kept).

test(what_if_turns_a_failed_facilitation_into_a_met_one) :-
    uk_duaa_complaints_to_controllers_what_if(facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, false)]), steps_taken_to_facilitate_complaints, true, duty_met).
test(what_if_the_failed_facilitation_is_not_met_as_given) :-
    uk_duaa_complaints_to_controllers_status(facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, false)]), duty_not_met).
test(what_if_moves_the_acknowledgement_into_the_period) :-
    uk_duaa_complaints_to_controllers_what_if(acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 19), date(2026, 7, 20)), acknowledgement, date(2026, 7, 18), acknowledged_within_period).
test(what_if_replaces_the_receipt_date) :-
    uk_duaa_complaints_to_controllers_what_if(response_steps([attribute(complaint_received_under_section_164a, false)], date(2026, 7, 1)), receipt_date, date(2026, 6, 18), complaint_received_before_19_june_2026).
test(what_if_gives_exactly_one_answer) :-
    findall(Status, uk_duaa_complaints_to_controllers_what_if(outcome_information([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, true)], date(2026, 7, 1)), complainant_informed_of_outcome_without_undue_delay, false, Status), Statuses),
    Statuses == [duty_not_met].
test(the_root_atoms_are_served) :-
    not_a_controller,
    duty_met,
    acknowledgement_period_expired,
    not_acknowledged,
    unsure.
test(the_deferred_amending_provisions_are_seven) :-
    findall(Citation, deferred_amending_provision(Citation), Citations),
    length(Citations, 7).

test(what_if_a_date_argument_the_question_lacks_has_no_answer, fail) :-
    uk_duaa_complaints_to_controllers_what_if(facilitation([]), receipt_date, date(2026, 7, 1), _).
