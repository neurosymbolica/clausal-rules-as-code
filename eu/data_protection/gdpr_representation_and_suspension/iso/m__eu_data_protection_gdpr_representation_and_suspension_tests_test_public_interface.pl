% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [decide_gdpr_representation_and_suspension/2, gdpr_representation_and_suspension_status/2, gdpr_representation_and_suspension_checklist/2, gdpr_representation_and_suspension_decision_resolvable/1, gdpr_representation_and_suspension_status_values/1, mandated_representation/5, representation_without_mandate/5, court_contact_duty/3, court_suspension_option/3, court_declining_jurisdiction_option/4]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_subject/1, gdpr_representation_and_suspension_profile_for/2, gdpr_representation_and_suspension_assess/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_kernel, [gdpr_representation_and_suspension_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_queries, [gdpr_representation_and_suspension_what_if/4]).

expected_status(mandate_complaint_full, may_act_on_mandate).
expected_status(mandate_complaint_no_mandate, may_not_act_on_mandate).
expected_status(mandate_compensation_law_attested_true, may_act_on_mandate).
expected_status(mandate_compensation_law_attested_false, may_not_act_on_mandate).
expected_status(mandate_compensation_law_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_1), cite(member_state_law_on_mandated_compensation_claims_statement)), [resolution(cite(member_state_law_on_mandated_compensation_claims_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_mandated_compensation_claims - absent])])).
expected_status(mandate_not_for_profit_missing, indeterminate([body_is_not_for_profit])).
expected_status(mandate_public_interest_unsure, needs_legal_review(open_textured(body_statutory_objectives_in_public_interest, cite(eu_reg_2016_679_art_80_1)), [inputs_relied_on([body_properly_constituted_under_member_state_law - true, body_statutory_objectives_in_public_interest - unsure, body_active_in_protection_of_data_subjects_rights_and_freedoms - true])])).
expected_status(without_mandate_complaint_full, may_act_without_mandate).
expected_status(without_mandate_law_attested_false, may_not_act_without_mandate).
expected_status(without_mandate_compensation, may_not_act_without_mandate).
expected_status(without_mandate_view_missing, indeterminate([body_considers_data_subject_rights_infringed_by_processing])).
expected_status(without_mandate_law_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_2), cite(member_state_law_on_action_without_mandate_statement)), [resolution(cite(member_state_law_on_action_without_mandate_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_the_action_without_mandate - absent])])).
expected_status(contact_information_only, contact_duty_applies).
expected_status(contact_other_controller, contact_duty_does_not_apply).
expected_status(contact_subject_matter_unsure, needs_legal_review(open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_1)), [inputs_relied_on([other_proceedings_concern_same_subject_matter - unsure])])).
expected_status(suspension_later_court, may_suspend_proceedings).
expected_status(suspension_court_first_seized, suspension_not_available).
expected_status(suspension_competence_missing, indeterminate([court_is_competent_court])).
expected_status(declining_full_competence_not_read, may_decline_jurisdiction).
expected_status(declining_no_application, declining_jurisdiction_not_available).
expected_status(declining_consolidation_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(consolidation_under_law_of_court_first_seized_statement)), [resolution(cite(consolidation_under_law_of_court_first_seized_statement), not_attempted), inputs_relied_on([law_of_court_first_seized_permits_consolidation - absent])])).
expected_status(input_bare_outside_fact, input_problems([wrong_type(law_of_court_first_seized_permits_consolidation)])).
expected_status(input_duplicate_key, input_problems([duplicate_key(court_is_competent_court)])).
expected_status(input_unknown_action, input_problems([wrong_type(action)])).

request_for(Subject, Request) :-
    gdpr_representation_and_suspension_profile_for(Subject, Profile),
    subject_query(Subject, Profile, Request).

subject_query(mandate_complaint_full, Profile, mandated_representation(Profile, lodge_complaint_under_article_77)).
subject_query(mandate_complaint_no_mandate, Profile, mandated_representation(Profile, lodge_complaint_under_article_77)).
subject_query(mandate_compensation_law_attested_true, Profile, mandated_representation(Profile, receive_compensation_under_article_82)).
subject_query(without_mandate_complaint_full, Profile, representation_without_mandate(Profile, lodge_complaint_under_article_77)).
subject_query(without_mandate_compensation, Profile, representation_without_mandate(Profile, receive_compensation_under_article_82)).
subject_query(contact_information_only, Profile, court_contact_duty(Profile)).
subject_query(suspension_later_court, Profile, court_suspension_option(Profile)).
subject_query(declining_full_competence_not_read, Profile, court_declining_jurisdiction_option(Profile)).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, gdpr_representation_and_suspension_assess(Subject, gdpr_representation_and_suspension_verdict(Status, _)), Statuses),
    Statuses == [Expected].

one_answer(Subject) :-
    findall(Verdict, gdpr_representation_and_suspension_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

has_expected_row(Subject) :-
    expected_status(Subject, _).

cited_item(item(_, _, cite(_))).

sample_true(attested(true, attestation(host, moment, reason, none))).

document_evidence(document(upload_identifier, checksum)).

test(mandate_complaint_full_may_act) :-
    subject_has_expected_status(mandate_complaint_full).
test(mandate_complaint_no_mandate_may_not_act) :-
    subject_has_expected_status(mandate_complaint_no_mandate).
test(mandate_compensation_law_attested_true_may_act) :-
    subject_has_expected_status(mandate_compensation_law_attested_true).
test(mandate_compensation_law_attested_false_may_not_act) :-
    subject_has_expected_status(mandate_compensation_law_attested_false).
test(mandate_compensation_law_absent_is_referred_first) :-
    subject_has_expected_status(mandate_compensation_law_absent).
test(mandate_not_for_profit_missing_is_named) :-
    subject_has_expected_status(mandate_not_for_profit_missing).
test(mandate_public_interest_unsure_goes_to_a_lawyer) :-
    subject_has_expected_status(mandate_public_interest_unsure).
test(without_mandate_complaint_full_may_act) :-
    subject_has_expected_status(without_mandate_complaint_full).
test(without_mandate_law_attested_false_may_not_act) :-
    subject_has_expected_status(without_mandate_law_attested_false).
test(without_mandate_compensation_may_not_act) :-
    subject_has_expected_status(without_mandate_compensation).
test(without_mandate_view_missing_is_named_before_the_law) :-
    subject_has_expected_status(without_mandate_view_missing).
test(without_mandate_law_absent_is_referred) :-
    subject_has_expected_status(without_mandate_law_absent).
test(contact_information_only_applies) :-
    subject_has_expected_status(contact_information_only).
test(contact_other_controller_does_not_apply) :-
    subject_has_expected_status(contact_other_controller).
test(contact_subject_matter_unsure_goes_to_a_lawyer) :-
    subject_has_expected_status(contact_subject_matter_unsure).
test(suspension_later_court_may_suspend) :-
    subject_has_expected_status(suspension_later_court).
test(suspension_court_first_seized_not_available) :-
    subject_has_expected_status(suspension_court_first_seized).
test(suspension_competence_missing_is_named) :-
    subject_has_expected_status(suspension_competence_missing).
test(declining_full_competence_not_read_may_decline) :-
    subject_has_expected_status(declining_full_competence_not_read).
test(declining_no_application_not_available) :-
    subject_has_expected_status(declining_no_application).
test(declining_consolidation_absent_is_referred) :-
    subject_has_expected_status(declining_consolidation_absent).
test(input_bare_outside_fact_is_a_problem) :-
    subject_has_expected_status(input_bare_outside_fact).
test(input_duplicate_key_is_a_problem) :-
    subject_has_expected_status(input_duplicate_key).
test(input_unknown_action_is_a_problem) :-
    subject_has_expected_status(input_unknown_action).
test(every_subject_has_an_expected_status_and_one_answer) :-
    findall(Subject, gdpr_representation_and_suspension_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(has_expected_row, Subjects),
    maplist(one_answer, Subjects).
test(final_verdicts_carry_their_citation) :-
    gdpr_representation_and_suspension_assess(mandate_complaint_full, gdpr_representation_and_suspension_verdict(may_act_on_mandate, [cite(eu_reg_2016_679_art_80_1)])),
    gdpr_representation_and_suspension_assess(without_mandate_complaint_full, gdpr_representation_and_suspension_verdict(may_act_without_mandate, [cite(eu_reg_2016_679_art_80_2)])),
    gdpr_representation_and_suspension_assess(contact_information_only, gdpr_representation_and_suspension_verdict(contact_duty_applies, [cite(eu_reg_2016_679_art_81_1)])),
    gdpr_representation_and_suspension_assess(suspension_later_court, gdpr_representation_and_suspension_verdict(may_suspend_proceedings, [cite(eu_reg_2016_679_art_81_2)])),
    gdpr_representation_and_suspension_assess(declining_full_competence_not_read, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, [cite(eu_reg_2016_679_art_81_3)])).
test(status_compounds_carry_no_citation) :-
    gdpr_representation_and_suspension_assess(mandate_not_for_profit_missing, gdpr_representation_and_suspension_verdict(indeterminate([body_is_not_for_profit]), [])),
    gdpr_representation_and_suspension_assess(input_duplicate_key, gdpr_representation_and_suspension_verdict(input_problems([duplicate_key(court_is_competent_court)]), [])).
test(final_statuses_are_in_the_vocabulary) :-
    gdpr_representation_and_suspension_status_values(Values),
    gdpr_representation_and_suspension_assess(suspension_later_court, gdpr_representation_and_suspension_verdict(Status, _)),
    member(Status, Values).
test(checklist_is_non_empty_and_cited) :-
    request_for(mandate_complaint_full, Request),
    gdpr_representation_and_suspension_checklist(Request, Items),
    Items = [_|_],
    maplist(cited_item, Items).
test(checklist_for_each_query_is_cited) :-
    request_for(without_mandate_complaint_full, WithoutMandate),
    gdpr_representation_and_suspension_checklist(WithoutMandate, [_|_]),
    request_for(contact_information_only, Contact),
    gdpr_representation_and_suspension_checklist(Contact, ContactItems),
    maplist(cited_item, ContactItems),
    request_for(suspension_later_court, Suspension),
    gdpr_representation_and_suspension_checklist(Suspension, [_|_]),
    request_for(declining_full_competence_not_read, Declining),
    gdpr_representation_and_suspension_checklist(Declining, DecliningItems),
    length(DecliningItems, 8).
test(checklist_all_met_for_a_full_mandate) :-
    request_for(mandate_complaint_full, Request),
    gdpr_representation_and_suspension_checklist(Request, Items),
    Items == [item(action, met, cite(eu_reg_2016_679_art_80_1)), item(body_is_not_for_profit, met, cite(eu_reg_2016_679_art_80_1)), item(body_properly_constituted_under_member_state_law, met, cite(eu_reg_2016_679_art_80_1)), item(body_statutory_objectives_in_public_interest, met, cite(eu_reg_2016_679_art_80_1)), item(body_active_in_protection_of_data_subjects_rights_and_freedoms, met, cite(eu_reg_2016_679_art_80_1)), item(data_subject_mandated_the_body, met, cite(eu_reg_2016_679_art_80_1))].
test(checklist_names_compensation_not_in_article_80_2) :-
    request_for(without_mandate_compensation, Request),
    gdpr_representation_and_suspension_checklist(Request, [item(action, unmet(not_named_in_article_80_2), cite(eu_reg_2016_679_art_80_2))]).
test(decision_resolvable_on_a_fixture) :-
    request_for(suspension_later_court, Request),
    gdpr_representation_and_suspension_decision_resolvable(Request).
test(status_projection_on_a_fixture) :-
    request_for(contact_information_only, Request),
    gdpr_representation_and_suspension_status(Request, contact_duty_applies).
test(facade_verdict_on_a_fixture) :-
    request_for(declining_full_competence_not_read, Request),
    decide_gdpr_representation_and_suspension(Request, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, [cite(eu_reg_2016_679_art_81_3)])).
test(mandated_representation_shows_the_basis) :-
    gdpr_representation_and_suspension_profile_for(mandate_compensation_law_attested_true, Profile),
    sample_true(Attested),
    findall(Result - Basis - Citations, mandated_representation(Profile, receive_compensation_under_article_82, Result, Basis, Citations), Answers),
    Answers == [may_act_on_mandate - [outside_fact(member_state_law_provides_for_mandated_compensation_claims, Attested)] - [cite(eu_reg_2016_679_art_80_1)]].
test(mandated_representation_complaint_has_no_basis) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile),
    mandated_representation(Profile, lodge_complaint_under_article_77, may_act_on_mandate, [], [cite(eu_reg_2016_679_art_80_1)]).
test(representation_without_mandate_shows_the_basis) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_complaint_full, Profile),
    sample_true(Attested),
    representation_without_mandate(Profile, exercise_rights_under_article_78, may_act_without_mandate, [outside_fact(member_state_law_provides_for_the_action_without_mandate, Attested)], [cite(eu_reg_2016_679_art_80_2)]).
test(representation_without_mandate_compensation_has_no_basis) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_compensation, Profile),
    findall(Result - Basis, representation_without_mandate(Profile, receive_compensation_under_article_82, Result, Basis, _), Answers),
    Answers == [may_not_act_without_mandate - []].
test(court_contact_duty_once) :-
    gdpr_representation_and_suspension_profile_for(contact_information_only, Profile),
    findall(Result - Citations, court_contact_duty(Profile, Result, Citations), Answers),
    Answers == [contact_duty_applies - [cite(eu_reg_2016_679_art_81_1)]].
test(court_suspension_option_once) :-
    gdpr_representation_and_suspension_profile_for(suspension_court_first_seized, Profile),
    findall(Result, court_suspension_option(Profile, Result, _), Results),
    Results == [suspension_not_available].
test(court_declining_jurisdiction_option_shows_both_facts) :-
    gdpr_representation_and_suspension_profile_for(declining_full_competence_not_read, Profile),
    sample_true(Attested),
    court_declining_jurisdiction_option(Profile, may_decline_jurisdiction, [outside_fact(court_first_seized_has_jurisdiction_over_the_actions, Attested), outside_fact(law_of_court_first_seized_permits_consolidation, Attested)], [cite(eu_reg_2016_679_art_81_3)]).
test(document_evidence_is_well_typed) :-
    document_evidence(Evidence),
    Evidence = document(UploadIdentifier, Checksum),
    UploadIdentifier == upload_identifier,
    Checksum == checksum,
    gdpr_representation_and_suspension_input_problems([attribute(law_of_court_first_seized_permits_consolidation, attested(false, attestation(host, moment, reason, Evidence)))], []).
test(document_evidence_is_copied_into_the_basis) :-
    Attested = attested(false, attestation(host, moment, reason, document(upload_identifier, checksum))), findall(Result - Basis - Citations, court_declining_jurisdiction_option([attribute(law_of_court_first_seized_permits_consolidation, Attested)], Result, Basis, Citations), Answers), Answers == [declining_jurisdiction_not_available - [outside_fact(law_of_court_first_seized_permits_consolidation, document_copy_marker)] - [cite(eu_reg_2016_679_art_81_3)]] ; Attested = attested(false, attestation(host, moment, reason, document(upload_identifier, checksum))), findall(Result - Basis - Citations, court_declining_jurisdiction_option([attribute(law_of_court_first_seized_permits_consolidation, Attested)], Result, Basis, Citations), Answers), Answers == [declining_jurisdiction_not_available - [outside_fact(law_of_court_first_seized_permits_consolidation, Attested)] - [cite(eu_reg_2016_679_art_81_3)]].
test(document_evidence_with_an_unbound_part_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_first_seized_has_jurisdiction_over_the_actions, attested(true, attestation(host, moment, reason, document(upload_identifier, _))))], Problems),
    Problems == [wrong_type(court_first_seized_has_jurisdiction_over_the_actions)].
test(document_evidence_with_an_unbound_part_is_an_input_problem) :-
    court_declining_jurisdiction_option([attribute(court_first_seized_has_jurisdiction_over_the_actions, attested(true, attestation(host, moment, reason, document(upload_identifier, _))))], input_problems([wrong_type(court_first_seized_has_jurisdiction_over_the_actions)]), [], []).
test(a_well_formed_fixture_has_no_problem) :-
    gdpr_representation_and_suspension_profile_for(declining_full_competence_not_read, Profile),
    gdpr_representation_and_suspension_input_problems(Profile, []).
test(a_non_list_profile_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems(not_a_list, [wrong_type(profile)]).
test(an_unknown_key_is_named) :-
    gdpr_representation_and_suspension_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(an_attested_judgement_is_wrong_type) :-
    sample_true(Attested),
    gdpr_representation_and_suspension_input_problems([attribute(other_proceedings_concern_same_subject_matter, Attested)], [wrong_type(other_proceedings_concern_same_subject_matter)]).
test(an_empty_profile_has_no_problem) :-
    gdpr_representation_and_suspension_input_problems([], []).
test(what_if_withdrawing_the_mandate_flips_the_answer) :-
    request_for(mandate_complaint_full, Request),
    gdpr_representation_and_suspension_what_if(Request, data_subject_mandated_the_body, false, may_not_act_on_mandate).
test(what_if_a_later_court_flips_suspension) :-
    gdpr_representation_and_suspension_profile_for(suspension_court_first_seized, Profile),
    gdpr_representation_and_suspension_what_if(court_suspension_option(Profile), court_is_court_first_seized, false, may_suspend_proceedings).
test(what_if_never_makes_a_duplicate) :-
    request_for(contact_information_only, Request),
    findall(Status, gdpr_representation_and_suspension_what_if(Request, court_is_competent_court, false, Status), Statuses),
    Statuses == [contact_duty_does_not_apply].
test(what_if_an_unread_key_changes_nothing) :-
    request_for(declining_full_competence_not_read, Request),
    gdpr_representation_and_suspension_what_if(Request, court_is_competent_court, true, may_decline_jurisdiction).

test(no_mandate_is_not_may_act, fail) :-
    gdpr_representation_and_suspension_assess(mandate_complaint_no_mandate, gdpr_representation_and_suspension_verdict(may_act_on_mandate, _)).
test(compensation_attested_false_is_not_may_act, fail) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_attested_false, gdpr_representation_and_suspension_verdict(may_act_on_mandate, _)).
test(without_mandate_law_false_is_not_may_act, fail) :-
    gdpr_representation_and_suspension_assess(without_mandate_law_attested_false, gdpr_representation_and_suspension_verdict(may_act_without_mandate, _)).
test(without_mandate_compensation_is_not_may_act, fail) :-
    gdpr_representation_and_suspension_assess(without_mandate_compensation, gdpr_representation_and_suspension_verdict(may_act_without_mandate, _)).
test(other_controller_has_no_contact_duty, fail) :-
    gdpr_representation_and_suspension_assess(contact_other_controller, gdpr_representation_and_suspension_verdict(contact_duty_applies, _)).
test(court_first_seized_may_not_suspend, fail) :-
    gdpr_representation_and_suspension_assess(suspension_court_first_seized, gdpr_representation_and_suspension_verdict(may_suspend_proceedings, _)).
test(no_application_may_not_decline, fail) :-
    gdpr_representation_and_suspension_assess(declining_no_application, gdpr_representation_and_suspension_verdict(may_decline_jurisdiction, _)).
test(compensation_law_absent_is_not_named_missing, fail) :-
    gdpr_representation_and_suspension_assess(mandate_compensation_law_absent, gdpr_representation_and_suspension_verdict(indeterminate(_), _)).
test(document_evidence_with_an_unbound_part_gets_no_final_answer, fail) :-
    court_declining_jurisdiction_option([attribute(court_first_seized_has_jurisdiction_over_the_actions, attested(true, attestation(host, moment, reason, document(upload_identifier, _))))], declining_jurisdiction_not_available, _, _).

cp_test_names([mandate_complaint_full_may_act, mandate_complaint_no_mandate_may_not_act, mandate_compensation_law_attested_true_may_act, mandate_compensation_law_attested_false_may_not_act, mandate_compensation_law_absent_is_referred_first, mandate_not_for_profit_missing_is_named, mandate_public_interest_unsure_goes_to_a_lawyer, without_mandate_complaint_full_may_act, without_mandate_law_attested_false_may_not_act, without_mandate_compensation_may_not_act, without_mandate_view_missing_is_named_before_the_law, without_mandate_law_absent_is_referred, contact_information_only_applies, contact_other_controller_does_not_apply, contact_subject_matter_unsure_goes_to_a_lawyer, suspension_later_court_may_suspend, suspension_court_first_seized_not_available, suspension_competence_missing_is_named, declining_full_competence_not_read_may_decline, declining_no_application_not_available, declining_consolidation_absent_is_referred, input_bare_outside_fact_is_a_problem, input_duplicate_key_is_a_problem, input_unknown_action_is_a_problem, every_subject_has_an_expected_status_and_one_answer, final_verdicts_carry_their_citation, status_compounds_carry_no_citation, final_statuses_are_in_the_vocabulary, checklist_is_non_empty_and_cited, checklist_for_each_query_is_cited, checklist_all_met_for_a_full_mandate, checklist_names_compensation_not_in_article_80_2, decision_resolvable_on_a_fixture, status_projection_on_a_fixture, facade_verdict_on_a_fixture, mandated_representation_shows_the_basis, mandated_representation_complaint_has_no_basis, representation_without_mandate_shows_the_basis, representation_without_mandate_compensation_has_no_basis, court_contact_duty_once, court_suspension_option_once, court_declining_jurisdiction_option_shows_both_facts, document_evidence_is_well_typed, document_evidence_is_copied_into_the_basis, document_evidence_with_an_unbound_part_is_wrong_type, document_evidence_with_an_unbound_part_is_an_input_problem, a_well_formed_fixture_has_no_problem, a_non_list_profile_is_wrong_type, an_unknown_key_is_named, an_attested_judgement_is_wrong_type, an_empty_profile_has_no_problem, what_if_withdrawing_the_mandate_flips_the_answer, what_if_a_later_court_flips_suspension, what_if_never_makes_a_duplicate, what_if_an_unread_key_changes_nothing]).
cp_test_fail_names([no_mandate_is_not_may_act, compensation_attested_false_is_not_may_act, without_mandate_law_false_is_not_may_act, without_mandate_compensation_is_not_may_act, other_controller_has_no_contact_duty, court_first_seized_may_not_suspend, no_application_may_not_decline, compensation_law_absent_is_not_named_missing, document_evidence_with_an_unbound_part_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
