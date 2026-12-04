% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_answer_shape, [pdpl_transfer_route_available/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [decide_uae_pdpl_cross_border_transfer/2]).

answer_shape(2).

pdpl_transfer_route_available(A1, A2, A3) :-
    m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer : pdpl_transfer_route_available(A1, Value, Citations0),
    answer_shape_wrap(pdpl_transfer_route_available/3, Value, Citations0, A2, A3).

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

answer_shape_class(pdpl_transfer_route_available/3, routes_open, 1, permitted).
answer_shape_class(pdpl_transfer_route_available/3, none_open, 0, not_permitted).
answer_shape_class(pdpl_transfer_route_available/3, not_in_force, 0, no_text).

answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_permitted, Value, not_permitted(Value)).
answer_shape_relabel(permitted, Value, permitted(Value)).
