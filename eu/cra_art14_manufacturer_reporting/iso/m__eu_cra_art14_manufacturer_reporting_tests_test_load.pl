% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_kernel, [cra_art14_manufacturer_reporting_input_problems/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_citations, [citation/2, implements/1]).

test(the_severity_atoms_are_distinct) :-
    dif(severe, not_severe).
test(the_timeliness_results_are_distinct) :-
    dif(on_time, late(hour_limit)),
    dif(late(hour_limit), late(without_undue_delay)).
test(the_step_atoms_are_distinct) :-
    dif(early_warning, notification),
    dif(notification, final_report),
    dif(final_report, intermediate_report),
    dif(early_warning, intermediate_report).
test(the_event_atoms_are_distinct) :-
    dif(actively_exploited_vulnerability, incident_impacting_product_security).
test(the_role_values_are_distinct) :-
    dif(manufacturer, importer),
    dif(importer, distributor),
    dif(distributor, other),
    dif(other, unsure).
test(a_step_due_term_carries_step_limit_and_citation) :-
    StepDue = step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_2_a)),
    StepDue = step_due(Step, hours_after_awareness(Hours), cite(Key)),
    Step == early_warning,
    Hours == 24,
    Key == eu_reg_2024_2847_art_14_2_a.
test(the_calendar_limits_build) :-
    VulnerabilityLimit = days_after_measure_available(14),
    VulnerabilityLimit = days_after_measure_available(Days),
    Days == 14,
    IncidentLimit = months_after_notification(1),
    IncidentLimit = months_after_notification(Months),
    Months == 1.
test(the_final_not_a_reporting_manufacturer_term_keeps_its_citation_order) :-
    Answer = not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)]),
    Answer = not_a_reporting_manufacturer([First, Second, Third]),
    First == cite(eu_reg_2024_2847_art_3_16),
    Second == cite(eu_reg_2024_2847_art_19),
    Third == cite(eu_reg_2024_2847_art_21).
test(an_indeterminate_status_names_one_key) :-
    Status = indeterminate([affects_protection_of_sensitive_or_important_data_or_functions]),
    Status = indeterminate([Key]),
    Key == affects_protection_of_sensitive_or_important_data_or_functions.
test(a_referral_carries_reason_and_pairs) :-
    Status = needs_legal_review(open_textured(early_warning_without_undue_delay, cite(eu_reg_2024_2847_art_14_2_a)), [inputs_relied_on([early_warning_without_undue_delay - unsure])]),
    Status = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == early_warning_without_undue_delay,
    Citation == cite(eu_reg_2024_2847_art_14_2_a),
    Pairs == [early_warning_without_undue_delay - unsure].
test(an_input_problems_status_carries_its_problems) :-
    Status = input_problems([wrong_type(profile)]),
    Status = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_severity_citation_is_recorded) :-
    citation(eu_reg_2024_2847_art_14_5, _Record).
test(the_early_warning_citation_is_recorded) :-
    citation(eu_reg_2024_2847_art_14_2_a, _Record).
test(the_application_marker_resolves) :-
    implements(eu_reg_2024_2847_art_71_2).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, cra_art14_manufacturer_reporting_input_problems([], Problems), Answers),
    Answers == [[]].
test(unsure_values_are_in_type) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(economic_operator_role, unsure), attribute(affects_protection_of_sensitive_or_important_data_or_functions, unsure)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    findall(Problems, cra_art14_manufacturer_reporting_input_problems(profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_a_profile) :-
    cra_art14_manufacturer_reporting_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_role_outside_its_type_is_wrong_type) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(economic_operator_role, vendor)], Problems),
    Problems == [wrong_type(economic_operator_role)].
test(a_repeated_key_is_a_duplicate_only) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(early_warning_without_undue_delay, true), attribute(early_warning_without_undue_delay, maybe)], Problems),
    Problems == [duplicate_key(early_warning_without_undue_delay)].
test(contract_problems_come_before_unknown_keys) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(colour, red), attribute(economic_operator_role, vendor)], Problems),
    Problems == [wrong_type(economic_operator_role), unknown_key(colour)].

test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(an_unrecorded_marker_fails, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_severity_atoms_are_distinct, the_timeliness_results_are_distinct, the_step_atoms_are_distinct, the_event_atoms_are_distinct, the_role_values_are_distinct, a_step_due_term_carries_step_limit_and_citation, the_calendar_limits_build, the_final_not_a_reporting_manufacturer_term_keeps_its_citation_order, an_indeterminate_status_names_one_key, a_referral_carries_reason_and_pairs, an_input_problems_status_carries_its_problems, the_severity_citation_is_recorded, the_early_warning_citation_is_recorded, the_application_marker_resolves, an_empty_profile_has_no_problem, unsure_values_are_in_type, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_role_outside_its_type_is_wrong_type, a_repeated_key_is_a_duplicate_only, contract_problems_come_before_unknown_keys]).
cp_test_fail_names([the_placeholder_citation_is_not_recorded, an_unrecorded_marker_fails]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
