% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_queries, [gdpr_arts33_34_breach_notification_profile_keys/1, gdpr_arts33_34_breach_notification_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_arts33_34_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures].
test(every_schema_key_is_accepted_with_a_well_typed_value) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, processor), attribute(supervisory_authority_decision_on_communication, decided_point_b_condition_met), attribute(mitigation_measures_appropriate, unsure)], Problems),
    Problems == [].
test(the_re_exported_input_check_refuses_the_contradiction) :-
    gdpr_arts33_34_breach_notification_profile_for(contradictory_risk_judgements, notification(Profile, _)),
    gdpr_arts33_34_breach_notification_input_problems(Profile, Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(what_if_reasons_were_given_the_justification_is_needed) :-
    gdpr_arts33_34_breach_notification_profile_for(late_by_one_hour, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, notification_accompanied_by_reasons_for_delay, true, Result),
    Result == breach_notification_verdict_verdict(indeterminate([delay_justified_by_reasons]), []).
test(what_if_the_risk_is_not_ruled_out_the_notification_is_eligible) :-
    gdpr_arts33_34_breach_notification_profile_for(unlikely_to_result_in_risk, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, breach_unlikely_to_result_in_risk, false, Result),
    Result == breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(what_if_the_justified_reasons_are_doubted_the_answer_refers) :-
    gdpr_arts33_34_breach_notification_profile_for(late_with_justified_reasons, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, delay_justified_by_reasons, unsure, Result),
    Result == breach_notification_verdict_verdict(needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed - 100, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - unsure])]), []).
test(what_if_resolves_a_contradiction) :-
    gdpr_arts33_34_breach_notification_profile_for(contradictory_risk_judgements, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, breach_likely_to_result_in_high_risk, false, Result),
    Result == breach_notification_verdict_verdict(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(what_if_a_key_outside_the_contract_is_named) :-
    gdpr_arts33_34_breach_notification_profile_for(risk_not_ruled_out, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, colour, red, Result),
    Result == breach_notification_verdict_verdict(input_problems([unknown_key(colour)]), []).
test(what_if_has_exactly_one_answer_per_fixture) :-
    gdpr_arts33_34_breach_notification_profile_for(late_with_unjustified_reasons, Case),
    findall(Result, gdpr_arts33_34_breach_notification_what_if(Case, delay_justified_by_reasons, true, Result), Results),
    Results == [breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)])].

test(what_if_never_makes_a_late_notification_ineligible, fail) :-
    gdpr_arts33_34_breach_notification_profile_for(late_with_unjustified_reasons, Case),
    gdpr_arts33_34_breach_notification_what_if(Case, delay_justified_by_reasons, false, breach_notification_verdict_verdict(ineligible, _)).

cp_test_names([profile_keys_are_the_contract_keys, every_schema_key_is_accepted_with_a_well_typed_value, the_re_exported_input_check_refuses_the_contradiction, what_if_reasons_were_given_the_justification_is_needed, what_if_the_risk_is_not_ruled_out_the_notification_is_eligible, what_if_the_justified_reasons_are_doubted_the_answer_refers, what_if_resolves_a_contradiction, what_if_a_key_outside_the_contract_is_named, what_if_has_exactly_one_answer_per_fixture]).
cp_test_fail_names([what_if_never_makes_a_late_notification_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
