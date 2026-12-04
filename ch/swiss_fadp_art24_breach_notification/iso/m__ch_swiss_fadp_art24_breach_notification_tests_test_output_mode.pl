% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [decide_swiss_fadp_art24_breach_notification/2, swiss_fadp_art24_breach_notification_status/2, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, compare_swiss_eu_authority_notification/5, breach_report_content_check/3, data_subject_information_content_check/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_fixtures, [swiss_fadp_art24_breach_notification_profile_for/2]).

test(the_baseline_profile_yields_exactly_one_status) :-
    swiss_fadp_art24_breach_notification_profile_for(todo_baseline_subject, Profile),
    findall(Status, swiss_fadp_art24_breach_notification_status(Profile, Status), Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    swiss_fadp_art24_breach_notification_profile_for(todo_baseline_subject, Profile),
    decide_swiss_fadp_art24_breach_notification(Profile, swiss_fadp_art24_breach_notification_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(controller_answer_read_out_for_a_high_risk_breach) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    findall(Result - Citations, swiss_controller_report_to_commissioner(Profile, Result, Citations), Answers),
    Answers == [authority_notification_required - [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]].
test(controller_names_the_first_missing_key) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_absent_risk_unsure, Profile),
    findall(Result - Citations, swiss_controller_report_to_commissioner(Profile, Result, Citations), Answers),
    Answers == [indeterminate([breach_of_data_security]) - []].
test(controller_referral_read_out) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_risk_unsure, Profile),
    findall(Result - Citations, swiss_controller_report_to_commissioner(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, cite(ch_fadp_art_24_1)), [inputs_relied_on([breach_of_data_security - true, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights - unsure])]) - []].
test(processor_answers_read_out_per_route) :-
    findall(Subject - Result, (member(Subject, [low_risk_breach, no_breach, breach_absent_risk_unsure]), swiss_fadp_art24_breach_notification_profile_for(Subject, Profile), swiss_processor_report_to_controller(Profile, Result, _)), Answers),
    Answers == [low_risk_breach - report_to_controller_required, no_breach - report_to_controller_not_required, breach_absent_risk_unsure - indeterminate([breach_of_data_security])].
test(information_answers_read_out_per_route) :-
    findall(Subject - Result, (member(Subject, [information_owed_without_exception, information_owed_with_announcement, information_neither_necessary_nor_requested, commissioner_request_with_announcement, information_request_missing, high_risk_breach]), swiss_fadp_art24_breach_notification_profile_for(Subject, Profile), swiss_information_of_data_subject(Profile, Result, _)), Answers),
    Answers == [information_owed_without_exception - information_of_data_subject_required, information_owed_with_announcement - information_of_data_subject_may_be_restricted_deferred_or_omitted, information_neither_necessary_nor_requested - information_of_data_subject_not_required, commissioner_request_with_announcement - information_of_data_subject_may_be_restricted_deferred_or_omitted, information_request_missing - indeterminate([commissioner_requested_information_of_data_subject]), high_risk_breach - indeterminate([information_necessary_for_protection_of_data_subject])].
test(union_answers_read_out_per_route) :-
    findall(Subject - Result, (member(Subject, [swiss_and_eu_both_required, swiss_open_eu_not_required, high_risk_breach]), swiss_fadp_art24_breach_notification_profile_for(Subject, Profile), eu_controller_notification_to_supervisory_authority(Profile, Result, _)), Answers),
    Answers == [swiss_and_eu_both_required - authority_notification_required, swiss_open_eu_not_required - authority_notification_not_required, high_risk_breach - indeterminate([personal_data_breach])].
test(comparison_read_out_whole) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_not_required_eu_required, Profile),
    findall(answer(SwissResult, EuResult, Difference, ChangedBy), compare_swiss_eu_authority_notification(Profile, SwissResult, EuResult, Difference, ChangedBy), Answers),
    Answers == [answer(authority_notification_not_required, authority_notification_required, differs, [cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)])].
test(comparison_not_comparable_read_out) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_open_eu_not_required, Profile),
    findall(answer(SwissResult, EuResult, Difference, ChangedBy), compare_swiss_eu_authority_notification(Profile, SwissResult, EuResult, Difference, ChangedBy), Answers),
    Answers == [answer(indeterminate([breach_of_data_security]), authority_notification_not_required, not_comparable, [])].
test(report_content_answers_read_out) :-
    findall(Subject - Result, (member(Subject, [report_complete, report_missing_contact, report_missing_nature_and_contact, report_absent_beats_unsure]), swiss_fadp_art24_breach_notification_profile_for(Subject, Profile), breach_report_content_check(Profile, Result, _)), Answers),
    Answers == [report_complete - all_requirements_met, report_missing_contact - requirements_not_met([contact_person]), report_missing_nature_and_contact - requirements_not_met([nature_of_breach, contact_person]), report_absent_beats_unsure - indeterminate([report_states_nature_of_breach])].
test(report_content_citations_read_out) :-
    swiss_fadp_art24_breach_notification_profile_for(report_missing_contact, Profile),
    findall(Citations, breach_report_content_check(Profile, _, Citations), Answers),
    Answers == [[cite(ch_fadp_art_24_2), cite(ch_fadp_ord_art_15_1), cite(ch_fadp_ord_art_15_1_a), cite(ch_fadp_ord_art_15_1_b), cite(ch_fadp_ord_art_15_1_c), cite(ch_fadp_ord_art_15_1_d), cite(ch_fadp_ord_art_15_1_e), cite(ch_fadp_ord_art_15_1_f), cite(ch_fadp_ord_art_15_1_g)]].
test(information_content_referral_read_out) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_language_unsure, Profile),
    findall(Result - Citations, data_subject_information_content_check(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(data_subject_information_in_simple_and_understandable_language, cite(ch_fadp_ord_art_15_3)), [inputs_relied_on([data_subject_information_states_nature_of_breach - true, data_subject_information_states_consequences_including_risks - true, data_subject_information_states_measures_taken_or_planned - true, data_subject_information_states_contact_person - true, data_subject_information_in_simple_and_understandable_language - unsure])]) - []].
test(information_content_missing_language_read_out) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_language_missing, Profile),
    findall(Result - Citations, data_subject_information_content_check(Profile, Result, Citations), Answers),
    Answers == [requirements_not_met([simple_and_understandable_language]) - [cite(ch_fadp_ord_art_15_1_a), cite(ch_fadp_ord_art_15_1_e), cite(ch_fadp_ord_art_15_1_f), cite(ch_fadp_ord_art_15_1_g), cite(ch_fadp_ord_art_15_3)]].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, controller_answer_read_out_for_a_high_risk_breach, controller_names_the_first_missing_key, controller_referral_read_out, processor_answers_read_out_per_route, information_answers_read_out_per_route, union_answers_read_out_per_route, comparison_read_out_whole, comparison_not_comparable_read_out, report_content_answers_read_out, report_content_citations_read_out, information_content_referral_read_out, information_content_missing_language_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
