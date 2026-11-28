% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_information_and_investigations_queries, [dora_oversight_information_and_investigations_profile_keys/1, dora_oversight_information_and_investigations_what_if/4, not_designated_as_critical/0, content_complete/0, powers/1, required/1]).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_fixtures, [dora_oversight_information_and_investigations_profile_for/2]).

contract_key_problem(wrong_type(_)).
contract_key_problem(duplicate_key(_)).

test(profile_keys_are_the_contract_keys) :-
    dora_oversight_information_and_investigations_profile_keys(ProfileKeys),
    ProfileKeys == [provider_designated_as_critical, oversight_activity, exercise_location, oversight_objectives_not_attainable_in_union, third_country_premises_serve_union_financial_entities, lead_overseer_deems_third_country_inspection_necessary, third_country_inspection_directly_related_to_union_services, provider_consents_to_third_country_inspection, third_country_authority_notified_and_not_objecting, oversight_act, act_refers_to_article_37_as_legal_basis, act_states_purpose, act_specifies_information_required, act_sets_time_limit, act_informs_no_obligation_to_provide_information, act_specifies_subject_matter_and_purpose, act_fixes_inspection_start_date, act_indicates_periodic_penalty_payments, act_indicates_right_of_appeal_and_court_review, act_indicates_legal_remedies_and_court_review, simple_request_for_information_received, voluntary_reply_given, decision_to_supply_information_received, investigation_decision_received, on_site_inspection_decision_received, information_time_limit_last_day, information_supply, information_supplied_on, on_site_inspection_planned, notice_impossible_due_to_emergency_or_crisis, notice_would_make_inspection_ineffective, provider_opposes_ordered_inspection, recommendations_adopted, investigation_or_inspection_completed_on, assessment_date].
test(every_profile_key_is_accepted_by_the_input_check) :-
    dora_oversight_information_and_investigations_profile_keys(ProfileKeys),
    findall(attribute(ProfileKey, true), member(ProfileKey, ProfileKeys), Attributes),
    dora_oversight_information_and_investigations_input_problems(Attributes, Problems),
    Problems = [_|_],
    maplist(contract_key_problem, Problems).
test(the_input_check_is_re_exported) :-
    dora_oversight_information_and_investigations_input_problems([attribute(provider_designated_as_critical, true)], []).
test(what_if_consent_is_given_makes_the_powers_available) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, provider_consents_to_third_country_inspection, true, oversight_powers_available).
test(what_if_the_location_moves_abroad_the_conditions_are_asked) :-
    dora_oversight_information_and_investigations_profile_for(union_inspection, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, exercise_location, third_country, oversight_undetermined).
test(what_if_the_provider_is_not_designated) :-
    dora_oversight_information_and_investigations_profile_for(union_inspection, Profile),
    findall(NewStatus, dora_oversight_information_and_investigations_what_if(Profile, provider_designated_as_critical, false, NewStatus), Statuses),
    Statuses == [provider_not_designated].
test(what_if_replaces_every_occurrence_of_a_duplicate_key) :-
    dora_oversight_information_and_investigations_profile_for(duplicate_key_given, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, assessment_date, date(2026, 1, 3), oversight_undetermined).
test(what_if_a_bad_value_is_rejected) :-
    dora_oversight_information_and_investigations_profile_for(union_inspection, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, exercise_location, moon, oversight_input_rejected).
test(the_root_atoms_are_reachable) :-
    not_designated_as_critical,
    content_complete.
test(the_constructors_are_reachable) :-
    powers([examine_records]),
    required([submit_to_investigation]).

test(what_if_consent_is_given_is_not_unavailable, fail) :-
    dora_oversight_information_and_investigations_profile_for(third_country_inspection_consent_withheld, Profile),
    dora_oversight_information_and_investigations_what_if(Profile, provider_consents_to_third_country_inspection, true, oversight_powers_unavailable).
test(what_if_needs_a_list_profile, fail) :-
    dora_oversight_information_and_investigations_what_if(profile, provider_designated_as_critical, true, _).

cp_test_names([profile_keys_are_the_contract_keys, every_profile_key_is_accepted_by_the_input_check, the_input_check_is_re_exported, what_if_consent_is_given_makes_the_powers_available, what_if_the_location_moves_abroad_the_conditions_are_asked, what_if_the_provider_is_not_designated, what_if_replaces_every_occurrence_of_a_duplicate_key, what_if_a_bad_value_is_rejected, the_root_atoms_are_reachable, the_constructors_are_reachable]).
cp_test_fail_names([what_if_consent_is_given_is_not_unavailable, what_if_needs_a_list_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
