% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_notice_consent_answer_shape, [consent_ground/3, legitimate_use_ground/3, consent_notice/3, withdrawal_effect/3, consent_manager_status/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_notice_consent_dpdp_notice_consent, [provision_lists/2]).

answer_shape(2).

consent_ground(A1, A2, A3) :-
    m__ind_dpdp_notice_consent_dpdp_notice_consent : consent_ground(A1, Value, Citations0),
    answer_shape_wrap(consent_ground/3, Value, Citations0, A2, A3).

legitimate_use_ground(A1, A2, A3) :-
    m__ind_dpdp_notice_consent_dpdp_notice_consent : legitimate_use_ground(A1, Value, Citations0),
    answer_shape_wrap(legitimate_use_ground/3, Value, Citations0, A2, A3).

consent_notice(A1, A2, A3) :-
    m__ind_dpdp_notice_consent_dpdp_notice_consent : consent_notice(A1, Value, Citations0),
    answer_shape_wrap(consent_notice/3, Value, Citations0, A2, A3).

withdrawal_effect(A1, A2, A3) :-
    m__ind_dpdp_notice_consent_dpdp_notice_consent : withdrawal_effect(A1, Value, Citations0),
    answer_shape_wrap(withdrawal_effect/3, Value, Citations0, A2, A3).

consent_manager_status(A1, A2, A3) :-
    m__ind_dpdp_notice_consent_dpdp_notice_consent : consent_manager_status(A1, Value, Citations0),
    answer_shape_wrap(consent_manager_status/3, Value, Citations0, A2, A3).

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

answer_shape_class(consent_ground/3, lawful_on_consent, 0, permitted).
answer_shape_class(consent_ground/3, not_lawful_on_consent, 0, not_permitted).
answer_shape_class(consent_ground/3, not_in_force, 0, no_text).
answer_shape_class(legitimate_use_ground/3, lawful_on_legitimate_use, 0, permitted).
answer_shape_class(legitimate_use_ground/3, not_lawful_on_legitimate_use, 0, not_permitted).
answer_shape_class(legitimate_use_ground/3, not_in_force, 0, no_text).
answer_shape_class(consent_notice/3, notice_with_request_required, 0, duty).
answer_shape_class(consent_notice/3, notice_with_request_required_before_rule_3, 0, duty).
answer_shape_class(consent_notice/3, notice_for_earlier_consent_required, 0, duty).
answer_shape_class(consent_notice/3, notice_for_earlier_consent_required_before_rule_3, 0, duty).
answer_shape_class(consent_notice/3, not_required, 0, no_duty).
answer_shape_class(consent_notice/3, not_in_force, 0, no_text).
answer_shape_class(withdrawal_effect/3, cease_processing_required, 0, duty).
answer_shape_class(withdrawal_effect/3, processing_may_continue_without_consent, 0, permitted).
answer_shape_class(withdrawal_effect/3, not_required, 0, no_duty).
answer_shape_class(withdrawal_effect/3, not_in_force, 0, no_text).
answer_shape_class(consent_manager_status/3, may_act_as_consent_manager, 0, permitted).
answer_shape_class(consent_manager_status/3, may_not_act_as_consent_manager, 0, not_permitted).
answer_shape_class(consent_manager_status/3, not_in_force, 0, no_text).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_permitted, Value, not_permitted(Value)).
answer_shape_relabel(permitted, Value, permitted(Value)).
