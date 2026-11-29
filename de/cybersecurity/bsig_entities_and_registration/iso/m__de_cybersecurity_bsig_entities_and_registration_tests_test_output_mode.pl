% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [decide_bsig_entities_and_registration/2, bsig_entity_class/3, bsig_registration_duty/3, bsig_registration_deadline/5, bsig_registration_change_deadline/5, bsig_registration_content/4]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_profile_for/2]).

class_answers(Subject, Answers) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    findall(Result - Citations, bsig_entity_class(Profile, Result, Citations), Answers).

duty_answers(Subject, Answers) :-
    bsig_entities_and_registration_profile_for(Subject, Profile),
    findall(Result - Citations, bsig_registration_duty(Profile, Result, Citations), Answers).

test(telecommunications_at_fifty_employees) :-
    class_answers(telecommunications_at_fifty_employees, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(telecommunications_at_forty_nine_employees) :-
    class_answers(telecommunications_at_forty_nine_employees, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(telecommunications_above_ten_million) :-
    class_answers(telecommunications_above_ten_million, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(telecommunications_balance_at_ten_million) :-
    class_answers(telecommunications_balance_at_ten_million, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_1_at_two_hundred_fifty_employees) :-
    class_answers(anlage_1_at_two_hundred_fifty_employees, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(anlage_1_at_two_hundred_forty_nine_employees) :-
    class_answers(anlage_1_at_two_hundred_forty_nine_employees, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_1_at_fifty_employees) :-
    class_answers(anlage_1_at_fifty_employees, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_1_at_forty_nine_employees) :-
    class_answers(anlage_1_at_forty_nine_employees, Answers),
    Answers == [not_covered - [cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)]].
test(anlage_1_large_money) :-
    class_answers(anlage_1_large_money, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(anlage_1_turnover_at_fifty_million) :-
    class_answers(anlage_1_turnover_at_fifty_million, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_1_balance_at_forty_three_million) :-
    class_answers(anlage_1_balance_at_forty_three_million, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_1_medium_money) :-
    class_answers(anlage_1_medium_money, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_1_turnover_at_ten_million) :-
    class_answers(anlage_1_turnover_at_ten_million, Answers),
    Answers == [not_covered - [cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)]].
test(anlage_2_at_fifty_employees) :-
    class_answers(anlage_2_at_fifty_employees, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(anlage_2_at_forty_nine_employees) :-
    class_answers(anlage_2_at_forty_nine_employees, Answers),
    Answers == [not_covered - [cite(de_bsig_28_1_1), cite(de_bsig_28_2_1)]].
test(anlage_2_at_two_hundred_fifty_employees_stays_wichtig) :-
    class_answers(anlage_2_at_two_hundred_fifty_employees, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(non_qualified_trust_large) :-
    class_answers(non_qualified_trust_large, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(non_qualified_trust_small) :-
    class_answers(non_qualified_trust_small, Answers),
    Answers == [wichtige_einrichtung - [cite(de_bsig_28_2_1)]].
test(qualified_trust_small) :-
    class_answers(qualified_trust_small, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(outside_the_act_operator) :-
    class_answers(outside_the_act_operator, Answers),
    Answers == [outside_the_act - [cite(de_bsig_28_8_1)]].
test(federal_administration_entity) :-
    class_answers(federal_administration_entity, Answers),
    Answers == [einrichtung_der_bundesverwaltung - [cite(de_bsig_28_1_2), cite(de_bsig_28_2_2), cite(de_bsig_29_1_1)]].
test(federal_administration_operator) :-
    class_answers(federal_administration_operator, Answers),
    Answers == [besonders_wichtige_einrichtung - [cite(de_bsig_28_1_1)]].
test(empty_profile_names_one_key) :-
    class_answers(empty_profile, Answers),
    Answers == [indeterminate([excluded_under_section_28_absatz_8]) - []].
test(negligible_unsure_goes_to_a_lawyer) :-
    class_answers(negligible_unsure_anlage_2, Answers),
    Answers == [needs_legal_review(open_textured(activities_of_the_einrichtungsart_negligible, cite(de_bsig_28_3_1)), [inputs_relied_on([activities_of_the_einrichtungsart_negligible - unsure])]) - []].
test(the_verdict_carries_a_citation) :-
    bsig_entities_and_registration_profile_for(critical_facility_operator, Profile),
    decide_bsig_entities_and_registration(Profile, bsig_entities_and_registration_verdict(besonders_wichtige_einrichtung, [_FirstCitation|_OtherCitations])).
test(operator_named_in_section_60_has_both_duties) :-
    duty_answers(operator_named_in_section_60, Answers),
    Answers == [registration_duty_sections_33_and_34 - [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]].
test(federal_intelligence_body_has_only_the_section_34_duty) :-
    duty_answers(federal_intelligence_body, Answers),
    Answers == [registration_duty_section_34 - [cite(de_bsig_34_1_1)]].
test(outside_the_act_operator_has_no_duty) :-
    duty_answers(outside_the_act_operator, Answers),
    Answers == [no_registration_duty - [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]].
test(a_not_covered_entity_has_no_duty) :-
    duty_answers(no_listed_einrichtungsart_small, Answers),
    Answers == [no_registration_duty - [cite(de_bsig_33_1_1), cite(de_bsig_34_1_1)]].
test(three_months_from_the_thirty_first_of_january_end_in_april) :-
    bsig_entities_and_registration_profile_for(federal_administration_entity, Profile),
    findall(Result - Citations, bsig_registration_deadline(Profile, section_33, date(2026, 1, 31), Result, Citations), Answers),
    Answers == [register_by(date(2026, 4, 30)) - [cite(de_bsig_33_1_1)]].
test(the_section_34_deadline_counts_three_months) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    findall(Result - Citations, bsig_registration_deadline(Profile, section_34, date(2026, 8, 31), Result, Citations), Answers),
    Answers == [register_by(date(2026, 11, 30)) - [cite(de_bsig_34_1_1)]].
test(fourteen_days_cross_the_end_of_february) :-
    bsig_entities_and_registration_profile_for(domain_name_registry_service, Profile),
    findall(Result - Citations, bsig_registration_change_deadline(Profile, section_33, date(2026, 2, 20), Result, Citations), Answers),
    Answers == [notify_without_undue_delay_and_at_the_latest_by(date(2026, 3, 6)) - [cite(de_bsig_33_5_1)]].
test(fourteen_days_reach_the_year_ten_thousand) :-
    bsig_entities_and_registration_profile_for(domain_name_registry_service, Profile),
    bsig_registration_change_deadline(Profile, section_33, date(9999, 12, 20), Result, _),
    Result == notify_without_undue_delay_and_at_the_latest_by(date(10000, 1, 3)).
test(three_months_reach_the_leap_day_of_the_year_ten_thousand) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    findall(Result - Citations, bsig_registration_change_deadline(Profile, section_34, date(9999, 11, 30), Result, Citations), Answers),
    Answers == [notify_without_undue_delay_and_at_the_latest_by(date(10000, 2, 29)) - [cite(de_bsig_34_2_1)]].
test(no_section_34_change_duty_cites_section_34_absatz_1) :-
    bsig_entities_and_registration_profile_for(no_listed_einrichtungsart_small, Profile),
    findall(Result - Citations, bsig_registration_change_deadline(Profile, section_34, date(2026, 5, 1), Result, Citations), Answers),
    Answers == [no_registration_duty - [cite(de_bsig_34_1_1)]].
test(the_section_34_content_is_six_items_in_order) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    findall(Result - Citations, bsig_registration_content(Profile, section_34, Result, Citations), Answers),
    Answers == [content([name_of_the_einrichtung, sector_branche_and_einrichtungsart_as_in_anlage_1, address_of_main_establishment_and_other_establishments_or_of_representative, current_contact_details_of_the_einrichtung_and_of_its_representative, member_states_in_which_the_einrichtung_provides_services, public_ip_address_ranges_of_the_einrichtung]) - [cite(de_bsig_34_1_1)]].
test(no_section_33_content_without_the_section_33_duty) :-
    bsig_entities_and_registration_profile_for(section_60_entity, Profile),
    findall(Result - Citations, bsig_registration_content(Profile, section_33, Result, Citations), Answers),
    Answers == [no_registration_duty - [cite(de_bsig_33_1_1)]].

cp_test_names([telecommunications_at_fifty_employees, telecommunications_at_forty_nine_employees, telecommunications_above_ten_million, telecommunications_balance_at_ten_million, anlage_1_at_two_hundred_fifty_employees, anlage_1_at_two_hundred_forty_nine_employees, anlage_1_at_fifty_employees, anlage_1_at_forty_nine_employees, anlage_1_large_money, anlage_1_turnover_at_fifty_million, anlage_1_balance_at_forty_three_million, anlage_1_medium_money, anlage_1_turnover_at_ten_million, anlage_2_at_fifty_employees, anlage_2_at_forty_nine_employees, anlage_2_at_two_hundred_fifty_employees_stays_wichtig, non_qualified_trust_large, non_qualified_trust_small, qualified_trust_small, outside_the_act_operator, federal_administration_entity, federal_administration_operator, empty_profile_names_one_key, negligible_unsure_goes_to_a_lawyer, the_verdict_carries_a_citation, operator_named_in_section_60_has_both_duties, federal_intelligence_body_has_only_the_section_34_duty, outside_the_act_operator_has_no_duty, a_not_covered_entity_has_no_duty, three_months_from_the_thirty_first_of_january_end_in_april, the_section_34_deadline_counts_three_months, fourteen_days_cross_the_end_of_february, fourteen_days_reach_the_year_ten_thousand, three_months_reach_the_leap_day_of_the_year_ten_thousand, no_section_34_change_duty_cites_section_34_absatz_1, the_section_34_content_is_six_items_in_order, no_section_33_content_without_the_section_33_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
