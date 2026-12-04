% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_queries, [gdpr_fine_calculation_profile_keys/1, gdpr_fine_calculation_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [fine_starting_amount/3, gdpr_fine_calculation_status/2, gdpr_fine_calculation_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_profile_for/2, gdpr_fine_calculation_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_fine_calculation_profile_keys(ProfileKeys),
    ProfileKeys == [infringed_provisions, infringements_concern_same_or_linked_processing_operations, infringements_intentional_or_negligent, infringer_is_undertaking, total_worldwide_annual_turnover_in_euros, infringement_seriousness_level, proposed_fine_amount_in_euro_cents, appropriate_measures_taken_to_mitigate_damage, controller_or_processor_went_above_and_beyond_its_obligations, relevant_previous_infringements_established, cooperation_limited_or_avoided_negative_consequences, infringement_notified_of_own_motion_before_authority_knew, notification_required_by_specific_notification_obligation, measures_previously_ordered_on_same_subject_matter, previously_ordered_measures_complied_with, reinforced_commitment_beyond_measures_ordered, adheres_to_approved_code_of_conduct_or_certification_mechanism, failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, financial_benefit_gained_from_infringement, calculated_amount_is_effective, calculated_amount_is_proportionate, calculated_amount_is_dissuasive, inability_to_pay_criteria_met].
test(the_re_exported_input_check_accepts_a_fixture) :-
    gdpr_fine_calculation_profile_for(gravest_of_several_at_maximum, Profile),
    gdpr_fine_calculation_input_problems(Profile, []).
test(the_re_exported_input_check_names_a_duplicate) :-
    gdpr_fine_calculation_profile_for(duplicate_undertaking_key, Profile),
    gdpr_fine_calculation_input_problems(Profile, [duplicate_key(infringer_is_undertaking)]).
test(the_status_of_a_fixture) :-
    gdpr_fine_calculation_profile_for(separate_fines_not_linked, Profile),
    findall(Status, gdpr_fine_calculation_status(Profile, Status), [separate_fine_for_each_infringement]).
test(the_assess_wrapper_gives_the_verdict) :-
    gdpr_fine_calculation_assess(lower_tier_one_cent_above_maximum, gdpr_fine_calculation_verdict(amount_exceeds_legal_maximum(_), [_|_])).
test(what_if_the_proposed_amount_rises_one_cent) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_what_if(Profile, proposed_fine_amount_in_euro_cents, 1000000001, amount_exceeds_legal_maximum).
test(what_if_the_infringements_are_linked_the_fault_key_is_asked_for) :-
    gdpr_fine_calculation_profile_for(separate_fines_not_linked, Profile),
    gdpr_fine_calculation_what_if(Profile, infringements_concern_same_or_linked_processing_operations, true, indeterminate).
test(what_if_the_undertaking_is_unsure_the_turnover_is_asked_for_first) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_what_if(Profile, infringer_is_undertaking, unsure, indeterminate).
test(what_if_the_unsure_undertaking_is_stated) :-
    gdpr_fine_calculation_profile_for(undertaking_unsure, Profile),
    gdpr_fine_calculation_what_if(Profile, infringer_is_undertaking, true, amount_within_legal_maximum).
test(what_if_a_listed_provision_replaces_the_unlisted_one) :-
    gdpr_fine_calculation_profile_for(unlisted_provision, Profile),
    gdpr_fine_calculation_what_if(Profile, infringed_provisions, [article_32], amount_within_legal_maximum).
test(the_checklist_rows_carry_their_citations) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_checklist(Profile, Items),
    length(Items, 14),
    member(item(legal_maximum_check, amount_within_legal_maximum(_), CheckCitations), Items),
    member(cite(edpb_gl_04_2022_para_113), CheckCitations),
    member(item(starting_amount, starting_amount(_, _, _), StartingCitations), Items),
    member(cite(edpb_gl_04_2022_para_60_bullet1), StartingCitations).
test(the_factor_rows_carry_their_citations) :-
    gdpr_fine_calculation_profile_for(factors_all_true, Profile),
    gdpr_fine_calculation_checklist(Profile, Items),
    member(item(inability_to_pay, reduction_may_be_considered, InabilityCitations), Items),
    member(cite(edpb_gl_04_2022_para_141), InabilityCitations).
test(the_calculation_of_the_second_band) :-
    fine_starting_amount([attribute(infringed_provisions, [article_6]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 5000000), attribute(infringement_seriousness_level, high_seriousness)], starting_amount(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount, 2000000000), seriousness_range(high_seriousness, 400000000, 2000000000), turnover_adjustment_range(1200000, 40000000)), _).
test(the_calculation_of_the_first_band) :-
    fine_starting_amount([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 2000000), attribute(infringement_seriousness_level, low_seriousness)], starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(low_seriousness, 0, 100000000), turnover_adjustment_range(0, 400000)), Citations),
    member(cite(edpb_gl_04_2022_para_65_bullet1), Citations).

test(what_if_a_listed_provision_replaces_the_unlisted_one_it_is_not_referred, fail) :-
    gdpr_fine_calculation_profile_for(unlisted_provision, Profile),
    gdpr_fine_calculation_what_if(Profile, infringed_provisions, [article_32], needs_legal_review).
test(no_final_checklist_row_lacks_a_citation, fail) :-
    gdpr_fine_calculation_profile_for(factors_all_true, Profile),
    gdpr_fine_calculation_checklist(Profile, Items),
    member(item(_, Result, []), Items),
    atom(Result).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_accepts_a_fixture, the_re_exported_input_check_names_a_duplicate, the_status_of_a_fixture, the_assess_wrapper_gives_the_verdict, what_if_the_proposed_amount_rises_one_cent, what_if_the_infringements_are_linked_the_fault_key_is_asked_for, what_if_the_undertaking_is_unsure_the_turnover_is_asked_for_first, what_if_the_unsure_undertaking_is_stated, what_if_a_listed_provision_replaces_the_unlisted_one, the_checklist_rows_carry_their_citations, the_factor_rows_carry_their_citations, the_calculation_of_the_second_band, the_calculation_of_the_first_band]).
cp_test_fail_names([what_if_a_listed_provision_replaces_the_unlisted_one_it_is_not_referred, no_final_checklist_row_lacks_a_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
