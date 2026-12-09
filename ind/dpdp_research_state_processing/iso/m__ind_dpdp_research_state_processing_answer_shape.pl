% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_research_state_processing_answer_shape, [research_exemption/3, state_processing_standards/3, state_processing_disapplied_provisions/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_research_state_processing_dpdp_research_state_processing, [decide_dpdp_research_state_processing/2]).

answer_shape(2).

research_exemption(A1, A2, A3) :-
    m__ind_dpdp_research_state_processing_dpdp_research_state_processing : research_exemption(A1, Value, Citations0),
    answer_shape_wrap(research_exemption/3, Value, Citations0, A2, A3).

state_processing_standards(A1, A2, A3) :-
    m__ind_dpdp_research_state_processing_dpdp_research_state_processing : state_processing_standards(A1, Value, Citations0),
    answer_shape_wrap(state_processing_standards/3, Value, Citations0, A2, A3).

state_processing_disapplied_provisions(A1, A2, A3) :-
    m__ind_dpdp_research_state_processing_dpdp_research_state_processing : state_processing_disapplied_provisions(A1, Value, Citations0),
    answer_shape_wrap(state_processing_disapplied_provisions/3, Value, Citations0, A2, A3).

answer_shape_wrap(Query, Value, Citations0, Result, Citations) :-
    findall(Kind, answer_shape_kind(Query, Value, Kind), Kinds),
    answer_shape_apply(Kinds, Query, Value, Citations0, Result, Citations).

answer_shape_kind(_, Value, status) :-
    nonvar(Value),
    functor(Value, Name, Arity),
    answer_shape_status(Name, Arity).
answer_shape_kind(Query, Value, class(Class)) :-
    nonvar(Value),
    functor(Value, Name, Arity),
    answer_shape_class(Query, Name, Arity, Class).

answer_shape_apply([status], _, Value, Citations, Value, Citations).
answer_shape_apply([class(Class)], _, Value, Citations0, Wrapped, because(Wrapped, Citations0, [])) :-
    answer_shape_relabel(Class, Value, Wrapped).
answer_shape_apply([], Query, Value, _, _, _) :-
    throw(error(domain_error(answer_shape_2_value, Value), Query)).
answer_shape_apply([_, _|_], Query, Value, _, _, _) :-
    throw(error(domain_error(answer_shape_2_one_kind, Value), Query)).

answer_shape_status(indeterminate, 1).
answer_shape_status(needs_legal_review, 2).
answer_shape_status(input_problems, 1).

answer_shape_class(research_exemption/3, exempt_from_act, 0, out_of_scope).
answer_shape_class(research_exemption/3, not_exempt, 0, in_scope).
answer_shape_class(research_exemption/3, not_in_force, 0, no_text).
answer_shape_class(state_processing_standards/3, follows_second_schedule, 0, met).
answer_shape_class(state_processing_standards/3, does_not_follow_second_schedule, 0, not_met).
answer_shape_class(state_processing_standards/3, not_applicable, 0, out_of_scope).
answer_shape_class(state_processing_standards/3, not_in_force, 0, no_text).
answer_shape_class(state_processing_disapplied_provisions/3, sections_8_7_12_2_and_12_3_do_not_apply, 0, no_duty).
answer_shape_class(state_processing_disapplied_provisions/3, sections_8_7_and_12_3_do_not_apply, 0, no_duty).
answer_shape_class(state_processing_disapplied_provisions/3, not_applicable, 0, out_of_scope).
answer_shape_class(state_processing_disapplied_provisions/3, not_in_force, 0, no_text).

answer_shape_relabel(in_scope, Value, in_scope(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
answer_shape_relabel(out_of_scope, Value, out_of_scope(Value)).
