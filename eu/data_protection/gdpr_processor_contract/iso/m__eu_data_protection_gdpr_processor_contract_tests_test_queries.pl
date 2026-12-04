% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_queries, [gdpr_processor_contract_profile_keys/1, gdpr_processor_contract_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_kernel, [gdpr_processor_contract_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2, processor_contract_status/2, contract_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_profile_for/2]).

item_carries_citation(checklist_item(_, cite(_), _)).

unmet_item_for(Items, LimbKey, Citation) :-
    member(checklist_item(LimbKey, Citation, unmet), Items).

test(profile_keys_are_the_contract_keys) :-
    gdpr_processor_contract_profile_keys(ProfileKeys),
    ProfileKeys == [contract_binding_on_processor, contract_governed_by_union_or_member_state_law, contract_in_writing, contract_sets_out_categories_of_data_subjects, contract_sets_out_controller_obligations_and_rights, contract_sets_out_duration, contract_sets_out_nature_of_processing, contract_sets_out_purpose_of_processing, contract_sets_out_subject_matter, contract_sets_out_type_of_personal_data, controller_given_opportunity_to_object, processing_on_behalf_of_controller, processing_only_on_controller_instructions, processing_required_by_union_or_member_state_law, processor_determines_purposes_and_means, processor_informed_controller_of_intended_changes, processor_provides_sufficient_guarantees, standard_clauses_adopted, stipulates_assistance_with_articles_32_to_36_obligations, stipulates_assistance_with_data_subject_requests, stipulates_conditions_for_engaging_another_processor, stipulates_confidentiality_commitment, stipulates_deletion_or_return_of_personal_data, stipulates_information_and_audit_rights, stipulates_notice_of_infringing_instruction, stipulates_processing_only_on_documented_instructions, stipulates_security_measures, subprocessor_authorisation, subprocessor_authorisation_given_before_engagement, subprocessor_contract_governed_by_union_or_member_state_law, subprocessor_contract_in_writing, subprocessor_engaged, subprocessor_obligations_same, subprocessor_provides_sufficient_guarantees].
test(the_reexported_input_check_answers) :-
    gdpr_processor_contract_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(compliance_check_gives_one_verdict) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_rights, Profile),
    findall(Verdict, decide_processor_contract(Profile, Verdict), Verdicts),
    Verdicts == [processor_contract_verdict(ineligible, [stipulates_information_and_audit_rights], [cite(eu_reg_2016_679_art_28_3_h)])].
test(status_determination_gives_one_status) :-
    gdpr_processor_contract_profile_for(not_applicable_not_on_behalf, Profile),
    findall(Status, processor_contract_status(Profile, Status), Statuses),
    Statuses == [not_applicable].
test(justification_every_item_is_cited) :-
    gdpr_processor_contract_profile_for(eligible_general_written, Profile),
    contract_checklist(Profile, Items),
    maplist(item_carries_citation, Items).
test(justification_missing_matches_the_checklist) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_and_writing, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(ineligible, Missing, Citations)),
    contract_checklist(Profile, Items),
    maplist(unmet_item_for(Items), Missing, Citations).
test(what_if_removing_a_clause_makes_ineligible) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(Status, gdpr_processor_contract_what_if(Profile, stipulates_information_and_audit_rights, false, Status), Statuses),
    Statuses == [ineligible].
test(what_if_adding_the_clause_makes_eligible) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_rights, Profile),
    gdpr_processor_contract_what_if(Profile, stipulates_information_and_audit_rights, true, eligible).
test(what_if_conduct_false_refers_to_the_law_fact) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    gdpr_processor_contract_what_if(Profile, processing_only_on_controller_instructions, false, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), _)).
test(what_if_standard_clauses_leave_the_status) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    gdpr_processor_contract_what_if(Profile, standard_clauses_adopted, attested(true, attestation(host, moment, reason, none)), eligible).
test(what_if_with_a_wrong_value_gives_its_problem) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    gdpr_processor_contract_what_if(Profile, contract_in_writing, unsure, input_problems([wrong_type(contract_in_writing)])).
test(what_if_on_a_problem_profile_keeps_its_problems) :-
    gdpr_processor_contract_profile_for(input_problems_duplicate_and_unknown, Profile),
    gdpr_processor_contract_what_if(Profile, contract_in_writing, true, input_problems([duplicate_key(contract_in_writing), unknown_key(colour)])).

test(what_if_removing_a_clause_is_not_eligible, fail) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    gdpr_processor_contract_what_if(Profile, stipulates_information_and_audit_rights, false, eligible).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_answers, compliance_check_gives_one_verdict, status_determination_gives_one_status, justification_every_item_is_cited, justification_missing_matches_the_checklist, what_if_removing_a_clause_makes_ineligible, what_if_adding_the_clause_makes_eligible, what_if_conduct_false_refers_to_the_law_fact, what_if_standard_clauses_leave_the_status, what_if_with_a_wrong_value_gives_its_problem, what_if_on_a_problem_profile_keeps_its_problems]).
cp_test_fail_names([what_if_removing_a_clause_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
