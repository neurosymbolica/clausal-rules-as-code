% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_answer_shape, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [decide_uae_pdpl_breach_notification/2]).

answer_shape(2).

pdpl_breach_notifications_due(A1, A2, A3) :-
    m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification : pdpl_breach_notifications_due(A1, Value, Citations0),
    answer_shape_wrap(pdpl_breach_notifications_due/3, Value, Citations0, A2, A3).

pdpl_breach_notice_content(A1, A2, A3) :-
    m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification : pdpl_breach_notice_content(A1, Value, Citations0),
    answer_shape_wrap(pdpl_breach_notice_content/3, Value, Citations0, A2, A3).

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

answer_shape_class(pdpl_breach_notifications_due/3, none_required, 0, no_duty).
answer_shape_class(pdpl_breach_notifications_due/3, notices_due, 1, duty).
answer_shape_class(pdpl_breach_notice_content/3, complete, 0, met).
answer_shape_class(pdpl_breach_notice_content/3, missing_item, 1, not_met).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
