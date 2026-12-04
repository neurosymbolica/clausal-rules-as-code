% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [decide_gdpr_procedural_hearing_and_file/2, gdpr_procedural_hearing_and_file_status/2, gdpr_procedural_hearing_and_file_checklist/2, gdpr_procedural_hearing_and_file_decision_resolvable/1, gdpr_procedural_hearing_and_file_status_values/1, preliminary_findings_check/3, time_limit_check/4, complainant_findings_check/3, new_elements_hearing_check/3, file_access_check/3, confidentiality_claim_check/3, findings_of_the_investigation/0, all_the_facts/0, list_of_evidence_relied_upon/0, entire_legal_assessment/0, corrective_measures_considered/0, main_elements_for_the_fine/0, reply_time_limit/0, access_to_the_administrative_file/0, exhaustive_and_sufficiently_clear_allegations/0, clear_identification_of_the_information/0, reasons_for_the_confidentiality_claimed/0, full_version_of_the_information/0, proposed_non_confidential_version/0, required_identification_of_documents_and_persons/0, substantiation_for_each_document_or_part/0, redacted_non_confidential_version/0, concise_description_of_each_redaction/0]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_fixtures, [gdpr_procedural_hearing_and_file_subject/1, gdpr_procedural_hearing_and_file_profile_for/2, gdpr_procedural_hearing_and_file_assess/2]).

findings_citations([cite(eu_reg_2025_2518_art_19_2), cite(eu_reg_2025_2518_art_19_4), cite(eu_reg_2025_2518_art_19_5), cite(eu_reg_2025_2518_art_19_6)]).

complainant_citations([cite(eu_reg_2025_2518_art_20_1), cite(eu_reg_2025_2518_art_20_3), cite(eu_reg_2025_2518_art_20_3_a), cite(eu_reg_2025_2518_art_20_3_b), cite(eu_reg_2025_2518_art_20_3_c)]).

claim_citations([cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c)]).

claim_assumption_citations([cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c), cite(eu_reg_2025_2518_art_25_6)]).

expected_verdict(findings_complete, checklist_result(requirements_met, []), Citations) :-
    findings_citations(Citations).
expected_verdict(findings_missing_fine_elements, checklist_result(requirements_not_met, [main_elements_for_the_fine]), Citations) :-
    findings_citations(Citations).
expected_verdict(findings_unsure_allegations, needs_legal_review(open_textured(allegations_presented_exhaustively_and_sufficiently_clearly, cite(eu_reg_2025_2518_art_19_2)), [inputs_relied_on([allegations_presented_exhaustively_and_sufficiently_clearly - unsure])]), []).
expected_verdict(findings_fine_gate_absent, indeterminate([administrative_fine_considered]), []).
expected_verdict(reply_window_20_days, time_limit_shorter_than_three_weeks, [cite(eu_reg_2025_2518_art_19_5)]).
expected_verdict(reply_window_21_days, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_19_5)]).
expected_verdict(reply_window_42_days, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_19_5)]).
expected_verdict(reply_window_43_days, time_limit_longer_than_six_weeks, [cite(eu_reg_2025_2518_art_19_5)]).
expected_verdict(complainant_window_20_days, time_limit_shorter_than_three_weeks, [cite(eu_reg_2025_2518_art_20_1)]).
expected_verdict(complainant_window_21_days, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_20_1)]).
expected_verdict(new_elements_window_42_days, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_22_2)]).
expected_verdict(new_elements_window_43_days, time_limit_longer_than_six_weeks, [cite(eu_reg_2025_2518_art_22_2)]).
expected_verdict(substantiation_window_0_days, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_25_5)]).
expected_verdict(substantiation_window_42_days, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_25_5)]).
expected_verdict(substantiation_window_43_days, time_limit_longer_than_six_weeks, [cite(eu_reg_2025_2518_art_25_5)]).
expected_verdict(window_absent, indeterminate([complainant_views_time_limit_days]), []).
expected_verdict(complaint_handled_jointly, findings_to_be_provided_to_the_complainant, Citations) :-
    complainant_citations(Citations).
expected_verdict(complainant_all_false, no_provision_under_article_20, Citations) :-
    complainant_citations(Citations).
expected_verdict(complainant_last_trigger_absent, indeterminate([investigation_scope_modified_in_preliminary_findings]), []).
expected_verdict(revised_draft_with_new_elements, views_to_be_heard_before_submission, [cite(eu_reg_2025_2518_art_22_1), cite(eu_reg_2025_2518_art_22_2)]).
expected_verdict(revised_draft_no_infringement, no_duty_under_article_22_1, [cite(eu_reg_2025_2518_art_22_1)]).
expected_verdict(revised_draft_determination_absent, indeterminate([lead_authority_determined_new_elements_in_revised_draft]), []).
expected_verdict(internal_note, access_result(not_in_the_administrative_file, []), [cite(eu_reg_2025_2518_art_24_1)]).
expected_verdict(correspondence_between_authorities, access_result(excluded_correspondence_or_deliberations, []), [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_a)]).
expected_verdict(confidential_file_document, access_result(excluded_confidential_information, []), [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_b), cite(eu_reg_2025_2518_art_25_1), cite(eu_reg_2025_2518_art_25_2)]).
expected_verdict(party_other_document, access_result(access_to_be_granted, []), [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]).
expected_verdict(objection_not_necessary, access_result(objection_access_not_necessary, []), [cite(eu_reg_2025_2518_art_24_4)]).
expected_verdict(objection_necessary_for_party, access_result(access_to_objection_to_be_granted, []), [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2), cite(eu_reg_2025_2518_art_24_4)]).
expected_verdict(objection_unsure_necessity, needs_legal_review(open_textured(access_to_objection_necessary_to_make_views_known, cite(eu_reg_2025_2518_art_24_4)), [inputs_relied_on([document_contains_confidential_information_under_article_25_1 - false, access_to_objection_necessary_to_make_views_known - unsure])]), []).
expected_verdict(complainant_adverse_true, access_result(access_to_be_granted, []), [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]).
expected_verdict(complainant_national_law_attested_true, access_result(access_to_be_granted, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(true, attestation(host_user, host_time, stated_reason, none)))]), [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]).
expected_verdict(complainant_national_law_attested_false, access_result(no_access_right_for_the_complainant, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(false, attestation(host_user, host_time, stated_reason, none)))]), [cite(eu_reg_2025_2518_art_24_2)]).
expected_verdict(complainant_national_law_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file - absent])]), []).
expected_verdict(complainant_adverse_effect_absent, indeterminate([decision_liable_to_affect_complainant_adversely]), []).
expected_verdict(claim_complete, checklist_result(requirements_met, []), Citations) :-
    claim_citations(Citations).
expected_verdict(claim_late_substantiation, checklist_result(requirements_not_met_authority_may_assume_not_confidential, [substantiation_for_each_document_or_part]), Citations) :-
    claim_assumption_citations(Citations).
expected_verdict(claim_only_reasons_missing, checklist_result(requirements_not_met, [reasons_for_the_confidentiality_claimed]), Citations) :-
    claim_citations(Citations).
expected_verdict(claim_unsure_proposed_version, needs_legal_review(open_textured(proposed_non_confidential_version_provided_where_possible, cite(eu_reg_2025_2518_art_25_3)), [inputs_relied_on([proposed_non_confidential_version_provided_where_possible - unsure, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit - true])]), []).
expected_verdict(bad_profile_not_a_list, input_problems([wrong_type(profile)]), []).
expected_verdict(profile_with_unknown_key, input_problems([unknown_key(unexpected_key)]), []).

subject_gets_expected_verdict(Subject) :-
    expected_verdict(Subject, Result, Citations),
    findall(Verdict, gdpr_procedural_hearing_and_file_assess(Subject, Verdict), Verdicts),
    Verdicts == [gdpr_procedural_hearing_and_file_verdict(Result, Citations)].

item_met(item(_, met, _)).

test(every_fixture_subject_resolves_to_its_expected_verdict_once) :-
    findall(Subject, gdpr_procedural_hearing_and_file_subject(Subject), Subjects),
    length(Subjects, Count),
    Count > 30,
    maplist(subject_gets_expected_verdict, Subjects).
test(complete_findings_meet_the_requirements) :-
    gdpr_procedural_hearing_and_file_assess(findings_complete, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, []), _)).
test(missing_fine_elements_are_unmet) :-
    gdpr_procedural_hearing_and_file_assess(findings_missing_fine_elements, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met, [main_elements_for_the_fine]), _)).
test(reply_window_of_twenty_days_is_too_short) :-
    gdpr_procedural_hearing_and_file_status(time_limit([attribute(preliminary_findings_reply_time_limit_days, 20)], preliminary_findings_reply), time_limit_shorter_than_three_weeks).
test(reply_window_of_forty_three_days_is_too_long) :-
    gdpr_procedural_hearing_and_file_assess(reply_window_43_days, gdpr_procedural_hearing_and_file_verdict(time_limit_longer_than_six_weeks, _)).
test(substantiation_window_of_zero_days_has_no_floor) :-
    gdpr_procedural_hearing_and_file_assess(substantiation_window_0_days, gdpr_procedural_hearing_and_file_verdict(time_limit_within_the_bounds, _)).
test(bare_time_limit_outcomes_are_status_values) :-
    gdpr_procedural_hearing_and_file_status_values(StatusValues),
    gdpr_procedural_hearing_and_file_status(time_limit([attribute(new_elements_views_time_limit_days, 30)], new_elements_views), Status),
    member(Status, StatusValues).
test(unknown_window_is_an_input_problem) :-
    findall(Verdict, decide_gdpr_procedural_hearing_and_file(time_limit([], other_window), Verdict), Verdicts),
    Verdicts == [gdpr_procedural_hearing_and_file_verdict(input_problems([wrong_type(window)]), [])].
test(jointly_handled_complaint_gets_the_findings) :-
    gdpr_procedural_hearing_and_file_assess(complaint_handled_jointly, gdpr_procedural_hearing_and_file_verdict(findings_to_be_provided_to_the_complainant, _)).
test(new_elements_require_a_hearing) :-
    gdpr_procedural_hearing_and_file_assess(revised_draft_with_new_elements, gdpr_procedural_hearing_and_file_verdict(views_to_be_heard_before_submission, _)).
test(party_is_granted_a_non_confidential_document) :-
    gdpr_procedural_hearing_and_file_assess(party_other_document, gdpr_procedural_hearing_and_file_verdict(access_result(access_to_be_granted, []), _)).
test(national_rules_attested_true_give_access_on_that_basis) :-
    gdpr_procedural_hearing_and_file_assess(complainant_national_law_attested_true, gdpr_procedural_hearing_and_file_verdict(access_result(access_to_be_granted, [outside_fact(national_law_grants_more_favourable_access_to_the_file, _)]), _)).
test(file_access_decision_is_resolvable) :-
    gdpr_procedural_hearing_and_file_profile_for(party_other_document, Profile),
    gdpr_procedural_hearing_and_file_decision_resolvable(file_access(Profile)).
test(late_substantiation_lets_the_authority_assume) :-
    gdpr_procedural_hearing_and_file_assess(claim_late_substantiation, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met_authority_may_assume_not_confidential, _), _)).
test(complete_findings_checklist_has_nine_met_items) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    gdpr_procedural_hearing_and_file_checklist(preliminary_findings(Profile), Items),
    length(Items, 9),
    maplist(item_met, Items).
test(missing_fine_elements_checklist_names_the_unmet_item) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_missing_fine_elements, Profile),
    gdpr_procedural_hearing_and_file_checklist(preliminary_findings(Profile), [FirstItem|OtherItems]),
    member(item(main_elements_for_the_fine, unmet(preliminary_findings_list_main_elements_for_the_fine), cite(eu_reg_2025_2518_art_19_2)), [FirstItem|OtherItems]).
test(claim_checklist_is_non_empty) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_late_substantiation, Profile),
    gdpr_procedural_hearing_and_file_checklist(confidentiality_claim(Profile), [_FirstItem|_OtherItems]).
test(preliminary_findings_item_atoms_are_public) :-
    findings_of_the_investigation,
    all_the_facts,
    list_of_evidence_relied_upon,
    entire_legal_assessment,
    corrective_measures_considered,
    main_elements_for_the_fine,
    reply_time_limit,
    access_to_the_administrative_file,
    exhaustive_and_sufficiently_clear_allegations.
test(confidentiality_claim_item_atoms_are_public) :-
    clear_identification_of_the_information,
    reasons_for_the_confidentiality_claimed,
    full_version_of_the_information,
    proposed_non_confidential_version,
    required_identification_of_documents_and_persons,
    substantiation_for_each_document_or_part,
    redacted_non_confidential_version,
    concise_description_of_each_redaction.
test(document_evidence_term_builds_and_destructures) :-
    Evidence = document(upload_one, sha_value),
    Evidence = document(UploadIdentifier, ContentHash),
    UploadIdentifier == upload_one,
    ContentHash == sha_value.
test(preliminary_findings_check_met) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    findings_citations(Citations),
    findall(Result - Cited, preliminary_findings_check(Profile, Result, Cited), Answers),
    Answers == [checklist_result(requirements_met, []) - Citations].
test(preliminary_findings_check_lists_every_unmet_item_in_order) :-
    all_unmet_findings_profile(Profile),
    findings_citations(Citations),
    findall(Result - Cited, preliminary_findings_check(Profile, Result, Cited), Answers),
    Answers == [checklist_result(requirements_not_met, [findings_of_the_investigation, all_the_facts, list_of_evidence_relied_upon, entire_legal_assessment, corrective_measures_considered, main_elements_for_the_fine, reply_time_limit, access_to_the_administrative_file, exhaustive_and_sufficiently_clear_allegations]) - Citations].
test(preliminary_findings_check_names_the_first_absent_key) :-
    findall(Result - Cited, preliminary_findings_check([], Result, Cited), Answers),
    Answers == [indeterminate([preliminary_findings_include_findings_of_the_investigation]) - []].
test(preliminary_findings_check_refers_an_unsure_judgement) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_unsure_allegations, Profile),
    findall(Result - Cited, preliminary_findings_check(Profile, Result, Cited), Answers),
    Answers == [needs_legal_review(open_textured(allegations_presented_exhaustively_and_sufficiently_clearly, cite(eu_reg_2025_2518_art_19_2)), [inputs_relied_on([allegations_presented_exhaustively_and_sufficiently_clearly - unsure])]) - []].
test(preliminary_findings_check_reports_a_wrong_type) :-
    findall(Result - Cited, preliminary_findings_check([attribute(administrative_fine_considered, unsure)], Result, Cited), Answers),
    Answers == [input_problems([wrong_type(administrative_fine_considered)]) - []].
test(time_limit_check_shorter_than_three_weeks) :-
    findall(Result - Cited, time_limit_check([attribute(complainant_views_time_limit_days, 20)], complainant_views, Result, Cited), Answers),
    Answers == [time_limit_shorter_than_three_weeks - [cite(eu_reg_2025_2518_art_20_1)]].
test(time_limit_check_within_the_bounds) :-
    findall(Result - Cited, time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 42)], preliminary_findings_reply, Result, Cited), Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_19_5)]].
test(time_limit_check_longer_than_six_weeks) :-
    findall(Result - Cited, time_limit_check([attribute(confidentiality_substantiation_time_limit_days, 43)], confidentiality_substantiation, Result, Cited), Answers),
    Answers == [time_limit_longer_than_six_weeks - [cite(eu_reg_2025_2518_art_25_5)]].
test(time_limit_check_absent_day_key) :-
    findall(Result - Cited, time_limit_check([], new_elements_views, Result, Cited), Answers),
    Answers == [indeterminate([new_elements_views_time_limit_days]) - []].
test(time_limit_check_negative_days_is_wrong_type) :-
    findall(Result - Cited, time_limit_check([attribute(preliminary_findings_reply_time_limit_days, -1)], preliminary_findings_reply, Result, Cited), Answers),
    Answers == [input_problems([wrong_type(preliminary_findings_reply_time_limit_days)]) - []].
test(complainant_findings_check_provided) :-
    complainant_citations(Citations),
    findall(Result - Cited, complainant_findings_check([attribute(investigation_scope_modified_in_preliminary_findings, true)], Result, Cited), Answers),
    Answers == [findings_to_be_provided_to_the_complainant - Citations].
test(complainant_findings_check_no_provision) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_all_false, Profile),
    complainant_citations(Citations),
    findall(Result - Cited, complainant_findings_check(Profile, Result, Cited), Answers),
    Answers == [no_provision_under_article_20 - Citations].
test(complainant_findings_check_first_absent_key) :-
    findall(Result - Cited, complainant_findings_check([], Result, Cited), Answers),
    Answers == [indeterminate([complaint_received_on_matter_of_preliminary_findings]) - []].
test(new_elements_hearing_check_views_to_be_heard) :-
    gdpr_procedural_hearing_and_file_profile_for(revised_draft_with_new_elements, Profile),
    findall(Result - Cited, new_elements_hearing_check(Profile, Result, Cited), Answers),
    Answers == [views_to_be_heard_before_submission - [cite(eu_reg_2025_2518_art_22_1), cite(eu_reg_2025_2518_art_22_2)]].
test(new_elements_hearing_check_no_duty) :-
    findall(Result - Cited, new_elements_hearing_check([attribute(lead_authority_determined_new_elements_in_revised_draft, false)], Result, Cited), Answers),
    Answers == [no_duty_under_article_22_1 - [cite(eu_reg_2025_2518_art_22_1)]].
test(new_elements_hearing_check_first_absent_key) :-
    findall(Result - Cited, new_elements_hearing_check([attribute(lead_authority_determined_new_elements_in_revised_draft, true)], Result, Cited), Answers),
    Answers == [indeterminate([revised_draft_decision_finds_infringement]) - []].
test(file_access_check_outside_document_not_in_the_file) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, document_outside_the_administrative_file)], Result, Cited), Answers),
    Answers == [access_result(not_in_the_administrative_file, []) - [cite(eu_reg_2025_2518_art_24_1)]].
test(file_access_check_correspondence_excluded) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, correspondence_or_deliberations_between_supervisory_authorities)], Result, Cited), Answers),
    Answers == [access_result(excluded_correspondence_or_deliberations, []) - [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_a)]].
test(file_access_check_confidential_excluded) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, true)], Result, Cited), Answers),
    Answers == [access_result(excluded_confidential_information, []) - [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_b), cite(eu_reg_2025_2518_art_25_1), cite(eu_reg_2025_2518_art_25_2)]].
test(file_access_check_objection_not_necessary) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, relevant_and_reasoned_objection_relied_on_for_revised_draft), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_to_objection_necessary_to_make_views_known, false)], Result, Cited), Answers),
    Answers == [access_result(objection_access_not_necessary, []) - [cite(eu_reg_2025_2518_art_24_4)]].
test(file_access_check_access_to_be_granted) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, party_under_investigation)], Result, Cited), Answers),
    Answers == [access_result(access_to_be_granted, []) - [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]].
test(file_access_check_access_to_objection_to_be_granted) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, relevant_and_reasoned_objection_relied_on_for_revised_draft), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_to_objection_necessary_to_make_views_known, true), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, true)], Result, Cited), Answers),
    Answers == [access_result(access_to_objection_to_be_granted, []) - [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2), cite(eu_reg_2025_2518_art_24_4)]].
test(file_access_check_no_access_right_with_document_evidence) :-
    document_attestation(Attestation),
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, false), attribute(national_law_grants_more_favourable_access_to_the_file, attested(false, Attestation))], Result, Cited), Answers),
    Answers == [access_result(no_access_right_for_the_complainant, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(false, Attestation))]) - [cite(eu_reg_2025_2518_art_24_2)]].
test(file_access_check_national_rules_true_give_access_with_basis) :-
    document_attestation(Attestation),
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, false), attribute(national_law_grants_more_favourable_access_to_the_file, attested(true, Attestation))], Result, Cited), Answers),
    Answers == [access_result(access_to_be_granted, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(true, Attestation))]) - [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]].
test(file_access_check_absent_outside_fact_is_referred) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, false)], Result, Cited), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file - absent])]) - []].
test(file_access_check_absent_outside_fact_before_unsure_adverse_effect) :-
    findall(Result, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, unsure)], Result, _), Results),
    Results == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file - absent])])].
test(file_access_check_unsure_adverse_effect_is_referred_when_national_rules_attested) :-
    document_attestation(Attestation),
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, unsure), attribute(national_law_grants_more_favourable_access_to_the_file, attested(true, Attestation))], Result, Cited), Answers),
    Answers == [needs_legal_review(open_textured(decision_liable_to_affect_complainant_adversely, cite(eu_reg_2025_2518_art_24_2)), [inputs_relied_on([document_contains_confidential_information_under_article_25_1 - false, decision_liable_to_affect_complainant_adversely - unsure])]) - []].
test(file_access_check_unsure_confidentiality_is_referred) :-
    findall(Result - Cited, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, unsure), attribute(access_requester, party_under_investigation)], Result, Cited), Answers),
    Answers == [needs_legal_review(open_textured(document_contains_confidential_information_under_article_25_1, cite(eu_reg_2025_2518_art_25_1)), [inputs_relied_on([document_contains_confidential_information_under_article_25_1 - unsure])]) - []].
test(file_access_check_absent_kind_is_named) :-
    findall(Result - Cited, file_access_check([attribute(access_requester, party_under_investigation)], Result, Cited), Answers),
    Answers == [indeterminate([document_kind]) - []].
test(file_access_check_bare_outside_fact_is_wrong_type) :-
    findall(Result - Cited, file_access_check([attribute(national_law_grants_more_favourable_access_to_the_file, true)], Result, Cited), Answers),
    Answers == [input_problems([wrong_type(national_law_grants_more_favourable_access_to_the_file)]) - []].
test(confidentiality_claim_check_met) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_complete, Profile),
    claim_citations(Citations),
    findall(Result - Cited, confidentiality_claim_check(Profile, Result, Cited), Answers),
    Answers == [checklist_result(requirements_met, []) - Citations].
test(confidentiality_claim_check_not_met) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_only_reasons_missing, Profile),
    claim_citations(Citations),
    findall(Result - Cited, confidentiality_claim_check(Profile, Result, Cited), Answers),
    Answers == [checklist_result(requirements_not_met, [reasons_for_the_confidentiality_claimed]) - Citations].
test(confidentiality_claim_check_lists_every_unmet_item_and_lets_the_authority_assume) :-
    all_unmet_claim_profile(Profile),
    claim_assumption_citations(Citations),
    findall(Result - Cited, confidentiality_claim_check(Profile, Result, Cited), Answers),
    Answers == [checklist_result(requirements_not_met_authority_may_assume_not_confidential, [clear_identification_of_the_information, reasons_for_the_confidentiality_claimed, full_version_of_the_information, proposed_non_confidential_version, required_identification_of_documents_and_persons, substantiation_for_each_document_or_part, redacted_non_confidential_version, concise_description_of_each_redaction]) - Citations].
test(confidentiality_claim_check_refers_unsure_proposed_version) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_unsure_proposed_version, Profile),
    findall(Result - Cited, confidentiality_claim_check(Profile, Result, Cited), Answers),
    Answers == [needs_legal_review(open_textured(proposed_non_confidential_version_provided_where_possible, cite(eu_reg_2025_2518_art_25_3)), [inputs_relied_on([proposed_non_confidential_version_provided_where_possible - unsure, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit - true])]) - []].
test(confidentiality_claim_check_first_absent_key) :-
    findall(Result - Cited, confidentiality_claim_check([], Result, Cited), Answers),
    Answers == [indeterminate([confidential_information_clearly_identified]) - []].

test(complete_findings_are_not_unmet, fail) :-
    gdpr_procedural_hearing_and_file_assess(findings_complete, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met, _), _)).
test(missing_fine_elements_do_not_meet_the_requirements, fail) :-
    gdpr_procedural_hearing_and_file_assess(findings_missing_fine_elements, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_met, _), _)).
test(reply_window_of_twenty_days_is_not_within_the_bounds, fail) :-
    gdpr_procedural_hearing_and_file_assess(reply_window_20_days, gdpr_procedural_hearing_and_file_verdict(time_limit_within_the_bounds, _)).
test(reply_window_of_forty_three_days_is_not_within_the_bounds, fail) :-
    gdpr_procedural_hearing_and_file_assess(reply_window_43_days, gdpr_procedural_hearing_and_file_verdict(time_limit_within_the_bounds, _)).
test(substantiation_window_of_zero_days_is_never_too_short, fail) :-
    gdpr_procedural_hearing_and_file_assess(substantiation_window_0_days, gdpr_procedural_hearing_and_file_verdict(time_limit_shorter_than_three_weeks, _)).
test(all_false_complainant_gets_no_findings, fail) :-
    gdpr_procedural_hearing_and_file_assess(complainant_all_false, gdpr_procedural_hearing_and_file_verdict(findings_to_be_provided_to_the_complainant, _)).
test(no_infringement_requires_no_hearing, fail) :-
    gdpr_procedural_hearing_and_file_assess(revised_draft_no_infringement, gdpr_procedural_hearing_and_file_verdict(views_to_be_heard_before_submission, _)).
test(confidential_document_is_not_granted, fail) :-
    gdpr_procedural_hearing_and_file_assess(confidential_file_document, gdpr_procedural_hearing_and_file_verdict(access_result(access_to_be_granted, _), _)).
test(national_rules_attested_false_give_no_access, fail) :-
    gdpr_procedural_hearing_and_file_assess(complainant_national_law_attested_false, gdpr_procedural_hearing_and_file_verdict(access_result(access_to_be_granted, _), _)).
test(missing_reasons_alone_do_not_let_the_authority_assume, fail) :-
    gdpr_procedural_hearing_and_file_assess(claim_only_reasons_missing, gdpr_procedural_hearing_and_file_verdict(checklist_result(requirements_not_met_authority_may_assume_not_confidential, _), _)).
test(preliminary_findings_check_all_unmet_is_not_met, fail) :-
    all_unmet_findings_profile(Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_met, _), _).
test(time_limit_check_forty_two_days_is_not_too_long, fail) :-
    time_limit_check([attribute(new_elements_views_time_limit_days, 42)], new_elements_views, time_limit_longer_than_six_weeks, _).
test(confidentiality_claim_check_all_unmet_is_not_plain_not_met, fail) :-
    all_unmet_claim_profile(Profile),
    confidentiality_claim_check(Profile, checklist_result(requirements_not_met, _), _).

all_unmet_findings_profile([attribute(preliminary_findings_include_findings_of_the_investigation, false), attribute(preliminary_findings_set_out_all_the_facts, false), attribute(preliminary_findings_include_list_of_evidence_relied_upon, false), attribute(preliminary_findings_set_out_entire_legal_assessment, false), attribute(preliminary_findings_indicate_corrective_measures_considered, false), attribute(administrative_fine_considered, true), attribute(preliminary_findings_list_main_elements_for_the_fine, false), attribute(reply_time_limit_set_on_notification, false), attribute(file_access_provided_on_notification, false), attribute(allegations_presented_exhaustively_and_sufficiently_clearly, false)]).

all_unmet_claim_profile([attribute(confidential_information_clearly_identified, false), attribute(reasons_for_confidentiality_given, false), attribute(full_version_provided, false), attribute(proposed_non_confidential_version_provided_where_possible, false), attribute(identification_required_by_the_authority, true), attribute(required_identification_provided, false), attribute(substantiation_time_limit_set, true), attribute(claims_substantiated_for_each_document_or_part_within_the_time_limit, false), attribute(redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, false), attribute(concise_description_of_each_redaction_provided_within_the_time_limit, false)]).

document_attestation(attestation(host_user, host_time, stated_reason, document(upload_one, sha_value))).

cp_test_names([every_fixture_subject_resolves_to_its_expected_verdict_once, complete_findings_meet_the_requirements, missing_fine_elements_are_unmet, reply_window_of_twenty_days_is_too_short, reply_window_of_forty_three_days_is_too_long, substantiation_window_of_zero_days_has_no_floor, bare_time_limit_outcomes_are_status_values, unknown_window_is_an_input_problem, jointly_handled_complaint_gets_the_findings, new_elements_require_a_hearing, party_is_granted_a_non_confidential_document, national_rules_attested_true_give_access_on_that_basis, file_access_decision_is_resolvable, late_substantiation_lets_the_authority_assume, complete_findings_checklist_has_nine_met_items, missing_fine_elements_checklist_names_the_unmet_item, claim_checklist_is_non_empty, preliminary_findings_item_atoms_are_public, confidentiality_claim_item_atoms_are_public, document_evidence_term_builds_and_destructures, preliminary_findings_check_met, preliminary_findings_check_lists_every_unmet_item_in_order, preliminary_findings_check_names_the_first_absent_key, preliminary_findings_check_refers_an_unsure_judgement, preliminary_findings_check_reports_a_wrong_type, time_limit_check_shorter_than_three_weeks, time_limit_check_within_the_bounds, time_limit_check_longer_than_six_weeks, time_limit_check_absent_day_key, time_limit_check_negative_days_is_wrong_type, complainant_findings_check_provided, complainant_findings_check_no_provision, complainant_findings_check_first_absent_key, new_elements_hearing_check_views_to_be_heard, new_elements_hearing_check_no_duty, new_elements_hearing_check_first_absent_key, file_access_check_outside_document_not_in_the_file, file_access_check_correspondence_excluded, file_access_check_confidential_excluded, file_access_check_objection_not_necessary, file_access_check_access_to_be_granted, file_access_check_access_to_objection_to_be_granted, file_access_check_no_access_right_with_document_evidence, file_access_check_national_rules_true_give_access_with_basis, file_access_check_absent_outside_fact_is_referred, file_access_check_absent_outside_fact_before_unsure_adverse_effect, file_access_check_unsure_adverse_effect_is_referred_when_national_rules_attested, file_access_check_unsure_confidentiality_is_referred, file_access_check_absent_kind_is_named, file_access_check_bare_outside_fact_is_wrong_type, confidentiality_claim_check_met, confidentiality_claim_check_not_met, confidentiality_claim_check_lists_every_unmet_item_and_lets_the_authority_assume, confidentiality_claim_check_refers_unsure_proposed_version, confidentiality_claim_check_first_absent_key]).
cp_test_fail_names([complete_findings_are_not_unmet, missing_fine_elements_do_not_meet_the_requirements, reply_window_of_twenty_days_is_not_within_the_bounds, reply_window_of_forty_three_days_is_not_within_the_bounds, substantiation_window_of_zero_days_is_never_too_short, all_false_complainant_gets_no_findings, no_infringement_requires_no_hearing, confidential_document_is_not_granted, national_rules_attested_false_give_no_access, missing_reasons_alone_do_not_let_the_authority_assume, preliminary_findings_check_all_unmet_is_not_met, time_limit_check_forty_two_days_is_not_too_long, confidentiality_claim_check_all_unmet_is_not_plain_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
