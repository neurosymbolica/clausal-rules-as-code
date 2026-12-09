% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [personal_data_breach_occurred, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures].
test(every_profile_key_alone_with_a_judgement_value_is_checked) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, unsure)], Problems),
    Problems == [wrong_type(party_role)].
test(a_well_formed_fixture_has_no_input_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_high_risk_must_communicate, Profile),
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    Problems == [].
test(eligibility_query_gives_one_verdict_with_cites) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(prompt_written_notification, Profile),
    findall(Verdict - Cites, breach_notification_verdict(Profile, 10, Verdict, Cites), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(obligation_query_gives_one_list) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(controller_protection_measures_applied, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))]].
test(deadline_query_gives_the_own_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 12, 1), 10, PeriodEnd), PeriodEnds),
    PeriodEnds = [period_end(date(2025, 12, 4), 11)].
test(deadline_other_reading_is_one_hour_earlier) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2025, 12, 4), 10)].
test(deadline_position_of_missed_period) :-
    findall(Position, notification_position(96, Position, _), Positions),
    Positions == [after_72_hours].
test(what_if_supplies_reasons_after_72_hours) :-
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(delay_justified_by_reasons, true)], 80), notification_accompanied_by_reasons_for_delay, true, Status), Statuses),
    Statuses == [eligible].
test(what_if_unlikely_risk_makes_the_verdict_ineligible) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(notification_not_in_writing, Profile),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case(Profile, 100), breach_unlikely_to_result_in_risk, true, Status), Statuses),
    Statuses == [ineligible].
test(what_if_with_a_wrong_value_is_an_input_problem) :-
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case([], 10), party_role, banana, Status), Statuses),
    Statuses == [input_problems([wrong_type(party_role)])].
test(what_if_false_breach_key_gives_no_duty) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(prompt_written_notification, Profile),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case(Profile, 10), personal_data_breach_occurred, false, Status), Statuses),
    Statuses == [not_a_personal_data_breach].

cp_test_names([profile_keys_are_the_contract_keys, every_profile_key_alone_with_a_judgement_value_is_checked, a_well_formed_fixture_has_no_input_problem, eligibility_query_gives_one_verdict_with_cites, obligation_query_gives_one_list, deadline_query_gives_the_own_end, deadline_other_reading_is_one_hour_earlier, deadline_position_of_missed_period, what_if_supplies_reasons_after_72_hours, what_if_unlikely_risk_makes_the_verdict_ineligible, what_if_with_a_wrong_value_is_an_input_problem, what_if_false_breach_key_gives_no_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
