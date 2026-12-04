% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(formalize_lib, [not_member/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [decide_gdpr_common_definitions_roles_and_establishments/2, party_is_controller/2, party_is_processor/2, genetic_data/2, biometric_data/2, data_concerning_health/2, main_establishment/2, enterprise/2, group_of_undertakings/2, supervisory_authority_concerned/2, cross_border_processing/2, relevant_and_reasoned_objection/2, roles_and_establishments_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_fixtures, [gdpr_common_definitions_roles_and_establishments_subject/1, gdpr_common_definitions_roles_and_establishments_profile_for/2]).

relation_name(party_is_controller).
relation_name(party_is_processor).
relation_name(genetic_data).
relation_name(biometric_data).
relation_name(data_concerning_health).
relation_name(main_establishment).
relation_name(enterprise).
relation_name(group_of_undertakings).
relation_name(supervisory_authority_concerned).
relation_name(cross_border_processing).
relation_name(relevant_and_reasoned_objection).

relation_answer(party_is_controller, Profile, Answer) :-
    party_is_controller(Profile, Answer).
relation_answer(party_is_processor, Profile, Answer) :-
    party_is_processor(Profile, Answer).
relation_answer(genetic_data, Profile, Answer) :-
    genetic_data(Profile, Answer).
relation_answer(biometric_data, Profile, Answer) :-
    biometric_data(Profile, Answer).
relation_answer(data_concerning_health, Profile, Answer) :-
    data_concerning_health(Profile, Answer).
relation_answer(main_establishment, Profile, Answer) :-
    main_establishment(Profile, Answer).
relation_answer(enterprise, Profile, Answer) :-
    enterprise(Profile, Answer).
relation_answer(group_of_undertakings, Profile, Answer) :-
    group_of_undertakings(Profile, Answer).
relation_answer(supervisory_authority_concerned, Profile, Answer) :-
    supervisory_authority_concerned(Profile, Answer).
relation_answer(cross_border_processing, Profile, Answer) :-
    cross_border_processing(Profile, Answer).
relation_answer(relevant_and_reasoned_objection, Profile, Answer) :-
    relevant_and_reasoned_objection(Profile, Answer).

subject_relation_answer(Subject, Relation, Answer) :-
    gdpr_common_definitions_roles_and_establishments_subject(Subject),
    gdpr_common_definitions_roles_and_establishments_profile_for(Subject, Profile),
    relation_name(Relation),
    relation_answer(Relation, Profile, Answer).

answer_count(Subject, Relation, Count) :-
    gdpr_common_definitions_roles_and_establishments_subject(Subject),
    gdpr_common_definitions_roles_and_establishments_profile_for(Subject, Profile),
    relation_name(Relation),
    findall(Answer, relation_answer(Relation, Profile, Answer), Answers),
    length(Answers, Count).

outside_facts_count(Subject, Count) :-
    gdpr_common_definitions_roles_and_establishments_subject(Subject),
    gdpr_common_definitions_roles_and_establishments_profile_for(Subject, Profile),
    findall(OutsideFacts, roles_and_establishments_outside_facts(Profile, OutsideFacts), Results),
    length(Results, Count).

input_check_count(Subject, Count) :-
    gdpr_common_definitions_roles_and_establishments_subject(Subject),
    gdpr_common_definitions_roles_and_establishments_profile_for(Subject, Profile),
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems), Results),
    length(Results, Count).

subject_classifies(Subject) :-
    gdpr_common_definitions_roles_and_establishments_subject(Subject),
    gdpr_common_definitions_roles_and_establishments_profile_for(Subject, Profile),
    decide_gdpr_common_definitions_roles_and_establishments(Profile, _Verdict).

citation_shape(definition_answer(input_problems(_), _, []), unanswered).
citation_shape(definition_answer(met, _, [_|_]), cited).
citation_shape(definition_answer(not_met, _, [_|_]), cited).
citation_shape(definition_answer(indeterminate(_), _, [_|_]), cited).
citation_shape(definition_answer(needs_legal_review(_, _), _, [_|_]), cited).

non_final_ground(definition_answer(indeterminate(_), Ground, _), Ground).
non_final_ground(definition_answer(needs_legal_review(_, _), Ground, _), Ground).
non_final_ground(definition_answer(input_problems(_), Ground, _), Ground).

citation_vocabulary([eu_reg_2016_679_art_4_1, eu_reg_2016_679_art_4_7, eu_reg_2016_679_art_4_8, eu_reg_2016_679_art_4_13, eu_reg_2016_679_art_4_14, eu_reg_2016_679_art_4_15, eu_reg_2016_679_art_4_16, eu_reg_2016_679_art_4_16_a, eu_reg_2016_679_art_4_16_b, eu_reg_2016_679_art_4_18, eu_reg_2016_679_art_4_19, eu_reg_2016_679_art_4_22, eu_reg_2016_679_art_4_22_a, eu_reg_2016_679_art_4_22_b, eu_reg_2016_679_art_4_22_c, eu_reg_2016_679_art_4_23, eu_reg_2016_679_art_4_23_a, eu_reg_2016_679_art_4_23_b, eu_reg_2016_679_art_4_24, union_or_member_state_law_providing_for_controller]).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_common_definitions_roles_and_establishments_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_relation_answers_exactly_once_on_every_subject) :-
    findall(Count, answer_count(_, _, Count), Counts),
    sort(Counts, [1]).
test(determinism_outside_facts_answer_exactly_once_on_every_subject) :-
    findall(Count, outside_facts_count(_, Count), Counts),
    sort(Counts, [1]).
test(determinism_the_input_check_answers_exactly_once_on_every_subject) :-
    findall(Count, input_check_count(_, Count), Counts),
    sort(Counts, [1]).
test(every_answer_is_cited_unless_it_reports_input_problems) :-
    findall(Answer, subject_relation_answer(_, _, Answer), Answers),
    findall(Shape, (subject_relation_answer(_, _, Answer), citation_shape(Answer, Shape)), Shapes),
    length(Answers, AnswerCount),
    length(Shapes, AnswerCount),
    sort(Shapes, [cited, unanswered]).
test(every_citation_is_a_cite_term_of_the_vocabulary) :-
    findall(Citation, (subject_relation_answer(_, _, definition_answer(_, _, Citations)), member(Citation, Citations)), AllCitations),
    findall(CitationKey, member(cite(CitationKey), AllCitations), CitationKeys),
    length(AllCitations, CitationCount),
    length(CitationKeys, CitationCount),
    sort(CitationKeys, UsedKeys),
    citation_vocabulary(Vocabulary),
    subtract(UsedKeys, Vocabulary, Strays),
    Strays == [].
test(every_non_final_status_has_ground_none) :-
    findall(Ground, (subject_relation_answer(_, _, Answer), non_final_ground(Answer, Ground)), Grounds),
    sort(Grounds, [none]).
test(an_outside_fact_is_never_a_missing_key) :-
    findall(MissingKey, (subject_relation_answer(_, _, definition_answer(indeterminate(MissingKeys), _, _)), member(MissingKey, MissingKeys)), AllMissingKeys),
    AllMissingKeys = [_|_],
    not_member(party_provided_for_as_controller_by_law, AllMissingKeys).
test(unread_keys_do_not_change_the_enterprise_answer) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_engaged, NarrowProfile),
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, FullProfile),
    enterprise(NarrowProfile, NarrowAnswer),
    enterprise(FullProfile, FullAnswer),
    NarrowAnswer == FullAnswer.
test(unread_keys_do_not_change_the_objection_answer) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_relevant_and_reasoned, NarrowProfile),
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, FullProfile),
    relevant_and_reasoned_objection(NarrowProfile, NarrowAnswer),
    relevant_and_reasoned_objection(FullProfile, FullAnswer),
    NarrowAnswer == FullAnswer.
test(the_processor_path_never_reads_the_decision_keys) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_main_processing, NarrowProfile),
    main_establishment(NarrowProfile, NarrowAnswer),
    main_establishment([attribute(decisions_taken_in_other_union_establishment, true), attribute(other_establishment_can_have_decisions_implemented, unsure)|NarrowProfile], WiderAnswer),
    NarrowAnswer == WiderAnswer.

cp_test_names([totality_every_subject_classifies, determinism_every_relation_answers_exactly_once_on_every_subject, determinism_outside_facts_answer_exactly_once_on_every_subject, determinism_the_input_check_answers_exactly_once_on_every_subject, every_answer_is_cited_unless_it_reports_input_problems, every_citation_is_a_cite_term_of_the_vocabulary, every_non_final_status_has_ground_none, an_outside_fact_is_never_a_missing_key, unread_keys_do_not_change_the_enterprise_answer, unread_keys_do_not_change_the_objection_answer, the_processor_path_never_reads_the_decision_keys]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
