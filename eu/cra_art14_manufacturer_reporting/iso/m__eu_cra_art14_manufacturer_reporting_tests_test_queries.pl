% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_queries, [cra_art14_manufacturer_reporting_profile_keys/1, cra_art14_manufacturer_reporting_what_if/4, severe/0, not_severe/0, on_time/0]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_kernel, [cra_art14_manufacturer_reporting_input_problems/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [decide_cra_art14_manufacturer_reporting/2, cra_art14_manufacturer_reporting_checklist/2, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_fixtures, [cra_art14_manufacturer_reporting_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    cra_art14_manufacturer_reporting_profile_keys(ProfileKeys),
    ProfileKeys == [economic_operator_role, operator_carried_out_substantial_modification, operator_places_product_under_own_name_or_trademark, affects_protection_of_sensitive_or_important_data_or_functions, leads_to_malicious_code_in_product_or_user_systems, early_warning_without_undue_delay, notification_without_undue_delay].
test(the_re_exported_input_check_names_an_unknown_key) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(eligibility_verdict_with_its_checklist) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    decide_cra_art14_manufacturer_reporting(Profile, cra_art14_manufacturer_reporting_verdict(severe, [cite(eu_reg_2024_2847_art_14_5)])),
    cra_art14_manufacturer_reporting_checklist(Profile, [item(limb_sensitive_or_important_data_or_functions, met, cite(eu_reg_2024_2847_art_14_5_a)), item(limb_malicious_code, unmet(limb_not_met), cite(eu_reg_2024_2847_art_14_5_b))]).
test(deadline_lists_the_hour_limits) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2027, 3, 1), [step_due(early_warning, hours_after_awareness(24), _), step_due(notification, hours_after_awareness(72), _), step_due(final_report, days_after_measure_available(14), _), step_due(intermediate_report, on_request_of_coordinator_csirt, _)]).
test(deadline_missed_is_late_on_the_hour_limit) :-
    manufacturer_reporting_step_timeliness([attribute(notification_without_undue_delay, true)], actively_exploited_vulnerability, notification, 73, late(hour_limit)).
test(what_if_limb_b_true_makes_an_unsure_limb_a_severe) :-
    cra_art14_manufacturer_reporting_profile_for(severity_limb_b_missing, Profile),
    cra_art14_manufacturer_reporting_what_if(Profile, leads_to_malicious_code_in_product_or_user_systems, true, severe).
test(what_if_limb_b_false_leaves_the_unsure_limb_a_to_a_lawyer) :-
    cra_art14_manufacturer_reporting_profile_for(severity_limb_b_missing, Profile),
    cra_art14_manufacturer_reporting_what_if(Profile, leads_to_malicious_code_in_product_or_user_systems, false, needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - unsure, leads_to_malicious_code_in_product_or_user_systems - false])])).
test(the_atom_constructors_are_defined) :-
    severe,
    not_severe,
    on_time.

test(what_if_limb_b_false_is_not_severe, fail) :-
    cra_art14_manufacturer_reporting_profile_for(severity_limb_b_missing, Profile),
    cra_art14_manufacturer_reporting_what_if(Profile, leads_to_malicious_code_in_product_or_user_systems, false, severe).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_names_an_unknown_key, eligibility_verdict_with_its_checklist, deadline_lists_the_hour_limits, deadline_missed_is_late_on_the_hour_limit, what_if_limb_b_true_makes_an_unsure_limb_a_severe, what_if_limb_b_false_leaves_the_unsure_limb_a_to_a_lawyer, the_atom_constructors_are_defined]).
cp_test_fail_names([what_if_limb_b_false_is_not_severe]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
