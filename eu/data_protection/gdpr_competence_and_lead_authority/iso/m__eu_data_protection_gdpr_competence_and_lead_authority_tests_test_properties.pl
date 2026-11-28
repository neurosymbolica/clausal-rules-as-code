% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, interlocutor_check/3, decide_gdpr_competence_and_lead_authority/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_subject/1, gdpr_competence_and_lead_authority_profile_for/2]).

query(lead_authority_check).
query(case_handling_check).
query(interlocutor_check).

citation_vocabulary(lead_authority_check, [eu_reg_2016_679_art_55_1, eu_reg_2016_679_art_55_2, eu_reg_2016_679_art_56_1]).
citation_vocabulary(case_handling_check, [eu_reg_2016_679_art_55_1, eu_reg_2016_679_art_55_2, eu_reg_2016_679_art_56_1, eu_reg_2016_679_art_56_2, eu_reg_2016_679_art_56_3, eu_reg_2016_679_art_56_4, eu_reg_2016_679_art_56_5]).
citation_vocabulary(interlocutor_check, [eu_reg_2016_679_art_55_1, eu_reg_2016_679_art_55_2, eu_reg_2016_679_art_56_6]).

outcome_vocabulary(lead_authority_check, [gdpr_does_not_apply, article_55_2_applies, no_lead_processing_not_cross_border, no_lead_main_or_single_establishment_not_identified, lead_authority_of_the_main_or_single_establishment]).
outcome_vocabulary(case_handling_check, [gdpr_does_not_apply, article_55_2_applies, no_lead_processing_not_cross_border, no_lead_main_or_single_establishment_not_identified, seized_authority_is_the_lead, not_a_local_case_lead_authority_handles, local_case_handled_by_the_lead_under_article_60, local_case_handled_by_the_informing_authority, local_case_awaiting_the_lead_decision]).
outcome_vocabulary(interlocutor_check, [gdpr_does_not_apply, article_55_2_applies, no_lead_processing_not_cross_border, no_lead_main_or_single_establishment_not_identified, is_the_sole_interlocutor, is_not_the_sole_interlocutor]).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

subject_answer(Query, Subject, Result, Citations) :-
    query(Query),
    gdpr_competence_and_lead_authority_subject(Subject),
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations).

answer_count(Query, Subject, Count) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

subject_classifies(Subject) :-
    gdpr_competence_and_lead_authority_subject(Subject),
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, _Verdict).

in_vocabulary(Query - Key) :-
    citation_vocabulary(Query, Keys),
    member(Key, Keys).

well_formed_final(Query - competence_result(Outcome, Authority)) :-
    outcome_vocabulary(Query, Outcomes),
    member(Outcome, Outcomes),
    authority_form(Authority).

authority_form(no_authority_named).
authority_form(supervisory_authority_of(MemberState)) :-
    atom(MemberState).

no_repeated_citation(Citations) :-
    sort(Citations, Set),
    length(Citations, Length),
    length(Set, Length).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_competence_and_lead_authority_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_gives_exactly_one_answer_per_subject) :-
    findall(Count, (query(Query), gdpr_competence_and_lead_authority_subject(Subject), answer_count(Query, Subject, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(citation_completeness_only_the_query_vocabulary) :-
    findall(Query - Key, (subject_answer(Query, _, _, Citations), member(cite(Key), Citations)), Pairs),
    Pairs = [_|_],
    maplist(in_vocabulary, Pairs).
test(status_answers_carry_no_citation) :-
    findall(Citations, (subject_answer(_, _, Result, Citations), status_result(Result)), AllCitations),
    AllCitations = [_|_],
    sort(AllCitations, [[]]).
test(final_answers_are_well_formed) :-
    findall(Query - Result, (subject_answer(Query, _, Result, _), Result = competence_result(_, _)), Finals),
    Finals = [_|_],
    maplist(well_formed_final, Finals).
test(final_citations_hold_each_key_once) :-
    findall(Citations, subject_answer(_, _, _, Citations), AllCitations),
    maplist(no_repeated_citation, AllCitations).
test(a_key_the_lead_query_does_not_read_never_changes_its_answer) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Base),
    append(Base, [attribute(interlocutor_member_state, france), attribute(seized_authority_member_state, spain), attribute(lead_authority_decision, not_yet_decided)], Extended),
    findall(Result - Citations, lead_authority_check(Base, Result, Citations), BaseAnswers),
    findall(Result - Citations, lead_authority_check(Extended, Result, Citations), ExtendedAnswers),
    BaseAnswers == ExtendedAnswers.
test(a_key_the_interlocutor_query_does_not_read_never_changes_its_answer) :-
    gdpr_competence_and_lead_authority_profile_for(interlocutor_is_another_authority, Base),
    append(Base, [attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure)], Extended),
    findall(Result, interlocutor_check(Base, Result, _), BaseResults),
    findall(Result, interlocutor_check(Extended, Result, _), ExtendedResults),
    BaseResults == ExtendedResults.
test(the_key_order_of_the_profile_never_changes_the_answer) :-
    gdpr_competence_and_lead_authority_profile_for(case_local_handled_by_the_informing_authority, Profile),
    reverse(Profile, Reversed),
    findall(Result, case_handling_check(Profile, Result, _), Results),
    findall(Result, case_handling_check(Reversed, Result, _), ReversedResults),
    Results == ReversedResults.

cp_test_names([totality_every_subject_classifies, determinism_every_query_gives_exactly_one_answer_per_subject, citation_completeness_only_the_query_vocabulary, status_answers_carry_no_citation, final_answers_are_well_formed, final_citations_hold_each_key_once, a_key_the_lead_query_does_not_read_never_changes_its_answer, a_key_the_interlocutor_query_does_not_read_never_changes_its_answer, the_key_order_of_the_profile_never_changes_the_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
