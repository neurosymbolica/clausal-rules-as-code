% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_answer_shape, [pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2]).

answer_shape(2).

pipl_cross_border_scope(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : pipl_cross_border_scope(A1, Value, Citations0),
    answer_shape_wrap(pipl_cross_border_scope/3, Value, Citations0, A2, A3).

transfer_condition(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : transfer_condition(A1, Value, Citations0),
    answer_shape_wrap(transfer_condition/3, Value, Citations0, A2, A3).

localisation_duty(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : localisation_duty(A1, Value, Citations0),
    answer_shape_wrap(localisation_duty/3, Value, Citations0, A2, A3).

notice_and_separate_consent(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : notice_and_separate_consent(A1, Value, Citations0),
    answer_shape_wrap(notice_and_separate_consent/3, Value, Citations0, A2, A3).

recipient_protection_measures(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : recipient_protection_measures(A1, Value, Citations0),
    answer_shape_wrap(recipient_protection_measures/3, Value, Citations0, A2, A3).

foreign_authority_provision(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : foreign_authority_provision(A1, Value, Citations0),
    answer_shape_wrap(foreign_authority_provision/3, Value, Citations0, A2, A3).

restriction_list_status(A1, A2, A3) :-
    m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer : restriction_list_status(A1, Value, Citations0),
    answer_shape_wrap(restriction_list_status/3, Value, Citations0, A2, A3).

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

answer_shape_class(pipl_cross_border_scope/3, in_scope, 0, met).
answer_shape_class(pipl_cross_border_scope/3, out_of_scope, 0, not_met).
answer_shape_class(pipl_cross_border_scope/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(transfer_condition/3, condition_met, 0, met).
answer_shape_class(transfer_condition/3, no_condition_met, 0, not_met).
answer_shape_class(transfer_condition/3, security_assessment_required, 0, duty).
answer_shape_class(transfer_condition/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(localisation_duty/3, store_in_china, 0, duty).
answer_shape_class(localisation_duty/3, not_required, 0, no_duty).
answer_shape_class(localisation_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(notice_and_separate_consent/3, requirement_met, 0, met).
answer_shape_class(notice_and_separate_consent/3, requirement_not_met, 0, not_met).
answer_shape_class(notice_and_separate_consent/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(recipient_protection_measures/3, requirement_met, 0, met).
answer_shape_class(recipient_protection_measures/3, requirement_not_met, 0, not_met).
answer_shape_class(recipient_protection_measures/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(foreign_authority_provision/3, approval_not_required, 0, no_duty).
answer_shape_class(foreign_authority_provision/3, approval_obtained, 0, permitted).
answer_shape_class(foreign_authority_provision/3, provision_prohibited, 0, not_permitted).
answer_shape_class(foreign_authority_provision/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(restriction_list_status/3, listed_recipient, 0, value).
answer_shape_class(restriction_list_status/3, not_listed, 0, value).
answer_shape_class(restriction_list_status/3, pinned_text_not_applicable, 0, no_text).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
answer_shape_relabel(not_permitted, Value, not_permitted(Value)).
answer_shape_relabel(permitted, Value, permitted(Value)).
answer_shape_relabel(value, Value, value(Value)).
