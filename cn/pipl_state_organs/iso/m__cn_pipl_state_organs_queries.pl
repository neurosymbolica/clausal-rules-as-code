% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_queries, [pipl_state_organs_profile_keys/1, pipl_state_organs_what_if/4, pipl_state_organs_coverage_checklist/2, pipl_state_organs_eligibility/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2, eval_requirements/4, decide_labeled/3]).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_citations, [implements/1]).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [pipl_state_organs_status/2]).

pipl_state_organs_profile_keys([pinned_text_in_force_on_reference_day, handler_category, processing_for_statutory_duties, within_statutory_authority_and_procedure, within_necessary_scope_and_limit, article_18_1_case, notice_would_hinder_statutory_duties, provision_abroad_intended, provision_abroad_truly_necessary, security_assessment_conducted]).

pipl_state_organs_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    exclude(attribute_named(OverriddenKey), Profile, OtherElements),
    append(OtherElements, [attribute(OverriddenKey, NewValue)], Hypothesis),
    pipl_state_organs_status(Hypothesis, NewStatus).

attribute_named(Key, Element) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.

pipl_state_organs_coverage_checklist(Profile, Checklist) :-
    pipl_state_organs_input_problems(Profile, Problems),
    coverage_checklist_checked(Problems, Profile, Checklist).

coverage_checklist_checked([Problem|Problems], _, [item(profile_well_formed, unknown([Problem|Problems]), cite(cn_pipl_art_33_p1))]).
coverage_checklist_checked([], Profile, [item(profile_well_formed, met, cite(cn_pipl_art_33_p1))|Items]) :-
    eval_requirements([pinned_text_in_force, body_category_within_section, processing_purpose_within_section], Profile, coverage_requirement, Items).

key_state(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
key_state(Profile, KeyName, Value) :-
    profile_get(Profile, KeyName, Value).

coverage_requirement(pinned_text_in_force, Profile, Status, cite(cn_pipl_art_33_p1)) :-
    implements(cn_pipl_art_33_p1),
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    text_item_status(TextState, Status).
coverage_requirement(body_category_within_section, Profile, Status, cite(cn_pipl_art_33_p1)) :-
    implements(cn_pipl_art_33_p1),
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    key_state(Profile, handler_category, HandlerState),
    body_item_status(TextState, HandlerState, Status).
coverage_requirement(processing_purpose_within_section, Profile, Status, cite(cn_pipl_art_37_p1)) :-
    implements(cn_pipl_art_37_p1),
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    key_state(Profile, handler_category, HandlerState),
    key_state(Profile, processing_for_statutory_duties, DutiesState),
    purpose_item_status(TextState, HandlerState, DutiesState, Status).

text_item_status(true, met) :-
    implements(cn_pipl_art_33_p1).
text_item_status(false, unmet(pinned_text_not_applicable)) :-
    implements(cn_pipl_art_33_p1).
text_item_status(absent, unknown([pinned_text_in_force_on_reference_day])) :-
    implements(cn_pipl_art_33_p1).

body_item_status(absent, _, unknown([pinned_text_in_force_on_reference_day])) :-
    implements(cn_pipl_art_33_p1).
body_item_status(false, _, unmet(pinned_text_not_applicable)) :-
    implements(cn_pipl_art_33_p1).
body_item_status(true, absent, unknown([handler_category])) :-
    implements(cn_pipl_art_33_p1).
body_item_status(true, state_organ, met) :-
    implements(cn_pipl_art_33_p1).
body_item_status(true, authorised_public_affairs_organisation, met) :-
    implements(cn_pipl_art_37_p1).
body_item_status(true, other_handler, unmet(section_not_applicable)) :-
    implements(cn_pipl_art_33_p1).

purpose_item_status(absent, _, _, unknown([pinned_text_in_force_on_reference_day])) :-
    implements(cn_pipl_art_33_p1).
purpose_item_status(false, _, _, unmet(pinned_text_not_applicable)) :-
    implements(cn_pipl_art_33_p1).
purpose_item_status(true, absent, _, unknown([handler_category])) :-
    implements(cn_pipl_art_33_p1).
purpose_item_status(true, state_organ, _, met) :-
    implements(cn_pipl_art_33_p1).
purpose_item_status(true, other_handler, _, unmet(section_not_applicable)) :-
    implements(cn_pipl_art_33_p1).
purpose_item_status(true, authorised_public_affairs_organisation, true, met) :-
    implements(cn_pipl_art_37_p1).
purpose_item_status(true, authorised_public_affairs_organisation, false, unmet(section_not_applicable)) :-
    implements(cn_pipl_art_37_p1).
purpose_item_status(true, authorised_public_affairs_organisation, absent, unknown([processing_for_statutory_duties])) :-
    implements(cn_pipl_art_37_p1).

pipl_state_organs_eligibility(Profile, Decision) :-
    pipl_state_organs_coverage_checklist(Profile, Checklist),
    decide_labeled(Checklist, labels(section_reaches_body, reach_undetermined, section_does_not_reach_body), Decision).
