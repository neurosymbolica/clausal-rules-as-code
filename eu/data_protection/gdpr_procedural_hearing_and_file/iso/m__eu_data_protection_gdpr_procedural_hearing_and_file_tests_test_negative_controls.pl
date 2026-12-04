% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [preliminary_findings_check/3, time_limit_check/4, complainant_findings_check/3, new_elements_hearing_check/3, file_access_check/3, confidentiality_claim_check/3, gdpr_procedural_hearing_and_file_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_fixtures, [gdpr_procedural_hearing_and_file_profile_for/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_queries, [gdpr_procedural_hearing_and_file_what_if/4]).

test(near_miss_atoms_are_in_the_status_table) :-
    gdpr_procedural_hearing_and_file_status_values(StatusValues),
    member(requirements_met, StatusValues),
    member(requirements_not_met, StatusValues),
    member(requirements_not_met_authority_may_assume_not_confidential, StatusValues),
    member(time_limit_within_the_bounds, StatusValues),
    member(time_limit_shorter_than_three_weeks, StatusValues),
    member(findings_to_be_provided_to_the_complainant, StatusValues),
    member(views_to_be_heard_before_submission, StatusValues),
    member(not_in_the_administrative_file, StatusValues),
    member(excluded_correspondence_or_deliberations, StatusValues),
    member(excluded_confidential_information, StatusValues),
    member(objection_access_not_necessary, StatusValues),
    member(access_to_be_granted, StatusValues),
    member(access_to_objection_to_be_granted, StatusValues),
    member(no_access_right_for_the_complainant, StatusValues).
test(complete_findings_are_met) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_met, []), _).
test(findings_without_a_reply_time_limit_are_not_met) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    gdpr_procedural_hearing_and_file_what_if(preliminary_findings(Profile), reply_time_limit_set_on_notification, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met, [reply_time_limit]), _)).
test(missing_fine_elements_are_unmet_when_a_fine_is_considered) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_missing_fine_elements, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_not_met, [main_elements_for_the_fine]), _).
test(missing_fine_elements_do_not_matter_when_no_fine_is_considered) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_missing_fine_elements, Profile),
    gdpr_procedural_hearing_and_file_what_if(preliminary_findings(Profile), administrative_fine_considered, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, []), _)).
test(unsure_allegations_are_referred) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_unsure_allegations, Profile),
    preliminary_findings_check(Profile, needs_legal_review(open_textured(allegations_presented_exhaustively_and_sufficiently_clearly, _), _), []).
test(twenty_one_days_is_within_the_reply_bounds) :-
    time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 21)], preliminary_findings_reply, time_limit_within_the_bounds, _).
test(forty_two_days_is_within_the_complainant_bounds) :-
    time_limit_check([attribute(complainant_views_time_limit_days, 42)], complainant_views, time_limit_within_the_bounds, _).
test(zero_days_is_within_the_substantiation_bounds) :-
    time_limit_check([attribute(confidentiality_substantiation_time_limit_days, 0)], confidentiality_substantiation, time_limit_within_the_bounds, _).
test(zero_days_is_too_short_for_views_on_new_elements) :-
    time_limit_check([attribute(new_elements_views_time_limit_days, 0)], new_elements_views, time_limit_shorter_than_three_weeks, _).
test(joint_handling_is_enough_for_the_copy) :-
    complainant_findings_check([attribute(complaint_received_on_matter_of_preliminary_findings, false), attribute(complaint_handled_jointly_with_other_complaints, true), attribute(part_of_complaint_handled_separately, false), attribute(investigation_scope_modified_in_preliminary_findings, false)], findings_to_be_provided_to_the_complainant, _).
test(no_trigger_gives_no_provision) :-
    complainant_findings_check([attribute(complaint_received_on_matter_of_preliminary_findings, false), attribute(complaint_handled_jointly_with_other_complaints, false), attribute(part_of_complaint_handled_separately, false), attribute(investigation_scope_modified_in_preliminary_findings, false)], no_provision_under_article_20, _).
test(both_conditions_require_a_hearing) :-
    new_elements_hearing_check([attribute(revised_draft_decision_finds_infringement, true), attribute(lead_authority_determined_new_elements_in_revised_draft, true)], views_to_be_heard_before_submission, _).
test(no_determination_gives_no_duty) :-
    new_elements_hearing_check([attribute(revised_draft_decision_finds_infringement, true), attribute(lead_authority_determined_new_elements_in_revised_draft, false)], no_duty_under_article_22_1, _).
test(internal_note_is_not_in_the_file) :-
    file_access_check([attribute(document_kind, internal_communication_within_a_supervisory_authority), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, party_under_investigation)], access_result(not_in_the_administrative_file, []), _).
test(file_document_for_the_same_party_is_granted) :-
    file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, party_under_investigation)], access_result(access_to_be_granted, []), _).
test(correspondence_is_excluded) :-
    file_access_check([attribute(document_kind, correspondence_or_deliberations_between_supervisory_authorities), attribute(access_requester, party_under_investigation)], access_result(excluded_correspondence_or_deliberations, []), _).
test(confidential_document_is_excluded) :-
    file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, true), attribute(access_requester, party_under_investigation)], access_result(excluded_confidential_information, []), _).
test(necessary_objection_is_granted) :-
    gdpr_procedural_hearing_and_file_profile_for(objection_necessary_for_party, Profile),
    file_access_check(Profile, access_result(access_to_objection_to_be_granted, []), _).
test(unnecessary_objection_is_refused) :-
    gdpr_procedural_hearing_and_file_profile_for(objection_not_necessary, Profile),
    file_access_check(Profile, access_result(objection_access_not_necessary, []), _).
test(adversely_affected_complainant_is_granted) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_adverse_true, Profile),
    file_access_check(Profile, access_result(access_to_be_granted, []), _).
test(complainant_with_national_rules_false_has_no_right) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_attested_false, Profile),
    file_access_check(Profile, access_result(no_access_right_for_the_complainant, [_]), _).
test(complainant_with_national_rules_true_is_granted) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_attested_true, Profile),
    file_access_check(Profile, access_result(access_to_be_granted, [_]), _).
test(late_substantiation_lets_the_authority_assume) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_late_substantiation, Profile),
    confidentiality_claim_check(Profile, checklist_result(requirements_not_met_authority_may_assume_not_confidential, [substantiation_for_each_document_or_part]), _).
test(late_substantiation_without_a_time_limit_is_met) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_late_substantiation, Profile),
    gdpr_procedural_hearing_and_file_what_if(confidentiality_claim(Profile), substantiation_time_limit_set, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, []), _)).
test(missing_reasons_alone_is_not_met) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_only_reasons_missing, Profile),
    confidentiality_claim_check(Profile, checklist_result(requirements_not_met, [reasons_for_the_confidentiality_claimed]), _).
test(missing_required_identification_lets_the_authority_assume) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_complete, Profile),
    gdpr_procedural_hearing_and_file_what_if(confidentiality_claim(Profile), required_identification_provided, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met_authority_may_assume_not_confidential, [required_identification_of_documents_and_persons]), _)).

test(findings_without_a_reply_time_limit_are_not_requirements_met, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    gdpr_procedural_hearing_and_file_what_if(preliminary_findings(Profile), reply_time_limit_set_on_notification, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, _), _)).
test(missing_fine_elements_without_a_fine_are_not_unmet, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_missing_fine_elements, Profile),
    gdpr_procedural_hearing_and_file_what_if(preliminary_findings(Profile), administrative_fine_considered, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met, _), _)).
test(unsure_allegations_are_not_met, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_unsure_allegations, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_met, _), _).
test(twenty_days_is_not_within_the_reply_bounds, fail) :-
    time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 20)], preliminary_findings_reply, time_limit_within_the_bounds, _).
test(forty_three_days_is_not_within_the_complainant_bounds, fail) :-
    time_limit_check([attribute(complainant_views_time_limit_days, 43)], complainant_views, time_limit_within_the_bounds, _).
test(substantiation_window_is_never_too_short, fail) :-
    between(0, 50, Days),
    time_limit_check([attribute(confidentiality_substantiation_time_limit_days, Days)], confidentiality_substantiation, time_limit_shorter_than_three_weeks, _).
test(no_trigger_gives_no_copy, fail) :-
    complainant_findings_check([attribute(complaint_received_on_matter_of_preliminary_findings, false), attribute(complaint_handled_jointly_with_other_complaints, false), attribute(part_of_complaint_handled_separately, false), attribute(investigation_scope_modified_in_preliminary_findings, false)], findings_to_be_provided_to_the_complainant, _).
test(no_determination_requires_no_hearing, fail) :-
    new_elements_hearing_check([attribute(revised_draft_decision_finds_infringement, true), attribute(lead_authority_determined_new_elements_in_revised_draft, false)], views_to_be_heard_before_submission, _).
test(internal_note_is_not_granted, fail) :-
    file_access_check([attribute(document_kind, internal_communication_within_a_supervisory_authority), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, party_under_investigation)], access_result(access_to_be_granted, _), _).
test(correspondence_is_not_merely_outside_the_file, fail) :-
    file_access_check([attribute(document_kind, correspondence_or_deliberations_between_supervisory_authorities), attribute(access_requester, party_under_investigation)], access_result(not_in_the_administrative_file, _), _).
test(confidential_document_is_not_granted, fail) :-
    file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, true), attribute(access_requester, party_under_investigation)], access_result(access_to_be_granted, _), _).
test(unnecessary_objection_is_not_granted, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(objection_not_necessary, Profile),
    file_access_check(Profile, access_result(access_to_objection_to_be_granted, _), _).
test(complainant_with_national_rules_false_is_not_granted, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_attested_false, Profile),
    file_access_check(Profile, access_result(access_to_be_granted, _), _).
test(complainant_with_national_rules_true_has_a_right, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_attested_true, Profile),
    file_access_check(Profile, access_result(no_access_right_for_the_complainant, _), _).
test(late_substantiation_without_a_time_limit_lets_no_assumption, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_late_substantiation, Profile),
    gdpr_procedural_hearing_and_file_what_if(confidentiality_claim(Profile), substantiation_time_limit_set, false, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met_authority_may_assume_not_confidential, _), _)).
test(missing_reasons_alone_lets_no_assumption, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_only_reasons_missing, Profile),
    confidentiality_claim_check(Profile, checklist_result(requirements_not_met_authority_may_assume_not_confidential, _), _).

cp_test_names([near_miss_atoms_are_in_the_status_table, complete_findings_are_met, findings_without_a_reply_time_limit_are_not_met, missing_fine_elements_are_unmet_when_a_fine_is_considered, missing_fine_elements_do_not_matter_when_no_fine_is_considered, unsure_allegations_are_referred, twenty_one_days_is_within_the_reply_bounds, forty_two_days_is_within_the_complainant_bounds, zero_days_is_within_the_substantiation_bounds, zero_days_is_too_short_for_views_on_new_elements, joint_handling_is_enough_for_the_copy, no_trigger_gives_no_provision, both_conditions_require_a_hearing, no_determination_gives_no_duty, internal_note_is_not_in_the_file, file_document_for_the_same_party_is_granted, correspondence_is_excluded, confidential_document_is_excluded, necessary_objection_is_granted, unnecessary_objection_is_refused, adversely_affected_complainant_is_granted, complainant_with_national_rules_false_has_no_right, complainant_with_national_rules_true_is_granted, late_substantiation_lets_the_authority_assume, late_substantiation_without_a_time_limit_is_met, missing_reasons_alone_is_not_met, missing_required_identification_lets_the_authority_assume]).
cp_test_fail_names([findings_without_a_reply_time_limit_are_not_requirements_met, missing_fine_elements_without_a_fine_are_not_unmet, unsure_allegations_are_not_met, twenty_days_is_not_within_the_reply_bounds, forty_three_days_is_not_within_the_complainant_bounds, substantiation_window_is_never_too_short, no_trigger_gives_no_copy, no_determination_requires_no_hearing, internal_note_is_not_granted, correspondence_is_not_merely_outside_the_file, confidential_document_is_not_granted, unnecessary_objection_is_not_granted, complainant_with_national_rules_false_is_not_granted, complainant_with_national_rules_true_has_a_right, late_substantiation_without_a_time_limit_lets_no_assumption, missing_reasons_alone_lets_no_assumption]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
