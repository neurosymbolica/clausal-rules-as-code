% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_oversight_queries, [dora_ctpp_oversight_profile_keys/1, dora_ctpp_oversight_what_if/4, not_designated_as_critical/0, provider_designated_as_critical/0]).
:- use_module(m__eu_dora_ctpp_oversight_kernel, [dora_ctpp_oversight_input_problems/2]).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [dora_ctpp_oversight_status/2, dora_ctpp_oversight_checklist/2, ctpp_response_window_status/3]).
:- use_module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_profile_for/2]).

key_is_a_contract_key(Key) :-
    dora_ctpp_oversight_input_problems([attribute(Key, a_value_of_no_type)], [wrong_type(Key)]).

item_has_citation(item(_, _, cite(_))).

test(profile_keys_are_the_contract_keys) :-
    dora_ctpp_oversight_profile_keys(ProfileKeys),
    ProfileKeys == [provider_designated_as_critical, response_window, draft_oversight_plan_received_on, annual_oversight_plan_adopted_and_notified, oversight_activities_completed, provider_plans_further_subcontracting_arrangement, envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country, subcontracting_concerns_critical_or_important_functions, lead_overseer_deems_clear_and_serious_risk, recommendation_information_opportunity_given_on, measure_power, measure_compliance, measure_notification_received_on, penalty_decision_notified_on, preceding_business_year_worldwide_turnover, preceding_business_year_length_in_days, assessment_date].
test(every_schema_key_is_checked_by_the_input_check) :-
    dora_ctpp_oversight_profile_keys(ProfileKeys),
    maplist(key_is_a_contract_key, ProfileKeys).
test(status_query_answers_once) :-
    dora_ctpp_oversight_profile_for(designation_unstated, Profile),
    findall(Status, dora_ctpp_oversight_status(Profile, Status), Statuses),
    Statuses == [indeterminate].
test(checklist_items_carry_citations) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    dora_ctpp_oversight_checklist(Profile, Items),
    Items = [_|_],
    maplist(item_has_citation, Items).
test(deadline_last_day_and_consequence) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_last_day, OpenProfile),
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_after, ClosedProfile),
    ctpp_response_window_status(OpenProfile, window_open(LastDay), _),
    ctpp_response_window_status(ClosedProfile, window_closed(LastDay), _),
    LastDay == date(2025, 3, 25).
test(what_if_designation_flips_not_applicable) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    dora_ctpp_oversight_what_if(Profile, provider_designated_as_critical, true, required).
test(what_if_unstated_designation_set_false) :-
    dora_ctpp_oversight_profile_for(designation_unstated, Profile),
    dora_ctpp_oversight_what_if(Profile, provider_designated_as_critical, false, not_applicable).
test(what_if_bad_value_is_refused) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    dora_ctpp_oversight_what_if(Profile, provider_designated_as_critical, maybe, input_problems).
test(what_if_answers_once) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    findall(Status, dora_ctpp_oversight_what_if(Profile, provider_plans_further_subcontracting_arrangement, true, Status), Statuses),
    Statuses == [required].
test(input_check_is_reexported) :-
    dora_ctpp_oversight_input_problems([attribute(foo, 1)], [unknown_key(foo)]).
test(root_atom_exports_are_callable) :-
    not_designated_as_critical,
    provider_designated_as_critical.

test(what_if_does_not_keep_the_old_status, fail) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    dora_ctpp_oversight_what_if(Profile, provider_designated_as_critical, true, not_applicable).

cp_test_names([profile_keys_are_the_contract_keys, every_schema_key_is_checked_by_the_input_check, status_query_answers_once, checklist_items_carry_citations, deadline_last_day_and_consequence, what_if_designation_flips_not_applicable, what_if_unstated_designation_set_false, what_if_bad_value_is_refused, what_if_answers_once, input_check_is_reexported, root_atom_exports_are_callable]).
cp_test_fail_names([what_if_does_not_keep_the_old_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
