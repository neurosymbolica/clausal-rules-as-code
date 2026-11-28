% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3, uae_pdpl_breach_notification_status/2, uae_pdpl_breach_notification_status_values/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    uae_pdpl_breach_notification_status(Profile, notification_required).
test(bureau_notice_holds_bound_with_its_citation) :-
    uae_pdpl_breach_notification_profile_for(controller_bureau_only, Profile),
    pdpl_breach_notifications_due(Profile, notices_due([controller_notifies_bureau]), [cite(uae_pdpl_art_9_1)]).
test(both_notices_hold_bound_in_the_fixed_order) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    pdpl_breach_notifications_due(Profile, notices_due([controller_notifies_bureau, controller_notifies_data_subject]), _Citations).
test(processor_notice_holds_bound) :-
    uae_pdpl_breach_notification_profile_for(processor_breach, Profile),
    pdpl_breach_notifications_due(Profile, notices_due([processor_notifies_controller]), [cite(uae_pdpl_art_9_3)]).
test(complete_notice_holds_bound) :-
    uae_pdpl_breach_notification_profile_for(notice_complete, Profile),
    pdpl_breach_notice_content(Profile, complete, _Citations).
test(missing_item_a_holds_bound_with_its_citations) :-
    uae_pdpl_breach_notification_profile_for(notice_missing_item_a, Profile),
    pdpl_breach_notice_content(Profile, missing_item(item_a_nature_of_breach), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a)]).
test(unbound_profile_is_wrong_type_once) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems(_, Problems), AllProblems),
    AllProblems == [[wrong_type(profile)]].
test(partial_list_is_wrong_type_once) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(actor_role, controller)|_], Problems), AllProblems),
    AllProblems == [[wrong_type(profile)]].
test(non_attribute_element_is_wrong_type_alone) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems([attribute(colour, blue), colour], Problems), AllProblems),
    AllProblems == [[wrong_type(profile)]].
test(atom_profile_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems(profile, [wrong_type(profile)]).
test(unbound_element_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems([_], [wrong_type(profile)]).
test(number_key_is_an_unknown_key) :-
    uae_pdpl_breach_notification_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(unbound_key_is_named_as_given) :-
    uae_pdpl_breach_notification_input_problems([attribute(Key, true)], Problems),
    Problems == [unknown_key(Key)].
test(two_distinct_unbound_keys_are_two_keys) :-
    uae_pdpl_breach_notification_input_problems([attribute(FirstKey, alpha), attribute(SecondKey, beta)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(same_unbound_key_twice_is_one_key) :-
    uae_pdpl_breach_notification_input_problems([attribute(Key, alpha), attribute(Key, beta)], Problems),
    Problems == [unknown_key(Key)].
test(unbound_value_of_a_contract_key_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems([attribute(actor_role, _)], Problems),
    Problems == [wrong_type(actor_role)].
test(unknown_key_value_is_never_checked) :-
    uae_pdpl_breach_notification_input_problems([attribute(colour, _)], Problems),
    Problems == [unknown_key(colour)].
test(repeated_unknown_key_is_named_once) :-
    uae_pdpl_breach_notification_input_problems([attribute(colour, blue), attribute(colour, blue)], [unknown_key(colour)]).
test(duplicate_equal_values_are_a_duplicate_key) :-
    uae_pdpl_breach_notification_input_problems([attribute(actor_role, controller), attribute(actor_role, controller)], [duplicate_key(actor_role)]).
test(unsure_boolean_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems([attribute(actor_aware_of_breach, unsure)], [wrong_type(actor_aware_of_breach)]).
test(unsure_judgement_is_well_formed) :-
    uae_pdpl_breach_notification_input_problems([attribute(breach_or_violation_of_personal_data, unsure)], []).
test(problems_come_in_contract_order_then_unknown_keys) :-
    uae_pdpl_breach_notification_profile_for(duplicate_and_unknown_keys, Profile),
    uae_pdpl_breach_notification_input_problems(Profile, Problems),
    Problems == [wrong_type(actor_aware_of_breach), duplicate_key(actor_role), unknown_key(colour)].
test(content_query_answers_input_problems_first) :-
    uae_pdpl_breach_notification_profile_for(duplicate_and_unknown_keys, Profile),
    pdpl_breach_notice_content(Profile, input_problems([wrong_type(actor_aware_of_breach), duplicate_key(actor_role), unknown_key(colour)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    findall(Status, uae_pdpl_breach_notification_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_breach_notification_status(Profile, Other).
test(bureau_notice_with_the_wrong_citation_is_rejected, fail) :-
    uae_pdpl_breach_notification_profile_for(controller_bureau_only, Profile),
    pdpl_breach_notifications_due(Profile, notices_due([controller_notifies_bureau]), [cite(uae_pdpl_art_9_2)]).
test(both_notices_in_the_reversed_order_are_rejected, fail) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    pdpl_breach_notifications_due(Profile, notices_due([controller_notifies_data_subject, controller_notifies_bureau]), _Citations).
test(missing_item_a_is_not_complete, fail) :-
    uae_pdpl_breach_notification_profile_for(notice_missing_item_a, Profile),
    pdpl_breach_notice_content(Profile, complete, _Citations).

cp_test_names([status_holds_with_the_verdict_bound, bureau_notice_holds_bound_with_its_citation, both_notices_hold_bound_in_the_fixed_order, processor_notice_holds_bound, complete_notice_holds_bound, missing_item_a_holds_bound_with_its_citations, unbound_profile_is_wrong_type_once, partial_list_is_wrong_type_once, non_attribute_element_is_wrong_type_alone, atom_profile_is_wrong_type, unbound_element_is_wrong_type, number_key_is_an_unknown_key, unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, same_unbound_key_twice_is_one_key, unbound_value_of_a_contract_key_is_wrong_type, unknown_key_value_is_never_checked, repeated_unknown_key_is_named_once, duplicate_equal_values_are_a_duplicate_key, unsure_boolean_is_wrong_type, unsure_judgement_is_well_formed, problems_come_in_contract_order_then_unknown_keys, content_query_answers_input_problems_first]).
cp_test_fail_names([every_other_bound_status_is_rejected, bureau_notice_with_the_wrong_citation_is_rejected, both_notices_in_the_reversed_order_are_rejected, missing_item_a_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
