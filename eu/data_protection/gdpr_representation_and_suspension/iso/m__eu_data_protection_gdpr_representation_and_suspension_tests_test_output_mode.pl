% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [decide_gdpr_representation_and_suspension/2, gdpr_representation_and_suspension_status/2, gdpr_representation_and_suspension_checklist/2, mandated_representation/5, representation_without_mandate/5, court_contact_duty/3, court_suspension_option/3, court_declining_jurisdiction_option/4]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_profile_for/2]).

cited_item(item(_, _, cite(_))).

test(mandated_reads_out_one_answer_per_action) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile),
    findall(Action - Result - Basis - Citations, (member(Action, [lodge_complaint_under_article_77, exercise_rights_under_article_78, exercise_right_under_article_79]), mandated_representation(Profile, Action, Result, Basis, Citations)), Answers),
    Answers == [lodge_complaint_under_article_77 - may_act_on_mandate - [] - [cite(eu_reg_2016_679_art_80_1)], exercise_rights_under_article_78 - may_act_on_mandate - [] - [cite(eu_reg_2016_679_art_80_1)], exercise_right_under_article_79 - may_act_on_mandate - [] - [cite(eu_reg_2016_679_art_80_1)]].
test(mandated_compensation_without_the_law_is_referred) :-
    gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile),
    findall(Result - Basis - Citations, mandated_representation(Profile, receive_compensation_under_article_82, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_1), cite(member_state_law_on_mandated_compensation_claims_statement)), [resolution(cite(member_state_law_on_mandated_compensation_claims_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_mandated_compensation_claims - absent])]) - [] - []].
test(mandated_open_textured_reads_out_the_pairs) :-
    gdpr_representation_and_suspension_profile_for(mandate_public_interest_unsure, Profile),
    findall(Result - Basis - Citations, mandated_representation(Profile, exercise_right_under_article_79, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(open_textured(body_statutory_objectives_in_public_interest, cite(eu_reg_2016_679_art_80_1)), [inputs_relied_on([body_properly_constituted_under_member_state_law - true, body_statutory_objectives_in_public_interest - unsure, body_active_in_protection_of_data_subjects_rights_and_freedoms - true])]) - [] - []].
test(without_mandate_reads_out_the_absent_referral) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_law_absent, Profile),
    findall(Result - Basis - Citations, representation_without_mandate(Profile, exercise_right_under_article_79, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_80_2), cite(member_state_law_on_action_without_mandate_statement)), [resolution(cite(member_state_law_on_action_without_mandate_statement), not_attempted), inputs_relied_on([member_state_law_provides_for_the_action_without_mandate - absent])]) - [] - []].
test(without_mandate_refusal_shows_the_attested_false_basis) :-
    gdpr_representation_and_suspension_profile_for(without_mandate_law_attested_false, Profile),
    member(attribute(member_state_law_provides_for_the_action_without_mandate, Attested), Profile),
    findall(Result - Basis - Citations, representation_without_mandate(Profile, lodge_complaint_under_article_77, Result, Basis, Citations), Answers),
    Answers == [may_not_act_without_mandate - [outside_fact(member_state_law_provides_for_the_action_without_mandate, Attested)] - [cite(eu_reg_2016_679_art_80_2)]].
test(contact_duty_reads_out_one_answer) :-
    gdpr_representation_and_suspension_profile_for(contact_other_controller, Profile),
    findall(Result - Citations, court_contact_duty(Profile, Result, Citations), Answers),
    Answers == [contact_duty_does_not_apply - [cite(eu_reg_2016_679_art_81_1)]].
test(suspension_reads_out_the_missing_key) :-
    gdpr_representation_and_suspension_profile_for(suspension_competence_missing, Profile),
    findall(Result - Citations, court_suspension_option(Profile, Result, Citations), Answers),
    Answers == [indeterminate([court_is_competent_court]) - []].
test(declining_refers_jurisdiction_before_consolidation) :-
    Profile = [attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true), attribute(court_is_court_first_seized, false), attribute(other_proceedings_pending_at_first_instance, true), attribute(party_applied_for_court_to_decline_jurisdiction, true)],
    findall(Result - Basis - Citations, court_declining_jurisdiction_option(Profile, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(court_first_seized_jurisdiction_statement)), [resolution(cite(court_first_seized_jurisdiction_statement), not_attempted), inputs_relied_on([court_first_seized_has_jurisdiction_over_the_actions - absent])]) - [] - []].
test(declining_reads_out_the_consolidation_referral) :-
    gdpr_representation_and_suspension_profile_for(declining_consolidation_absent, Profile),
    findall(Result - Basis - Citations, court_declining_jurisdiction_option(Profile, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(consolidation_under_law_of_court_first_seized_statement)), [resolution(cite(consolidation_under_law_of_court_first_seized_statement), not_attempted), inputs_relied_on([law_of_court_first_seized_permits_consolidation - absent])]) - [] - []].
test(the_verdict_carries_the_query_citation) :-
    gdpr_representation_and_suspension_profile_for(declining_no_application, Profile),
    findall(Verdict, decide_gdpr_representation_and_suspension(court_declining_jurisdiction_option(Profile), Verdict), Verdicts),
    Verdicts == [gdpr_representation_and_suspension_verdict(declining_jurisdiction_not_available, [cite(eu_reg_2016_679_art_81_3)])].
test(the_status_is_read_out_once) :-
    gdpr_representation_and_suspension_profile_for(contact_subject_matter_unsure, Profile),
    findall(Status, gdpr_representation_and_suspension_status(court_contact_duty(Profile), Status), Statuses),
    Statuses == [needs_legal_review(open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_1)), [inputs_relied_on([other_proceedings_concern_same_subject_matter - unsure])])].
test(the_checklist_reads_out_a_cited_item_per_requirement) :-
    gdpr_representation_and_suspension_profile_for(mandate_compensation_law_absent, Profile),
    findall(Items, gdpr_representation_and_suspension_checklist(mandated_representation(Profile, receive_compensation_under_article_82), Items), [Checklist]),
    Checklist == [item(action, met, cite(eu_reg_2016_679_art_80_1)), item(body_is_not_for_profit, unknown([body_is_not_for_profit]), cite(eu_reg_2016_679_art_80_1)), item(body_properly_constituted_under_member_state_law, met, cite(eu_reg_2016_679_art_80_1)), item(body_statutory_objectives_in_public_interest, met, cite(eu_reg_2016_679_art_80_1)), item(body_active_in_protection_of_data_subjects_rights_and_freedoms, met, cite(eu_reg_2016_679_art_80_1)), item(data_subject_mandated_the_body, met, cite(eu_reg_2016_679_art_80_1)), item(member_state_law_provides_for_mandated_compensation_claims, unknown([member_state_law_provides_for_mandated_compensation_claims]), cite(eu_reg_2016_679_art_80_1))],
    maplist(cited_item, Checklist).
test(the_checklist_for_compensation_without_mandate_names_the_unmet_action) :-
    gdpr_representation_and_suspension_checklist(representation_without_mandate([], receive_compensation_under_article_82), Items),
    Items == [item(action, unmet(not_named_in_article_80_2), cite(eu_reg_2016_679_art_80_2))].
test(the_suspension_checklist_marks_the_unmet_condition) :-
    gdpr_representation_and_suspension_profile_for(suspension_court_first_seized, Profile),
    gdpr_representation_and_suspension_checklist(court_suspension_option(Profile), Items),
    member(item(court_is_court_first_seized, unmet(court_is_court_first_seized), cite(eu_reg_2016_679_art_81_2)), Items),
    maplist(cited_item, Items).

cp_test_names([mandated_reads_out_one_answer_per_action, mandated_compensation_without_the_law_is_referred, mandated_open_textured_reads_out_the_pairs, without_mandate_reads_out_the_absent_referral, without_mandate_refusal_shows_the_attested_false_basis, contact_duty_reads_out_one_answer, suspension_reads_out_the_missing_key, declining_refers_jurisdiction_before_consolidation, declining_reads_out_the_consolidation_referral, the_verdict_carries_the_query_citation, the_status_is_read_out_once, the_checklist_reads_out_a_cited_item_per_requirement, the_checklist_for_compensation_without_mandate_names_the_unmet_action, the_suspension_checklist_marks_the_unmet_condition]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
