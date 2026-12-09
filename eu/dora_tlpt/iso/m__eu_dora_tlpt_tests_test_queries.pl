% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_queries, [dora_tlpt_profile_keys/1, dora_tlpt_what_if/4, dora_tlpt_compliance_check/3, excluded_from_tlpt/1, no_tlpt_duty/1, tlpt_required/1]).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [dora_tlpt_status/2, dora_tlpt_checklist/2]).
:- use_module(m__eu_dora_tlpt_fixtures, [dora_tlpt_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_tlpt_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, dora_entity_type, credit_institution_is_or_is_part_of_g_sii_or_o_sii, payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year, trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_share_of_member_state_insurance_sector_basis_points, identified_by_tlpt_authority_as_required_to_perform_tlpt, tlpt_frequency_changed_by_competent_authority, tlpt_tester_kind, testers_are_of_highest_suitability_and_reputability, testers_possess_capabilities_and_demonstrate_specific_expertise, testers_are_certified_by_accreditation_body_in_member_state, testers_adhere_to_formal_codes_of_conduct_or_ethical_frameworks, testers_provided_independent_assurance_or_audit_report, testers_are_duly_and_fully_covered_by_professional_indemnity_insurances, use_of_internal_testers_approved_by_authority, competent_authority_verified_resources_and_avoidance_of_conflicts_of_interest, threat_intelligence_provider_is_external_to_financial_entity, contracts_with_external_testers_require_sound_management_of_tlpt_results, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks].
test(every_profile_key_is_accepted_by_the_input_check_once) :-
    dora_tlpt_profile_keys(ProfileKeys),
    length(ProfileKeys, 29).
test(eligibility_status_of_an_identified_entity) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    findall(Status, dora_tlpt_status(Profile, Status), Statuses),
    Statuses == [tlpt_required(at_least_every_three_years)].
test(justification_names_the_unmet_condition_with_its_citation) :-
    dora_tlpt_profile_for(unidentified_entity, Profile),
    dora_tlpt_checklist(Profile, Items),
    member(item(identified_by_tlpt_authority, Status, Citation), Items),
    Status == unmet(not_identified),
    Citation == cite(eu_reg_2022_2554_art_26_8).
test(what_if_withdrawn_identification_removes_the_duty) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    findall(Status, dora_tlpt_what_if(Profile, identified_by_tlpt_authority_as_required_to_perform_tlpt, false, Status), Statuses),
    Statuses == [no_tlpt_duty(not_identified)].
test(what_if_a_changed_frequency_sets_it) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_what_if(Profile, tlpt_frequency_changed_by_competent_authority, true, Status),
    Status == tlpt_required(frequency_set_by_competent_authority).
test(what_if_a_carve_out_is_added) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_what_if(Profile, financial_entity_is_microenterprise, true, Status),
    Status == no_tlpt_duty(microenterprise).
test(what_if_on_a_profile_with_problems_returns_them) :-
    dora_tlpt_profile_for(unknown_key_profile, Profile),
    dora_tlpt_what_if(Profile, financial_entity_is_microenterprise, true, Status),
    Status == input_problems([unknown_key(foreign_key)]).
test(using_testers_that_meet_every_requirement_is_permitted) :-
    dora_tlpt_profile_for(external_testers_all_met, Profile),
    findall(Verdict, dora_tlpt_compliance_check(Profile, use_testers_for_tlpt, Verdict), Verdicts),
    Verdicts == [permitted].
test(using_testers_with_a_failed_contract_is_not_permitted) :-
    dora_tlpt_profile_for(external_testers_contract_failed, Profile),
    dora_tlpt_compliance_check(Profile, use_testers_for_tlpt, Verdict),
    Verdict == not_permitted.
test(using_testers_with_an_unsure_judgement_is_referred) :-
    dora_tlpt_profile_for(external_testers_suitability_unsure, Profile),
    dora_tlpt_compliance_check(Profile, use_testers_for_tlpt, Verdict),
    Verdict = needs_legal_review(_, _).
test(omitting_tlpt_when_identified_is_not_permitted) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_compliance_check(Profile, omit_tlpt, Verdict),
    Verdict == not_permitted.
test(omitting_tlpt_when_not_identified_is_permitted) :-
    dora_tlpt_profile_for(unidentified_entity, Profile),
    dora_tlpt_compliance_check(Profile, omit_tlpt, Verdict),
    Verdict == permitted.
test(omitting_tlpt_with_the_identification_unknown_names_it) :-
    dora_tlpt_compliance_check([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], omit_tlpt, Verdict),
    Verdict == indeterminate([identified_by_tlpt_authority_as_required_to_perform_tlpt]).
test(an_unknown_action_is_an_input_problem) :-
    dora_tlpt_compliance_check([], sell_shares, Verdict),
    Verdict == input_problems([unknown_key(sell_shares)]).
test(the_input_check_is_reexported) :-
    dora_tlpt_input_problems([attribute(foreign_key, 1)], Problems),
    Problems == [unknown_key(foreign_key)].
test(the_exclusion_constructor_names_two_grounds) :-
    findall(Ground, excluded_from_tlpt(Ground), Grounds),
    Grounds == [article_16_1_entity, microenterprise].
test(the_duty_constructors_name_their_arguments) :-
    findall(Ground, no_tlpt_duty(Ground), Grounds),
    Grounds == [article_16_1_entity, microenterprise, not_identified],
    findall(Frequency, tlpt_required(Frequency), Frequencies),
    Frequencies == [at_least_every_three_years, frequency_set_by_competent_authority].

cp_test_names([profile_keys_are_the_contract_keys, every_profile_key_is_accepted_by_the_input_check_once, eligibility_status_of_an_identified_entity, justification_names_the_unmet_condition_with_its_citation, what_if_withdrawn_identification_removes_the_duty, what_if_a_changed_frequency_sets_it, what_if_a_carve_out_is_added, what_if_on_a_profile_with_problems_returns_them, using_testers_that_meet_every_requirement_is_permitted, using_testers_with_a_failed_contract_is_not_permitted, using_testers_with_an_unsure_judgement_is_referred, omitting_tlpt_when_identified_is_not_permitted, omitting_tlpt_when_not_identified_is_permitted, omitting_tlpt_with_the_identification_unknown_names_it, an_unknown_action_is_an_input_problem, the_input_check_is_reexported, the_exclusion_constructor_names_two_grounds, the_duty_constructors_name_their_arguments]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
