% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4, no_notification_required/1, notify_supervisory_authority/1, notify_controller/1, document_breach/1, communicate_to_data_subject/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, requirements_not_met/1, information_to_follow_in_phases/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1, contradictory_inputs/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [citation/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2]).

je_data_protection_law_2018_art_20_breach_notification_profile_keys([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

je_data_protection_law_2018_art_20_breach_notification_what_if(request(Profile, HoursElapsed), OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    breach_notification_verdict_status(request(Hypothesis, HoursElapsed), NewStatus).

override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([attribute(ElementKey, _)|Elements], Key, Value, [attribute(Key, Value)|Others]) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Others).
override_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Others]) :-
    ElementKey \== Key,
    override_attribute(Elements, Key, Value, Others).

drop_attribute([], _, []).
drop_attribute([attribute(ElementKey, _)|Elements], Key, Others) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Others).
drop_attribute([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Others]) :-
    ElementKey \== Key,
    drop_attribute(Elements, Key, Others).

cited(cite(CitationKey)) :-
    citation(CitationKey, _).

profile_key(Key) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(Keys),
    member(Key, Keys).

notification_item_atoms([nature_of_breach, categories_and_approximate_numbers, contact_point, likely_consequences, measures_taken_or_proposed, mitigation_measures]).

all_item_atoms([nature_of_breach, categories_and_approximate_numbers, contact_point, likely_consequences, measures_taken_or_proposed, mitigation_measures, without_undue_delay, nature_of_breach_in_clear_and_plain_language]).

items_within([], _).
items_within([Item|Items], Allowed) :-
    member(Item, Allowed),
    items_within(Items, Allowed).

no_notification_required(Citation) :-
    cited(Citation).

notify_supervisory_authority(Citation) :-
    cited(Citation).

notify_controller(Citation) :-
    cited(Citation).

document_breach(Citation) :-
    cited(Citation).

communicate_to_data_subject(Citation) :-
    cited(Citation).

no_communication_required(Citation) :-
    cited(Citation).

public_communication_or_similar_measure(Citation) :-
    cited(Citation).

notification_requirement_not_met(Requirement) :-
    member(Requirement, [in_writing, without_undue_delay, reasons_for_delay]).

requirements_not_met([Item|Items]) :-
    all_item_atoms(Allowed),
    items_within([Item|Items], Allowed).

information_to_follow_in_phases([Item|Items]) :-
    notification_item_atoms(Allowed),
    items_within([Item|Items], Allowed).

indeterminate([Key]) :-
    profile_key(Key).

needs_legal_review(open_textured(Key, Citation), Context) :-
    open_textured(Key, Citation),
    clausal_is_list(Context).

open_textured(Key, Citation) :-
    profile_key(Key),
    cited(Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    atom(Clause),
    clausal_is_list(Citations).

input_problems([_Problem|Problems]) :-
    clausal_is_list(Problems).

wrong_type(profile).
wrong_type(hours_elapsed).
wrong_type(Key) :-
    profile_key(Key).

duplicate_key(Key) :-
    profile_key(Key).

contradictory_inputs(Keys) :-
    member(Keys, [[breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk], [delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay]]).

test(the_schema_has_twenty_six_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(Keys),
    length(Keys, 26).
test(the_input_check_is_reexported) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, unsure)], Problems),
    Problems == [wrong_type(party_role)].
test(the_override_replaces_a_present_key) :-
    override_attribute([attribute(party_role, controller), attribute(notification_made_in_writing, false)], notification_made_in_writing, true, Profile),
    Profile == [attribute(party_role, controller), attribute(notification_made_in_writing, true)].
test(the_override_appends_an_absent_key) :-
    override_attribute([attribute(party_role, controller)], notification_made_in_writing, true, Profile),
    Profile == [attribute(party_role, controller), attribute(notification_made_in_writing, true)].
test(the_baseline_before_the_what_if) :-
    breach_notification_verdict_status(request([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, false), attribute(notification_made_without_undue_delay, true)], 10), Status),
    Status == notification_requirement_not_met(in_writing).
test(what_if_the_notification_was_in_writing) :-
    je_data_protection_law_2018_art_20_breach_notification_what_if(request([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, false), attribute(notification_made_without_undue_delay, true)], 10), notification_made_in_writing, true, Status),
    Status == eligible.
test(what_if_the_breach_was_unlikely_to_result_in_risk) :-
    je_data_protection_law_2018_art_20_breach_notification_what_if(request([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, false), attribute(notification_made_without_undue_delay, true)], 10), breach_unlikely_to_result_in_risk, true, Status),
    Status == ineligible.
test(constructors_accept_answer_terms) :-
    document_breach(cite(je_dp_law_2018_art_20_p_5)),
    notify_controller(cite(je_dp_law_2018_art_22_p_1_g)),
    notification_requirement_not_met(in_writing),
    requirements_not_met([nature_of_breach, mitigation_measures]),
    information_to_follow_in_phases([contact_point]),
    indeterminate([party_role]),
    needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    wrong_type(hours_elapsed),
    duplicate_key(party_role),
    contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay]).

test(a_bare_citation_key_is_no_duty_term, fail) :-
    document_breach(je_dp_law_2018_art_20_p_5).
test(a_communication_item_cannot_follow_in_phases, fail) :-
    information_to_follow_in_phases([without_undue_delay]).
