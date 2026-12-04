% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_queries, [gdpr_codes_and_certification_profile_keys/1, gdpr_codes_and_certification_what_if/4, gdpr_codes_and_certification_referral_citation/2, gdpr_codes_and_certification_result_atom/2, gdpr_codes_and_certification_item_authority/3]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_kernel, [gdpr_codes_and_certification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_codes_and_certification_profile_keys(ProfileKeys),
    ProfileKeys == [certification_issuer, certification_body_accredited, certification_criteria_approved, supervisory_authority_informed_before_issue_or_renewal, certification_withdrawn, certification_requirements_not_met, certification_holder_not_subject_to_regulation, certification_holder_binding_commitments_made, processing_by_public_authority_or_body, code_prepared_by_body_representing_controllers_or_processors, code_approved_by_competent_supervisory_authority, code_contains_monitoring_mechanisms, monitoring_body_accredited, code_adhered_to_by_party_not_subject_to_regulation, code_has_general_validity, code_adherent_binding_commitments_made, monitoring_body_accreditation_revoked, monitoring_body_independence_and_expertise_demonstrated, monitoring_body_eligibility_monitoring_and_review_procedures_established, monitoring_body_complaint_procedures_and_structures_established, monitoring_body_no_conflict_of_interests_demonstrated, monitoring_body_actions_infringe_regulation, certification_body_accreditation_revoked, certification_body_accrediting_entity, certification_body_independence_and_expertise_demonstrated, certification_body_undertook_to_respect_approved_criteria, certification_body_issuing_review_and_withdrawal_procedures_established, certification_body_complaint_procedures_and_structures_established, certification_body_no_conflict_of_interests_demonstrated, certification_body_actions_infringe_regulation].
test(profile_keys_number_thirty) :-
    gdpr_codes_and_certification_profile_keys(ProfileKeys),
    length(ProfileKeys, 30).
test(input_check_accepts_a_fixture_profile) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_input_problems(Profile, []).
test(input_check_names_a_stray_key) :-
    gdpr_codes_and_certification_input_problems([attribute(stray, true)], Problems),
    Problems == [unknown_key(stray)].
test(what_if_unapproved_code_still_answers) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_what_if(Profile, code_approved_by_competent_supervisory_authority, false, Status),
    Status == code_result.
test(what_if_unsure_preparation_goes_to_a_lawyer) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_what_if(Profile, code_prepared_by_body_representing_controllers_or_processors, unsure, Status),
    Status == needs_legal_review.
test(what_if_unsure_crisp_key_is_an_input_problem) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_what_if(Profile, processing_by_public_authority_or_body, unsure, Status),
    Status == input_problems.
test(what_if_yields_one_status) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    findall(Status, gdpr_codes_and_certification_what_if(Profile, monitoring_body_accredited, false, Status), Statuses),
    Statuses == [code_result].
test(referral_citations_are_the_eight_rows) :-
    findall(Key - Citation, gdpr_codes_and_certification_referral_citation(Key, Citation), Rows),
    clausal_msort(Rows, SortedRows),
    SortedRows == [certification_body_actions_infringe_regulation - cite(eu_reg_2016_679_art_43_7), certification_body_independence_and_expertise_demonstrated - cite(eu_reg_2016_679_art_43_2_a), certification_body_no_conflict_of_interests_demonstrated - cite(eu_reg_2016_679_art_43_2_e), certification_requirements_not_met - cite(eu_reg_2016_679_art_42_7), code_prepared_by_body_representing_controllers_or_processors - cite(eu_reg_2016_679_art_40_2), monitoring_body_actions_infringe_regulation - cite(eu_reg_2016_679_art_41_5), monitoring_body_independence_and_expertise_demonstrated - cite(eu_reg_2016_679_art_41_2_a), monitoring_body_no_conflict_of_interests_demonstrated - cite(eu_reg_2016_679_art_41_2_d)].
test(result_atoms_number_thirty_four_once_each) :-
    findall(Part - Answer, gdpr_codes_and_certification_result_atom(Part, Answer), Rows),
    length(Rows, 34),
    sort(Rows, DistinctRows),
    length(DistinctRows, 34).
test(certification_body_ladder_has_seven_answers) :-
    findall(Answer, gdpr_codes_and_certification_result_atom(certification_body_accreditation, Answer), Answers),
    length(Answers, 7).
test(duties_are_listed_in_the_order_of_the_text) :-
    findall(Duty, gdpr_codes_and_certification_result_atom(monitoring_body_duties, Duty), Duties),
    Duties == [take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons].
test(every_checklist_item_carries_a_citation) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    findall(Identifier - Citation, gdpr_codes_and_certification_item_authority(Profile, Identifier, Citation), Rows),
    length(Rows, 7),
    member(code_approval - cite(eu_reg_2016_679_art_40_5), Rows),
    member(transfer_conditions - cite(eu_reg_2016_679_art_40_9), Rows).
test(item_authority_names_article_40_4_for_mechanisms) :-
    gdpr_codes_and_certification_profile_for(code_without_monitoring_mechanisms, Profile),
    gdpr_codes_and_certification_item_authority(Profile, monitoring_mechanisms, cite(eu_reg_2016_679_art_40_4)).

test(what_if_unapproved_code_is_not_indeterminate, fail) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_what_if(Profile, code_approved_by_competent_supervisory_authority, false, indeterminate).
test(an_enumeration_key_has_no_referral_citation, fail) :-
    gdpr_codes_and_certification_referral_citation(certification_issuer, _Citation).
test(monitoring_body_ladder_has_no_entity_answer, fail) :-
    gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, not_accredited_by_entity_named_in_article_43_1).
test(a_refused_profile_has_no_checklist_item, fail) :-
    gdpr_codes_and_certification_item_authority([attribute(processing_by_public_authority_or_body, unsure)], _Identifier, _Citation).

cp_test_names([profile_keys_are_the_contract_keys, profile_keys_number_thirty, input_check_accepts_a_fixture_profile, input_check_names_a_stray_key, what_if_unapproved_code_still_answers, what_if_unsure_preparation_goes_to_a_lawyer, what_if_unsure_crisp_key_is_an_input_problem, what_if_yields_one_status, referral_citations_are_the_eight_rows, result_atoms_number_thirty_four_once_each, certification_body_ladder_has_seven_answers, duties_are_listed_in_the_order_of_the_text, every_checklist_item_carries_a_citation, item_authority_names_article_40_4_for_mechanisms]).
cp_test_fail_names([what_if_unapproved_code_is_not_indeterminate, an_enumeration_key_has_no_referral_citation, monitoring_body_ladder_has_no_entity_answer, a_refused_profile_has_no_checklist_item]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
