% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_citations, [citation/2, implements/1]).

test(the_kernel_input_check_accepts_an_empty_profile) :-
    uk_nis_regulations_incident_reporting_input_problems([], Problems),
    Problems == [].
test(the_kernel_input_check_accepts_a_well_formed_profile) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, unsure), attribute(notification_made_in_writing, true)], Problems),
    Problems == [].
test(the_kernel_input_check_gives_one_answer) :-
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, other)], Problems), Answers),
    Answers == [[wrong_type(entity_class)]].
test(the_kernel_input_check_refuses_a_non_list_profile) :-
    uk_nis_regulations_incident_reporting_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(the_kernel_input_check_names_an_unknown_key) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(unlisted, true)], Problems),
    Problems == [unknown_key(unlisted)].
test(the_significance_atoms_are_distinct) :-
    dif(significant, not_significant).
test(the_recipient_atoms_are_distinct) :-
    dif(designated_competent_authority, information_commission).
test(the_late_requirements_are_distinct) :-
    dif(hour_limit, without_undue_delay).
test(the_entity_classes_are_distinct) :-
    dif(operator_of_essential_services, relevant_digital_service_provider).
test(the_last_items_differ_by_class) :-
    dif(form_and_manner_determined_by_competent_authority, sufficient_information_on_cross_border_significance).
test(on_time_is_not_a_late_result) :-
    dif(on_time, late(hour_limit)).
test(the_step_due_term_carries_its_fields) :-
    Step = step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a)),
    Step = step_due(Name, Recipient, hours_after_awareness(Hours), cite(Key)),
    Name == incident_notification,
    Recipient == information_commission,
    Hours =:= 72,
    Key == uk_si_2018_506_reg_12_6_a.
test(the_referral_term_carries_reason_and_context) :-
    Status = needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == significant_impact_on_continuity_of_essential_service,
    Citation == uk_si_2018_506_reg_11_1,
    Pairs == [significant_impact_on_continuity_of_essential_service - unsure].
test(the_indeterminate_term_names_one_key) :-
    Status = indeterminate([entity_class]),
    Status = indeterminate([Key]),
    Key == entity_class.
test(the_period_end_term_carries_a_day_and_an_hour) :-
    End = period_end(date(2026, 12, 4), 11),
    End = period_end(date(Year, Month, Day), Hour),
    Year =:= 2026,
    Month =:= 12,
    Day =:= 4,
    Hour =:= 11.
test(the_other_reading_label_carries_its_atom) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(Label),
    Label == start_of_hour.
test(the_content_result_carries_its_items) :-
    Result = requirements_not_met([in_writing, duration_of_incident]),
    Result = requirements_not_met(Items),
    Items == [in_writing, duration_of_incident].
test(the_input_problems_term_carries_its_list) :-
    Status = input_problems([duplicate_key(entity_class)]),
    Status = input_problems(Problems),
    Problems == [duplicate_key(entity_class)].
test(the_operator_duty_citation_is_recorded) :-
    citation(uk_si_2018_506_reg_11_1, Record),
    Record = [label - _, ref - _|_].
test(the_operator_hour_limit_citation_is_recorded) :-
    citation(uk_si_2018_506_reg_11_3_b_i, _).
test(the_provider_hour_limit_citation_is_recorded) :-
    citation(uk_si_2018_506_reg_12_6_a, _).
test(the_counting_reading_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_a, _).
test(a_recorded_key_is_implemented) :-
    implements(uk_si_2018_506_reg_12_3).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(uk_si_2018_506_reg_12_9).

cp_test_names([the_kernel_input_check_accepts_an_empty_profile, the_kernel_input_check_accepts_a_well_formed_profile, the_kernel_input_check_gives_one_answer, the_kernel_input_check_refuses_a_non_list_profile, the_kernel_input_check_names_an_unknown_key, the_significance_atoms_are_distinct, the_recipient_atoms_are_distinct, the_late_requirements_are_distinct, the_entity_classes_are_distinct, the_last_items_differ_by_class, on_time_is_not_a_late_result, the_step_due_term_carries_its_fields, the_referral_term_carries_reason_and_context, the_indeterminate_term_names_one_key, the_period_end_term_carries_a_day_and_an_hour, the_other_reading_label_carries_its_atom, the_content_result_carries_its_items, the_input_problems_term_carries_its_list, the_operator_duty_citation_is_recorded, the_operator_hour_limit_citation_is_recorded, the_provider_hour_limit_citation_is_recorded, the_counting_reading_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
