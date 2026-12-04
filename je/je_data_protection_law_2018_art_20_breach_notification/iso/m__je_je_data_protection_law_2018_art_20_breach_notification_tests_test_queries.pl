% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [personal_data_breach_occurred, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures].
test(every_profile_key_is_accepted_by_the_input_check) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(ProfileKeys),
    findall(Key, (member(Key, ProfileKeys), je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(Key, true)], [])), AcceptedTrue),
    findall(Key, (member(Key, ProfileKeys), je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(Key, true)], [wrong_type(Key)])), RefusedTrue),
    length(AcceptedTrue, 25),
    RefusedTrue == [party_role, supervisory_authority_decision_on_communication].
test(the_reexported_input_check_is_the_kernel_check) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(what_if_the_notification_was_not_in_writing) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(Request, notification_made_in_writing, false, Status), Statuses),
    Statuses == [notification_requirement_not_met(in_writing)].
test(what_if_reasons_were_given_late) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(after_period_at_73_hours, Request),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(Request, notification_accompanied_by_reasons_for_delay, true, Status), Statuses),
    Statuses == [indeterminate([delay_justified_by_reasons])].
test(what_if_the_incident_was_not_a_breach) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(Request, personal_data_breach_occurred, false, Status), Statuses),
    Statuses == [not_a_personal_data_breach].
test(what_if_an_ill_typed_value_is_refused) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(within_period_at_72_hours, Request),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(Request, notification_made_in_writing, unsure, Status), Statuses),
    Statuses == [input_problems([wrong_type(notification_made_in_writing)])].
test(the_eligibility_query_gives_one_answer) :-
    findall(Verdict - Citations, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 0, Verdict, Citations), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(the_obligation_query_gives_one_list) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, decided_point_a_condition_met)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_8))]].
test(the_deadline_query_gives_one_end) :-
    findall(PeriodEnd, authority_notification_period_end(date(2025, 10, 31), 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2025, 11, 3), 11)].
test(the_other_reading_gives_one_labelled_end) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2025, 10, 31), 10, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2025, 11, 3), 10)].

test(what_if_needs_an_attribute_list, fail) :-
    je_data_protection_law_2018_art_20_breach_notification_what_if(request(not_a_list, 10), party_role, controller, _).

cp_test_names([profile_keys_are_the_contract_keys, every_profile_key_is_accepted_by_the_input_check, the_reexported_input_check_is_the_kernel_check, what_if_the_notification_was_not_in_writing, what_if_reasons_were_given_late, what_if_the_incident_was_not_a_breach, what_if_an_ill_typed_value_is_refused, the_eligibility_query_gives_one_answer, the_obligation_query_gives_one_list, the_deadline_query_gives_one_end, the_other_reading_gives_one_labelled_end]).
cp_test_fail_names([what_if_needs_an_attribute_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
