% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_queries, [gdpr_procedural_hearing_and_file_profile_keys/1, gdpr_procedural_hearing_and_file_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_kernel, [gdpr_procedural_hearing_and_file_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [decide_gdpr_procedural_hearing_and_file/2]).

gdpr_procedural_hearing_and_file_profile_keys([preliminary_findings_include_findings_of_the_investigation, preliminary_findings_set_out_all_the_facts, preliminary_findings_include_list_of_evidence_relied_upon, preliminary_findings_set_out_entire_legal_assessment, preliminary_findings_indicate_corrective_measures_considered, administrative_fine_considered, preliminary_findings_list_main_elements_for_the_fine, reply_time_limit_set_on_notification, file_access_provided_on_notification, allegations_presented_exhaustively_and_sufficiently_clearly, preliminary_findings_reply_time_limit_days, complainant_views_time_limit_days, new_elements_views_time_limit_days, confidentiality_substantiation_time_limit_days, complaint_received_on_matter_of_preliminary_findings, complaint_handled_jointly_with_other_complaints, part_of_complaint_handled_separately, investigation_scope_modified_in_preliminary_findings, revised_draft_decision_finds_infringement, lead_authority_determined_new_elements_in_revised_draft, document_kind, document_contains_confidential_information_under_article_25_1, access_to_objection_necessary_to_make_views_known, access_requester, decision_liable_to_affect_complainant_adversely, national_law_grants_more_favourable_access_to_the_file, confidential_information_clearly_identified, reasons_for_confidentiality_given, full_version_provided, proposed_non_confidential_version_provided_where_possible, identification_required_by_the_authority, required_identification_provided, substantiation_time_limit_set, claims_substantiated_for_each_document_or_part_within_the_time_limit, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, concise_description_of_each_redaction_provided_within_the_time_limit]).

gdpr_procedural_hearing_and_file_what_if(Request, OverriddenKey, NewValue, Verdict) :-
    request_override(Request, OverriddenKey, NewValue, Hypothesis),
    decide_gdpr_procedural_hearing_and_file(Hypothesis, Verdict).

request_override(preliminary_findings(Profile), OverriddenKey, NewValue, preliminary_findings(Hypothesis)) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis).
request_override(time_limit(Profile, Window), OverriddenKey, NewValue, time_limit(Hypothesis, Window)) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis).
request_override(complainant_findings(Profile), OverriddenKey, NewValue, complainant_findings(Hypothesis)) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis).
request_override(new_elements_hearing(Profile), OverriddenKey, NewValue, new_elements_hearing(Hypothesis)) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis).
request_override(file_access(Profile), OverriddenKey, NewValue, file_access(Hypothesis)) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis).
request_override(confidentiality_claim(Profile), OverriddenKey, NewValue, confidentiality_claim(Hypothesis)) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis).

overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis) :-
    clausal_is_list(Profile),
    overridden_attributes(Profile, OverriddenKey, NewValue, Hypothesis).

overridden_attributes([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
overridden_attributes([attribute(OverriddenKey, _)|Attributes], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|LaterAttributes]) :-
    attributes_without_key(Attributes, OverriddenKey, LaterAttributes).
overridden_attributes([attribute(OtherKey, OtherValue)|Attributes], OverriddenKey, NewValue, [attribute(OtherKey, OtherValue)|LaterAttributes]) :-
    dif(OtherKey, OverriddenKey),
    overridden_attributes(Attributes, OverriddenKey, NewValue, LaterAttributes).

attributes_without_key([], _, []).
attributes_without_key([attribute(OverriddenKey, _)|Attributes], OverriddenKey, LaterAttributes) :-
    attributes_without_key(Attributes, OverriddenKey, LaterAttributes).
attributes_without_key([attribute(OtherKey, OtherValue)|Attributes], OverriddenKey, [attribute(OtherKey, OtherValue)|LaterAttributes]) :-
    dif(OtherKey, OverriddenKey),
    attributes_without_key(Attributes, OverriddenKey, LaterAttributes).

test(what_if_lengthening_a_short_reply_window_brings_it_within_the_bounds) :-
    findall(Verdict, gdpr_procedural_hearing_and_file_what_if(time_limit([attribute(preliminary_findings_reply_time_limit_days, 20)], preliminary_findings_reply), preliminary_findings_reply_time_limit_days, 21, Verdict), Verdicts),
    Verdicts == [gdpr_procedural_hearing_and_file_verdict(time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_19_5)])].
test(what_if_keeping_twenty_days_is_too_short) :-
    gdpr_procedural_hearing_and_file_what_if(time_limit([attribute(preliminary_findings_reply_time_limit_days, 21)], preliminary_findings_reply), preliminary_findings_reply_time_limit_days, 20, gdpr_procedural_hearing_and_file_verdict(time_limit_shorter_than_three_weeks, _)).
test(what_if_adding_an_absent_determination_requires_a_hearing) :-
    findall(Verdict, gdpr_procedural_hearing_and_file_what_if(new_elements_hearing([attribute(revised_draft_decision_finds_infringement, true)]), lead_authority_determined_new_elements_in_revised_draft, true, Verdict), Verdicts),
    Verdicts == [gdpr_procedural_hearing_and_file_verdict(views_to_be_heard_before_submission, [cite(eu_reg_2025_2518_art_22_1), cite(eu_reg_2025_2518_art_22_2)])].
test(profile_keys_lists_the_thirty_six_contract_keys) :-
    gdpr_procedural_hearing_and_file_profile_keys(ProfileKeys),
    length(ProfileKeys, 36).

test(what_if_keeping_twenty_days_is_not_within_the_bounds, fail) :-
    gdpr_procedural_hearing_and_file_what_if(time_limit([attribute(preliminary_findings_reply_time_limit_days, 21)], preliminary_findings_reply), preliminary_findings_reply_time_limit_days, 20, gdpr_procedural_hearing_and_file_verdict(time_limit_within_the_bounds, _)).
