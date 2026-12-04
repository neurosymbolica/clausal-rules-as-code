% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4, decide_gdpr_compensation_and_liability/2, gdpr_compensation_and_liability_status/2, gdpr_compensation_and_liability_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_subject/1, gdpr_compensation_and_liability_profile_for/2]).

expected_result(controller_liable, liable_for_damage).
expected_result(controller_exempt, exempt_from_liability).
expected_result(controller_not_involved, not_liable_for_damage).
expected_result(processor_liable_instructions, liable_for_damage).
expected_result(processor_no_breach, not_liable_for_damage).
expected_result(no_damage, right_not_established).
expected_result(no_infringement, right_not_established).
expected_result(no_causal_link, right_not_established).
expected_result(inside_statement_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - absent])])).
expected_result(undecided_role_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - absent])])).
expected_result(undecided_role_named, indeterminate([party_role])).
expected_result(outside_judgement_absent, indeterminate([damage_suffered])).
expected_result(processor_limb_key_absent, indeterminate([processor_acted_outside_or_contrary_to_lawful_instructions])).
expected_result(outside_unsure, needs_legal_review(open_textured(infringement_of_the_regulation_occurred, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - unsure, damage_resulted_from_the_infringement - true])])).
expected_result(inside_unsure, needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true])])).
expected_result(input_unknown_key, input_problems([unknown_key(colour)])).
expected_result(input_duplicate_key, input_problems([duplicate_key(damage_suffered)])).
expected_result(input_wrong_type_crisp, input_problems([wrong_type(involved_in_the_processing)])).
expected_result(input_not_attribute_list, input_problems([wrong_type(profile)])).

expected_citations(liable_for_damage, [cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]).
expected_citations(exempt_from_liability, [cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]).
expected_citations(not_liable_for_damage, [cite(eu_reg_2016_679_art_82_2)]).
expected_citations(right_not_established, [cite(eu_reg_2016_679_art_82_1)]).

subject_answers(Subject, Answers) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    findall(Result, compensation_liability(Profile, Result, _Basis, _Citations), Answers).

test(every_subject_has_an_expected_result) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    findall(Subject, expected_result(Subject, _), Expected),
    sort(Subjects, SubjectSet),
    sort(Expected, SubjectSet).
test(every_subject_yields_exactly_its_expected_result) :-
    findall(Subject - Answers, (expected_result(Subject, _), subject_answers(Subject, Answers)), Observed),
    findall(Subject - [Result], expected_result(Subject, Result), Wanted),
    Observed == Wanted.
test(final_answers_carry_their_citation_set) :-
    findall(Subject - Sorted, (expected_result(Subject, Result), expected_citations(Result, _), gdpr_compensation_and_liability_profile_for(Subject, Profile), compensation_liability(Profile, Result, _Basis, Citations), sort(Citations, Sorted)), Observed),
    findall(Subject - Wanted, (expected_result(Subject, Result), expected_citations(Result, Wanted)), WantedList),
    Observed == WantedList.
test(non_final_answers_carry_no_basis_and_no_citation) :-
    findall(Basis - Citations, (expected_result(Subject, Result), compound(Result), gdpr_compensation_and_liability_profile_for(Subject, Profile), compensation_liability(Profile, Result, Basis, Citations)), Observed),
    sort(Observed, [[] - []]).
test(the_exempt_basis_copies_the_attestation) :-
    gdpr_compensation_and_liability_profile_for(controller_exempt, Profile),
    compensation_liability(Profile, _Result, Basis, _Citations),
    Basis == [outside_fact(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, url(address, retrieved))))].
test(the_document_evidence_is_copied_as_supplied) :-
    gdpr_compensation_and_liability_profile_for(processor_liable_instructions, Profile),
    compensation_liability(Profile, liable_for_damage, Basis, _Citations),
    Basis == [outside_fact(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, document(upload, digest))))].
test(the_verdict_carries_a_citation) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    decide_gdpr_compensation_and_liability(Profile, gdpr_compensation_and_liability_verdict(liable_for_damage, [_FirstCitation|_OtherCitations])).
test(the_four_final_results_are_enumerated_over_the_subjects) :-
    findall(Status, (gdpr_compensation_and_liability_subject(Subject), gdpr_compensation_and_liability_profile_for(Subject, Profile), gdpr_compensation_and_liability_status(Profile, Status), atom(Status)), Statuses),
    sort(Statuses, [exempt_from_liability, liable_for_damage, not_liable_for_damage, right_not_established]).
test(the_checklist_reads_out_a_cite_on_every_row) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_checklist(Profile, Items),
    Items == [item(damage, met, cite(eu_reg_2016_679_art_82_1)), item(infringement, met, cite(eu_reg_2016_679_art_82_1)), item(causal_link, met, cite(eu_reg_2016_679_art_82_1)), item(liability_limb, met, cite(eu_reg_2016_679_art_82_2)), item(no_exemption, met, cite(eu_reg_2016_679_art_82_3))].

cp_test_names([every_subject_has_an_expected_result, every_subject_yields_exactly_its_expected_result, final_answers_carry_their_citation_set, non_final_answers_carry_no_basis_and_no_citation, the_exempt_basis_copies_the_attestation, the_document_evidence_is_copied_as_supplied, the_verdict_carries_a_citation, the_four_final_results_are_enumerated_over_the_subjects, the_checklist_reads_out_a_cite_on_every_row]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
