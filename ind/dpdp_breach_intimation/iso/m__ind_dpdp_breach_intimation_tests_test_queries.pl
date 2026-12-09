% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_breach_intimation_queries, [dpdp_breach_intimation_profile_keys/1, dpdp_breach_intimation_what_if/4, indeterminate/1, needs_legal_review/2, content_item/2, input_problems/1, unknown_key/1, duplicate_key/1]).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [decide_dpdp_breach_intimation/2, dpdp_breach_intimation_checklist/2]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dpdp_breach_intimation_profile_keys(ProfileKeys),
    ProfileKeys == [section_8_6_in_force_when_aware, became_aware_date, acts_as_data_fiduciary, is_personal_data_breach, board_allowed_longer_period].
test(eligibility_verdict_for_the_baseline) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    findall(Status, decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(Status, _)), Statuses),
    Statuses == [intimation_required].
test(eligibility_verdict_not_required) :-
    dpdp_breach_intimation_profile_for(not_data_fiduciary, Profile),
    decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(intimation_not_required, [_|_])).
test(justification_rows_all_met_on_the_baseline) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_checklist(Profile, Items),
    Items == [item(section_8_6_in_force, met, cite(in_dpdp_act_2023_s_8_6)), item(acts_as_data_fiduciary, met, cite(in_dpdp_act_2023_s_2_i)), item(is_personal_data_breach, met, cite(in_dpdp_act_2023_s_2_u)), item(rule_seven_in_force, met, cite(in_dpdp_rules_2025_r_1_4))].
test(justification_rows_are_all_cited) :-
    dpdp_breach_intimation_profile_for(breach_unsure, Profile),
    dpdp_breach_intimation_checklist(Profile, Items),
    maplist(cited_row, Items).
test(justification_names_the_unmet_row) :-
    dpdp_breach_intimation_profile_for(not_personal_data_breach, Profile),
    dpdp_breach_intimation_checklist(Profile, Items),
    member(item(is_personal_data_breach, unmet(not_personal_data_breach), cite(in_dpdp_act_2023_s_2_u)), Items).
test(justification_of_a_bad_profile_is_one_cited_row) :-
    dpdp_breach_intimation_profile_for(unknown_key_profile, Profile),
    dpdp_breach_intimation_checklist(Profile, [item(well_formed_profile, unmet(input_problems([unknown_key(severity)])), cite(in_dpdp_act_2023_s_8_6))]).
test(what_if_flips_the_section_into_force) :-
    dpdp_breach_intimation_profile_for(section_8_6_not_in_force, Profile),
    findall(Status, dpdp_breach_intimation_what_if(Profile, section_8_6_in_force_when_aware, true, Status), Statuses),
    Statuses == [intimation_required].
test(what_if_resolves_an_unsure_fiduciary) :-
    dpdp_breach_intimation_profile_for(fiduciary_unsure, Profile),
    dpdp_breach_intimation_what_if(Profile, acts_as_data_fiduciary, false, intimation_not_required).
test(what_if_replaces_a_duplicated_key) :-
    dpdp_breach_intimation_profile_for(duplicate_section_key, Profile),
    findall(Status, dpdp_breach_intimation_what_if(Profile, section_8_6_in_force_when_aware, false, Status), Statuses),
    Statuses == [intimation_not_in_force].
test(what_if_with_a_bad_value_reports_it) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_what_if(Profile, is_personal_data_breach, maybe, input_problems([wrong_type(is_personal_data_breach)])).
test(query_layer_input_check) :-
    dpdp_breach_intimation_input_problems([attribute(severity, high)], [unknown_key(severity)]).
test(query_layer_principal) :-
    dpdp_breach_intimation_profile_for(rule_seven_day_before_manner_not_prescribed, Profile),
    data_principal_intimation(Profile, required_manner_not_prescribed, _).
test(query_layer_board) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    board_intimation(Profile, required_report_within_longer_period_allowed, _).
test(query_layer_period_end) :-
    board_report_period_end(date(2028, 2, 28), date(2028, 3, 2)).
test(query_layer_contents) :-
    intimation_contents(data_principal, Items),
    length(Items, 5).
test(indeterminate_constructor_on_a_ground_key_list) :-
    findall(done, indeterminate([became_aware_date]), Answers),
    Answers == [done].
test(needs_legal_review_constructor_on_a_ground_referral) :-
    findall(done, needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])]), Answers),
    Answers == [done].
test(content_item_constructor_on_a_ground_item) :-
    findall(done, content_item(business_contact_for_queries, cite(in_dpdp_rules_2025_r_7_1_e)), Answers),
    Answers == [done].
test(input_problems_constructor_on_a_ground_list) :-
    findall(done, input_problems([wrong_type(aware_date)]), Answers),
    Answers == [done].
test(unknown_key_constructor_on_a_ground_key) :-
    findall(done, unknown_key(severity), Answers),
    Answers == [done].
test(duplicate_key_constructor_on_a_ground_key) :-
    findall(done, duplicate_key(section_8_6_in_force_when_aware), Answers),
    Answers == [done].
test(indeterminate_constructor_called_directly) :-
    MissingKeys = [became_aware_date],
    indeterminate(MissingKeys),
    MissingKeys == [became_aware_date].
test(needs_legal_review_constructor_called_directly) :-
    Reason = open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)),
    Context = [inputs_relied_on([acts_as_data_fiduciary - true, is_personal_data_breach - unsure])],
    needs_legal_review(Reason, Context),
    Reason == open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)).
test(content_item_constructor_called_directly) :-
    content_item(updated_detailed_description, cite(in_dpdp_rules_2025_r_7_2_b_i)).
test(input_problems_constructor_called_directly) :-
    input_problems([unknown_key(severity), duplicate_key(became_aware_date)]).
test(unknown_key_constructor_called_directly) :-
    unknown_key(severity).
test(duplicate_key_constructor_called_directly) :-
    duplicate_key(became_aware_date).

cited_row(item(Identifier, _, cite(Key))) :-
    atom(Identifier),
    atom(Key).

test(indeterminate_constructor_refuses_a_bare_atom, fail) :-
    indeterminate(became_aware_date).
test(content_item_constructor_refuses_an_unbound_citation, fail) :-
    content_item(updated_detailed_description, _).
test(input_problems_constructor_refuses_an_atom, fail) :-
    input_problems(severity).
test(duplicate_key_constructor_refuses_a_number, fail) :-
    duplicate_key(7).

cp_test_names([profile_keys_are_the_contract_keys, eligibility_verdict_for_the_baseline, eligibility_verdict_not_required, justification_rows_all_met_on_the_baseline, justification_rows_are_all_cited, justification_names_the_unmet_row, justification_of_a_bad_profile_is_one_cited_row, what_if_flips_the_section_into_force, what_if_resolves_an_unsure_fiduciary, what_if_replaces_a_duplicated_key, what_if_with_a_bad_value_reports_it, query_layer_input_check, query_layer_principal, query_layer_board, query_layer_period_end, query_layer_contents, indeterminate_constructor_on_a_ground_key_list, needs_legal_review_constructor_on_a_ground_referral, content_item_constructor_on_a_ground_item, input_problems_constructor_on_a_ground_list, unknown_key_constructor_on_a_ground_key, duplicate_key_constructor_on_a_ground_key, indeterminate_constructor_called_directly, needs_legal_review_constructor_called_directly, content_item_constructor_called_directly, input_problems_constructor_called_directly, unknown_key_constructor_called_directly, duplicate_key_constructor_called_directly]).
cp_test_fail_names([indeterminate_constructor_refuses_a_bare_atom, content_item_constructor_refuses_an_unbound_citation, input_problems_constructor_refuses_an_atom, duplicate_key_constructor_refuses_a_number]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
