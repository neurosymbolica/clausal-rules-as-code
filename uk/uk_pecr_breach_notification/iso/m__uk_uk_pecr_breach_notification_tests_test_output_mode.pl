% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2]).

verdict_solutions(Subject, Solutions) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, HoursElapsed)),
    findall(Verdict - Cites, breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites), Solutions).

status_solutions(Subject, Solutions) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, _)),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Solutions).

test(exactly_72_hours_is_eligible_once) :-
    verdict_solutions(in_time_at_72_hours, Solutions),
    Solutions == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(seventy_three_hours_without_reasons_once) :-
    verdict_solutions(late_at_73_hours_without_reasons, Solutions),
    Solutions == [notification_requirement_not_met(reasons_for_delay) - [cite(uk_si_2003_2426_reg_5a_3a)]].
test(undue_delay_inside_72_hours_once) :-
    verdict_solutions(in_time_unduly_delayed, Solutions),
    Solutions == [notification_requirement_not_met(without_undue_delay) - [cite(uk_si_2003_2426_reg_5a_2)]].
test(justified_reasons_after_72_hours_once) :-
    verdict_solutions(late_with_justified_reasons, Solutions),
    Solutions == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(unjustified_reasons_after_72_hours_once) :-
    verdict_solutions(late_with_unjustified_reasons, Solutions),
    Solutions == [notification_requirement_not_met(within_72_hours_where_feasible) - [cite(uk_si_2003_2426_reg_5a_2)]].
test(not_a_provider_is_ineligible_once) :-
    verdict_solutions(not_a_provider, Solutions),
    Solutions == [ineligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(no_breach_is_ineligible_once) :-
    verdict_solutions(provider_with_no_breach, Solutions),
    Solutions == [ineligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(an_empty_profile_asks_for_the_provider_once) :-
    verdict_solutions(missing_provider, Solutions),
    Solutions == [indeterminate([breach_provider_of_public_electronic_communications_service]) - []].
test(an_unsure_breach_is_referred_once) :-
    verdict_solutions(unsure_breach, Solutions),
    Solutions == [needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), [inputs_relied_on([hours_elapsed - 10, breach_provider_of_public_electronic_communications_service - true, personal_data_breach_occurred - unsure, notification_made_without_undue_delay - true])]) - []].
test(the_contradictory_pair_is_refused_once) :-
    verdict_solutions(contradictory_reasons_pair, Solutions),
    Solutions == [input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]) - []].
test(negative_hours_are_refused_once) :-
    verdict_solutions(negative_hours, Solutions),
    Solutions == [input_problems([wrong_type(hours_elapsed)]) - []].
test(the_commission_required_notification_once) :-
    status_solutions(commission_required_individual_notification, Solutions),
    Solutions == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(no_adverse_effect_is_the_commission_only_once) :-
    status_solutions(no_adverse_effect_commission_only, Solutions),
    Solutions == [authority_notification_due - [cite(uk_si_2003_2426_reg_5a_2)]].
test(adverse_effect_without_protection_once) :-
    status_solutions(adverse_effect_without_protection, Solutions),
    Solutions == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(adverse_effect_with_protection_once) :-
    status_solutions(adverse_effect_with_demonstrated_protection, Solutions),
    Solutions == [authority_notification_due - [cite(uk_si_2003_2426_reg_5a_2)]].
test(not_a_provider_is_not_applicable_once) :-
    status_solutions(not_a_provider, Solutions),
    Solutions == [not_applicable - [cite(uk_si_2003_2426_reg_5a_2)]].
test(the_requirement_is_asked_first_once) :-
    status_solutions(breach_confirmed_at_10_hours, Solutions),
    Solutions == [indeterminate([authority_required_individual_notification]) - []].
test(the_content_checks_of_a_full_case_once) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    findall(Result - Citations, authority_notification_content_check(Profile, Result, Citations), AuthoritySolutions),
    AuthoritySolutions == [all_requirements_met - [cite(uk_si_2003_2426_reg_5a_4)]],
    findall(Result - Citations, subscriber_or_user_notification_check(Profile, Result, Citations), SubscriberSolutions),
    SubscriberSolutions == [all_requirements_met - [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]].
test(all_gaps_are_listed_in_limb_order) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_describes_consequences_of_breach, false), attribute(notification_describes_measures_taken_or_proposed, false)], Result, _), Results),
    Results == [requirements_not_met([nature_of_breach, consequences_of_breach, measures_taken_or_proposed])].
test(all_subscriber_gaps_are_listed_in_limb_order) :-
    findall(Result, subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_of_breach, false), attribute(communication_gives_contact_point, false), attribute(communication_recommends_mitigation_measures, false)], Result, _), Results),
    Results == [requirements_not_met([without_undue_delay, nature_of_breach, contact_point, mitigation_measures_recommendations])].
test(every_subject_yields_exactly_one_facade_status) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    findall(Subject, single_status_subject(Subject), SingleSubjects),
    SingleSubjects == Subjects.
test(the_verdict_carries_a_citation) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, CaseTerm),
    decide_uk_pecr_breach_notification(CaseTerm, uk_pecr_breach_notification_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_checklist_of_a_full_case) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, CaseTerm),
    findall(Checklist, uk_pecr_breach_notification_checklist(CaseTerm, Checklist), Checklists),
    Checklists == [[item(notifications_due, indeterminate([authority_required_individual_notification]), []), item(notification_to_commission, eligible, [cite(uk_si_2003_2426_reg_5a_2)]), item(content_of_notification_to_commission, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_4)]), item(notification_to_subscriber_or_user, all_requirements_met, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)])]].

single_status_subject(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, CaseTerm),
    findall(Status, uk_pecr_breach_notification_status(CaseTerm, Status), [_]).

cp_test_names([exactly_72_hours_is_eligible_once, seventy_three_hours_without_reasons_once, undue_delay_inside_72_hours_once, justified_reasons_after_72_hours_once, unjustified_reasons_after_72_hours_once, not_a_provider_is_ineligible_once, no_breach_is_ineligible_once, an_empty_profile_asks_for_the_provider_once, an_unsure_breach_is_referred_once, the_contradictory_pair_is_refused_once, negative_hours_are_refused_once, the_commission_required_notification_once, no_adverse_effect_is_the_commission_only_once, adverse_effect_without_protection_once, adverse_effect_with_protection_once, not_a_provider_is_not_applicable_once, the_requirement_is_asked_first_once, the_content_checks_of_a_full_case_once, all_gaps_are_listed_in_limb_order, all_subscriber_gaps_are_listed_in_limb_order, every_subject_yields_exactly_one_facade_status, the_verdict_carries_a_citation, the_checklist_of_a_full_case]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
