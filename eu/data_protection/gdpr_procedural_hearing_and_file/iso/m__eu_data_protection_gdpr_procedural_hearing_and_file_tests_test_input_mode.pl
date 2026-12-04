% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [preliminary_findings_check/3, time_limit_check/4, complainant_findings_check/3, new_elements_hearing_check/3, file_access_check/3, confidentiality_claim_check/3, gdpr_procedural_hearing_and_file_status/2, gdpr_procedural_hearing_and_file_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_kernel, [gdpr_procedural_hearing_and_file_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_fixtures, [gdpr_procedural_hearing_and_file_profile_for/2]).

test(bound_requirements_met_for_complete_findings) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_met, []), [cite(eu_reg_2025_2518_art_19_2), cite(eu_reg_2025_2518_art_19_4), cite(eu_reg_2025_2518_art_19_5), cite(eu_reg_2025_2518_art_19_6)]).
test(bound_unmet_fine_elements) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_missing_fine_elements, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_not_met, [main_elements_for_the_fine]), _).
test(bound_window_within_the_bounds) :-
    time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 21)], preliminary_findings_reply, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_19_5)]).
test(bound_complainant_findings_provided) :-
    gdpr_procedural_hearing_and_file_profile_for(complaint_handled_jointly, Profile),
    complainant_findings_check(Profile, findings_to_be_provided_to_the_complainant, _).
test(bound_hearing_on_new_elements) :-
    gdpr_procedural_hearing_and_file_profile_for(revised_draft_with_new_elements, Profile),
    new_elements_hearing_check(Profile, views_to_be_heard_before_submission, [cite(eu_reg_2025_2518_art_22_1), cite(eu_reg_2025_2518_art_22_2)]).
test(bound_access_on_national_rules_carries_the_basis) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_attested_true, Profile),
    file_access_check(Profile, access_result(access_to_be_granted, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(true, attestation(host_user, host_time, stated_reason, none)))]), [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]).
test(bound_authority_may_assume_not_confidential) :-
    gdpr_procedural_hearing_and_file_profile_for(claim_late_substantiation, Profile),
    confidentiality_claim_check(Profile, checklist_result(requirements_not_met_authority_may_assume_not_confidential, [substantiation_for_each_document_or_part]), _).
test(status_holds_with_the_verdict_bound) :-
    gdpr_procedural_hearing_and_file_status(complainant_findings([attribute(part_of_complaint_handled_separately, true)]), findings_to_be_provided_to_the_complainant).
test(empty_profile_has_no_problem) :-
    gdpr_procedural_hearing_and_file_input_problems([], Problems),
    Problems == [].
test(unbound_profile_is_not_an_attribute_list) :-
    gdpr_procedural_hearing_and_file_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(atom_profile_is_not_an_attribute_list) :-
    gdpr_procedural_hearing_and_file_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(partial_list_is_not_an_attribute_list) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(list_with_a_foreign_element_is_not_an_attribute_list) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, true), full_version_provided - true], Problems),
    Problems == [wrong_type(profile)].
test(compound_key_holding_a_variable_is_wrong_type_profile_alone) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(name(_), true), attribute(unexpected_key, true)], Problems),
    Problems == [wrong_type(profile)].
test(ground_compound_key_is_an_unknown_key) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(f(a), true)], Problems),
    Problems == [unknown_key(f(a))].
test(two_different_unbound_keys_are_two_unknown_keys) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(SameKey, true), attribute(SameKey, false)], Problems),
    Problems == [unknown_key(SameKey)].
test(unbound_value_of_a_contract_key_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, _)], Problems),
    Problems == [wrong_type(full_version_provided)].
test(duplicate_key_is_never_also_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, true), attribute(full_version_provided, oops)], Problems),
    Problems == [duplicate_key(full_version_provided)].
test(unsure_on_a_crisp_key_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(administrative_fine_considered, unsure)], Problems),
    Problems == [wrong_type(administrative_fine_considered)].
test(unsure_on_a_judgement_key_is_well_typed) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(decision_liable_to_affect_complainant_adversely, unsure)], Problems),
    Problems == [].
test(float_day_count_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(preliminary_findings_reply_time_limit_days, 21.0)], Problems),
    Problems == [wrong_type(preliminary_findings_reply_time_limit_days)].
test(negative_day_count_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(complainant_views_time_limit_days, -1)], Problems),
    Problems == [wrong_type(complainant_views_time_limit_days)].
test(atom_day_count_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(new_elements_views_time_limit_days, three_weeks)], Problems),
    Problems == [wrong_type(new_elements_views_time_limit_days)].
test(bare_true_for_the_outside_fact_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(national_law_grants_more_favourable_access_to_the_file, true)], Problems),
    Problems == [wrong_type(national_law_grants_more_favourable_access_to_the_file)].
test(attested_outside_fact_with_url_evidence_is_well_typed) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(national_law_grants_more_favourable_access_to_the_file, attested(false, attestation(by, at, reason, url(location, retrieved_at))))], Problems),
    Problems == [].
test(attested_term_on_a_crisp_key_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(full_version_provided, attested(true, attestation(by, at, reason, none)))], Problems),
    Problems == [wrong_type(full_version_provided)].
test(unknown_document_kind_is_wrong_type) :-
    gdpr_procedural_hearing_and_file_input_problems([attribute(document_kind, memo)], Problems),
    Problems == [wrong_type(document_kind)].
test(unbound_window_is_wrong_type_window) :-
    findall(Result - Citations, time_limit_check([], _, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(window)]) - []].
test(input_problems_come_before_every_query) :-
    findall(Result - Citations, file_access_check([attribute(document_kind, memo)], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(document_kind)]) - []].

test(bound_requirements_not_met_rejected_for_complete_findings, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(findings_complete, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_not_met, _), _).
test(bound_window_with_the_wrong_citation_rejected, fail) :-
    time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 21)], preliminary_findings_reply, time_limit_within_the_bounds, [cite(eu_reg_2025_2518_art_20_1)]).
test(bound_access_on_national_rules_with_empty_basis_rejected, fail) :-
    gdpr_procedural_hearing_and_file_profile_for(complainant_national_law_attested_true, Profile),
    file_access_check(Profile, access_result(access_to_be_granted, []), _).
test(every_other_bound_status_is_rejected, fail) :-
    gdpr_procedural_hearing_and_file_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, findings_to_be_provided_to_the_complainant),
    gdpr_procedural_hearing_and_file_status(complainant_findings([attribute(part_of_complaint_handled_separately, true)]), Other).

cp_test_names([bound_requirements_met_for_complete_findings, bound_unmet_fine_elements, bound_window_within_the_bounds, bound_complainant_findings_provided, bound_hearing_on_new_elements, bound_access_on_national_rules_carries_the_basis, bound_authority_may_assume_not_confidential, status_holds_with_the_verdict_bound, empty_profile_has_no_problem, unbound_profile_is_not_an_attribute_list, atom_profile_is_not_an_attribute_list, partial_list_is_not_an_attribute_list, list_with_a_foreign_element_is_not_an_attribute_list, compound_key_holding_a_variable_is_wrong_type_profile_alone, ground_compound_key_is_an_unknown_key, two_different_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, unbound_value_of_a_contract_key_is_wrong_type, duplicate_key_is_never_also_wrong_type, unsure_on_a_crisp_key_is_wrong_type, unsure_on_a_judgement_key_is_well_typed, float_day_count_is_wrong_type, negative_day_count_is_wrong_type, atom_day_count_is_wrong_type, bare_true_for_the_outside_fact_is_wrong_type, attested_outside_fact_with_url_evidence_is_well_typed, attested_term_on_a_crisp_key_is_wrong_type, unknown_document_kind_is_wrong_type, unbound_window_is_wrong_type_window, input_problems_come_before_every_query]).
cp_test_fail_names([bound_requirements_not_met_rejected_for_complete_findings, bound_window_with_the_wrong_citation_rejected, bound_access_on_national_rules_with_empty_basis_rejected, every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
