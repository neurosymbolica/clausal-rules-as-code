% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_individual_rights_answer_shape, [restriction_or_refusal_right/3, access_and_copy_duty/3, portability_duty/3, correction_duty/3, deletion_duty/3, explanation_duty/3, deceased_person_rights/3, request_mechanism/3, refusal_status/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_individual_rights_pipl_individual_rights, [decide_pipl_individual_rights/2]).

answer_shape(2).

restriction_or_refusal_right(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : restriction_or_refusal_right(A1, Value, Citations0),
    answer_shape_wrap(restriction_or_refusal_right/3, Value, Citations0, A2, A3).

access_and_copy_duty(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : access_and_copy_duty(A1, Value, Citations0),
    answer_shape_wrap(access_and_copy_duty/3, Value, Citations0, A2, A3).

portability_duty(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : portability_duty(A1, Value, Citations0),
    answer_shape_wrap(portability_duty/3, Value, Citations0, A2, A3).

correction_duty(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : correction_duty(A1, Value, Citations0),
    answer_shape_wrap(correction_duty/3, Value, Citations0, A2, A3).

deletion_duty(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : deletion_duty(A1, Value, Citations0),
    answer_shape_wrap(deletion_duty/3, Value, Citations0, A2, A3).

explanation_duty(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : explanation_duty(A1, Value, Citations0),
    answer_shape_wrap(explanation_duty/3, Value, Citations0, A2, A3).

deceased_person_rights(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : deceased_person_rights(A1, Value, Citations0),
    answer_shape_wrap(deceased_person_rights/3, Value, Citations0, A2, A3).

request_mechanism(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : request_mechanism(A1, Value, Citations0),
    answer_shape_wrap(request_mechanism/3, Value, Citations0, A2, A3).

refusal_status(A1, A2, A3) :-
    m__cn_pipl_individual_rights_pipl_individual_rights : refusal_status(A1, Value, Citations0),
    answer_shape_wrap(refusal_status/3, Value, Citations0, A2, A3).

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

answer_shape_class(restriction_or_refusal_right/3, right_available, 0, entitled).
answer_shape_class(restriction_or_refusal_right/3, excluded_by_other_law, 0, not_entitled).
answer_shape_class(restriction_or_refusal_right/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(access_and_copy_duty/3, provide_in_time, 0, duty).
answer_shape_class(access_and_copy_duty/3, not_owed, 0, no_duty).
answer_shape_class(access_and_copy_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(portability_duty/3, provide_transfer_route, 0, duty).
answer_shape_class(portability_duty/3, not_owed, 0, no_duty).
answer_shape_class(portability_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(correction_duty/3, correct_or_supplement_in_time, 0, duty).
answer_shape_class(correction_duty/3, no_correction_owed, 0, no_duty).
answer_shape_class(correction_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(deletion_duty/3, delete_personal_information, 0, duty).
answer_shape_class(deletion_duty/3, stop_processing_except_storage_and_security, 0, duty).
answer_shape_class(deletion_duty/3, not_owed, 0, no_duty).
answer_shape_class(deletion_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(explanation_duty/3, explain_processing_rules, 0, duty).
answer_shape_class(explanation_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(deceased_person_rights/3, near_relative_may_exercise, 0, entitled).
answer_shape_class(deceased_person_rights/3, near_relative_may_not_exercise, 0, not_entitled).
answer_shape_class(deceased_person_rights/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(request_mechanism/3, requirement_met, 0, met).
answer_shape_class(request_mechanism/3, requirement_not_met, 0, not_met).
answer_shape_class(request_mechanism/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(refusal_status/3, not_refused, 0, no_duty).
answer_shape_class(refusal_status/3, refused_with_reasons, 0, met).
answer_shape_class(refusal_status/3, refused_without_reasons, 0, not_met).
answer_shape_class(refusal_status/3, pinned_text_not_applicable, 0, no_text).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(entitled, Value, entitled(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_entitled, Value, not_entitled(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
