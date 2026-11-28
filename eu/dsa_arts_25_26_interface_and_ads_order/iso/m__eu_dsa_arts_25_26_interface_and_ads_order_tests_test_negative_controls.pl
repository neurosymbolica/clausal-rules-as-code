% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [dsa_arts_25_26_interface_and_ads_order_status/2, dsa_arts_25_26_interface_and_ads_order_status_values/1, section_3_application_status/4, art_25_interface_design_status/4, art_26_1_advertisement_transparency_status/4, art_26_2_commercial_communications_status/4, art_26_3_profiling_advertising_status/4]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_profile_for/2]).

fixture_result(Subject, Query, Result) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    call(Query, Profile, Result, _, _).

with_section_applying(ExtraAttributes, Profile) :-
    append(ExtraAttributes, [attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Profile).

designated_statement(attested(true, attestation(host_operator, attestation_time, commission_designation_list_checked, none))).

not_designated_statement(attested(false, attestation(host_operator, attestation_time, commission_designation_list_checked, none))).

test(the_status_table_has_a_near_miss_atom) :-
    dsa_arts_25_26_interface_and_ads_order_status_values(StatusValues),
    StatusValues = [_, _|_].
test(section_3_applies_to_a_medium_provider) :-
    fixture_result(enterprise_status_stated, section_3_application_status, section_3_applies).
test(section_3_does_not_apply_to_an_undesignated_micro_enterprise) :-
    fixture_result(micro_enterprise_not_designated, section_3_application_status, section_3_not_applicable).
test(designation_overrides_the_micro_enterprise_exclusion) :-
    fixture_result(micro_enterprise_designated, section_3_application_status, section_3_applies).
test(designation_overrides_with_an_enterprise_key_absent) :-
    designated_statement(Statement),
    section_3_application_status([attribute(provider_within_12_months_after_losing_micro_or_small_status, true), attribute(designated_as_very_large_online_platform, Statement)], section_3_applies, [], [_|_]).
test(the_twelve_month_run_off_excludes) :-
    fixture_result(within_twelve_months_after_losing_status_not_designated, section_3_application_status, section_3_not_applicable).
test(after_the_run_off_section_3_applies) :-
    fixture_result(past_twelve_months_after_losing_status_not_designated, section_3_application_status, section_3_applies).
test(an_absent_designation_is_referred) :-
    fixture_result(micro_enterprise_designation_absent, section_3_application_status, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])])).
test(a_missing_enterprise_key_is_named) :-
    fixture_result(enterprise_status_missing, section_3_application_status, indeterminate([provider_qualifies_as_micro_or_small_enterprise])).
test(a_deceptive_uncovered_design_is_prohibited) :-
    fixture_result(deceptive_interface_not_covered, art_25_interface_design_status, art_25_1_interface_design_prohibited).
test(a_covered_deceptive_design_is_not_prohibited) :-
    fixture_result(deceptive_interface_covered_by_other_instruments, art_25_interface_design_status, art_25_1_interface_design_not_prohibited).
test(an_excluded_provider_design_is_not_prohibited) :-
    not_designated_statement(Statement),
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false), attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Statement)], art_25_1_interface_design_not_prohibited, [], [_|_]).
test(a_designated_provider_design_is_prohibited) :-
    designated_statement(Statement),
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false), attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Statement)], art_25_1_interface_design_prohibited, [], [_|_]).
test(article_25_waits_on_the_designation) :-
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false), attribute(provider_qualifies_as_micro_or_small_enterprise, true)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - true, practice_covered_by_directive_2005_29_or_regulation_2016_679 - false, designated_as_very_large_online_platform - absent])]).
test(an_unsure_interface_judgement_is_open_textured) :-
    fixture_result(interface_judgement_unsure, art_25_interface_design_status, needs_legal_review(open_textured(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, cite(eu_reg_2022_2065_art_25_1)), _)).
test(a_settled_interface_judgement_is_decided) :-
    fixture_result(interface_judgement_settled, art_25_interface_design_status, art_25_1_interface_design_not_prohibited).
test(no_presented_advertisement_needs_no_transparency) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, false)], Profile),
    art_26_1_advertisement_transparency_status(Profile, art_26_1_transparency_not_required, [], [_|_]).
test(a_presented_transparent_advertisement_complies) :-
    fixture_result(large_platform_all_duties_met, art_26_1_advertisement_transparency_status, art_26_1_transparency_compliant).
test(an_unidentified_different_payer_fails) :-
    fixture_result(advertisement_payer_differs_unidentified, art_26_1_advertisement_transparency_status, art_26_1_transparency_not_compliant).
test(an_identified_different_payer_complies) :-
    fixture_result(advertisement_payer_differs_identified, art_26_1_advertisement_transparency_status, art_26_1_transparency_compliant).
test(an_unmarked_advertisement_fails) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, false)], Profile),
    art_26_1_advertisement_transparency_status(Profile, art_26_1_transparency_not_compliant, [], [_|_]).
test(a_marked_advertisement_names_the_next_item) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true)], Profile),
    art_26_1_advertisement_transparency_status(Profile, indeterminate([recipients_can_identify_person_on_whose_behalf_advertisement_is_presented]), [], []).
test(the_enterprise_key_comes_first_when_not_designated) :-
    not_designated_statement(Statement),
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(designated_as_very_large_online_platform, Statement)], indeterminate([provider_qualifies_as_micro_or_small_enterprise]), [], []).
test(the_item_key_comes_first_without_a_statement) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true)], indeterminate([recipients_can_identify_that_information_is_advertisement]), [], []).
test(an_unsure_payer_judgement_goes_to_a_lawyer) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_identify_person_who_paid_for_advertisement, unsure)], Profile),
    art_26_1_advertisement_transparency_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(recipients_can_identify_person_who_paid_for_advertisement, cite(eu_reg_2022_2065_art_26_1_c)), [inputs_relied_on([recipients_can_identify_that_information_is_advertisement - true, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented - true, recipients_can_access_meaningful_information_on_main_parameters - true, recipients_can_identify_person_who_paid_for_advertisement - unsure])]).
test(an_unsure_payer_judgement_does_not_matter_for_the_same_payer) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, false), attribute(recipients_can_identify_person_who_paid_for_advertisement, unsure)], Profile),
    art_26_1_advertisement_transparency_status(Profile, art_26_1_transparency_compliant, [], [_|_]).
test(no_declaration_functionality_fails) :-
    fixture_result(no_declaration_functionality, art_26_2_commercial_communications_status, art_26_2_declaration_duties_not_compliant).
test(a_declaration_functionality_complies) :-
    fixture_result(declaration_functionality_provided, art_26_2_commercial_communications_status, art_26_2_declaration_duties_compliant).
test(unidentifiable_declared_content_fails) :-
    fixture_result(declared_content_unidentifiable, art_26_2_commercial_communications_status, art_26_2_declaration_duties_not_compliant).
test(identifiable_declared_content_complies) :-
    fixture_result(declared_content_identifiable, art_26_2_commercial_communications_status, art_26_2_declaration_duties_compliant).
test(an_unsure_marking_goes_to_a_lawyer) :-
    with_section_applying([attribute(commercial_communications_declaration_functionality_provided, true), attribute(recipient_declared_content_contains_commercial_communications, true), attribute(other_recipients_can_identify_declared_commercial_communications, unsure)], Profile),
    art_26_2_commercial_communications_status(Profile, needs_legal_review(open_textured(other_recipients_can_identify_declared_commercial_communications, cite(eu_reg_2022_2065_art_26_2)), [inputs_relied_on([other_recipients_can_identify_declared_commercial_communications - unsure])]), [], []).
test(an_unsure_marking_without_functionality_still_fails) :-
    with_section_applying([attribute(commercial_communications_declaration_functionality_provided, false), attribute(recipient_declared_content_contains_commercial_communications, true), attribute(other_recipients_can_identify_declared_commercial_communications, unsure)], Profile),
    art_26_2_commercial_communications_status(Profile, art_26_2_declaration_duties_not_compliant, [], [_|_]).
test(sensitive_profiling_advertising_is_prohibited) :-
    fixture_result(sensitive_profiling_advertisement, art_26_3_profiling_advertising_status, art_26_3_presentation_prohibited).
test(profiling_without_special_categories_is_not_prohibited) :-
    fixture_result(profiling_without_special_categories, art_26_3_profiling_advertising_status, art_26_3_presentation_not_prohibited).
test(an_unpresented_advertisement_is_not_prohibited) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, false), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, true)], Profile),
    art_26_3_profiling_advertising_status(Profile, art_26_3_presentation_not_prohibited, [], [_|_]).
test(unsure_profiling_goes_to_a_lawyer) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, unsure)], Profile),
    art_26_3_profiling_advertising_status(Profile, needs_legal_review(open_textured(advertisements_based_on_profiling_using_special_categories_of_personal_data, cite(eu_reg_2022_2065_art_26_3)), [inputs_relied_on([advertisements_based_on_profiling_using_special_categories_of_personal_data - unsure])]), [], []).
test(a_malformed_value_is_unresolved) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(malformed_value, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, unresolved).
test(a_well_formed_value_is_compliant) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(well_formed_value, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, compliant).

test(a_medium_provider_is_not_excluded, fail) :-
    fixture_result(enterprise_status_stated, section_3_application_status, section_3_not_applicable).
test(a_designated_micro_enterprise_is_not_excluded, fail) :-
    fixture_result(micro_enterprise_designated, section_3_application_status, section_3_not_applicable).
test(after_the_run_off_the_provider_is_not_excluded, fail) :-
    fixture_result(past_twelve_months_after_losing_status_not_designated, section_3_application_status, section_3_not_applicable).
test(an_absent_designation_is_not_a_final_answer, fail) :-
    fixture_result(micro_enterprise_designation_absent, section_3_application_status, section_3_applies).
test(a_missing_enterprise_key_gives_no_final_answer, fail) :-
    fixture_result(enterprise_status_missing, section_3_application_status, section_3_applies).
test(the_carve_out_removes_the_prohibition, fail) :-
    fixture_result(deceptive_interface_covered_by_other_instruments, art_25_interface_design_status, art_25_1_interface_design_prohibited).
test(a_design_judged_not_deceptive_is_not_prohibited, fail) :-
    fixture_result(interface_judgement_settled, art_25_interface_design_status, art_25_1_interface_design_prohibited).
test(article_25_waiting_is_not_prohibited, fail) :-
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false), attribute(provider_qualifies_as_micro_or_small_enterprise, true)], art_25_1_interface_design_prohibited, _, _).
test(an_unsure_interface_judgement_is_not_decided, fail) :-
    fixture_result(interface_judgement_unsure, art_25_interface_design_status, art_25_1_interface_design_not_prohibited).
test(a_presented_advertisement_needs_transparency, fail) :-
    fixture_result(large_platform_all_duties_met, art_26_1_advertisement_transparency_status, art_26_1_transparency_not_required).
test(an_identified_different_payer_is_not_a_failure, fail) :-
    fixture_result(advertisement_payer_differs_identified, art_26_1_advertisement_transparency_status, art_26_1_transparency_not_compliant).
test(a_marked_advertisement_with_items_open_is_not_a_failure, fail) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true)], Profile),
    art_26_1_advertisement_transparency_status(Profile, art_26_1_transparency_not_compliant, _, _).
test(without_a_statement_the_enterprise_key_waits, fail) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true)], indeterminate([provider_qualifies_as_micro_or_small_enterprise]), _, _).
test(a_declaration_functionality_is_not_a_failure, fail) :-
    fixture_result(declaration_functionality_provided, art_26_2_commercial_communications_status, art_26_2_declaration_duties_not_compliant).
test(identifiable_declared_content_is_not_a_failure, fail) :-
    fixture_result(declared_content_identifiable, art_26_2_commercial_communications_status, art_26_2_declaration_duties_not_compliant).
test(profiling_without_special_categories_is_not_banned, fail) :-
    fixture_result(profiling_without_special_categories, art_26_3_profiling_advertising_status, art_26_3_presentation_prohibited).
test(unsure_profiling_is_not_decided, fail) :-
    with_section_applying([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, unsure)], Profile),
    art_26_3_profiling_advertising_status(Profile, art_26_3_presentation_prohibited, _, _).
test(a_malformed_value_gets_no_final_answer, fail) :-
    fixture_result(malformed_value, art_26_1_advertisement_transparency_status, art_26_1_transparency_compliant).

cp_test_names([the_status_table_has_a_near_miss_atom, section_3_applies_to_a_medium_provider, section_3_does_not_apply_to_an_undesignated_micro_enterprise, designation_overrides_the_micro_enterprise_exclusion, designation_overrides_with_an_enterprise_key_absent, the_twelve_month_run_off_excludes, after_the_run_off_section_3_applies, an_absent_designation_is_referred, a_missing_enterprise_key_is_named, a_deceptive_uncovered_design_is_prohibited, a_covered_deceptive_design_is_not_prohibited, an_excluded_provider_design_is_not_prohibited, a_designated_provider_design_is_prohibited, article_25_waits_on_the_designation, an_unsure_interface_judgement_is_open_textured, a_settled_interface_judgement_is_decided, no_presented_advertisement_needs_no_transparency, a_presented_transparent_advertisement_complies, an_unidentified_different_payer_fails, an_identified_different_payer_complies, an_unmarked_advertisement_fails, a_marked_advertisement_names_the_next_item, the_enterprise_key_comes_first_when_not_designated, the_item_key_comes_first_without_a_statement, an_unsure_payer_judgement_goes_to_a_lawyer, an_unsure_payer_judgement_does_not_matter_for_the_same_payer, no_declaration_functionality_fails, a_declaration_functionality_complies, unidentifiable_declared_content_fails, identifiable_declared_content_complies, an_unsure_marking_goes_to_a_lawyer, an_unsure_marking_without_functionality_still_fails, sensitive_profiling_advertising_is_prohibited, profiling_without_special_categories_is_not_prohibited, an_unpresented_advertisement_is_not_prohibited, unsure_profiling_goes_to_a_lawyer, a_malformed_value_is_unresolved, a_well_formed_value_is_compliant]).
cp_test_fail_names([a_medium_provider_is_not_excluded, a_designated_micro_enterprise_is_not_excluded, after_the_run_off_the_provider_is_not_excluded, an_absent_designation_is_not_a_final_answer, a_missing_enterprise_key_gives_no_final_answer, the_carve_out_removes_the_prohibition, a_design_judged_not_deceptive_is_not_prohibited, article_25_waiting_is_not_prohibited, an_unsure_interface_judgement_is_not_decided, a_presented_advertisement_needs_transparency, an_identified_different_payer_is_not_a_failure, a_marked_advertisement_with_items_open_is_not_a_failure, without_a_statement_the_enterprise_key_waits, a_declaration_functionality_is_not_a_failure, identifiable_declared_content_is_not_a_failure, profiling_without_special_categories_is_not_banned, unsure_profiling_is_not_decided, a_malformed_value_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
