% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_handler_duties_answer_shape, [duty_status/4, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_handler_duties_pipl_handler_duties, [decide_pipl_handler_duties/2]).

answer_shape(2).

duty_status(A1, A2, A3, A4) :-
    m__cn_pipl_handler_duties_pipl_handler_duties : duty_status(A1, A2, Value, Citations0),
    answer_shape_wrap(duty_status/4, Value, Citations0, A3, A4).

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

answer_shape_class(duty_status/4, required, 0, duty).
answer_shape_class(duty_status/4, required_in_advance, 0, duty).
answer_shape_class(duty_status/4, required_immediately, 0, duty).
answer_shape_class(duty_status/4, required_for_at_least_three_years, 0, duty).
answer_shape_class(duty_status/4, notice_may_be_omitted, 0, no_duty).
answer_shape_class(duty_status/4, not_required, 0, no_duty).
answer_shape_class(duty_status/4, not_in_force, 0, no_text).
answer_shape_class(duty_status/4, pinned_text_not_applicable, 0, no_text).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
