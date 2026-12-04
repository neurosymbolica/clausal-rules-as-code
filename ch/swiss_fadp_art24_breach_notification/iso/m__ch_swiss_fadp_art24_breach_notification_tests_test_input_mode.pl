% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [swiss_fadp_art24_breach_notification_status/2, swiss_fadp_art24_breach_notification_status_values/1, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, compare_swiss_eu_authority_notification/5, breach_report_content_check/3, data_subject_information_content_check/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_kernel, [swiss_fadp_art24_breach_notification_input_problems/2]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_fixtures, [swiss_fadp_art24_breach_notification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(todo_baseline_subject, Profile),
    findall(Status, swiss_fadp_art24_breach_notification_status(Profile, Status), [BaselineStatus]),
    swiss_fadp_art24_breach_notification_status(Profile, BaselineStatus).
test(controller_required_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]).
test(controller_not_required_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]).
test(controller_indeterminate_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_absent_risk_unsure, Profile),
    swiss_controller_report_to_commissioner(Profile, indeterminate([breach_of_data_security]), []).
test(processor_required_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, Profile),
    swiss_processor_report_to_controller(Profile, report_to_controller_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]).
test(information_required_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(information_owed_without_exception, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]).
test(information_may_be_restricted_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(information_owed_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_may_be_restricted_deferred_or_omitted, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]).
test(information_not_required_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(information_neither_necessary_nor_requested, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]).
test(union_required_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_and_eu_both_required, Profile),
    eu_controller_notification_to_supervisory_authority(Profile, authority_notification_required, [cite(eu_reg_2016_679_art_33_1)]).
test(comparison_differs_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_not_required_eu_required, Profile),
    compare_swiss_eu_authority_notification(Profile, authority_notification_not_required, authority_notification_required, differs, [cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)]).
test(report_content_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(report_missing_nature_and_contact, Profile),
    breach_report_content_check(Profile, requirements_not_met([nature_of_breach, contact_person]), _).
test(information_content_bound) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_complete, Profile),
    data_subject_information_content_check(Profile, all_requirements_met, _).
test(an_unbound_profile_is_wrong_type) :-
    swiss_fadp_art24_breach_notification_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_wrong_type) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(breach_of_data_security, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_an_unbound_element_is_wrong_type) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(breach_of_data_security, true), _], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == GivenKey.
test(two_unbound_keys_are_two_unknown_keys) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(GivenKey, true), attribute(GivenKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == GivenKey.
test(a_number_key_is_unknown) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(an_unbound_value_is_wrong_type) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(breach_of_data_security, _)], Problems),
    Problems == [wrong_type(breach_of_data_security)].
test(a_duplicate_with_unequal_values_is_only_duplicate) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(breach_of_data_security, true), attribute(breach_of_data_security, maybe)], Problems),
    Problems == [duplicate_key(breach_of_data_security)].
test(problems_in_contract_order_then_unknown_keys) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(zebra, 1), attribute(personal_data_breach, maybe), attribute(breach_of_data_security, maybe)], Problems),
    Problems == [wrong_type(breach_of_data_security), wrong_type(personal_data_breach), unknown_key(zebra)].
test(an_unread_key_still_gives_an_input_problem) :-
    swiss_fadp_art24_breach_notification_profile_for(crisp_key_given_unsure, Profile),
    breach_report_content_check(Profile, input_problems([wrong_type(commissioner_requested_information_of_data_subject)]), []).
test(an_unbound_profile_gets_one_answer_from_a_query) :-
    findall(Result - Citations, swiss_processor_report_to_controller(_, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].

test(every_other_bound_status_is_rejected, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(todo_baseline_subject, Profile),
    findall(Status, swiss_fadp_art24_breach_notification_status(Profile, Status), [BaselineStatus]),
    swiss_fadp_art24_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    swiss_fadp_art24_breach_notification_status(Profile, Other).
test(controller_wrong_bound_verdict_is_rejected, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_not_required, _).

cp_test_names([status_holds_with_the_verdict_bound, controller_required_bound, controller_not_required_bound, controller_indeterminate_bound, processor_required_bound, information_required_bound, information_may_be_restricted_bound, information_not_required_bound, union_required_bound, comparison_differs_bound, report_content_bound, information_content_bound, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_list_with_an_unbound_element_is_wrong_type, an_unbound_key_is_named_as_given, two_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, a_number_key_is_unknown, an_unbound_value_is_wrong_type, a_duplicate_with_unequal_values_is_only_duplicate, problems_in_contract_order_then_unknown_keys, an_unread_key_still_gives_an_input_problem, an_unbound_profile_gets_one_answer_from_a_query]).
cp_test_fail_names([every_other_bound_status_is_rejected, controller_wrong_bound_verdict_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
