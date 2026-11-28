% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [decide_data_act_interoperability_smart_contracts/2, data_space_participant_requirements_status/3, smart_contract_essential_requirements_status/3, smart_contract_conformity_duties_status/3]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_subject/1, data_act_interoperability_smart_contracts_profile_for/2]).

contract_query(data_space_participant_requirements_status).
contract_query(smart_contract_essential_requirements_status).
contract_query(smart_contract_conformity_duties_status).

subject_classifies(Subject) :-
    data_act_interoperability_smart_contracts_subject(Subject),
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    decide_data_act_interoperability_smart_contracts(Profile, _Verdict).

citation_shape(Result, [FirstCitation|OtherCitations]) :-
    atom(Result),
    maplist(citation_term, [FirstCitation|OtherCitations]).
citation_shape(Result, []) :-
    compound(Result).

citation_term(cite(CitationKey)) :-
    atom(CitationKey).

with_override(Profile, OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|Remaining]) :-
    drop_attribute(Profile, OverriddenKey, Remaining).

drop_attribute([], _, []).
drop_attribute([attribute(OverriddenKey, _)|Elements], OverriddenKey, Remaining) :-
    drop_attribute(Elements, OverriddenKey, Remaining).
drop_attribute([attribute(OtherKey, OtherValue)|Elements], OverriddenKey, [attribute(OtherKey, OtherValue)|Remaining]) :-
    dif(OtherKey, OverriddenKey),
    drop_attribute(Elements, OverriddenKey, Remaining).

test(totality_every_subject_classifies) :-
    findall(Subject, data_act_interoperability_smart_contracts_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_the_facade_gives_one_verdict_per_subject) :-
    findall(VerdictCount, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), findall(Verdict, decide_data_act_interoperability_smart_contracts(Profile, Verdict), Verdicts), length(Verdicts, VerdictCount)), VerdictCounts),
    sort(VerdictCounts, [1]).
test(determinism_every_query_gives_one_answer_per_subject) :-
    findall(AnswerCount, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), contract_query(QueryName), findall(Result - Citations, call(QueryName, Profile, Result, Citations), Answers), length(Answers, AnswerCount)), AnswerCounts),
    sort(AnswerCounts, [1]).
test(every_answer_has_the_citation_shape_of_its_result) :-
    findall(Subject - QueryName, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), contract_query(QueryName), call(QueryName, Profile, _Result, _Citations)), AllAnswers),
    findall(Subject - QueryName, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), contract_query(QueryName), call(QueryName, Profile, Result, Citations), citation_shape(Result, Citations)), ShapedAnswers),
    length(AllAnswers, AnswerCount),
    length(ShapedAnswers, AnswerCount).
test(not_a_smart_contract_is_always_out_of_scope) :-
    findall(Result, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), with_override(Profile, program_is_smart_contract, false, Overridden), smart_contract_essential_requirements_status(Overridden, Result, _)), Results),
    sort(Results, [not_applicable]).
test(no_responsible_person_always_takes_the_conformity_duties_away) :-
    findall(Result, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), with_override(Profile, responsible_person_identified, false, ResponsibleOverridden), with_override(ResponsibleOverridden, program_is_smart_contract, true, SmartOverridden), with_override(SmartOverridden, smart_contract_used_to_execute_agreement_to_make_data_available, true, Overridden), smart_contract_conformity_duties_status(Overridden, Result, _)), Results),
    sort(Results, [not_applicable]).
test(outside_a_data_space_is_always_not_applicable) :-
    findall(Result - Citations, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), with_override(Profile, participant_in_data_space, false, Overridden), data_space_participant_requirements_status(Overridden, Result, Citations)), Answers),
    sort(Answers, [not_applicable - [cite(eu_reg_2023_2854_art_33_1)]]).
test(citations_are_fixed_whichever_limb_gives_not_met) :-
    data_act_interoperability_smart_contracts_profile_for(conformity_no_assessment, AssessmentProfile),
    data_act_interoperability_smart_contracts_profile_for(conformity_no_declaration, DeclarationProfile),
    data_act_interoperability_smart_contracts_profile_for(conformity_declared_despite_unmet, UnmetProfile),
    smart_contract_conformity_duties_status(AssessmentProfile, conformity_duties_not_met, AssessmentCitations),
    smart_contract_conformity_duties_status(DeclarationProfile, conformity_duties_not_met, DeclarationCitations),
    smart_contract_conformity_duties_status(UnmetProfile, conformity_duties_not_met, UnmetCitations),
    AssessmentCitations == DeclarationCitations,
    DeclarationCitations == UnmetCitations.
test(every_presumption_true_meets_every_point) :-
    data_act_interoperability_smart_contracts_profile_for(conformity_declared_despite_unmet, Profile),
    with_override(Profile, robustness_and_access_control_presumed_in_conformity, true, FirstProfile),
    with_override(FirstProfile, safe_termination_presumed_in_conformity, true, SecondProfile),
    with_override(SecondProfile, data_archiving_presumed_in_conformity, true, ThirdProfile),
    with_override(ThirdProfile, rigorous_access_control_presumed_in_conformity, true, FourthProfile),
    with_override(FourthProfile, consistency_presumed_in_conformity, true, PresumedProfile),
    smart_contract_essential_requirements_status(PresumedProfile, Result, _),
    Result == essential_requirements_met.

cp_test_names([totality_every_subject_classifies, determinism_the_facade_gives_one_verdict_per_subject, determinism_every_query_gives_one_answer_per_subject, every_answer_has_the_citation_shape_of_its_result, not_a_smart_contract_is_always_out_of_scope, no_responsible_person_always_takes_the_conformity_duties_away, outside_a_data_space_is_always_not_applicable, citations_are_fixed_whichever_limb_gives_not_met, every_presumption_true_meets_every_point]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
