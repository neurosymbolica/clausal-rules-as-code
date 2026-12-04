% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_kernel, [gdpr_compensation_and_liability_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_citations, [citation/2, implements/1]).

test(the_final_result_atoms_are_distinct) :-
    Atoms = [right_not_established, not_liable_for_damage, exempt_from_liability, liable_for_damage],
    sort(Atoms, Sorted),
    length(Sorted, Count),
    Count == 4,
    dif(right_not_established, not_liable_for_damage),
    dif(right_not_established, exempt_from_liability),
    dif(right_not_established, liable_for_damage),
    dif(not_liable_for_damage, exempt_from_liability),
    dif(not_liable_for_damage, liable_for_damage),
    dif(exempt_from_liability, liable_for_damage).
test(the_party_roles_are_distinct) :-
    dif(controller, processor).
test(the_judgement_values_are_distinct) :-
    dif(true, unsure),
    dif(false, unsure),
    dif(true, false).
test(the_markers_are_distinct) :-
    dif(absent, not_attempted).
test(the_open_textured_referral_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true])]),
    Result = needs_legal_review(open_textured(Input, Citation), [inputs_relied_on(PairList)]),
    Input == damage_suffered,
    Citation == cite(eu_reg_2016_679_art_82_1),
    PairList == [damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true].
test(the_cross_reference_referral_builds_and_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([not_in_any_way_responsible_for_the_event - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Resolved, Status), inputs_relied_on(PairList)]),
    Citation == cite(eu_reg_2016_679_art_82_3),
    Target == cite(non_responsibility_statement),
    Resolved == Target,
    Status == not_attempted,
    PairList == [not_in_any_way_responsible_for_the_event - absent].
test(the_indeterminate_result_names_one_key) :-
    Result = indeterminate([party_role]),
    Result = indeterminate([Missing]),
    Missing == party_role.
test(the_basis_copies_the_attested_statement) :-
    Attested = attested(true, attestation(host, moment, reason, none)),
    Basis = [outside_fact(not_in_any_way_responsible_for_the_event, Attested)],
    Basis = [outside_fact(Fact, Copied)],
    Fact == not_in_any_way_responsible_for_the_event,
    Copied == Attested.
test(the_input_problems_result_builds_and_destructures) :-
    Result = input_problems([wrong_type(party_role), unknown_key(colour)]),
    Result = input_problems([First, Second]),
    First == wrong_type(party_role),
    Second == unknown_key(colour).
test(the_right_to_compensation_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_82_1, _Record).
test(the_liability_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_82_2, _Record).
test(the_exemption_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_82_3, _Record).
test(the_outside_fact_target_is_recorded) :-
    citation(non_responsibility_statement, _Record).
test(the_record_carries_label_reference_and_verbatim) :-
    citation(eu_reg_2016_679_art_82_3, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(the_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_82_1).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_compensation_and_liability_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, unsure), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))],
    findall(Problems, gdpr_compensation_and_liability_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_wrong_role_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(party_role, bystander)], Problems),
    Problems == [wrong_type(party_role)].
test(an_unsure_crisp_key_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(involved_in_the_processing, unsure)], Problems),
    Problems == [wrong_type(involved_in_the_processing)].
test(a_repeated_key_is_a_duplicate) :-
    gdpr_compensation_and_liability_input_problems([attribute(party_role, controller), attribute(party_role, processor)], Problems),
    Problems == [duplicate_key(party_role)].
test(a_key_outside_the_contract_is_unknown) :-
    gdpr_compensation_and_liability_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(a_term_that_is_not_a_list_is_a_wrong_profile) :-
    gdpr_compensation_and_liability_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2016_679_art_82_7).
test(a_well_formed_profile_is_not_a_wrong_profile, fail) :-
    gdpr_compensation_and_liability_input_problems([attribute(party_role, processor)], [wrong_type(profile)]).

cp_test_names([the_final_result_atoms_are_distinct, the_party_roles_are_distinct, the_judgement_values_are_distinct, the_markers_are_distinct, the_open_textured_referral_builds_and_destructures, the_cross_reference_referral_builds_and_destructures, the_indeterminate_result_names_one_key, the_basis_copies_the_attested_statement, the_input_problems_result_builds_and_destructures, the_right_to_compensation_citation_is_recorded, the_liability_citation_is_recorded, the_exemption_citation_is_recorded, the_outside_fact_target_is_recorded, the_record_carries_label_reference_and_verbatim, the_marker_holds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_wrong_role_is_a_wrong_type, an_unsure_crisp_key_is_a_wrong_type, a_repeated_key_is_a_duplicate, a_key_outside_the_contract_is_unknown, a_term_that_is_not_a_list_is_a_wrong_profile]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key, a_well_formed_profile_is_not_a_wrong_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
