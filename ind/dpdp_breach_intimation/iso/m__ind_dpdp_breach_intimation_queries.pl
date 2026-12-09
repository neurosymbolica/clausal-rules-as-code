% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_queries, [dpdp_breach_intimation_profile_keys/1, dpdp_breach_intimation_what_if/4, required/0, required_manner_not_prescribed/0, not_required/0, not_in_force/0, required_report_within_seventy_two_hours/0, required_report_within_longer_period_allowed/0, indeterminate/1, needs_legal_review/2, provenance/2, content_item/2, input_problems/1, unknown_key/1, duplicate_key/1, section_8_6_in_force_when_aware/0, became_aware_date/0, acts_as_data_fiduciary/0, is_personal_data_breach/0, board_allowed_longer_period/0, data_principal/0, board_initial/0, board_report/0, breach_description_nature_extent_timing/0, likely_consequences_for_data_principal/0, mitigation_measures_implemented_or_being_implemented/0, safety_measures_data_principal_may_take/0, business_contact_for_queries/0, breach_description_nature_extent_timing_location_likely_impact/0, updated_detailed_description/0, facts_events_circumstances_and_reasons/0, mitigation_measures_implemented_or_proposed/0, findings_on_person_who_caused_breach/0, remedial_measures_to_prevent_recurrence/0, report_on_data_principal_intimations/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2]).
:- use_module(m__ind_dpdp_breach_intimation_citations, [citation/2]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2, dpdp_breach_intimation_status/2]).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    nonvar(Reason),
    clausal_is_list(Context).

content_item(Name, Citation) :-
    atom(Name),
    nonvar(Citation).

input_problems(Problems) :-
    clausal_is_list(Problems).

unknown_key(Key) :-
    nonvar(Key).

duplicate_key(Key) :-
    atom(Key).

dpdp_breach_intimation_profile_keys([section_8_6_in_force_when_aware, became_aware_date, acts_as_data_fiduciary, is_personal_data_breach, board_allowed_longer_period]).

required.

required_manner_not_prescribed.

not_required.

not_in_force.

required_report_within_seventy_two_hours.

required_report_within_longer_period_allowed.

section_8_6_in_force_when_aware.

became_aware_date.

acts_as_data_fiduciary.

is_personal_data_breach.

board_allowed_longer_period.

data_principal.

board_initial.

board_report.

breach_description_nature_extent_timing.

likely_consequences_for_data_principal.

mitigation_measures_implemented_or_being_implemented.

safety_measures_data_principal_may_take.

business_contact_for_queries.

breach_description_nature_extent_timing_location_likely_impact.

updated_detailed_description.

facts_events_circumstances_and_reasons.

mitigation_measures_implemented_or_proposed.

findings_on_person_who_caused_breach.

remedial_measures_to_prevent_recurrence.

report_on_data_principal_intimations.

unsure.

provenance(Key, Unit) :-
    var(Unit),
    nonvar(Key),
    citation(Key, [label - _, ref - Unit|_]).
provenance(Key, Unit) :-
    var(Unit),
    var(Key).
provenance(_Key, Unit) :-
    nonvar(Unit).

dpdp_breach_intimation_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dpdp_breach_intimation_input_problems(Profile, Problems),
    what_if_for(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_for([wrong_type(profile)], _, _, _, input_problems([wrong_type(profile)])).
what_if_for(Problems, Profile, OverriddenKey, NewValue, NewStatus) :-
    dif(Problems, [wrong_type(profile)]),
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    dpdp_breach_intimation_status(Hypothesis, NewStatus).

attribute_override([], Key, Value, [attribute(Key, Value)]).
attribute_override([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|NewElements]) :-
    dif(ElementKey, Key),
    attribute_override(Elements, Key, Value, NewElements).
attribute_override([attribute(ElementKey, _)|Elements], Key, Value, NewElements) :-
    ElementKey == Key,
    attribute_override(Elements, Key, Value, NewElements).

test(profile_keys_in_contract_order) :-
    dpdp_breach_intimation_profile_keys(Keys),
    length(Keys, 5).
test(provenance_constructor_builds_one_pair) :-
    findall(Key - Unit, provenance(Key, Unit), Answers),
    length(Answers, 1).
test(provenance_constructor_accepts_a_ground_pair) :-
    provenance(in_dpdp_rules_2025_r_7_2_b, 'in-dpdp-rules-2025-meity-pdf#r7_2_b').
test(provenance_gives_the_pinned_unit_once) :-
    findall(Unit, provenance(in_dpdp_act_2023_s_8_6, Unit), Units),
    Units == ['in-dpdp-act-2023-meity-pdf#s8_6'].
test(indeterminate_constructor_holds_for_a_key_list) :-
    indeterminate([became_aware_date]).
test(content_item_constructor_holds_for_an_item) :-
    content_item(business_contact_for_queries, cite(in_dpdp_rules_2025_r_7_1_e)).
test(what_if_moves_the_awareness_into_rule_seven) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 5, 12)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true), attribute(board_allowed_longer_period, false)],
    findall(Status, dpdp_breach_intimation_what_if(Profile, became_aware_date, date(2027, 5, 13), Status), Statuses),
    Statuses == [intimation_required].
test(what_if_unchanged_awareness_stays_manner_not_prescribed) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 5, 12)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true), attribute(board_allowed_longer_period, false)],
    findall(Status, dpdp_breach_intimation_what_if(Profile, became_aware_date, date(2027, 5, 12), Status), Statuses),
    Statuses == [intimation_required_manner_not_prescribed].
test(what_if_adds_an_absent_key) :-
    Profile = [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 6, 1)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true)],
    dpdp_breach_intimation_what_if(Profile, board_allowed_longer_period, true, Status),
    Status == intimation_required.
test(what_if_on_a_non_list_reports_the_profile) :-
    findall(Status, dpdp_breach_intimation_what_if(nonsense, acts_as_data_fiduciary, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(profile)])].
test(contract_query_is_re_exported) :-
    board_report_period_end(date(2027, 12, 30), date(2028, 1, 2)).
test(contents_query_is_re_exported) :-
    findall(Items, intimation_contents(board_initial, Items), Answers),
    Answers == [[content_item(breach_description_nature_extent_timing_location_likely_impact, cite(in_dpdp_rules_2025_r_7_2_a))]].

test(provenance_of_an_unrecorded_key_has_no_unit, fail) :-
    provenance(in_dpdp_act_2023_s_8, _).
test(indeterminate_constructor_refuses_an_atom, fail) :-
    indeterminate(became_aware_date).
