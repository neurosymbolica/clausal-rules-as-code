% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_queries, [pipl_lawful_bases_consent_profile_keys/1, pipl_lawful_bases_consent_what_if/4, pinned_text_in_force_at_processing/0, dedicated_processing_rules_adopted/0, consent/0, other_law_or_administrative_regulation/0, unsure/0]).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_checklist/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_profile_for/2, pipl_lawful_bases_consent_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    pipl_lawful_bases_consent_profile_keys(ProfileKeys),
    ProfileKeys == [pinned_text_in_force_at_processing, consent_obtained, necessary_for_contract_or_human_resources, necessary_for_statutory_duty_or_obligation, necessary_for_public_health_or_emergency_protection, news_reporting_within_reasonable_scope, information_disclosed_by_individual_or_lawfully, disclosed_information_within_reasonable_scope, other_case_prescribed_by_law, consent_fully_informed, consent_voluntary, consent_explicit, purposes_methods_or_categories_changed, consent_obtained_again_after_change, convenient_withdrawal_method_provided, service_refused_over_consent, processing_necessary_for_service, confidentiality_or_no_notice_prescribed_by_law, emergency_prevents_timely_notice, notice_given_before_processing, notice_covers_listed_matters, notice_prominent_clear_and_truthful, notified_matters_changed, changes_notified, notice_given_by_processing_rules, processing_rules_public_and_easy_to_consult, individual_under_fourteen, sensitive_personal_information, specific_purpose_for_sensitive_information, sufficient_necessity_for_sensitive_information, strict_protection_measures_taken, separate_consent_obtained, written_consent_prescribed_by_law, written_consent_obtained, necessity_and_impact_notified, guardian_consent_obtained, dedicated_processing_rules_adopted].
test(the_profile_keys_have_no_repeat) :-
    pipl_lawful_bases_consent_profile_keys(ProfileKeys),
    sort(ProfileKeys, KeySet),
    length(KeySet, 37).
test(the_root_atoms_are_served) :-
    pinned_text_in_force_at_processing,
    dedicated_processing_rules_adopted,
    consent,
    other_law_or_administrative_regulation,
    unsure.
test(the_re_exported_input_check_answers) :-
    pipl_lawful_bases_consent_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(the_status_query_answers) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_status(Profile, checklist_satisfied).
test(the_assess_wrapper_agrees_with_the_status) :-
    pipl_lawful_bases_consent_assess(adult_notice_given_late, pipl_lawful_bases_consent_verdict(Status, _)),
    Status == checklist_breached.
test(every_checklist_row_is_cited) :-
    pipl_lawful_bases_consent_profile_for(child_with_guardian_and_dedicated_rules, Profile),
    pipl_lawful_bases_consent_checklist(Profile, Items),
    length(Items, 5),
    findall(RowIdentifier, member(item(RowIdentifier, _, [cite(_)|_]), Items), CitedRows),
    length(CitedRows, 5).
test(what_if_a_late_notice_breaches) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_what_if(Profile, notice_given_before_processing, false, checklist_breached).
test(what_if_a_timely_notice_satisfies) :-
    pipl_lawful_bases_consent_profile_for(adult_notice_given_late, Profile),
    pipl_lawful_bases_consent_what_if(Profile, notice_given_before_processing, true, checklist_satisfied).
test(what_if_a_bad_value_is_rejected) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    pipl_lawful_bases_consent_what_if(Profile, individual_under_fourteen, unsure, input_rejected).
test(what_if_yields_one_answer) :-
    pipl_lawful_bases_consent_profile_for(adult_routine_notice_given, Profile),
    findall(Status, pipl_lawful_bases_consent_what_if(Profile, dedicated_processing_rules_adopted, false, Status), Statuses),
    Statuses == [checklist_satisfied].
test(what_if_on_a_proper_list_answers) :-
    pipl_lawful_bases_consent_what_if([], pinned_text_in_force_at_processing, false, pinned_text_not_applicable).

test(what_if_a_timely_notice_is_not_breached, fail) :-
    pipl_lawful_bases_consent_profile_for(adult_notice_given_late, Profile),
    pipl_lawful_bases_consent_what_if(Profile, notice_given_before_processing, true, checklist_breached).
test(what_if_on_a_non_list_has_no_answer, fail) :-
    pipl_lawful_bases_consent_what_if(not_a_list, pinned_text_in_force_at_processing, false, _).

cp_test_names([profile_keys_are_the_contract_keys, the_profile_keys_have_no_repeat, the_root_atoms_are_served, the_re_exported_input_check_answers, the_status_query_answers, the_assess_wrapper_agrees_with_the_status, every_checklist_row_is_cited, what_if_a_late_notice_breaches, what_if_a_timely_notice_satisfies, what_if_a_bad_value_is_rejected, what_if_yields_one_answer, what_if_on_a_proper_list_answers]).
cp_test_fail_names([what_if_a_timely_notice_is_not_breached, what_if_on_a_non_list_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
