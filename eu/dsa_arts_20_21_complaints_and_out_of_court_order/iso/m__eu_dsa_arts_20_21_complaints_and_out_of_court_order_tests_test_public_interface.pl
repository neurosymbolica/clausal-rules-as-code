% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [decide_dsa_arts_20_21_complaints_and_out_of_court_order/2, dsa_arts_20_21_complaints_and_out_of_court_order_status/2, dsa_arts_20_21_complaints_and_out_of_court_order_checklist/2, dsa_arts_20_21_complaints_and_out_of_court_order_decision_resolvable/1, dsa_arts_20_21_complaints_and_out_of_court_order_status_values/1, section_3_application_status/4, art_20_1_complaint_access_status/4, art_20_4_complaint_handling_status/4, art_20_5_6_complaint_decision_status/4, art_21_1_out_of_court_information_status/4, art_21_2_out_of_court_engagement_status/4, art_21_5_out_of_court_fees_status/4, art_20_4_complaint_handling_not_required/0, art_20_5_6_complaint_decision_not_required/0, art_21_1_out_of_court_information_compliant/0, art_21_1_out_of_court_information_not_required/0, url/2, document/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_subject/1, dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2, dsa_arts_20_21_complaints_and_out_of_court_order_assess/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_kernel, [dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_queries, [dsa_arts_20_21_complaints_and_out_of_court_order_profile_keys/1, dsa_arts_20_21_complaints_and_out_of_court_order_what_if/4]).

expected_status(large_provider_fully_compliant, provider_compliant).
expected_status(large_provider_information_not_clear, provider_not_compliant).
expected_status(micro_enterprise_not_designated, no_provider_duty_applies).
expected_status(micro_enterprise_designated, provider_compliant).
expected_status(micro_enterprise_designation_absent, compliance_undetermined).
expected_status(complaint_outside_six_months_not_free, provider_compliant).
expected_status(complaint_inside_six_months_not_free, provider_not_compliant).
expected_status(complaint_system_effectiveness_unsure, compliance_undetermined).
expected_status(complaint_system_not_effective, provider_not_compliant).
expected_status(reversal_grounds_reversed, provider_compliant).
expected_status(reversal_grounds_not_reversed, provider_not_compliant).
expected_status(complaint_decision_not_solely_automated, provider_compliant).
expected_status(complaint_decision_solely_automated, provider_not_compliant).
expected_status(same_dispute_resolved_not_engaged, provider_compliant).
expected_status(same_dispute_open_not_engaged, provider_not_compliant).
expected_status(certification_stated_false, provider_compliant).
expected_status(certification_absent, compliance_undetermined).
expected_status(both_outside_facts_absent, compliance_undetermined).
expected_status(provider_wins_no_bad_faith, provider_compliant).
expected_status(provider_wins_bad_faith, provider_compliant).
expected_status(provider_wins_bad_faith_unstated, compliance_undetermined).
expected_status(outcome_not_decided, provider_compliant).
expected_status(person_stated_not_concerned, provider_compliant).
expected_status(person_key_missing, compliance_undetermined).
expected_status(empty_profile, compliance_undetermined).
expected_status(profile_wrong_type, profile_rejected).
expected_status(profile_duplicate_key, profile_rejected).

subject_statuses(Subject, Statuses) :-
    findall(Status, dsa_arts_20_21_complaints_and_out_of_court_order_assess(Subject, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(Status, _Citations)), Statuses).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    subject_statuses(Subject, Statuses),
    Statuses == [Expected].

subject_row(Subject, Question, Result) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items),
    member(item(Question, Result, _RowCitations), Items).

subject_checklist_is_cited(Subject) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_is_cited, [FirstItem|OtherItems]).

item_is_cited(item(_Question, _Result, [cite(_FirstKey)|_OtherCitations])).

status_in_table(StatusValues, Status) :-
    member(Status, StatusValues).

subject_answers_once(Subject) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile),
    findall(Result, section_3_application_status(Profile, Result, _, _), SectionAnswers),
    length(SectionAnswers, 1),
    findall(Result, art_20_1_complaint_access_status(Profile, Result, _, _), AccessAnswers),
    length(AccessAnswers, 1),
    findall(Result, art_20_4_complaint_handling_status(Profile, Result, _, _), HandlingAnswers),
    length(HandlingAnswers, 1),
    findall(Result, art_20_5_6_complaint_decision_status(Profile, Result, _, _), DecisionAnswers),
    length(DecisionAnswers, 1),
    findall(Result, art_21_1_out_of_court_information_status(Profile, Result, _, _), InformationAnswers),
    length(InformationAnswers, 1),
    findall(Result, art_21_2_out_of_court_engagement_status(Profile, Result, _, _), EngagementAnswers),
    length(EngagementAnswers, 1),
    findall(Result, art_21_5_out_of_court_fees_status(Profile, Result, _, _), FeeAnswers),
    length(FeeAnswers, 1),
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

all_subjects(Subjects) :-
    findall(Subject, dsa_arts_20_21_complaints_and_out_of_court_order_subject(Subject), Subjects).

statement(Truth, attested(Truth, attestation(host_service, recorded_moment, stated_reason, none))).

test(every_subject_resolves_to_its_expected_status) :-
    all_subjects(Subjects),
    maplist(subject_has_expected_status, Subjects).
test(every_subject_has_a_cited_non_empty_checklist) :-
    all_subjects(Subjects),
    maplist(subject_checklist_is_cited, Subjects).
test(every_query_answers_each_subject_exactly_once) :-
    all_subjects(Subjects),
    maplist(subject_answers_once, Subjects).
test(every_expected_status_is_in_the_status_table) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_status_values(StatusValues),
    findall(Status, expected_status(_, Status), Statuses),
    maplist(status_in_table(StatusValues), Statuses).
test(large_provider_fully_compliant_is_compliant) :-
    subject_statuses(large_provider_fully_compliant, Statuses),
    Statuses == [provider_compliant].
test(large_provider_information_not_clear_is_not_compliant) :-
    subject_statuses(large_provider_information_not_clear, Statuses),
    Statuses == [provider_not_compliant].
test(micro_enterprise_not_designated_has_no_duty) :-
    subject_statuses(micro_enterprise_not_designated, Statuses),
    Statuses == [no_provider_duty_applies].
test(micro_enterprise_designated_is_compliant) :-
    subject_statuses(micro_enterprise_designated, Statuses),
    Statuses == [provider_compliant].
test(micro_enterprise_designation_absent_is_undetermined) :-
    subject_statuses(micro_enterprise_designation_absent, Statuses),
    Statuses == [compliance_undetermined].
test(complaint_outside_six_months_not_free_is_compliant) :-
    subject_statuses(complaint_outside_six_months_not_free, Statuses),
    Statuses == [provider_compliant].
test(complaint_inside_six_months_not_free_is_not_compliant) :-
    subject_statuses(complaint_inside_six_months_not_free, Statuses),
    Statuses == [provider_not_compliant].
test(complaint_system_effectiveness_unsure_is_undetermined) :-
    subject_statuses(complaint_system_effectiveness_unsure, Statuses),
    Statuses == [compliance_undetermined].
test(complaint_system_not_effective_is_not_compliant) :-
    subject_statuses(complaint_system_not_effective, Statuses),
    Statuses == [provider_not_compliant].
test(reversal_grounds_reversed_is_compliant) :-
    subject_statuses(reversal_grounds_reversed, Statuses),
    Statuses == [provider_compliant].
test(reversal_grounds_not_reversed_is_not_compliant) :-
    subject_statuses(reversal_grounds_not_reversed, Statuses),
    Statuses == [provider_not_compliant].
test(complaint_decision_not_solely_automated_is_compliant) :-
    subject_statuses(complaint_decision_not_solely_automated, Statuses),
    Statuses == [provider_compliant].
test(complaint_decision_solely_automated_is_not_compliant) :-
    subject_statuses(complaint_decision_solely_automated, Statuses),
    Statuses == [provider_not_compliant].
test(same_dispute_resolved_not_engaged_is_compliant) :-
    subject_statuses(same_dispute_resolved_not_engaged, Statuses),
    Statuses == [provider_compliant].
test(same_dispute_open_not_engaged_is_not_compliant) :-
    subject_statuses(same_dispute_open_not_engaged, Statuses),
    Statuses == [provider_not_compliant].
test(certification_stated_false_is_compliant) :-
    subject_statuses(certification_stated_false, Statuses),
    Statuses == [provider_compliant].
test(certification_absent_is_undetermined) :-
    subject_statuses(certification_absent, Statuses),
    Statuses == [compliance_undetermined].
test(both_outside_facts_absent_is_undetermined) :-
    subject_statuses(both_outside_facts_absent, Statuses),
    Statuses == [compliance_undetermined].
test(provider_wins_no_bad_faith_is_compliant) :-
    subject_statuses(provider_wins_no_bad_faith, Statuses),
    Statuses == [provider_compliant].
test(provider_wins_bad_faith_is_compliant) :-
    subject_statuses(provider_wins_bad_faith, Statuses),
    Statuses == [provider_compliant].
test(provider_wins_bad_faith_unstated_is_undetermined) :-
    subject_statuses(provider_wins_bad_faith_unstated, Statuses),
    Statuses == [compliance_undetermined].
test(outcome_not_decided_is_compliant) :-
    subject_statuses(outcome_not_decided, Statuses),
    Statuses == [provider_compliant].
test(person_stated_not_concerned_is_compliant) :-
    subject_statuses(person_stated_not_concerned, Statuses),
    Statuses == [provider_compliant].
test(person_key_missing_is_undetermined) :-
    subject_statuses(person_key_missing, Statuses),
    Statuses == [compliance_undetermined].
test(empty_profile_is_undetermined) :-
    subject_statuses(empty_profile, Statuses),
    Statuses == [compliance_undetermined].
test(profile_wrong_type_is_rejected) :-
    findall(Verdict, dsa_arts_20_21_complaints_and_out_of_court_order_assess(profile_wrong_type, Verdict), Verdicts),
    Verdicts == [dsa_arts_20_21_complaints_and_out_of_court_order_verdict(profile_rejected, [])].
test(profile_duplicate_key_is_rejected) :-
    subject_statuses(profile_duplicate_key, Statuses),
    Statuses == [profile_rejected].
test(section_3_applies_to_the_large_provider) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    findall(Result - Basis - Citations, section_3_application_status(Profile, Result, Basis, Citations), Answers),
    Answers == [section_3_applies - [] - [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]].
test(section_3_not_applicable_names_the_designation) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    statement(false, Designation),
    section_3_application_status(Profile, Result, Basis, Citations),
    Result == section_3_not_applicable,
    Basis == [outside_fact(designated_as_very_large_online_platform, Designation)],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)].
test(section_3_applies_to_the_designated_micro_enterprise_with_empty_basis) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_designated, Profile),
    section_3_application_status(Profile, section_3_applies, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
test(section_3_refers_on_the_absent_designation) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_designation_absent, Profile),
    section_3_application_status(Profile, Result, Basis, Citations),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]),
    Basis == [],
    Citations == [].
test(the_basis_copies_a_url_evidence_statement_whole) :-
    url('https://digital-strategy.ec.europa.eu/en/policies/list-designated-vlops-and-vloses', retrieved_moment),
    Designation = attested(false, attestation(host_service, recorded_moment, stated_reason, url('https://digital-strategy.ec.europa.eu/en/policies/list-designated-vlops-and-vloses', retrieved_moment))),
    Profile = [attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Designation)],
    section_3_application_status(Profile, section_3_not_applicable, Basis, _),
    Basis == [outside_fact(designated_as_very_large_online_platform, Designation)].
test(the_basis_copies_a_document_evidence_statement_whole) :-
    document(upload_identifier, content_hash),
    Certified = attested(true, attestation(host_service, recorded_moment, stated_reason, document(upload_identifier, content_hash))),
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Baseline),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Baseline, []),
    Profile = [attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(out_of_court_body_selected_by_person_concerned, true), attribute(same_dispute_already_resolved, false), attribute(provider_engaged_in_good_faith_with_out_of_court_body, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false), attribute(selected_out_of_court_body_certified, Certified)],
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_compliant, Basis, _),
    Basis == [outside_fact(selected_out_of_court_body_certified, Certified)].
test(the_micro_enterprise_is_not_required_to_give_access) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_required, [], Citations),
    length(Citations, 9).
test(the_micro_enterprise_is_not_required_to_handle_the_complaint) :-
    art_20_4_complaint_handling_not_required,
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    art_20_4_complaint_handling_status(Profile, Result, Basis, Citations),
    Result == art_20_4_complaint_handling_not_required,
    Basis == [],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_4)].
test(the_micro_enterprise_is_not_required_to_decide_the_complaint) :-
    art_20_5_6_complaint_decision_not_required,
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    art_20_5_6_complaint_decision_status(Profile, Result, Basis, Citations),
    Result == art_20_5_6_complaint_decision_not_required,
    Basis == [],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_5), cite(eu_reg_2022_2065_art_20_6)].
test(handling_and_decision_not_required_without_a_submitted_complaint) :-
    Profile = [attribute(complaint_submitted_through_system, false)],
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_not_required, [], _),
    art_20_5_6_complaint_decision_status(Profile, art_20_5_6_complaint_decision_not_required, [], _).
test(the_micro_enterprise_is_not_required_to_inform_on_out_of_court_settlement) :-
    art_21_1_out_of_court_information_not_required,
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    art_21_1_out_of_court_information_status(Profile, Result, Basis, Citations),
    Result == art_21_1_out_of_court_information_not_required,
    Basis == [],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_21_1)].
test(the_large_provider_information_is_compliant) :-
    art_21_1_out_of_court_information_compliant,
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    art_21_1_out_of_court_information_status(Profile, Result, Basis, Citations),
    Result == art_21_1_out_of_court_information_compliant,
    Basis == [],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_21_1)].
test(access_outside_six_months_is_not_required) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(complaint_outside_six_months_not_free, Profile),
    art_20_1_complaint_access_status(Profile, Result, Basis, Citations),
    Result == art_20_1_complaint_access_not_required,
    Basis == [],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_20_2), cite(eu_reg_2022_2065_art_20_3)].
test(access_inside_six_months_not_free_is_not_compliant) :-
    subject_row(complaint_inside_six_months_not_free, complaint_access, art_20_1_complaint_access_not_compliant).
test(access_is_compliant_for_the_large_provider) :-
    subject_row(large_provider_fully_compliant, complaint_access, art_20_1_complaint_access_compliant).
test(access_effectiveness_unsure_goes_to_a_lawyer) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(complaint_system_effectiveness_unsure, Profile),
    art_20_1_complaint_access_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(complaint_system_effective, cite(eu_reg_2022_2065_art_20_1)), [inputs_relied_on([complaint_system_effective - unsure, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints - true])]).
test(access_names_the_missing_person_key) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(person_key_missing, Profile),
    art_20_1_complaint_access_status(Profile, indeterminate([person_concerned_is_recipient_or_notice_submitter]), [], []).
test(handling_fails_without_reversal) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(reversal_grounds_not_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_not_compliant, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_4)]).
test(handling_with_reversal_is_compliant) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(reversal_grounds_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_compliant, [], _).
test(decision_solely_automated_is_not_compliant) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(complaint_decision_solely_automated, Profile),
    art_20_5_6_complaint_decision_status(Profile, art_20_5_6_complaint_decision_not_compliant, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_5), cite(eu_reg_2022_2065_art_20_6)]).
test(decision_not_solely_automated_is_compliant) :-
    subject_row(complaint_decision_not_solely_automated, complaint_decision, art_20_5_6_complaint_decision_compliant).
test(information_not_clear_is_not_compliant) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_information_not_clear, Profile),
    art_21_1_out_of_court_information_status(Profile, art_21_1_out_of_court_information_not_compliant, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_21_1)]).
test(information_refers_on_the_absent_designation) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_designation_absent, Profile),
    art_21_1_out_of_court_information_status(Profile, Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([out_of_court_settlement_information_easily_accessible_clear_and_user_friendly - true, designated_as_very_large_online_platform - absent])]).
test(engagement_compliant_names_the_certification) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    statement(true, Certified),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_compliant, Basis, Citations),
    Basis == [outside_fact(selected_out_of_court_body_certified, Certified)],
    length(Citations, 9).
test(engagement_not_engaged_is_not_compliant_with_the_certification_basis) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(same_dispute_open_not_engaged, Profile),
    statement(true, Certified),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_compliant, [outside_fact(selected_out_of_court_body_certified, Certified)], _).
test(engagement_after_an_earlier_resolution_is_not_required) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(same_dispute_resolved_not_engaged, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_required, [], _).
test(engagement_refers_on_the_absent_certification) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(certification_absent, Profile),
    art_21_2_out_of_court_engagement_status(Profile, Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), [resolution(cite(dsc_out_of_court_body_certification), not_attempted), inputs_relied_on([provider_engaged_in_good_faith_with_out_of_court_body - true, selected_out_of_court_body_certified - absent])]).
test(engagement_refers_on_the_certification_first_when_both_are_absent) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(both_outside_facts_absent, Profile),
    art_21_2_out_of_court_engagement_status(Profile, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), _), [], []).
test(engagement_with_a_body_stated_uncertified_is_not_required) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(certification_stated_false, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_required, [], _).
test(fees_recipient_wins_provider_bears_fees) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    statement(true, Certified),
    art_21_5_out_of_court_fees_status(Profile, Result, Basis, Citations),
    Result == art_21_5_provider_bears_fees_and_reimburses_expenses,
    Basis == [outside_fact(selected_out_of_court_body_certified, Certified)],
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_21_1), cite(eu_reg_2022_2065_art_21_5)].
test(fees_provider_wins_without_bad_faith) :-
    subject_row(provider_wins_no_bad_faith, out_of_court_fees, art_21_5_recipient_not_required_to_reimburse).
test(fees_provider_wins_with_bad_faith) :-
    subject_row(provider_wins_bad_faith, out_of_court_fees, art_21_5_reimbursement_exemption_not_available).
test(fees_name_the_missing_bad_faith_finding) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(provider_wins_bad_faith_unstated, Profile),
    art_21_5_out_of_court_fees_status(Profile, indeterminate([out_of_court_body_found_recipient_manifestly_acted_in_bad_faith]), [], []).
test(fees_no_rule_without_a_decision_for_either_party) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(outcome_not_decided, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_fee_rule_not_applicable, [], Citations),
    length(Citations, 9).
test(fees_refer_on_the_certification_first_when_both_are_absent) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(both_outside_facts_absent, Profile),
    art_21_5_out_of_court_fees_status(Profile, Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), [resolution(cite(dsc_out_of_court_body_certification), not_attempted), inputs_relied_on([selected_out_of_court_body_certified - absent])]).
test(the_baseline_has_no_input_problem) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, []).
test(a_wrong_judgement_value_is_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(profile_wrong_type, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems),
    Problems == [wrong_type(complaint_system_effective)].
test(a_repeated_key_is_a_duplicate_key) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(profile_duplicate_key, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems),
    Problems == [duplicate_key(complaint_system_effective)].
test(every_query_answers_input_problems_on_a_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(profile_wrong_type, Profile),
    section_3_application_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []),
    art_20_1_complaint_access_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []),
    art_20_4_complaint_handling_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []),
    art_20_5_6_complaint_decision_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []),
    art_21_1_out_of_court_information_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []),
    art_21_2_out_of_court_engagement_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []),
    art_21_5_out_of_court_fees_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []).
test(a_non_list_profile_is_wrong_type_profile) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(not_a_profile, [wrong_type(profile)]).
test(the_status_projection_matches_the_verdict) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(complaint_decision_solely_automated, Profile),
    findall(Status, dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, Status), Statuses),
    Statuses == [provider_not_compliant].
test(the_compliant_verdict_carries_citations) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(provider_compliant, Citations)),
    member(cite(eu_reg_2022_2065_art_20_4), Citations),
    member(cite(eu_reg_2022_2065_art_21_5), Citations).
test(the_checklist_has_seven_rows) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items),
    length(Items, 7).
test(the_decision_is_resolvable_on_the_baseline) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_decision_resolvable(Profile).
test(the_profile_key_schema_has_twenty_four_keys) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_keys(Keys),
    length(Keys, 24).
test(a_what_if_on_the_information_flips_the_verdict) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    findall(Status, dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, false, Status), Statuses),
    Statuses == [provider_not_compliant].
test(a_what_if_restoring_the_information_is_compliant) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_information_not_clear, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_what_if(Profile, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, true, provider_compliant).

test(large_provider_information_not_clear_is_not_compliant_only, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_assess(large_provider_information_not_clear, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(provider_compliant, _)).
test(the_baseline_is_not_rejected, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_assess(large_provider_fully_compliant, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(profile_rejected, _)).
test(section_3_does_not_apply_to_the_undesignated_micro_enterprise, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    section_3_application_status(Profile, section_3_applies, _, _).
test(a_url_with_an_unbound_part_is_not_a_url, fail) :-
    url(_, retrieved_moment).
test(a_document_with_an_unbound_part_is_not_a_document, fail) :-
    document(upload_identifier, _).
test(the_micro_enterprise_handling_is_not_compliant_or_compliant, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(micro_enterprise_not_designated, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_compliant, _, _).
test(the_large_provider_information_is_not_not_required, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(large_provider_fully_compliant, Profile),
    art_21_1_out_of_court_information_status(Profile, art_21_1_out_of_court_information_not_required, _, _).
test(access_inside_six_months_not_free_is_not_not_required, fail) :-
    subject_row(complaint_inside_six_months_not_free, complaint_access, art_20_1_complaint_access_not_required).
test(handling_with_reversal_is_not_not_compliant, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(reversal_grounds_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_not_compliant, _, _).
test(engagement_after_an_earlier_resolution_is_not_not_compliant, fail) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(same_dispute_resolved_not_engaged, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_compliant, _, _).
test(fees_provider_wins_with_bad_faith_is_not_the_exemption, fail) :-
    subject_row(provider_wins_bad_faith, out_of_court_fees, art_21_5_recipient_not_required_to_reimburse).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_a_cited_non_empty_checklist, every_query_answers_each_subject_exactly_once, every_expected_status_is_in_the_status_table, large_provider_fully_compliant_is_compliant, large_provider_information_not_clear_is_not_compliant, micro_enterprise_not_designated_has_no_duty, micro_enterprise_designated_is_compliant, micro_enterprise_designation_absent_is_undetermined, complaint_outside_six_months_not_free_is_compliant, complaint_inside_six_months_not_free_is_not_compliant, complaint_system_effectiveness_unsure_is_undetermined, complaint_system_not_effective_is_not_compliant, reversal_grounds_reversed_is_compliant, reversal_grounds_not_reversed_is_not_compliant, complaint_decision_not_solely_automated_is_compliant, complaint_decision_solely_automated_is_not_compliant, same_dispute_resolved_not_engaged_is_compliant, same_dispute_open_not_engaged_is_not_compliant, certification_stated_false_is_compliant, certification_absent_is_undetermined, both_outside_facts_absent_is_undetermined, provider_wins_no_bad_faith_is_compliant, provider_wins_bad_faith_is_compliant, provider_wins_bad_faith_unstated_is_undetermined, outcome_not_decided_is_compliant, person_stated_not_concerned_is_compliant, person_key_missing_is_undetermined, empty_profile_is_undetermined, profile_wrong_type_is_rejected, profile_duplicate_key_is_rejected, section_3_applies_to_the_large_provider, section_3_not_applicable_names_the_designation, section_3_applies_to_the_designated_micro_enterprise_with_empty_basis, section_3_refers_on_the_absent_designation, the_basis_copies_a_url_evidence_statement_whole, the_basis_copies_a_document_evidence_statement_whole, the_micro_enterprise_is_not_required_to_give_access, the_micro_enterprise_is_not_required_to_handle_the_complaint, the_micro_enterprise_is_not_required_to_decide_the_complaint, handling_and_decision_not_required_without_a_submitted_complaint, the_micro_enterprise_is_not_required_to_inform_on_out_of_court_settlement, the_large_provider_information_is_compliant, access_outside_six_months_is_not_required, access_inside_six_months_not_free_is_not_compliant, access_is_compliant_for_the_large_provider, access_effectiveness_unsure_goes_to_a_lawyer, access_names_the_missing_person_key, handling_fails_without_reversal, handling_with_reversal_is_compliant, decision_solely_automated_is_not_compliant, decision_not_solely_automated_is_compliant, information_not_clear_is_not_compliant, information_refers_on_the_absent_designation, engagement_compliant_names_the_certification, engagement_not_engaged_is_not_compliant_with_the_certification_basis, engagement_after_an_earlier_resolution_is_not_required, engagement_refers_on_the_absent_certification, engagement_refers_on_the_certification_first_when_both_are_absent, engagement_with_a_body_stated_uncertified_is_not_required, fees_recipient_wins_provider_bears_fees, fees_provider_wins_without_bad_faith, fees_provider_wins_with_bad_faith, fees_name_the_missing_bad_faith_finding, fees_no_rule_without_a_decision_for_either_party, fees_refer_on_the_certification_first_when_both_are_absent, the_baseline_has_no_input_problem, a_wrong_judgement_value_is_wrong_type, a_repeated_key_is_a_duplicate_key, every_query_answers_input_problems_on_a_wrong_type, a_non_list_profile_is_wrong_type_profile, the_status_projection_matches_the_verdict, the_compliant_verdict_carries_citations, the_checklist_has_seven_rows, the_decision_is_resolvable_on_the_baseline, the_profile_key_schema_has_twenty_four_keys, a_what_if_on_the_information_flips_the_verdict, a_what_if_restoring_the_information_is_compliant]).
cp_test_fail_names([large_provider_information_not_clear_is_not_compliant_only, the_baseline_is_not_rejected, section_3_does_not_apply_to_the_undesignated_micro_enterprise, a_url_with_an_unbound_part_is_not_a_url, a_document_with_an_unbound_part_is_not_a_document, the_micro_enterprise_handling_is_not_compliant_or_compliant, the_large_provider_information_is_not_not_required, access_inside_six_months_not_free_is_not_not_required, handling_with_reversal_is_not_not_compliant, engagement_after_an_earlier_resolution_is_not_not_compliant, fees_provider_wins_with_bad_faith_is_not_the_exemption]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
