% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_queries, [gdpr_arts33_34_breach_notification_profile_keys/1, gdpr_arts33_34_breach_notification_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_arts33_34_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [personal_data_breach_occurred, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures].
test(the_input_check_is_reachable_through_the_query_layer) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)], []).
test(the_input_check_names_a_contradictory_pair) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(the_flip_point_is_between_72_and_73_hours) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), hours_elapsed, 72, eligible),
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), hours_elapsed, 73, indeterminate([notification_accompanied_by_reasons_for_delay])).
test(the_what_if_has_exactly_one_solution) :-
    findall(Status, gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), notification_made_without_undue_delay, false, Status), Statuses),
    Statuses == [notification_requirement_not_met(without_undue_delay)].
test(a_key_the_verdict_does_not_read_changes_nothing) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), party_role, processor, eligible).
test(an_unsure_breach_key_refers) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), personal_data_breach_occurred, unsure, Status),
    Status == needs_legal_review(open_textured(personal_data_breach_occurred, cite(eu_reg_2016_679_art_4_12)), [inputs_relied_on([personal_data_breach_occurred - unsure])]).
test(a_malformed_override_value_is_refused) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false)], 10), notification_accompanied_by_reasons_for_delay, unsure, input_problems([wrong_type(notification_accompanied_by_reasons_for_delay)])).
test(the_overridden_risk_is_ineligible) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), breach_unlikely_to_result_in_risk, true, ineligible).

test(the_overridden_risk_is_not_eligible, fail) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), breach_unlikely_to_result_in_risk, true, eligible).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_is_reachable_through_the_query_layer, the_input_check_names_a_contradictory_pair, the_flip_point_is_between_72_and_73_hours, the_what_if_has_exactly_one_solution, a_key_the_verdict_does_not_read_changes_nothing, an_unsure_breach_key_refers, a_malformed_override_value_is_refused, the_overridden_risk_is_ineligible]).
cp_test_fail_names([the_overridden_risk_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
