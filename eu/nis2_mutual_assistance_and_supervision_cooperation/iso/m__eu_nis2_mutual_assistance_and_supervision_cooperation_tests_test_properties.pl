% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [supervision_cooperation_duties/3, mutual_assistance_request_outcome/3, joint_supervisory_action_status/3, decide_nis2_mutual_assistance_and_supervision_cooperation/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_fixtures, [nis2_mutual_assistance_and_supervision_cooperation_subject/1, nis2_mutual_assistance_and_supervision_cooperation_profile_for/2]).

contract_query(supervision_cooperation_duties).
contract_query(mutual_assistance_request_outcome).
contract_query(joint_supervisory_action_status).

query_answer(Query, Subject, Result, Citations) :-
    contract_query(Query),
    nis2_mutual_assistance_and_supervision_cooperation_subject(Subject),
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations).

answer_count(Query, Subject, Count) :-
    contract_query(Query),
    nis2_mutual_assistance_and_supervision_cooperation_subject(Subject),
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

query_citation(supervision_cooperation_duties - eu_dir_2022_2555_art_31_3).
query_citation(supervision_cooperation_duties - eu_dir_2022_2555_art_37_1).
query_citation(supervision_cooperation_duties - eu_dir_2022_2555_art_37_1_a).
query_citation(mutual_assistance_request_outcome - eu_dir_2022_2555_art_37_1).
query_citation(mutual_assistance_request_outcome - eu_dir_2022_2555_art_37_1_c).
query_citation(joint_supervisory_action_status - eu_dir_2022_2555_art_37_2).

status_compound(indeterminate(_)).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems(_)).

final_result(required(_)).
final_result(no_cooperation_duty).
final_result(no_cross_border_situation).
final_result(no_assistance_duty).
final_result(assistance_required).
final_result(refusal_permitted(_)).
final_result(joint_supervisory_action_permitted).
final_result(joint_supervisory_action_not_permitted).

non_empty_list([_|_]).

written_once(Citations) :-
    sort(Citations, CitationSet),
    length(Citations, Count),
    length(CitationSet, Count).

single_atom_list([KeyName]) :-
    atom(KeyName).

duty_order([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]).

consultee_order([other_competent_authorities_concerned, commission, enisa]).

in_duty_order(Duties) :-
    duty_order(Order),
    subsequence(Duties, Order).

in_consultee_order(Consultees) :-
    consultee_order(Order),
    subsequence(Consultees, Order).

subsequence([], _).
subsequence([Element|Elements], [Element|Others]) :-
    subsequence(Elements, Others).
subsequence([Element|Elements], [Other|Others]) :-
    dif(Element, Other),
    subsequence([Element|Elements], Others).

refused_by_every_query(Subject) :-
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, Problems),
    supervision_cooperation_duties(Profile, input_problems(Problems), []),
    mutual_assistance_request_outcome(Profile, input_problems(Problems), []),
    joint_supervisory_action_status(Profile, input_problems(Problems), []).

key_values(authority_addressing_incident_resulting_in_personal_data_breach, [absent, true, false]).
key_values(entity_provides_services_in_more_than_one_member_state, [absent, true, false]).
key_values(entity_network_and_information_systems_located_in_other_member_state, [absent, true, false]).
key_values(authority_applying_supervisory_or_enforcement_measures, [absent, true, false]).
key_values(assistance_request_substantiated, [absent, true, false, unsure]).
key_values(requested_authority_lacks_competence, [absent, true, false]).
key_values(requested_assistance_not_proportionate_to_supervisory_tasks, [absent, true, false, unsure]).
key_values(request_contrary_to_essential_security_interests, [absent, true, false, unsure]).
key_values(member_state_concerned_requested_commission_and_enisa_consultation, [absent, true, false]).
key_values(joint_supervisory_action_commonly_agreed, [absent, true, false]).
key_values(joint_supervisory_action_appropriate, [absent, true, false, unsure]).

query_keys(supervision_cooperation_duties, [authority_addressing_incident_resulting_in_personal_data_breach, entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, authority_applying_supervisory_or_enforcement_measures]).
query_keys(mutual_assistance_request_outcome, [entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, assistance_request_substantiated, requested_authority_lacks_competence, requested_assistance_not_proportionate_to_supervisory_tasks, request_contrary_to_essential_security_interests, member_state_concerned_requested_commission_and_enisa_consultation]).
query_keys(joint_supervisory_action_status, [joint_supervisory_action_commonly_agreed, joint_supervisory_action_appropriate]).

grid_pairs([], []).
grid_pairs([KeyName|KeyNames], [KeyName - Value|Pairs]) :-
    key_values(KeyName, Values),
    member(Value, Values),
    grid_pairs(KeyNames, Pairs).

state_profile([], []).
state_profile([_ - absent|Pairs], Profile) :-
    state_profile(Pairs, Profile).
state_profile([KeyName - Value|Pairs], [attribute(KeyName, Value)|Profile]) :-
    dif(Value, absent),
    state_profile(Pairs, Profile).

grid_count(Query, Count) :-
    query_keys(Query, KeyNames),
    grid_pairs(KeyNames, Pairs),
    state_profile(Pairs, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

grid_answer(Query, Result, Citations) :-
    query_keys(Query, KeyNames),
    grid_pairs(KeyNames, Pairs),
    state_profile(Pairs, Profile),
    call(Query, Profile, Result, Citations).

subject_classifies(Subject) :-
    nis2_mutual_assistance_and_supervision_cooperation_subject(Subject),
    nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile),
    decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, nis2_mutual_assistance_and_supervision_cooperation_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(every_query_yields_exactly_one_answer_per_subject) :-
    findall(Count, answer_count(_, _, Count), Counts),
    sort(Counts, [1]).
test(the_input_check_yields_exactly_one_answer_per_subject) :-
    findall(Count, (nis2_mutual_assistance_and_supervision_cooperation_subject(Subject), nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile), findall(Problems, nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, Problems), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(duties_grid_is_total_and_deterministic) :-
    findall(Count, grid_count(supervision_cooperation_duties, Count), Counts),
    length(Counts, 81),
    sort(Counts, [1]).
test(request_grid_is_total_and_deterministic) :-
    findall(Count, grid_count(mutual_assistance_request_outcome, Count), Counts),
    length(Counts, 5184),
    sort(Counts, [1]).
test(joint_grid_is_total_and_deterministic) :-
    findall(Count, grid_count(joint_supervisory_action_status, Count), Counts),
    length(Counts, 12),
    sort(Counts, [1]).
test(every_query_cites_only_its_lexicon_keys) :-
    findall(Query - KeyName, (query_answer(Query, _, _, Citations), member(cite(KeyName), Citations)), QueryKeys),
    sort(QueryKeys, QueryKeySet),
    QueryKeySet = [_|_],
    maplist(query_citation, QueryKeySet).
test(grid_answers_cite_only_their_lexicon_keys) :-
    findall(Query - KeyName, (contract_query(Query), grid_answer(Query, _, Citations), member(cite(KeyName), Citations)), QueryKeys),
    sort(QueryKeys, QueryKeySet),
    maplist(query_citation, QueryKeySet).
test(every_status_compound_has_no_citation) :-
    findall(Citations, (query_answer(_, _, Result, Citations), status_compound(Result)), CitationLists),
    sort(CitationLists, [[]]).
test(every_final_answer_is_cited_once_per_key) :-
    findall(Citations, (query_answer(_, _, Result, Citations), final_result(Result)), CitationLists),
    CitationLists = [_|_],
    maplist(non_empty_list, CitationLists),
    maplist(written_once, CitationLists).
test(every_indeterminate_names_exactly_one_key) :-
    findall(MissingKeys, (contract_query(Query), grid_answer(Query, indeterminate(MissingKeys), _)), KeyLists),
    KeyLists = [_|_],
    maplist(single_atom_list, KeyLists).
test(every_duty_list_is_in_duty_order) :-
    findall(Duties, grid_answer(supervision_cooperation_duties, required(Duties), _), DutyLists),
    DutyLists = [_|_],
    maplist(non_empty_list, DutyLists),
    maplist(in_duty_order, DutyLists).
test(every_consultee_list_is_in_consultee_order) :-
    findall(Consultees, grid_answer(mutual_assistance_request_outcome, refusal_permitted(Consultees), _), ConsulteeLists),
    ConsulteeLists = [_|_],
    maplist(in_consultee_order, ConsulteeLists).
test(input_problems_are_answered_first_by_every_query) :-
    findall(Subject, (nis2_mutual_assistance_and_supervision_cooperation_subject(Subject), nis2_mutual_assistance_and_supervision_cooperation_profile_for(Subject, Profile), nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [_|_])), RefusedSubjects),
    RefusedSubjects = [_|_],
    maplist(refused_by_every_query, RefusedSubjects).

cp_test_names([totality_every_subject_classifies, every_query_yields_exactly_one_answer_per_subject, the_input_check_yields_exactly_one_answer_per_subject, duties_grid_is_total_and_deterministic, request_grid_is_total_and_deterministic, joint_grid_is_total_and_deterministic, every_query_cites_only_its_lexicon_keys, grid_answers_cite_only_their_lexicon_keys, every_status_compound_has_no_citation, every_final_answer_is_cited_once_per_key, every_indeterminate_names_exactly_one_key, every_duty_list_is_in_duty_order, every_consultee_list_is_in_consultee_order, input_problems_are_answered_first_by_every_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
