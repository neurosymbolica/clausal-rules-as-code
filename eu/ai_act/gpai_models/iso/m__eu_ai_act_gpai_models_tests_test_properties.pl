% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [decide_gpai_models/2, systemic_risk_classification_status/4, systemic_risk_notification_status/5, provider_obligation_status/5]).
:- use_module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_subject/1, gpai_models_profile_for/2]).
:- use_module(m__eu_ai_act_gpai_models_citations, [citation/2]).

all_subjects(SubjectSet) :-
    findall(Subject, gpai_models_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    gpai_models_subject(Subject),
    gpai_models_profile_for(Subject, Request),
    decide_gpai_models(Request, _Verdict).

subject_is_deterministic(Subject) :-
    gpai_models_subject(Subject),
    gpai_models_profile_for(Subject, Request),
    findall(Verdict, decide_gpai_models(Request, Verdict), [_]).

subject_is_well_cited(Subject) :-
    gpai_models_subject(Subject),
    gpai_models_profile_for(Subject, Request),
    decide_gpai_models(Request, gpai_models_verdict(Status, Citations)),
    cited_shape(Status, Citations),
    all_recorded(Citations),
    sort(Citations, Distinct),
    length(Citations, Count),
    length(Distinct, Count).

cited_shape(indeterminate(_), []).
cited_shape(needs_legal_review(_, _), []).
cited_shape(input_problems(_), []).
cited_shape(Status, [_|_]) :-
    atom(Status).
cited_shape([_|_], [_|_]).

all_recorded([]).
all_recorded([cite(Key)|Citations]) :-
    citation(Key, _),
    all_recorded(Citations).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_yields_exactly_one_verdict) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_is_deterministic(Subject), DeterministicSubjects),
    sort(DeterministicSubjects, SubjectSet).
test(citations_are_recorded_and_shaped) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_is_well_cited(Subject), CitedSubjects),
    sort(CitedSubjects, SubjectSet).
test(a_designation_always_classifies) :-
    findall(Result, designation_result(Result), Results),
    length(Results, 6),
    sort(Results, Distinct),
    Distinct == [general_purpose_ai_model_with_systemic_risk].
test(obligations_without_exception_apply_to_a_plain_model) :-
    gpai_models_profile_for(obligation_representative_open_source, obligation(Profile, _, AssessmentDate)),
    provider_obligation_status(Profile, copyright_policy, AssessmentDate, obligation_applies, _),
    provider_obligation_status(Profile, training_content_summary, AssessmentDate, obligation_applies, _),
    provider_obligation_status(Profile, cooperation_with_authorities, AssessmentDate, obligation_applies, _).
test(the_notification_does_not_read_the_research_key) :-
    systemic_risk_notification_status([attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, true), attribute(cumulative_training_computation_in_floating_point_operations, 10000000000000000000000001), attribute(high_impact_capabilities, false), attribute(placed_on_the_market_before_2_august_2025, false)], date(2026, 3, 1), date(2026, 3, 10), notification_within_the_time_limit, _).
test(the_notification_ignores_a_designation) :-
    systemic_risk_notification_status([attribute(general_purpose_ai_model, true), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, true), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, false)], date(2026, 3, 1), date(2026, 3, 10), no_notification_duty, _).

designated_profile(Computation, Accepted, [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, false), attribute(cumulative_training_computation_in_floating_point_operations, Computation), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, true), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, Accepted)]).

designation_result(Result) :-
    member(Computation, [0, 10000000000000000000000000, 10000000000000000000000001]),
    member(Accepted, [true, false]),
    designated_profile(Computation, Accepted, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), Result, _).

obligation_subject_without_exception(Profile, AssessmentDate) :-
    gpai_models_subject(Subject),
    gpai_models_profile_for(Subject, obligation(Profile, _, AssessmentDate)).

test(obligations_without_exception_never_lapse, fail) :-
    obligation_subject_without_exception(Profile, AssessmentDate),
    member(Obligation, [copyright_policy, training_content_summary, cooperation_with_authorities]),
    provider_obligation_status(Profile, Obligation, AssessmentDate, obligation_does_not_apply, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_yields_exactly_one_verdict, citations_are_recorded_and_shaped, a_designation_always_classifies, obligations_without_exception_apply_to_a_plain_model, the_notification_does_not_read_the_research_key, the_notification_ignores_a_designation]).
cp_test_fail_names([obligations_without_exception_never_lapse]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
