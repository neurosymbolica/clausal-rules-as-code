% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_kernel, [dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(complaint_system_effective, unsure), attribute(out_of_court_decision_outcome, decided_in_favour_of_provider), attribute(selected_out_of_court_body_certified, attested(true, attestation(host, moment, reason, none)))],
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(nonsense, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(person_concerned_is_recipient_or_notice_submitter, unsure)], Problems), Answers),
    Answers == [[wrong_type(person_concerned_is_recipient_or_notice_submitter)]].
test(a_repeated_contract_key_is_duplicate_key) :-
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_submitted_through_system, true), attribute(complaint_submitted_through_system, true)], Problems), Answers),
    Answers == [[duplicate_key(complaint_submitted_through_system)]].
test(a_key_outside_the_contract_is_unknown_key) :-
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(stray_key, true)], Problems), Answers),
    Answers == [[unknown_key(stray_key)]].
test(the_open_textured_review_term_destructures) :-
    Result = needs_legal_review(open_textured(complaint_system_effective, cite(eu_reg_2022_2065_art_20_1)), [inputs_relied_on([complaint_system_effective - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == complaint_system_effective,
    CitationKey == eu_reg_2022_2065_art_20_1,
    Pairs == [complaint_system_effective - unsure].
test(the_cross_reference_review_term_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Status), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2022_2065_art_19_2,
    Target == commission_vlop_designation_decision,
    Status == not_attempted,
    Pairs == [designated_as_very_large_online_platform - absent].
test(the_basis_term_carries_the_attested_value) :-
    Attested = attested(false, attestation(host, moment, reason, none)),
    Basis = [outside_fact(designated_as_very_large_online_platform, Attested)],
    Basis = [outside_fact(Key, attested(Value, attestation(_, _, _, Evidence)))],
    Key == designated_as_very_large_online_platform,
    Value == false,
    Evidence == none.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([complaint_submitted_through_system]),
    Result = indeterminate([Key]),
    Key == complaint_submitted_through_system.
test(the_section_3_atoms_are_distinct) :-
    dif(section_3_applies, section_3_not_applicable).
test(the_access_atoms_are_distinct) :-
    dif(art_20_1_complaint_access_compliant, art_20_1_complaint_access_not_compliant),
    dif(art_20_1_complaint_access_compliant, art_20_1_complaint_access_not_required),
    dif(art_20_1_complaint_access_not_compliant, art_20_1_complaint_access_not_required).
test(the_fee_atoms_are_distinct) :-
    dif(art_21_5_provider_bears_fees_and_reimburses_expenses, art_21_5_recipient_not_required_to_reimburse),
    dif(art_21_5_recipient_not_required_to_reimburse, art_21_5_reimbursement_exemption_not_available),
    dif(art_21_5_reimbursement_exemption_not_available, art_21_5_fee_rule_not_applicable).
test(the_art_20_1_citation_is_recorded) :-
    citation(eu_reg_2022_2065_art_20_1, Record),
    member(label - _, Record).
test(the_art_19_2_citation_is_recorded) :-
    citation(eu_reg_2022_2065_art_19_2, _).
test(the_designation_target_is_recorded) :-
    citation(commission_vlop_designation_decision, _).
test(the_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2022_2065_art_21_5).

test(a_well_formed_profile_is_not_wrong_type_profile, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([], [wrong_type(profile)]).
test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, a_crisp_key_given_unsure_is_wrong_type, a_repeated_contract_key_is_duplicate_key, a_key_outside_the_contract_is_unknown_key, the_open_textured_review_term_destructures, the_cross_reference_review_term_destructures, the_basis_term_carries_the_attested_value, the_indeterminate_term_names_one_key, the_section_3_atoms_are_distinct, the_access_atoms_are_distinct, the_fee_atoms_are_distinct, the_art_20_1_citation_is_recorded, the_art_19_2_citation_is_recorded, the_designation_target_is_recorded, the_marker_holds_for_a_recorded_key]).
cp_test_fail_names([a_well_formed_profile_is_not_wrong_type_profile, the_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
