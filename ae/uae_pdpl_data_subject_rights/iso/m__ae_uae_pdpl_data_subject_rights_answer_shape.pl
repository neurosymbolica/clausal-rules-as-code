% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_answer_shape, [pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2]).

answer_shape(2).

pdpl_right_to_information(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_to_information(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_to_information/3, Value, Citations0, A2, A3).

pdpl_prior_information_duty(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_prior_information_duty(A1, Value, Citations0),
    answer_shape_wrap(pdpl_prior_information_duty/3, Value, Citations0, A2, A3).

pdpl_right_portability_available(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_portability_available(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_portability_available/3, Value, Citations0, A2, A3).

pdpl_right_transfer_to_controller(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_transfer_to_controller(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_transfer_to_controller/3, Value, Citations0, A2, A3).

pdpl_right_correction_available(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_correction_available(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_correction_available/3, Value, Citations0, A2, A3).

pdpl_right_erasure_available(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_erasure_available(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_erasure_available/3, Value, Citations0, A2, A3).

pdpl_right_restriction_available(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_restriction_available(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_restriction_available/3, Value, Citations0, A2, A3).

pdpl_right_retention_for_claims(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_retention_for_claims(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_retention_for_claims/3, Value, Citations0, A2, A3).

pdpl_right_to_object(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_to_object(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_to_object/3, Value, Citations0, A2, A3).

pdpl_right_automated_decision_objection(A1, A2, A3) :-
    m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights : pdpl_right_automated_decision_objection(A1, Value, Citations0),
    answer_shape_wrap(pdpl_right_automated_decision_objection/3, Value, Citations0, A2, A3).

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

answer_shape_class(pdpl_right_to_information/3, information_right_available, 0, entitled).
answer_shape_class(pdpl_right_to_information/3, controller_may_reject, 1, not_entitled).
answer_shape_class(pdpl_right_to_information/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_prior_information_duty/3, prior_information_given, 0, met).
answer_shape_class(pdpl_prior_information_duty/3, prior_information_not_given, 1, not_met).
answer_shape_class(pdpl_prior_information_duty/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_portability_available/3, portability_right_available, 0, entitled).
answer_shape_class(pdpl_right_portability_available/3, portability_right_not_available, 1, not_entitled).
answer_shape_class(pdpl_right_portability_available/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_transfer_to_controller/3, transfer_right_available, 0, entitled).
answer_shape_class(pdpl_right_transfer_to_controller/3, transfer_right_not_available, 0, not_entitled).
answer_shape_class(pdpl_right_transfer_to_controller/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_correction_available/3, correction_right_available, 0, entitled).
answer_shape_class(pdpl_right_correction_available/3, correction_right_not_available, 1, not_entitled).
answer_shape_class(pdpl_right_correction_available/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_erasure_available/3, erasure_right_available, 0, entitled).
answer_shape_class(pdpl_right_erasure_available/3, erasure_right_not_available, 1, not_entitled).
answer_shape_class(pdpl_right_erasure_available/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_restriction_available/3, restriction_right_available, 0, entitled).
answer_shape_class(pdpl_right_restriction_available/3, restriction_right_not_available, 0, not_entitled).
answer_shape_class(pdpl_right_restriction_available/3, controller_may_continue_processing, 1, not_entitled).
answer_shape_class(pdpl_right_restriction_available/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_retention_for_claims/3, retention_right_available, 0, entitled).
answer_shape_class(pdpl_right_retention_for_claims/3, retention_right_not_available, 1, not_entitled).
answer_shape_class(pdpl_right_retention_for_claims/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_to_object/3, objection_right_available, 0, entitled).
answer_shape_class(pdpl_right_to_object/3, objection_right_not_available, 0, not_entitled).
answer_shape_class(pdpl_right_to_object/3, not_in_force, 0, no_text).
answer_shape_class(pdpl_right_automated_decision_objection/3, automated_decision_objection_available, 0, entitled).
answer_shape_class(pdpl_right_automated_decision_objection/3, automated_decision_objection_not_available, 1, not_entitled).
answer_shape_class(pdpl_right_automated_decision_objection/3, not_in_force, 0, no_text).

answer_shape_relabel(entitled, Value, entitled(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_entitled, Value, not_entitled(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
