% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [decide_gdpr_fine_calculation/2, fine_starting_amount/3, fine_legal_maximum_check/3, fine_adjustment_factor/4]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_subject/1, gdpr_fine_calculation_profile_for/2]).

twelve_factors([action_to_mitigate_damage, degree_of_responsibility, previous_infringements, cooperation_with_supervisory_authority, manner_infringement_became_known, compliance_with_measures_previously_ordered, adherence_to_codes_of_conduct_or_certification, financial_benefit_from_infringement, effectiveness, proportionality, dissuasiveness, inability_to_pay]).

subject_classifies(Subject) :-
    gdpr_fine_calculation_subject(Subject),
    gdpr_fine_calculation_profile_for(Subject, Profile),
    decide_gdpr_fine_calculation(Profile, _Verdict).

subject_answer(Subject, starting, Result, Citations) :-
    gdpr_fine_calculation_subject(Subject),
    gdpr_fine_calculation_profile_for(Subject, Profile),
    fine_starting_amount(Profile, Result, Citations).
subject_answer(Subject, check, Result, Citations) :-
    gdpr_fine_calculation_subject(Subject),
    gdpr_fine_calculation_profile_for(Subject, Profile),
    fine_legal_maximum_check(Profile, Result, Citations).
subject_answer(Subject, Factor, Result, Citations) :-
    gdpr_fine_calculation_subject(Subject),
    gdpr_fine_calculation_profile_for(Subject, Profile),
    twelve_factors(Factors),
    member(Factor, Factors),
    fine_adjustment_factor(Profile, Factor, Result, Citations).

query_name(starting).
query_name(check).
query_name(Factor) :-
    twelve_factors(Factors),
    member(Factor, Factors).

answer_count(Subject, Query, Count) :-
    gdpr_fine_calculation_subject(Subject),
    query_name(Query),
    findall(Result - Citations, subject_answer(Subject, Query, Result, Citations), Answers),
    length(Answers, Count).

invariance_subjects([lower_tier_at_maximum, turnover_tie_at_500_million_euros, gravest_of_several_at_maximum, separate_fines_not_linked, unlisted_provision, undertaking_unsure, turnover_band_three_at_50_million_euros]).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_fine_calculation_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(the_baseline_has_exactly_one_answer_per_query) :-
    findall(Count, answer_count(lower_tier_at_maximum, _, Count), Counts),
    length(Counts, 14),
    sort(Counts, [1]).
test(final_answers_carry_citations) :-
    subject_answer(lower_tier_at_maximum, check, amount_within_legal_maximum(_), [_|_]).
test(a_status_result_has_no_citations) :-
    subject_answer(undertaking_key_missing, check, indeterminate(_), []).
test(a_starting_range_lies_inside_its_maximum) :-
    subject_answer(lower_tier_at_maximum, starting, starting_amount(legal_maximum(_, _, _, CapInEuroCents), seriousness_range(_, LowerEurCents, UpperEurCents), _), _),
    LowerEurCents =< UpperEurCents,
    UpperEurCents =< CapInEuroCents.
test(an_unread_key_leaves_the_check_as_it_was) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    append(Profile, [attribute(calculated_amount_is_effective, unsure)], Extended),
    fine_legal_maximum_check(Profile, Result, Citations),
    fine_legal_maximum_check(Extended, Result, Citations).

test(determinism_every_subject_and_query_has_one_answer, fail) :-
    answer_count(_, _, Count),
    dif(Count, 1).
test(no_citation_list_repeats_a_citation, fail) :-
    subject_answer(_, _, _, Citations),
    clausal_msort(Citations, AllSorted),
    sort(Citations, SetSorted),
    dif(AllSorted, SetSorted).
test(no_status_result_carries_a_citation, fail) :-
    subject_answer(_, _, Result, Citations),
    functor(Result, StatusName, _),
    member(StatusName, [indeterminate, needs_legal_review, input_problems]),
    dif(Citations, []).
test(no_starting_range_runs_above_its_maximum, fail) :-
    subject_answer(_, starting, starting_amount(legal_maximum(_, _, _, CapInEuroCents), seriousness_range(_, _, UpperEurCents), _), _),
    UpperEurCents > CapInEuroCents.
test(no_starting_range_is_inverted, fail) :-
    subject_answer(_, starting, starting_amount(_, seriousness_range(_, LowerEurCents, UpperEurCents), _), _),
    LowerEurCents > UpperEurCents.
test(no_adjusted_range_runs_above_the_seriousness_range, fail) :-
    subject_answer(_, starting, starting_amount(_, seriousness_range(_, _, UpperEurCents), turnover_adjustment_range(_, AdjustedUpperEurCents)), _),
    AdjustedUpperEurCents > UpperEurCents.
test(no_unread_key_changes_a_maximum_answer, fail) :-
    invariance_subjects(Subjects),
    member(Subject, Subjects),
    gdpr_fine_calculation_profile_for(Subject, Profile),
    append(Profile, [attribute(calculated_amount_is_effective, unsure)], Extended),
    member(Query, [fine_starting_amount, fine_legal_maximum_check]),
    call(Query, Profile, Result, Citations),
    call(Query, Extended, ExtendedResult, ExtendedCitations),
    dif(Result - Citations, ExtendedResult - ExtendedCitations).

cp_test_names([totality_every_subject_classifies, the_baseline_has_exactly_one_answer_per_query, final_answers_carry_citations, a_status_result_has_no_citations, a_starting_range_lies_inside_its_maximum, an_unread_key_leaves_the_check_as_it_was]).
cp_test_fail_names([determinism_every_subject_and_query_has_one_answer, no_citation_list_repeats_a_citation, no_status_result_carries_a_citation, no_starting_range_runs_above_its_maximum, no_starting_range_is_inverted, no_adjusted_range_runs_above_the_seriousness_range, no_unread_key_changes_a_maximum_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
