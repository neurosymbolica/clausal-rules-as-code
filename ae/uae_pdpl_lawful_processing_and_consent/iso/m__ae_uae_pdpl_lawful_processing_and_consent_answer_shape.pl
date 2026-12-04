% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_lawful_processing_and_consent_answer_shape, [pdpl_processing_lawful_basis/3, pdpl_consent_valid/3, pdpl_processing_controls/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_lawful_processing_and_consent_uae_pdpl_lawful_processing_and_consent, [decide_uae_pdpl_lawful_processing_and_consent/2]).

answer_shape(2).

pdpl_processing_lawful_basis(A1, A2, A3) :-
    m__ae_uae_pdpl_lawful_processing_and_consent_uae_pdpl_lawful_processing_and_consent : pdpl_processing_lawful_basis(A1, Value, Citations0),
    answer_shape_wrap(pdpl_processing_lawful_basis/3, Value, Citations0, A2, A3).

pdpl_consent_valid(A1, A2, A3) :-
    m__ae_uae_pdpl_lawful_processing_and_consent_uae_pdpl_lawful_processing_and_consent : pdpl_consent_valid(A1, Value, Citations0),
    answer_shape_wrap(pdpl_consent_valid/3, Value, Citations0, A2, A3).

pdpl_processing_controls(A1, A2, A3) :-
    m__ae_uae_pdpl_lawful_processing_and_consent_uae_pdpl_lawful_processing_and_consent : pdpl_processing_controls(A1, Value, Citations0),
    answer_shape_wrap(pdpl_processing_controls/3, Value, Citations0, A2, A3).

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

answer_shape_class(pdpl_processing_lawful_basis/3, allowed_with_consent, 0, permitted).
answer_shape_class(pdpl_processing_lawful_basis/3, allowed_without_consent, 1, permitted).
answer_shape_class(pdpl_processing_lawful_basis/3, not_allowed, 0, not_permitted).
answer_shape_class(pdpl_processing_lawful_basis/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_consent_valid/3, valid, 0, met).
answer_shape_class(pdpl_consent_valid/3, not_valid, 1, not_met).
answer_shape_class(pdpl_consent_valid/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_processing_controls/3, meets_listed_controls, 0, met).
answer_shape_class(pdpl_processing_controls/3, fails_control, 1, not_met).
answer_shape_class(pdpl_processing_controls/3, not_in_force, 0, no_text).

answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
answer_shape_relabel(not_permitted, Value, not_permitted(Value)).
answer_shape_relabel(permitted, Value, permitted(Value)).
