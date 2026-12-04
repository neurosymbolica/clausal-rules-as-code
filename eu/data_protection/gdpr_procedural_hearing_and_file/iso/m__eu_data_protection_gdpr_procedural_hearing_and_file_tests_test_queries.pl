% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_queries, [gdpr_procedural_hearing_and_file_profile_keys/1, gdpr_procedural_hearing_and_file_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_kernel, [gdpr_procedural_hearing_and_file_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [gdpr_procedural_hearing_and_file_status/2, file_access_check/3]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_fixtures, [gdpr_procedural_hearing_and_file_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_procedural_hearing_and_file_profile_keys(ProfileKeys),
    ProfileKeys == [preliminary_findings_include_findings_of_the_investigation, preliminary_findings_set_out_all_the_facts, preliminary_findings_include_list_of_evidence_relied_upon, preliminary_findings_set_out_entire_legal_assessment, preliminary_findings_indicate_corrective_measures_considered, administrative_fine_considered, preliminary_findings_list_main_elements_for_the_fine, reply_time_limit_set_on_notification, file_access_provided_on_notification, allegations_presented_exhaustively_and_sufficiently_clearly, preliminary_findings_reply_time_limit_days, complainant_views_time_limit_days, new_elements_views_time_limit_days, confidentiality_substantiation_time_limit_days, complaint_received_on_matter_of_preliminary_findings, complaint_handled_jointly_with_other_complaints, part_of_complaint_handled_separately, investigation_scope_modified_in_preliminary_findings, revised_draft_decision_finds_infringement, lead_authority_determined_new_elements_in_revised_draft, document_kind, document_contains_confidential_information_under_article_25_1, access_to_objection_necessary_to_make_views_known, access_requester, decision_liable_to_affect_complainant_adversely, national_law_grants_more_favourable_access_to_the_file, confidential_information_clearly_identified, reasons_for_confidentiality_given, full_version_provided, proposed_non_confidential_version_provided_where_possible, identification_required_by_the_authority, required_identification_provided, substantiation_time_limit_set, claims_substantiated_for_each_document_or_part_within_the_time_limit, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, concise_description_of_each_redaction_provided_within_the_time_limit].
test(re_exported_input_check_reports_an_unknown_key) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(unexpected_key, true)], Problems),
    Problems == [unknown_key(unexpected_key)].
test(status_determination_reads_one_status) :-
    findall(Status, gdpr_procedural_hearing_and_file_status(time_limit([attribute(confidentiality_substantiation_time_limit_days, 43)], confidentiality_substantiation), Status), Statuses),
    Statuses == [time_limit_longer_than_six_weeks].
test(compliance_check_grants_a_party_access) :-
    gdpr_procedural_hearing_and_file_profile_for(party_other_document, Profile),
    findall(Result, file_access_check(Profile, Result, _), Results),
    Results == [access_result(access_to_be_granted, [])].
test(what_if_attesting_national_rules_resolves_the_referral) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_absent, Profile),
    findall(Result, gdpr_procedural_hearing_and_file_what_if(file_access(Profile), national_law_grants_more_favourable_access_to_the_file, attested(false, attestation(by, at, reason, none)), gdpr_procedural_hearing_and_file_verdict(Result, _)), Results),
    Results == [access_result(no_access_right_for_the_complainant, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(false, attestation(by, at, reason, none)))])].
test(what_if_replaces_a_present_key) :-
    gdpr_procedural_hearing_and_file_profile_for(confidential_file_document, Profile),
    findall(Result, gdpr_procedural_hearing_and_file_what_if(file_access(Profile), document_contains_confidential_information_under_article_25_1, false, gdpr_procedural_hearing_and_file_verdict(Result, _)), Results),
    Results == [access_result(access_to_be_granted, [])].
test(what_if_on_a_window_changes_the_outcome) :-
    findall(Result, gdpr_procedural_hearing_and_file_what_if(time_limit([attribute(complainant_views_time_limit_days, 30)], complainant_views), complainant_views_time_limit_days, 50, gdpr_procedural_hearing_and_file_verdict(Result, _)), Results),
    Results == [time_limit_longer_than_six_weeks].
test(what_if_with_a_wrong_value_reports_the_input_problem) :-
    findall(Result, gdpr_procedural_hearing_and_file_what_if(complainant_findings([]), part_of_complaint_handled_separately, unsure, gdpr_procedural_hearing_and_file_verdict(Result, _)), Results),
    Results == [input_problems([wrong_type(part_of_complaint_handled_separately)])].

test(no_profile_key_is_an_unknown_key_to_the_input_check, fail) :-
    gdpr_procedural_hearing_and_file_profile_keys(ProfileKeys),
    member(ProfileKey, ProfileKeys),
    gdpr_procedural_hearing_and_file_input_problems([attribute(ProfileKey, true)], [unknown_key(_)|_]).
test(what_if_on_a_profile_that_is_not_a_list_has_no_answer, fail) :-
    gdpr_procedural_hearing_and_file_what_if(complainant_findings(not_a_list), part_of_complaint_handled_separately, true, _).

cp_test_names([profile_keys_are_the_contract_keys, re_exported_input_check_reports_an_unknown_key, status_determination_reads_one_status, compliance_check_grants_a_party_access, what_if_attesting_national_rules_resolves_the_referral, what_if_replaces_a_present_key, what_if_on_a_window_changes_the_outcome, what_if_with_a_wrong_value_reports_the_input_problem]).
cp_test_fail_names([no_profile_key_is_an_unknown_key_to_the_input_check, what_if_on_a_profile_that_is_not_a_list_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
