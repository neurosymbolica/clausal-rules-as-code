% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [decide_dpdp_breach_intimation/2, dpdp_breach_intimation_status/2, dpdp_breach_intimation_checklist/2, dpdp_breach_intimation_decision_resolvable/1, dpdp_breach_intimation_status_values/1, data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_subject/1, dpdp_breach_intimation_profile_for/2, dpdp_breach_intimation_assess/2]).
:- use_module(m__ind_dpdp_breach_intimation_queries, [dpdp_breach_intimation_what_if/4, provenance/2]).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2]).

expected_status(rule_seven_first_day_seventy_two_hours, intimation_required).
expected_status(rule_seven_day_before_manner_not_prescribed, intimation_required_manner_not_prescribed).
expected_status(longer_period_allowed, intimation_required).
expected_status(longer_period_refused, intimation_required).
expected_status(section_8_6_not_in_force, intimation_not_in_force).
expected_status(not_data_fiduciary, intimation_not_required).
expected_status(not_personal_data_breach, intimation_not_required).
expected_status(section_8_6_key_missing, indeterminate([section_8_6_in_force_when_aware])).
expected_status(fiduciary_key_missing, indeterminate([acts_as_data_fiduciary])).
expected_status(breach_key_missing, indeterminate([is_personal_data_breach])).
expected_status(aware_date_key_missing, indeterminate([became_aware_date])).
expected_status(longer_period_key_missing_rule_seven_in_force, indeterminate([board_allowed_longer_period])).
expected_status(longer_period_key_missing_before_rule_seven, intimation_required_manner_not_prescribed).
expected_status(fiduciary_unsure, needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])])).
expected_status(breach_unsure, needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on([acts_as_data_fiduciary - true, is_personal_data_breach - unsure])])).
expected_status(unknown_key_profile, input_problems([unknown_key(severity)])).
expected_status(crisp_key_given_unsure, input_problems([wrong_type(board_allowed_longer_period)])).
expected_status(duplicate_section_key, input_problems([duplicate_key(section_8_6_in_force_when_aware)])).

subject_resolves_to_expected(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, dpdp_breach_intimation_assess(Subject, dpdp_breach_intimation_verdict(Status, _)), Statuses),
    Statuses == [Expected].

subject_has_a_checklist(Subject) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    dpdp_breach_intimation_checklist(Profile, [_FirstItem|_OtherItems]).

subject_citations_match_finality(Subject) :-
    dpdp_breach_intimation_assess(Subject, dpdp_breach_intimation_verdict(Status, Citations)),
    dpdp_breach_intimation_status_values(Values),
    memberd_finality(Status, Values, Citations).

memberd_finality(Status, Values, [_FirstCitation|_OtherCitations]) :-
    member(Status, Values).
memberd_finality(Status, Values, []) :-
    not_final(Status, Values).

not_final(indeterminate(_), _).
not_final(needs_legal_review(_, _), _).
not_final(input_problems(_), _).

test(every_subject_has_an_expected_status) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpectedSubjects),
    SortedSubjects == SortedExpectedSubjects.
test(every_subject_resolves_to_its_expected_status_once) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    maplist(subject_resolves_to_expected, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(final_statuses_carry_citations_and_statuses_carry_none) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    maplist(subject_citations_match_finality, Subjects).
test(first_day_of_rule_seven_is_required) :-
    dpdp_breach_intimation_assess(rule_seven_first_day_seventy_two_hours, dpdp_breach_intimation_verdict(Status, Citations)),
    Status == intimation_required,
    sort(Citations, SortedCitations),
    SortedCitations == [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)].
test(day_before_rule_seven_is_manner_not_prescribed) :-
    dpdp_breach_intimation_assess(rule_seven_day_before_manner_not_prescribed, dpdp_breach_intimation_verdict(Status, Citations)),
    Status == intimation_required_manner_not_prescribed,
    sort(Citations, SortedCitations),
    SortedCitations == [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)].
test(section_not_in_force_is_not_in_force) :-
    dpdp_breach_intimation_profile_for(section_8_6_not_in_force, Profile),
    dpdp_breach_intimation_status(Profile, intimation_not_in_force).
test(not_data_fiduciary_cites_the_definition) :-
    dpdp_breach_intimation_assess(not_data_fiduciary, dpdp_breach_intimation_verdict(intimation_not_required, Citations)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(in_dpdp_act_2023_s_2_i), cite(in_dpdp_act_2023_s_8_6)].
test(not_a_breach_cites_the_definition) :-
    dpdp_breach_intimation_assess(not_personal_data_breach, dpdp_breach_intimation_verdict(intimation_not_required, Citations)),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(in_dpdp_act_2023_s_2_u), cite(in_dpdp_act_2023_s_8_6)].
test(longer_period_missing_in_rule_seven_is_named) :-
    dpdp_breach_intimation_assess(longer_period_key_missing_rule_seven_in_force, dpdp_breach_intimation_verdict(indeterminate([board_allowed_longer_period]), [])).
test(a_final_subject_is_resolvable) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    dpdp_breach_intimation_decision_resolvable(Profile).
test(checklist_rows_each_carry_a_citation) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_checklist(Profile, Items),
    Items == [item(section_8_6_in_force, met, cite(in_dpdp_act_2023_s_8_6)), item(acts_as_data_fiduciary, met, cite(in_dpdp_act_2023_s_2_i)), item(is_personal_data_breach, met, cite(in_dpdp_act_2023_s_2_u)), item(rule_seven_in_force, met, cite(in_dpdp_rules_2025_r_1_4))].
test(provenance_constructor_builds_a_key_unit_pair) :-
    provenance(in_dpdp_act_2023_s_8_6, 'in-dpdp-act-2023-meity-pdf#s8_6').
test(provenance_constructor_has_one_solution) :-
    findall(Key - Unit, provenance(Key, Unit), Answers),
    length(Answers, 1).
test(provenance_term_destructures) :-
    Term = provenance(in_dpdp_rules_2025_r_7_2_b, 'in-dpdp-rules-2025-meity-pdf#r7_2_b'),
    Term = provenance(Key, Unit),
    provenance(Key, Unit),
    Key == in_dpdp_rules_2025_r_7_2_b.
test(principal_required_first_day) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    findall(Result - Citations, data_principal_intimation(Profile, Result, Citations), Answers),
    Answers == [required - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]].
test(principal_day_before_is_manner_not_prescribed) :-
    dpdp_breach_intimation_profile_for(rule_seven_day_before_manner_not_prescribed, Profile),
    findall(Result, data_principal_intimation(Profile, Result, _), Results),
    Results == [required_manner_not_prescribed].
test(principal_ignores_the_longer_period_key) :-
    dpdp_breach_intimation_profile_for(longer_period_key_missing_rule_seven_in_force, Profile),
    findall(Result, data_principal_intimation(Profile, Result, _), Results),
    Results == [required].
test(principal_reports_input_problems) :-
    dpdp_breach_intimation_profile_for(unknown_key_profile, Profile),
    findall(Result - Citations, data_principal_intimation(Profile, Result, Citations), Answers),
    Answers == [input_problems([unknown_key(severity)]) - []].
test(board_seventy_two_hours_when_refused) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    findall(Result - Citations, board_intimation(Profile, Result, Citations), Answers),
    Answers == [required_report_within_seventy_two_hours - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]].
test(board_longer_period_when_allowed) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    findall(Result, board_intimation(Profile, Result, _), Results),
    Results == [required_report_within_longer_period_allowed].
test(board_before_rule_seven_needs_no_longer_period_key) :-
    dpdp_breach_intimation_profile_for(longer_period_key_missing_before_rule_seven, Profile),
    findall(Result, board_intimation(Profile, Result, _), Results),
    Results == [required_manner_not_prescribed].
test(board_refers_an_unsure_breach) :-
    dpdp_breach_intimation_profile_for(breach_unsure, Profile),
    findall(Result - Citations, board_intimation(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on([acts_as_data_fiduciary - true, is_personal_data_breach - unsure])]) - []].
test(period_end_plain) :-
    findall(End, board_report_period_end(date(2027, 5, 13), End), Ends),
    Ends == [date(2027, 5, 16)].
test(period_end_crosses_the_year) :-
    board_report_period_end(date(2027, 12, 30), date(2028, 1, 2)).
test(period_end_counts_a_leap_day) :-
    board_report_period_end(date(2028, 2, 27), date(2028, 3, 1)).
test(period_end_century_is_not_leap) :-
    board_report_period_end(date(2100, 2, 27), date(2100, 3, 2)).
test(period_end_of_a_false_day) :-
    findall(End, board_report_period_end(date(2027, 2, 29), End), Ends),
    Ends == [input_problems([wrong_type(aware_date)])].
test(period_end_of_an_atom) :-
    findall(End, board_report_period_end(tomorrow, End), Ends),
    Ends == [input_problems([wrong_type(aware_date)])].
test(data_principal_contents_once) :-
    findall(Items, intimation_contents(data_principal, Items), [Items]),
    Items == [content_item(breach_description_nature_extent_timing, cite(in_dpdp_rules_2025_r_7_1_a)), content_item(likely_consequences_for_data_principal, cite(in_dpdp_rules_2025_r_7_1_b)), content_item(mitigation_measures_implemented_or_being_implemented, cite(in_dpdp_rules_2025_r_7_1_c)), content_item(safety_measures_data_principal_may_take, cite(in_dpdp_rules_2025_r_7_1_d)), content_item(business_contact_for_queries, cite(in_dpdp_rules_2025_r_7_1_e))].
test(board_initial_contents_once) :-
    findall(Items, intimation_contents(board_initial, Items), Answers),
    Answers == [[content_item(breach_description_nature_extent_timing_location_likely_impact, cite(in_dpdp_rules_2025_r_7_2_a))]].
test(board_report_contents_six_items) :-
    findall(Items, intimation_contents(board_report, Items), [Items]),
    length(Items, 6).
test(a_fixture_profile_is_well_formed) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_input_problems(Profile, []).
test(a_duplicate_key_is_named_once) :-
    dpdp_breach_intimation_profile_for(duplicate_section_key, Profile),
    findall(Problems, dpdp_breach_intimation_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(section_8_6_in_force_when_aware)]].
test(what_if_switches_off_section_8_6) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    findall(Status, dpdp_breach_intimation_what_if(Profile, section_8_6_in_force_when_aware, false, Status), Statuses),
    Statuses == [intimation_not_in_force].
test(what_if_resolves_an_unsure_fiduciary) :-
    dpdp_breach_intimation_profile_for(fiduciary_unsure, Profile),
    dpdp_breach_intimation_what_if(Profile, acts_as_data_fiduciary, true, intimation_required).
test(decide_gives_one_verdict) :-
    dpdp_breach_intimation_profile_for(not_personal_data_breach, Profile),
    findall(Verdict, decide_dpdp_breach_intimation(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

test(day_before_rule_seven_is_not_required_status, fail) :-
    dpdp_breach_intimation_assess(rule_seven_day_before_manner_not_prescribed, dpdp_breach_intimation_verdict(intimation_required, _)).
test(first_day_is_not_manner_not_prescribed, fail) :-
    dpdp_breach_intimation_assess(rule_seven_first_day_seventy_two_hours, dpdp_breach_intimation_verdict(intimation_required_manner_not_prescribed, _)).
test(section_not_in_force_is_not_required_status, fail) :-
    dpdp_breach_intimation_profile_for(section_8_6_not_in_force, Profile),
    dpdp_breach_intimation_status(Profile, intimation_required).
test(not_data_fiduciary_is_not_required_status, fail) :-
    dpdp_breach_intimation_assess(not_data_fiduciary, dpdp_breach_intimation_verdict(intimation_required, _)).
test(longer_period_missing_before_rule_seven_is_not_named, fail) :-
    dpdp_breach_intimation_assess(longer_period_key_missing_before_rule_seven, dpdp_breach_intimation_verdict(indeterminate(_), _)).
test(an_unsure_subject_is_not_resolvable, fail) :-
    dpdp_breach_intimation_profile_for(fiduciary_unsure, Profile),
    dpdp_breach_intimation_decision_resolvable(Profile).
test(board_allowed_is_not_seventy_two_hours, fail) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    board_intimation(Profile, required_report_within_seventy_two_hours, _).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_its_expected_status_once, every_subject_has_a_non_empty_checklist, final_statuses_carry_citations_and_statuses_carry_none, first_day_of_rule_seven_is_required, day_before_rule_seven_is_manner_not_prescribed, section_not_in_force_is_not_in_force, not_data_fiduciary_cites_the_definition, not_a_breach_cites_the_definition, longer_period_missing_in_rule_seven_is_named, a_final_subject_is_resolvable, checklist_rows_each_carry_a_citation, provenance_constructor_builds_a_key_unit_pair, provenance_constructor_has_one_solution, provenance_term_destructures, principal_required_first_day, principal_day_before_is_manner_not_prescribed, principal_ignores_the_longer_period_key, principal_reports_input_problems, board_seventy_two_hours_when_refused, board_longer_period_when_allowed, board_before_rule_seven_needs_no_longer_period_key, board_refers_an_unsure_breach, period_end_plain, period_end_crosses_the_year, period_end_counts_a_leap_day, period_end_century_is_not_leap, period_end_of_a_false_day, period_end_of_an_atom, data_principal_contents_once, board_initial_contents_once, board_report_contents_six_items, a_fixture_profile_is_well_formed, a_duplicate_key_is_named_once, what_if_switches_off_section_8_6, what_if_resolves_an_unsure_fiduciary, decide_gives_one_verdict]).
cp_test_fail_names([day_before_rule_seven_is_not_required_status, first_day_is_not_manner_not_prescribed, section_not_in_force_is_not_required_status, not_data_fiduciary_is_not_required_status, longer_period_missing_before_rule_seven_is_not_named, an_unsure_subject_is_not_resolvable, board_allowed_is_not_seventy_two_hours]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
