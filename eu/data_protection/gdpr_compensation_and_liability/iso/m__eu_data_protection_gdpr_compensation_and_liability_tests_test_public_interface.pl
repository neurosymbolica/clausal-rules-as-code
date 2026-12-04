% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [decide_gdpr_compensation_and_liability/2, gdpr_compensation_and_liability_status/2, gdpr_compensation_and_liability_checklist/2, gdpr_compensation_and_liability_decision_resolvable/1, gdpr_compensation_and_liability_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_subject/1, gdpr_compensation_and_liability_profile_for/2, gdpr_compensation_and_liability_assess/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_kernel, [gdpr_compensation_and_liability_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_queries, [gdpr_compensation_and_liability_what_if/4, gdpr_compensation_and_liability_profile_keys/1]).

expected_status(controller_liable, liable_for_damage).
expected_status(controller_exempt, exempt_from_liability).
expected_status(controller_not_involved, not_liable_for_damage).
expected_status(processor_liable_instructions, liable_for_damage).
expected_status(processor_no_breach, not_liable_for_damage).
expected_status(no_damage, right_not_established).
expected_status(no_infringement, right_not_established).
expected_status(no_causal_link, right_not_established).
expected_status(inside_statement_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - absent])])).
expected_status(undecided_role_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - absent])])).
expected_status(undecided_role_named, indeterminate([party_role])).
expected_status(outside_judgement_absent, indeterminate([damage_suffered])).
expected_status(processor_limb_key_absent, indeterminate([processor_acted_outside_or_contrary_to_lawful_instructions])).
expected_status(outside_unsure, needs_legal_review(open_textured(infringement_of_the_regulation_occurred, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - unsure, damage_resulted_from_the_infringement - true])])).
expected_status(inside_unsure, needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true])])).
expected_status(input_unknown_key, input_problems([unknown_key(colour)])).
expected_status(input_duplicate_key, input_problems([duplicate_key(damage_suffered)])).
expected_status(input_wrong_type_crisp, input_problems([wrong_type(involved_in_the_processing)])).
expected_status(input_not_attribute_list, input_problems([wrong_type(profile)])).

resolves_as_expected(Subject) :-
    expected_status(Subject, Expected),
    gdpr_compensation_and_liability_assess(Subject, gdpr_compensation_and_liability_verdict(Status, _Citations)),
    Status == Expected.

has_one_answer(Subject) :-
    findall(Verdict, gdpr_compensation_and_liability_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

has_a_checklist(Subject) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    gdpr_compensation_and_liability_checklist(Profile, [_FirstItem|_OtherItems]).

checklist_is_cited(Subject) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    gdpr_compensation_and_liability_checklist(Profile, Items),
    maplist(item_is_cited, Items).

item_is_cited(item(_Identifier, _Status, cite(Key))) :-
    atom(Key).

test(every_subject_has_an_expectation_and_back) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    sort(Subjects, SortedSubjects),
    sort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected.
test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    maplist(resolves_as_expected, Subjects).
test(every_subject_has_exactly_one_answer) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    maplist(has_one_answer, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    maplist(has_a_checklist, Subjects).
test(every_checklist_item_carries_a_cite) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    maplist(checklist_is_cited, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    maplist(subject_resolvable, Subjects).
test(controller_liable_is_liable_for_damage) :-
    gdpr_compensation_and_liability_assess(controller_liable, gdpr_compensation_and_liability_verdict(liable_for_damage, Citations)),
    sort(Citations, [cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]).
test(controller_liable_copies_the_attestation_into_the_basis) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    compensation_liability(Profile, liable_for_damage, Basis, _Citations),
    Basis == [outside_fact(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))].
test(processor_liable_copies_document_evidence_into_the_basis) :-
    gdpr_compensation_and_liability_profile_for(processor_liable_instructions, Profile),
    compensation_liability(Profile, liable_for_damage, Basis, _Citations),
    Basis = [outside_fact(not_in_any_way_responsible_for_the_event, attested(false, attestation(_By, _At, _Reason, Evidence)))],
    Evidence == document(upload, digest).
test(controller_exempt_is_exempt_from_liability) :-
    gdpr_compensation_and_liability_assess(controller_exempt, gdpr_compensation_and_liability_verdict(exempt_from_liability, Citations)),
    sort(Citations, [cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]).
test(controller_exempt_copies_the_attestation_exactly) :-
    gdpr_compensation_and_liability_profile_for(controller_exempt, Profile),
    compensation_liability(Profile, exempt_from_liability, Basis, _Citations),
    Basis == [outside_fact(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, url(address, retrieved))))].
test(controller_not_involved_is_not_liable) :-
    gdpr_compensation_and_liability_assess(controller_not_involved, gdpr_compensation_and_liability_verdict(not_liable_for_damage, [cite(eu_reg_2016_679_art_82_2)])).
test(controller_not_involved_has_an_empty_basis) :-
    gdpr_compensation_and_liability_profile_for(controller_not_involved, Profile),
    compensation_liability(Profile, not_liable_for_damage, [], _Citations).
test(processor_with_instructions_breach_is_liable) :-
    gdpr_compensation_and_liability_status_of(processor_liable_instructions, liable_for_damage).
test(processor_with_no_breach_is_not_liable) :-
    gdpr_compensation_and_liability_status_of(processor_no_breach, not_liable_for_damage).
test(no_damage_is_right_not_established) :-
    gdpr_compensation_and_liability_assess(no_damage, gdpr_compensation_and_liability_verdict(right_not_established, [cite(eu_reg_2016_679_art_82_1)])).
test(no_infringement_is_right_not_established) :-
    gdpr_compensation_and_liability_status_of(no_infringement, right_not_established).
test(no_causal_link_is_right_not_established) :-
    gdpr_compensation_and_liability_status_of(no_causal_link, right_not_established).
test(inside_statement_absent_is_referred_on_the_statement) :-
    gdpr_compensation_and_liability_status_of(inside_statement_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), _Context)).
test(inside_statement_absent_has_empty_basis_and_citations) :-
    gdpr_compensation_and_liability_profile_for(inside_statement_absent, Profile),
    compensation_liability(Profile, needs_legal_review(_, _), [], []).
test(the_referral_context_carries_no_optional_provenance) :-
    gdpr_compensation_and_liability_status_of(inside_statement_absent, needs_legal_review(_Reason, Context)),
    Context = [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on(_Pairs)].
test(undecided_role_absent_is_referred_on_the_statement) :-
    gdpr_compensation_and_liability_status_of(undecided_role_absent, needs_legal_review(cross_reference_unresolved(_, _), _Context)).
test(undecided_role_named_asks_for_party_role) :-
    gdpr_compensation_and_liability_status_of(undecided_role_named, indeterminate([party_role])).
test(processor_limb_key_absent_asks_for_the_instructions_key) :-
    gdpr_compensation_and_liability_status_of(processor_limb_key_absent, indeterminate([processor_acted_outside_or_contrary_to_lawful_instructions])).
test(outside_judgement_absent_asks_for_damage) :-
    gdpr_compensation_and_liability_status_of(outside_judgement_absent, indeterminate([damage_suffered])).
test(outside_unsure_is_referred_on_the_unsure_judgement) :-
    gdpr_compensation_and_liability_status_of(outside_unsure, needs_legal_review(open_textured(infringement_of_the_regulation_occurred, cite(eu_reg_2016_679_art_82_1)), _Context)).
test(inside_unsure_is_referred_on_damage) :-
    gdpr_compensation_and_liability_status_of(inside_unsure, needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on(Pairs)])),
    Pairs == [damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true].
test(input_problems_come_first) :-
    gdpr_compensation_and_liability_profile_for(input_unknown_key, Profile),
    compensation_liability(Profile, input_problems([unknown_key(colour)]), [], []).
test(a_duplicate_key_is_never_also_wrong_type) :-
    gdpr_compensation_and_liability_profile_for(input_duplicate_key, Profile),
    gdpr_compensation_and_liability_input_problems(Profile, [duplicate_key(damage_suffered)]).
test(unsure_for_a_crisp_key_is_wrong_type) :-
    gdpr_compensation_and_liability_profile_for(input_wrong_type_crisp, Profile),
    gdpr_compensation_and_liability_input_problems(Profile, [wrong_type(involved_in_the_processing)]).
test(a_well_formed_profile_has_no_problem) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_input_problems(Profile, []).
test(an_unbound_profile_is_wrong_type) :-
    gdpr_compensation_and_liability_input_problems(_Unbound, [wrong_type(profile)]).
test(an_unbound_attestation_argument_is_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, _Moment, reason, none)))], [wrong_type(not_in_any_way_responsible_for_the_event)]).
test(document_evidence_is_well_formed) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, document(upload, digest))))], []).
test(a_document_with_three_arguments_is_still_not_inspected) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, document(upload, digest, extra))))], []).
test(provenance_is_not_a_profile_value) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, provenance(host, moment))], [wrong_type(not_in_any_way_responsible_for_the_event)]).
test(the_status_values_are_the_four_final_atoms) :-
    gdpr_compensation_and_liability_status_values(Values),
    sort(Values, [exempt_from_liability, liable_for_damage, not_liable_for_damage, right_not_established]).
test(the_profile_keys_are_the_eight_contract_keys) :-
    gdpr_compensation_and_liability_profile_keys(Keys),
    length(Keys, 8).
test(what_if_the_attestation_turns_true_gives_exempt) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_what_if(Profile, not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, none)), exempt_from_liability).
test(what_if_involvement_turns_false_gives_not_liable) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_what_if(Profile, involved_in_the_processing, false, not_liable_for_damage).
test(the_decision_and_the_status_agree) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    decide_gdpr_compensation_and_liability(Profile, gdpr_compensation_and_liability_verdict(Status, _Citations)),
    gdpr_compensation_and_liability_status(Profile, Status).

subject_resolvable(Subject) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    gdpr_compensation_and_liability_decision_resolvable(Profile).

test(controller_liable_is_not_exempt, fail) :-
    gdpr_compensation_and_liability_assess(controller_liable, gdpr_compensation_and_liability_verdict(exempt_from_liability, _)).
test(processor_liable_evidence_is_not_a_url, fail) :-
    gdpr_compensation_and_liability_profile_for(processor_liable_instructions, Profile),
    compensation_liability(Profile, liable_for_damage, [outside_fact(_, attested(_, attestation(_, _, _, url(_, _))))], _Citations).
test(controller_exempt_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_assess(controller_exempt, gdpr_compensation_and_liability_verdict(liable_for_damage, _)).
test(controller_not_involved_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_assess(controller_not_involved, gdpr_compensation_and_liability_verdict(liable_for_damage, _)).
test(processor_with_instructions_breach_is_not_outside, fail) :-
    gdpr_compensation_and_liability_status_of(processor_liable_instructions, not_liable_for_damage).
test(processor_with_no_breach_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_status_of(processor_no_breach, liable_for_damage).
test(no_damage_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_status_of(no_damage, liable_for_damage).
test(no_infringement_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_status_of(no_infringement, liable_for_damage).
test(no_causal_link_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_status_of(no_causal_link, liable_for_damage).
test(inside_statement_absent_is_not_a_final_answer, fail) :-
    gdpr_compensation_and_liability_status_of(inside_statement_absent, liable_for_damage).
test(the_referral_context_has_no_provenance_item, fail) :-
    gdpr_compensation_and_liability_status_of(inside_statement_absent, needs_legal_review(_Reason, Context)),
    member(provenance(_Source, _Detail), Context).
test(undecided_role_absent_does_not_name_party_role, fail) :-
    gdpr_compensation_and_liability_status_of(undecided_role_absent, indeterminate([party_role])).
test(undecided_role_named_is_not_referred, fail) :-
    gdpr_compensation_and_liability_status_of(undecided_role_named, needs_legal_review(_, _)).
test(processor_limb_key_absent_is_not_not_liable, fail) :-
    gdpr_compensation_and_liability_status_of(processor_limb_key_absent, not_liable_for_damage).
test(outside_judgement_absent_is_not_not_liable, fail) :-
    gdpr_compensation_and_liability_status_of(outside_judgement_absent, not_liable_for_damage).
test(outside_unsure_is_not_referred_on_the_statement, fail) :-
    gdpr_compensation_and_liability_status_of(outside_unsure, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(inside_unsure_is_not_liable_for_damage_verdict, fail) :-
    gdpr_compensation_and_liability_status_of(inside_unsure, liable_for_damage).
test(a_well_formed_profile_has_no_problem_listed, fail) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_input_problems(Profile, [_|_]).
test(what_if_the_attestation_turns_true_is_not_liable_for_damage, fail) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_what_if(Profile, not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, none)), liable_for_damage).

gdpr_compensation_and_liability_status_of(Subject, Status) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    gdpr_compensation_and_liability_status(Profile, Status).

cp_test_names([every_subject_has_an_expectation_and_back, every_subject_resolves_to_its_expected_status, every_subject_has_exactly_one_answer, every_subject_has_a_non_empty_checklist, every_checklist_item_carries_a_cite, every_subject_is_resolvable, controller_liable_is_liable_for_damage, controller_liable_copies_the_attestation_into_the_basis, processor_liable_copies_document_evidence_into_the_basis, controller_exempt_is_exempt_from_liability, controller_exempt_copies_the_attestation_exactly, controller_not_involved_is_not_liable, controller_not_involved_has_an_empty_basis, processor_with_instructions_breach_is_liable, processor_with_no_breach_is_not_liable, no_damage_is_right_not_established, no_infringement_is_right_not_established, no_causal_link_is_right_not_established, inside_statement_absent_is_referred_on_the_statement, inside_statement_absent_has_empty_basis_and_citations, the_referral_context_carries_no_optional_provenance, undecided_role_absent_is_referred_on_the_statement, undecided_role_named_asks_for_party_role, processor_limb_key_absent_asks_for_the_instructions_key, outside_judgement_absent_asks_for_damage, outside_unsure_is_referred_on_the_unsure_judgement, inside_unsure_is_referred_on_damage, input_problems_come_first, a_duplicate_key_is_never_also_wrong_type, unsure_for_a_crisp_key_is_wrong_type, a_well_formed_profile_has_no_problem, an_unbound_profile_is_wrong_type, an_unbound_attestation_argument_is_wrong_type, document_evidence_is_well_formed, a_document_with_three_arguments_is_still_not_inspected, provenance_is_not_a_profile_value, the_status_values_are_the_four_final_atoms, the_profile_keys_are_the_eight_contract_keys, what_if_the_attestation_turns_true_gives_exempt, what_if_involvement_turns_false_gives_not_liable, the_decision_and_the_status_agree]).
cp_test_fail_names([controller_liable_is_not_exempt, processor_liable_evidence_is_not_a_url, controller_exempt_is_not_liable_for_damage_verdict, controller_not_involved_is_not_liable_for_damage_verdict, processor_with_instructions_breach_is_not_outside, processor_with_no_breach_is_not_liable_for_damage_verdict, no_damage_is_not_liable_for_damage_verdict, no_infringement_is_not_liable_for_damage_verdict, no_causal_link_is_not_liable_for_damage_verdict, inside_statement_absent_is_not_a_final_answer, the_referral_context_has_no_provenance_item, undecided_role_absent_does_not_name_party_role, undecided_role_named_is_not_referred, processor_limb_key_absent_is_not_not_liable, outside_judgement_absent_is_not_not_liable, outside_unsure_is_not_referred_on_the_statement, inside_unsure_is_not_liable_for_damage_verdict, a_well_formed_profile_has_no_problem_listed, what_if_the_attestation_turns_true_is_not_liable_for_damage]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
