% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4, no_notification_required/1, notify_supervisory_authority/1, notify_controller/1, document_breach/1, communicate_to_data_subject/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, requirements_not_met/1, information_to_follow_in_phases/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1, contradictory_inputs/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, breach_notification_verdict_status/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_fixtures, [je_data_protection_law_2018_art_20_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures].
test(the_reexported_input_check_yields_one_answer) :-
    findall(Problems, je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, controller)], Problems), Answers),
    Answers == [[duplicate_key(party_role)]].
test(deadline_in_time_at_72_hours) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_in_time_at_72_hours, Profile),
    breach_notification_verdict(Profile, 72, eligible, [cite(je_dp_law_2018_art_20_p_1)]).
test(deadline_missed_brings_in_article_20_2) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_without_reasons, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
test(obligation_surfacing_lists_three_duties) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(obligation_communicate_to_data_subjects, Profile),
    findall(Obligation, notification_obligation(Profile, Obligation), Answers),
    Answers == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(what_if_baseline_without_reasons) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_without_reasons, Profile),
    breach_notification_verdict_status(request(Profile, 73), Status),
    Status == notification_requirement_not_met(reasons_for_delay).
test(what_if_reasons_were_given) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_without_reasons, Profile),
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(request(Profile, 73), notification_accompanied_by_reasons_for_delay, true, Status), Statuses),
    Statuses == [indeterminate([delay_justified_by_reasons])].
test(what_if_the_notification_was_in_writing) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_not_in_writing, Profile),
    je_data_protection_law_2018_art_20_breach_notification_what_if(request(Profile, 10), notification_made_in_writing, true, Status),
    Status == indeterminate([notification_made_without_undue_delay]).
test(what_if_the_breach_was_unlikely_to_result_in_risk) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_not_in_writing, Profile),
    je_data_protection_law_2018_art_20_breach_notification_what_if(request(Profile, 10), breach_unlikely_to_result_in_risk, true, Status),
    Status == ineligible.
test(what_if_leaves_the_original_answer_unchanged) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_not_in_writing, Profile),
    je_data_protection_law_2018_art_20_breach_notification_what_if(request(Profile, 10), notification_made_in_writing, true, _),
    breach_notification_verdict_status(request(Profile, 10), Status),
    Status == notification_requirement_not_met(in_writing).
test(every_duty_term_of_a_final_list_is_a_constructor_term) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(obligation_disproportionate_effort, Profile),
    notification_obligation(Profile, Obligation),
    maplist(call, Obligation).
test(a_referral_is_a_constructor_term) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_for(verdict_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, Verdict, _),
    call(Verdict).
test(an_input_problem_answer_is_a_constructor_term) :-
    breach_notification_verdict([attribute(party_role, unsure)], 10, Verdict, _),
    call(Verdict).
test(the_constructors_accept_their_terms) :-
    no_notification_required(cite(je_dp_law_2018_art_20_p_1)),
    notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)),
    communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8)),
    no_communication_required(cite(je_dp_law_2018_art_20_p_7)),
    public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c)),
    notification_requirement_not_met(reasons_for_delay),
    requirements_not_met([without_undue_delay]),
    information_to_follow_in_phases([mitigation_measures]),
    indeterminate([supervisory_authority_decision_on_communication]),
    open_textured(mitigation_measures_appropriate, cite(je_dp_law_2018_art_20_p_3_d)),
    inputs_relied_on([hours_elapsed - 80]),
    provenance(o4, [cite(je_dp_law_2018_art_20_p_7)]),
    input_problems([wrong_type(profile)]),
    wrong_type(profile),
    contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk]).

test(an_unknown_requirement_atom_is_refused, fail) :-
    notification_requirement_not_met(in_time).
test(an_empty_item_list_is_refused, fail) :-
    requirements_not_met([]).
test(a_reversed_contradictory_pair_is_refused, fail) :-
    contradictory_inputs([breach_likely_to_result_in_high_risk, breach_unlikely_to_result_in_risk]).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_yields_one_answer, deadline_in_time_at_72_hours, deadline_missed_brings_in_article_20_2, obligation_surfacing_lists_three_duties, what_if_baseline_without_reasons, what_if_reasons_were_given, what_if_the_notification_was_in_writing, what_if_the_breach_was_unlikely_to_result_in_risk, what_if_leaves_the_original_answer_unchanged, every_duty_term_of_a_final_list_is_a_constructor_term, a_referral_is_a_constructor_term, an_input_problem_answer_is_a_constructor_term, the_constructors_accept_their_terms]).
cp_test_fail_names([an_unknown_requirement_atom_is_refused, an_empty_item_list_is_refused, a_reversed_contradictory_pair_is_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
