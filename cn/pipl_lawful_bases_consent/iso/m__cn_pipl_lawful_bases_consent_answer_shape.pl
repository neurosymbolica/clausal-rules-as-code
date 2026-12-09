% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_answer_shape, [lawful_basis/4, consent_validity/4, withdrawal_method/4, refusal_of_service/3, notice_duty/3, sensitive_processing_conditions/3, separate_consent/4, sensitive_information_notice/3, guardian_consent/4, minor_processing_rules/3, answer_shape/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [decide_pipl_lawful_bases_consent/2]).

answer_shape(2).

lawful_basis(A1, A2, A3, A4) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : lawful_basis(A1, A2, Value, Citations0),
    answer_shape_wrap(lawful_basis/4, Value, Citations0, A3, A4).

consent_validity(A1, A2, A3, A4) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : consent_validity(A1, A2, Value, Citations0),
    answer_shape_wrap(consent_validity/4, Value, Citations0, A3, A4).

withdrawal_method(A1, A2, A3, A4) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : withdrawal_method(A1, A2, Value, Citations0),
    answer_shape_wrap(withdrawal_method/4, Value, Citations0, A3, A4).

refusal_of_service(A1, A2, A3) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : refusal_of_service(A1, Value, Citations0),
    answer_shape_wrap(refusal_of_service/3, Value, Citations0, A2, A3).

notice_duty(A1, A2, A3) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : notice_duty(A1, Value, Citations0),
    answer_shape_wrap(notice_duty/3, Value, Citations0, A2, A3).

sensitive_processing_conditions(A1, A2, A3) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : sensitive_processing_conditions(A1, Value, Citations0),
    answer_shape_wrap(sensitive_processing_conditions/3, Value, Citations0, A2, A3).

separate_consent(A1, A2, A3, A4) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : separate_consent(A1, A2, Value, Citations0),
    answer_shape_wrap(separate_consent/4, Value, Citations0, A3, A4).

sensitive_information_notice(A1, A2, A3) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : sensitive_information_notice(A1, Value, Citations0),
    answer_shape_wrap(sensitive_information_notice/3, Value, Citations0, A2, A3).

guardian_consent(A1, A2, A3, A4) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : guardian_consent(A1, A2, Value, Citations0),
    answer_shape_wrap(guardian_consent/4, Value, Citations0, A3, A4).

minor_processing_rules(A1, A2, A3) :-
    m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent : minor_processing_rules(A1, Value, Citations0),
    answer_shape_wrap(minor_processing_rules/3, Value, Citations0, A2, A3).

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

answer_shape_class(lawful_basis/4, basis_met, 0, met).
answer_shape_class(lawful_basis/4, basis_not_met, 0, not_met).
answer_shape_class(lawful_basis/4, pinned_text_not_applicable, 0, no_text).
answer_shape_class(consent_validity/4, not_required, 0, no_duty).
answer_shape_class(consent_validity/4, consent_valid, 0, met).
answer_shape_class(consent_validity/4, consent_not_valid, 0, not_met).
answer_shape_class(consent_validity/4, renewed_consent_required, 0, duty).
answer_shape_class(consent_validity/4, pinned_text_not_applicable, 0, no_text).
answer_shape_class(withdrawal_method/4, not_required, 0, no_duty).
answer_shape_class(withdrawal_method/4, requirement_met, 0, met).
answer_shape_class(withdrawal_method/4, requirement_not_met, 0, not_met).
answer_shape_class(withdrawal_method/4, pinned_text_not_applicable, 0, no_text).
answer_shape_class(refusal_of_service/3, no_refusal, 0, value).
answer_shape_class(refusal_of_service/3, refusal_permitted, 0, permitted).
answer_shape_class(refusal_of_service/3, refusal_prohibited, 0, not_permitted).
answer_shape_class(refusal_of_service/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(notice_duty/3, notice_not_required, 0, no_duty).
answer_shape_class(notice_duty/3, notice_after_emergency_ends, 0, duty).
answer_shape_class(notice_duty/3, requirement_met, 0, met).
answer_shape_class(notice_duty/3, requirement_not_met, 0, not_met).
answer_shape_class(notice_duty/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(sensitive_processing_conditions/3, not_sensitive, 0, no_duty).
answer_shape_class(sensitive_processing_conditions/3, conditions_met, 0, met).
answer_shape_class(sensitive_processing_conditions/3, conditions_not_met, 0, not_met).
answer_shape_class(sensitive_processing_conditions/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(separate_consent/4, not_required, 0, no_duty).
answer_shape_class(separate_consent/4, requirement_met, 0, met).
answer_shape_class(separate_consent/4, requirement_not_met, 0, not_met).
answer_shape_class(separate_consent/4, pinned_text_not_applicable, 0, no_text).
answer_shape_class(sensitive_information_notice/3, not_required, 0, no_duty).
answer_shape_class(sensitive_information_notice/3, requirement_met, 0, met).
answer_shape_class(sensitive_information_notice/3, requirement_not_met, 0, not_met).
answer_shape_class(sensitive_information_notice/3, pinned_text_not_applicable, 0, no_text).
answer_shape_class(guardian_consent/4, not_required, 0, no_duty).
answer_shape_class(guardian_consent/4, requirement_met, 0, met).
answer_shape_class(guardian_consent/4, requirement_not_met, 0, not_met).
answer_shape_class(guardian_consent/4, pinned_text_not_applicable, 0, no_text).
answer_shape_class(minor_processing_rules/3, not_required, 0, no_duty).
answer_shape_class(minor_processing_rules/3, requirement_met, 0, met).
answer_shape_class(minor_processing_rules/3, requirement_not_met, 0, not_met).
answer_shape_class(minor_processing_rules/3, pinned_text_not_applicable, 0, no_text).

answer_shape_relabel(duty, Value, duty(Value)).
answer_shape_relabel(met, Value, met(Value)).
answer_shape_relabel(no_duty, Value, no_duty(Value)).
answer_shape_relabel(no_text, Value, no_text(Value)).
answer_shape_relabel(not_met, Value, not_met(Value)).
answer_shape_relabel(not_permitted, Value, not_permitted(Value)).
answer_shape_relabel(permitted, Value, permitted(Value)).
answer_shape_relabel(value, Value, value(Value)).
