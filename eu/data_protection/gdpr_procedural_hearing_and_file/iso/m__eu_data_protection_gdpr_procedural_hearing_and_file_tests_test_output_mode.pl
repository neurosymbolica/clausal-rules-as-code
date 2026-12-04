% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [decide_gdpr_procedural_hearing_and_file/2, gdpr_procedural_hearing_and_file_status/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_fixtures, [gdpr_procedural_hearing_and_file_assess/2]).

results_of(Subject, Results) :-
    findall(Result, gdpr_procedural_hearing_and_file_assess(Subject, gdpr_procedural_hearing_and_file_verdict(Result, _)), Results).

answers_of(Subject, Answers) :-
    findall(Result - Citations, gdpr_procedural_hearing_and_file_assess(Subject, gdpr_procedural_hearing_and_file_verdict(Result, Citations)), Answers).

test(findings_complete_are_met) :-
    answers_of(findings_complete, Answers),
    Answers == [checklist_result(requirements_met, []) - [cite(eu_reg_2025_2518_art_19_2), cite(eu_reg_2025_2518_art_19_4), cite(eu_reg_2025_2518_art_19_5), cite(eu_reg_2025_2518_art_19_6)]].
test(findings_missing_fine_elements_are_not_met) :-
    results_of(findings_missing_fine_elements, Results),
    Results == [checklist_result(requirements_not_met, [main_elements_for_the_fine])].
test(findings_unsure_allegations_are_referred) :-
    answers_of(findings_unsure_allegations, Answers),
    Answers == [needs_legal_review(open_textured(allegations_presented_exhaustively_and_sufficiently_clearly, cite(eu_reg_2025_2518_art_19_2)), [inputs_relied_on([allegations_presented_exhaustively_and_sufficiently_clearly - unsure])]) - []].
test(findings_fine_gate_absent_names_the_gate) :-
    answers_of(findings_fine_gate_absent, Answers),
    Answers == [indeterminate([administrative_fine_considered]) - []].
test(reply_window_twenty_days_is_too_short) :-
    results_of(reply_window_20_days, Results),
    Results == [time_limit_shorter_than_three_weeks].
test(reply_window_twenty_one_days_is_within) :-
    answers_of(reply_window_21_days, Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_19_5)]].
test(reply_window_forty_two_days_is_within) :-
    results_of(reply_window_42_days, Results),
    Results == [time_limit_within_the_bounds].
test(reply_window_forty_three_days_is_too_long) :-
    results_of(reply_window_43_days, Results),
    Results == [time_limit_longer_than_six_weeks].
test(complainant_window_twenty_days_is_too_short) :-
    answers_of(complainant_window_20_days, Answers),
    Answers == [time_limit_shorter_than_three_weeks - [cite(eu_reg_2025_2518_art_20_1)]].
test(complainant_window_twenty_one_days_is_within) :-
    results_of(complainant_window_21_days, Results),
    Results == [time_limit_within_the_bounds].
test(new_elements_window_forty_two_days_is_within) :-
    answers_of(new_elements_window_42_days, Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_22_2)]].
test(new_elements_window_forty_three_days_is_too_long) :-
    results_of(new_elements_window_43_days, Results),
    Results == [time_limit_longer_than_six_weeks].
test(substantiation_window_zero_days_is_within) :-
    answers_of(substantiation_window_0_days, Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_25_5)]].
test(substantiation_window_forty_two_days_is_within) :-
    results_of(substantiation_window_42_days, Results),
    Results == [time_limit_within_the_bounds].
test(substantiation_window_forty_three_days_is_too_long) :-
    results_of(substantiation_window_43_days, Results),
    Results == [time_limit_longer_than_six_weeks].
test(window_of_another_key_is_absent_for_this_window) :-
    answers_of(window_absent, Answers),
    Answers == [indeterminate([complainant_views_time_limit_days]) - []].
test(joint_handling_gives_the_complainant_the_findings) :-
    answers_of(complaint_handled_jointly, Answers),
    Answers == [findings_to_be_provided_to_the_complainant - [cite(eu_reg_2025_2518_art_20_1), cite(eu_reg_2025_2518_art_20_3), cite(eu_reg_2025_2518_art_20_3_a), cite(eu_reg_2025_2518_art_20_3_b), cite(eu_reg_2025_2518_art_20_3_c)]].
test(all_triggers_false_is_no_provision) :-
    results_of(complainant_all_false, Results),
    Results == [no_provision_under_article_20].
test(last_trigger_absent_is_named) :-
    results_of(complainant_last_trigger_absent, Results),
    Results == [indeterminate([investigation_scope_modified_in_preliminary_findings])].
test(new_elements_require_a_hearing) :-
    results_of(revised_draft_with_new_elements, Results),
    Results == [views_to_be_heard_before_submission].
test(no_infringement_is_no_duty) :-
    answers_of(revised_draft_no_infringement, Answers),
    Answers == [no_duty_under_article_22_1 - [cite(eu_reg_2025_2518_art_22_1)]].
test(absent_determination_is_named) :-
    results_of(revised_draft_determination_absent, Results),
    Results == [indeterminate([lead_authority_determined_new_elements_in_revised_draft])].
test(internal_note_is_not_in_the_file) :-
    answers_of(internal_note, Answers),
    Answers == [access_result(not_in_the_administrative_file, []) - [cite(eu_reg_2025_2518_art_24_1)]].
test(correspondence_is_excluded) :-
    answers_of(correspondence_between_authorities, Answers),
    Answers == [access_result(excluded_correspondence_or_deliberations, []) - [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_a)]].
test(confidential_document_is_excluded) :-
    answers_of(confidential_file_document, Answers),
    Answers == [access_result(excluded_confidential_information, []) - [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_b), cite(eu_reg_2025_2518_art_25_1), cite(eu_reg_2025_2518_art_25_2)]].
test(party_has_access_to_a_file_document) :-
    answers_of(party_other_document, Answers),
    Answers == [access_result(access_to_be_granted, []) - [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]].
test(objection_access_not_necessary) :-
    answers_of(objection_not_necessary, Answers),
    Answers == [access_result(objection_access_not_necessary, []) - [cite(eu_reg_2025_2518_art_24_4)]].
test(objection_access_necessary_for_a_party) :-
    answers_of(objection_necessary_for_party, Answers),
    Answers == [access_result(access_to_objection_to_be_granted, []) - [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2), cite(eu_reg_2025_2518_art_24_4)]].
test(objection_unsure_necessity_is_referred_with_both_pairs) :-
    answers_of(objection_unsure_necessity, Answers),
    Answers == [needs_legal_review(open_textured(access_to_objection_necessary_to_make_views_known, cite(eu_reg_2025_2518_art_24_4)), [inputs_relied_on([document_contains_confidential_information_under_article_25_1 - false, access_to_objection_necessary_to_make_views_known - unsure])]) - []].
test(adversely_affected_complainant_has_access) :-
    results_of(complainant_adverse_true, Results),
    Results == [access_result(access_to_be_granted, [])].
test(national_rules_true_give_access_with_basis) :-
    results_of(complainant_national_law_attested_true, Results),
    Results == [access_result(access_to_be_granted, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(true, attestation(host_user, host_time, stated_reason, none)))])].
test(national_rules_false_give_no_access_right) :-
    answers_of(complainant_national_law_attested_false, Answers),
    Answers == [access_result(no_access_right_for_the_complainant, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(false, attestation(host_user, host_time, stated_reason, none)))]) - [cite(eu_reg_2025_2518_art_24_2)]].
test(absent_national_rules_are_referred) :-
    answers_of(complainant_national_law_absent, Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file - absent])]) - []].
test(absent_adverse_effect_is_named) :-
    results_of(complainant_adverse_effect_absent, Results),
    Results == [indeterminate([decision_liable_to_affect_complainant_adversely])].
test(complete_claim_is_met) :-
    answers_of(claim_complete, Answers),
    Answers == [checklist_result(requirements_met, []) - [cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c)]].
test(late_substantiation_lets_the_authority_assume) :-
    answers_of(claim_late_substantiation, Answers),
    Answers == [checklist_result(requirements_not_met_authority_may_assume_not_confidential, [substantiation_for_each_document_or_part]) - [cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c), cite(eu_reg_2025_2518_art_25_6)]].
test(only_reasons_missing_is_not_met) :-
    results_of(claim_only_reasons_missing, Results),
    Results == [checklist_result(requirements_not_met, [reasons_for_the_confidentiality_claimed])].
test(unsure_proposed_version_is_referred_with_both_pairs) :-
    answers_of(claim_unsure_proposed_version, Answers),
    Answers == [needs_legal_review(open_textured(proposed_non_confidential_version_provided_where_possible, cite(eu_reg_2025_2518_art_25_3)), [inputs_relied_on([proposed_non_confidential_version_provided_where_possible - unsure, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit - true])]) - []].
test(not_a_list_profile_gives_input_problems) :-
    answers_of(bad_profile_not_a_list, Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(unknown_key_profile_gives_input_problems) :-
    answers_of(profile_with_unknown_key, Answers),
    Answers == [input_problems([unknown_key(unexpected_key)]) - []].
test(status_projection_reads_out_one_status) :-
    findall(Status, gdpr_procedural_hearing_and_file_status(new_elements_hearing([attribute(lead_authority_determined_new_elements_in_revised_draft, false)]), Status), Statuses),
    Statuses == [no_duty_under_article_22_1].
test(decide_reads_out_one_verdict) :-
    findall(Verdict, decide_gdpr_procedural_hearing_and_file(file_access([attribute(document_kind, document_outside_the_administrative_file)]), Verdict), Verdicts),
    Verdicts == [gdpr_procedural_hearing_and_file_verdict(access_result(not_in_the_administrative_file, []), [cite(eu_reg_2025_2518_art_24_1)])].

cp_test_names([findings_complete_are_met, findings_missing_fine_elements_are_not_met, findings_unsure_allegations_are_referred, findings_fine_gate_absent_names_the_gate, reply_window_twenty_days_is_too_short, reply_window_twenty_one_days_is_within, reply_window_forty_two_days_is_within, reply_window_forty_three_days_is_too_long, complainant_window_twenty_days_is_too_short, complainant_window_twenty_one_days_is_within, new_elements_window_forty_two_days_is_within, new_elements_window_forty_three_days_is_too_long, substantiation_window_zero_days_is_within, substantiation_window_forty_two_days_is_within, substantiation_window_forty_three_days_is_too_long, window_of_another_key_is_absent_for_this_window, joint_handling_gives_the_complainant_the_findings, all_triggers_false_is_no_provision, last_trigger_absent_is_named, new_elements_require_a_hearing, no_infringement_is_no_duty, absent_determination_is_named, internal_note_is_not_in_the_file, correspondence_is_excluded, confidential_document_is_excluded, party_has_access_to_a_file_document, objection_access_not_necessary, objection_access_necessary_for_a_party, objection_unsure_necessity_is_referred_with_both_pairs, adversely_affected_complainant_has_access, national_rules_true_give_access_with_basis, national_rules_false_give_no_access_right, absent_national_rules_are_referred, absent_adverse_effect_is_named, complete_claim_is_met, late_substantiation_lets_the_authority_assume, only_reasons_missing_is_not_met, unsure_proposed_version_is_referred_with_both_pairs, not_a_list_profile_gives_input_problems, unknown_key_profile_gives_input_problems, status_projection_reads_out_one_status, decide_reads_out_one_verdict]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
