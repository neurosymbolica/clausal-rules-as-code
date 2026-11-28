% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_dora_rts_continuity_testing_and_recovery, [rts_continuity_testing_and_recovery_duties_required/3, rts_continuity_testing_and_recovery_duties_complete/3, rts_continuity_testing_and_recovery_duties_outstanding/3, decide_dora_rts_continuity_testing_and_recovery/2, dora_rts_continuity_testing_and_recovery_status/2, dora_rts_continuity_testing_and_recovery_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_fixtures, [dora_rts_continuity_testing_and_recovery_subject/1, dora_rts_continuity_testing_and_recovery_profile_for/2]).

duty_order([testing_informed_by_business_impact_analysis_and_ict_risk_assessment, assessment_of_continuity_of_critical_or_important_functions, testing_on_disruption_scenarios, testing_of_ict_third_party_services, testing_of_switchover_scenarios, testing_challenges_plan_assumptions, testing_verifies_ability_to_respond, involvement_of_central_counterparty_parties_in_testing, involvement_of_central_securities_depository_parties_in_testing, documentation_of_test_results, handling_of_test_deficiencies, response_and_recovery_plans_informed_by_business_impact_analysis, activation_and_deactivation_conditions, actions_for_critical_or_important_ict_systems_and_services, design_to_meet_recovery_objectives, documentation_and_availability_of_plans, short_and_long_term_recovery_options, plan_objectives_and_success_conditions, identification_of_relevant_scenarios, scenarios_based_on_threats_and_lessons_learned, listed_disruption_scenarios, alternative_recovery_options, continuity_measures_for_ict_third_party_service_provider_failures]).

subject_set(SubjectSet) :-
    findall(Subject, dora_rts_continuity_testing_and_recovery_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_profile(Subject, Profile) :-
    dora_rts_continuity_testing_and_recovery_subject(Subject),
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_dora_rts_continuity_testing_and_recovery(Profile, _Verdict).

exactly_one_answer_everywhere(Profile) :-
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations), [_]),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_complete(Profile, Result, Citations), [_]),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations), [_]),
    findall(Problems, dora_rts_continuity_testing_and_recovery_input_problems(Profile, Problems), [_]).

subject_deterministic(Subject) :-
    subject_profile(Subject, Profile),
    exactly_one_answer_everywhere(Profile).

ill_formed_profiles([_UnboundProfile, [attribute(financial_entity_is_article_16_1_entity, false)|_PartialTail], [foo], 7, [attribute(colour, _UnboundValue)], [attribute(_UnboundKey, true)], [attribute(financial_entity_is_article_16_1_entity, _UnboundGate)], []]).

is_cite(cite(CitationKey)) :-
    atom(CitationKey).

status_shape(Status) :-
    atom(Status),
    dora_rts_continuity_testing_and_recovery_status_values(StatusValues),
    member(Status, StatusValues).
status_shape(indeterminate([MissingKey])) :-
    atom(MissingKey).
status_shape(needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(_Pairs)])) :-
    atom(JudgementKey),
    atom(CitationKey).
status_shape(input_problems([_|_])).

subject_status_shaped(Subject) :-
    subject_profile(Subject, Profile),
    dora_rts_continuity_testing_and_recovery_status(Profile, Status),
    status_shape(Status).

subject_citations_are_cites(Subject) :-
    subject_profile(Subject, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, _RequiredResult, RequiredCitations),
    rts_continuity_testing_and_recovery_duties_complete(Profile, _CompleteResult, CompleteCitations),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, _OutstandingResult, OutstandingCitations),
    maplist(is_cite, RequiredCitations),
    maplist(is_cite, CompleteCitations),
    maplist(is_cite, OutstandingCitations).

subsequence([], _).
subsequence([Element|Elements], [Element|Others]) :-
    subsequence(Elements, Others).
subsequence([Element|Elements], [Other|Others]) :-
    dif(Element, Other),
    subsequence([Element|Elements], Others).

duties_follow_order(DutyOrder, Duties) :-
    subsequence(Duties, DutyOrder).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_answer_per_query) :-
    subject_set(SubjectSet),
    findall(Subject, subject_deterministic(Subject), DeterministicSubjects),
    clausal_msort(DeterministicSubjects, SortedSubjects),
    SortedSubjects == SubjectSet.
test(determinism_ill_formed_terms_have_exactly_one_answer) :-
    ill_formed_profiles(Profiles),
    maplist(exactly_one_answer_everywhere, Profiles).
test(every_status_has_a_contract_shape) :-
    subject_set(SubjectSet),
    findall(Subject, subject_status_shaped(Subject), ShapedSubjects),
    sort(ShapedSubjects, SubjectSet).
test(every_citation_is_a_cite_term) :-
    subject_set(SubjectSet),
    findall(Subject, subject_citations_are_cites(Subject), CitedSubjects),
    sort(CitedSubjects, SubjectSet).
test(required_duties_follow_duty_order) :-
    duty_order(DutyOrder),
    findall(Duties, (subject_profile(_Subject, Profile), rts_continuity_testing_and_recovery_duties_required(Profile, required(Duties), _Citations)), DutyLists),
    DutyLists = [_|_],
    maplist(duties_follow_order(DutyOrder), DutyLists).
test(some_subject_is_complete) :-
    subject_profile(_Subject, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, complete, _Citations).

test(a_status_compound_carries_no_citation, fail) :-
    subject_profile(_Subject, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, indeterminate(_), [_|_]).
test(complete_agrees_with_none_outstanding, fail) :-
    subject_profile(_Subject, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, complete, _CompleteCitations),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, OutstandingResult, _OutstandingCitations),
    dif(OutstandingResult, none_outstanding).
test(a_final_outstanding_list_means_incomplete, fail) :-
    subject_profile(_Subject, Profile),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, outstanding(_Duties), _OutstandingCitations),
    rts_continuity_testing_and_recovery_duties_complete(Profile, CompleteResult, _CompleteCitations),
    dif(CompleteResult, incomplete).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_answer_per_query, determinism_ill_formed_terms_have_exactly_one_answer, every_status_has_a_contract_shape, every_citation_is_a_cite_term, required_duties_follow_duty_order, some_subject_is_complete]).
cp_test_fail_names([a_status_compound_carries_no_citation, complete_agrees_with_none_outstanding, a_final_outstanding_list_means_incomplete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
