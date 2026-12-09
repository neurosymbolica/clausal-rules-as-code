% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_answer_shape, [state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [decide_pipl_state_organs/2]).

answer_shape(2).

state_organ_rules_apply(A1, A2, A3) :-
    m__cn_pipl_state_organs_pipl_state_organs : state_organ_rules_apply(A1, Value, Citations0),
    answer_shape_wrap(state_organ_rules_apply/3, Value, Citations0, A2, A3).

statutory_bounds(A1, A2, A3) :-
    m__cn_pipl_state_organs_pipl_state_organs : statutory_bounds(A1, Value, Citations0),
    answer_shape_wrap(statutory_bounds/3, Value, Citations0, A2, A3).

notice_duty(A1, A2, A3) :-
    m__cn_pipl_state_organs_pipl_state_organs : notice_duty(A1, Value, Citations0),
    answer_shape_wrap(notice_duty/3, Value, Citations0, A2, A3).

storage_and_provision_abroad(A1, A2, A3) :-
    m__cn_pipl_state_organs_pipl_state_organs : storage_and_provision_abroad(A1, Value, Citations0),
    answer_shape_wrap(storage_and_provision_abroad/3, Value, Citations0, A2, A3).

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

answer_shape_class(state_organ_rules_apply/3, applies_to_state_organ, 0, in_scope).
answer_shape_class(state_organ_rules_apply/3, applies_to_authorised_organisation, 0, in_scope).
answer_shape_class(state_organ_rules_apply/3, section_not_applicable, 0, out_of_scope).
answer_shape_class(state_organ_rules_apply/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(statutory_bounds/3, within_article_34, 0, met).
answer_shape_class(statutory_bounds/3, outside_article_34, 0, not_met).
answer_shape_class(statutory_bounds/3, section_not_applicable, 0, out_of_scope).
answer_shape_class(statutory_bounds/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(notice_duty/3, notice_owed, 0, duty).
answer_shape_class(notice_duty/3, notice_not_owed, 0, no_duty).
answer_shape_class(notice_duty/3, section_not_applicable, 0, out_of_scope).
answer_shape_class(notice_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(storage_and_provision_abroad/3, store_within_china, 0, duty).
answer_shape_class(storage_and_provision_abroad/3, provision_abroad_not_permitted, 0, not_permitted).
answer_shape_class(storage_and_provision_abroad/3, security_assessment_required, 0, duty).
answer_shape_class(storage_and_provision_abroad/3, provision_abroad_after_security_assessment, 0, permitted).
answer_shape_class(storage_and_provision_abroad/3, section_not_applicable, 0, out_of_scope).
answer_shape_class(storage_and_provision_abroad/3, pinned_text_not_applicable, 0, no_text).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(in_scope, Value, in_scope(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
answer_shape_relabel(not_permitted, Value, not_permitted(Value)).
answer_shape_relabel(out_of_scope, Value, out_of_scope(Value)).
answer_shape_relabel(permitted, Value, permitted(Value)).
