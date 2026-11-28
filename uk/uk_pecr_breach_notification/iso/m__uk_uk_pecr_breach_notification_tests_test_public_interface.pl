% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2, uk_pecr_breach_notification_assess/2]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).

verdict_of(Subject, Verdict, Cites) :-
    uk_pecr_breach_notification_assess(Subject, uk_pecr_breach_notification_verdict(Verdict, Cites)).

status_of(Subject, Result, Citations) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, _)),
    personal_data_breach_notification_status(Profile, Result, Citations).

authority_content_of(Subject, Result, Citations) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, _)),
    authority_notification_content_check(Profile, Result, Citations).

subscriber_content_of(Subject, Result, Citations) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, _)),
    subscriber_or_user_notification_check(Profile, Result, Citations).

one_verdict(Subject) :-
    findall(Result, uk_pecr_breach_notification_assess(Subject, Result), Results),
    length(Results, 1).

non_empty_checklist(Subject) :-
    uk_pecr_breach_notification_profile_for(Subject, Case),
    uk_pecr_breach_notification_checklist(Case, [_FirstItem|_OtherItems]).

resolvable(Subject) :-
    uk_pecr_breach_notification_profile_for(Subject, Case),
    uk_pecr_breach_notification_decision_resolvable(Case).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    length(Subjects, 19),
    maplist(one_verdict, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    maplist(non_empty_checklist, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    maplist(resolvable, Subjects).
test(a_final_verdict_is_in_the_status_values) :-
    verdict_of(late_with_unjustified_reasons, Verdict, _),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Verdict, StatusValues).
test(checklist_and_resolvable_hold_on_the_baseline_fixture) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, Case),
    uk_pecr_breach_notification_checklist(Case, [_FirstItem|_OtherItems]),
    uk_pecr_breach_notification_decision_resolvable(Case).
test(the_public_interface_resolves_on_the_baseline_fixture) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, Case),
    decide_uk_pecr_breach_notification(Case, uk_pecr_breach_notification_verdict(Verdict, Cites)),
    Verdict == eligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(not_a_provider_is_ineligible) :-
    verdict_of(not_a_provider, Verdict, Cites),
    Verdict == ineligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(provider_with_no_breach_is_ineligible) :-
    verdict_of(provider_with_no_breach, Verdict, Cites),
    Verdict == ineligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(a_confirmed_breach_in_time_is_eligible) :-
    verdict_of(breach_confirmed_at_10_hours, Verdict, Cites),
    Verdict == eligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(exactly_72_hours_is_eligible) :-
    verdict_of(in_time_at_72_hours, Verdict, Cites),
    Verdict == eligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(in_time_but_unduly_delayed) :-
    verdict_of(in_time_unduly_delayed, Verdict, Cites),
    Verdict == notification_requirement_not_met(without_undue_delay),
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(seventy_three_hours_without_reasons) :-
    verdict_of(late_at_73_hours_without_reasons, Verdict, Cites),
    Verdict == notification_requirement_not_met(reasons_for_delay),
    Cites == [cite(uk_si_2003_2426_reg_5a_3a)].
test(late_with_justified_reasons_is_eligible) :-
    verdict_of(late_with_justified_reasons, Verdict, Cites),
    Verdict == eligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(late_with_unjustified_reasons) :-
    verdict_of(late_with_unjustified_reasons, Verdict, Cites),
    Verdict == notification_requirement_not_met(within_72_hours_where_feasible),
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(not_a_provider_owes_nothing) :-
    status_of(not_a_provider, Result, Citations),
    Result == not_applicable,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(no_breach_owes_nothing) :-
    status_of(provider_with_no_breach, Result, _),
    Result == not_applicable.
test(a_commission_requirement_owes_both) :-
    status_of(commission_required_individual_notification, Result, Citations),
    Result == authority_and_individual_notification_due,
    Citations == [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)].
test(no_adverse_effect_owes_the_commission_only) :-
    status_of(no_adverse_effect_commission_only, Result, Citations),
    Result == authority_notification_due,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(an_unprotected_adverse_effect_owes_both) :-
    status_of(adverse_effect_without_protection, Result, _),
    Result == authority_and_individual_notification_due.
test(demonstrated_protection_owes_the_commission_only) :-
    status_of(adverse_effect_with_demonstrated_protection, Result, Citations),
    Result == authority_notification_due,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(the_commission_requirement_is_asked_first) :-
    status_of(in_time_at_72_hours, Result, Citations),
    Result == indeterminate([authority_required_individual_notification]),
    Citations == [].
test(a_full_notification_to_the_commission) :-
    authority_content_of(in_time_at_72_hours, Result, Citations),
    Result == all_requirements_met,
    Citations == [cite(uk_si_2003_2426_reg_5a_4)].
test(consequences_missing_from_the_commission_notification) :-
    authority_content_of(authority_notification_missing_consequences, Result, Citations),
    Result == requirements_not_met([consequences_of_breach]),
    Citations == [cite(uk_si_2003_2426_reg_5a_4)].
test(a_full_notification_to_the_subscriber) :-
    subscriber_content_of(in_time_at_72_hours, Result, Citations),
    Result == all_requirements_met,
    Citations == [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)].
test(contact_point_missing_from_the_subscriber_notification) :-
    subscriber_content_of(subscriber_notification_missing_contact_point, Result, _),
    Result == requirements_not_met([contact_point]).
test(a_content_gap_leaves_the_verdict_eligible) :-
    verdict_of(subscriber_notification_missing_contact_point, Verdict, _),
    Verdict == eligible.
test(the_contradictory_pair_is_refused) :-
    verdict_of(contradictory_reasons_pair, Verdict, Cites),
    Verdict == input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]),
    Cites == [].
test(the_contradictory_pair_is_refused_by_the_status_query) :-
    status_of(contradictory_reasons_pair, Result, Citations),
    Result == input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]),
    Citations == [].
test(a_duplicate_key_is_refused) :-
    verdict_of(duplicate_breach_key, Verdict, Cites),
    Verdict == input_problems([duplicate_key(personal_data_breach_occurred)]),
    Cites == [].
test(negative_hours_are_refused) :-
    verdict_of(negative_hours, Verdict, Cites),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Cites == [].
test(a_missing_provider_is_asked_for) :-
    verdict_of(missing_provider, Verdict, Cites),
    Verdict == indeterminate([breach_provider_of_public_electronic_communications_service]),
    Cites == [].
test(an_unsure_breach_is_referred) :-
    verdict_of(unsure_breach, Verdict, Cites),
    Verdict == needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), [inputs_relied_on([hours_elapsed - 10, breach_provider_of_public_electronic_communications_service - true, personal_data_breach_occurred - unsure, notification_made_without_undue_delay - true])]),
    Cites == [].
test(an_unknown_variable_key_is_named_as_given) :-
    uk_pecr_breach_notification_input_problems([attribute(Key, 1)], Problems),
    Problems == [unknown_key(Key)].
test(a_well_formed_fixture_has_no_problem) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    Problems == [].
test(a_non_list_profile_is_wrong_type) :-
    breach_notification_verdict(profile, 10, Verdict, Cites),
    Verdict == input_problems([wrong_type(profile)]),
    Cites == [].
test(the_provenance_constructor_builds_for_a_deciding_clause) :-
    Item = provenance(limb_within_seventy_two_hours, [cite(uk_si_2003_2426_reg_5a_2)]),
    Item = provenance(Clause, Citations),
    Clause == limb_within_seventy_two_hours,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(the_provenance_item_ends_a_referral_context) :-
    Context = [inputs_relied_on([hours_elapsed - 10, personal_data_breach_occurred - unsure]), provenance(limb_breach_definition, [cite(uk_si_2003_2426_reg_2_1)])],
    last(Context, Last),
    Last = provenance(Clause, Citations),
    Clause == limb_breach_definition,
    Citations == [cite(uk_si_2003_2426_reg_2_1)].
test(the_status_facade_gives_the_verdict) :-
    uk_pecr_breach_notification_profile_for(late_with_justified_reasons, Case),
    uk_pecr_breach_notification_status(Case, Status),
    Status == eligible.
test(the_decide_facade_gives_one_term) :-
    uk_pecr_breach_notification_profile_for(not_a_provider, Case),
    findall(Result, decide_uk_pecr_breach_notification(Case, Result), Results),
    Results == [uk_pecr_breach_notification_verdict(ineligible, [cite(uk_si_2003_2426_reg_5a_2)])].
test(the_checklist_carries_each_cited_answer) :-
    uk_pecr_breach_notification_profile_for(commission_required_individual_notification, Case),
    uk_pecr_breach_notification_checklist(Case, Items),
    length(Items, 4),
    member(item(notifications_due, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]), Items),
    member(item(notification_to_commission, eligible, [cite(uk_si_2003_2426_reg_5a_2)]), Items).

test(not_a_provider_is_not_eligible, fail) :-
    verdict_of(not_a_provider, eligible, _).
test(a_confirmed_breach_in_time_is_not_ineligible, fail) :-
    verdict_of(breach_confirmed_at_10_hours, ineligible, _).
test(in_time_but_unduly_delayed_is_not_eligible, fail) :-
    verdict_of(in_time_unduly_delayed, eligible, _).
test(seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    verdict_of(late_at_73_hours_without_reasons, eligible, _).
test(late_with_unjustified_reasons_is_not_eligible, fail) :-
    verdict_of(late_with_unjustified_reasons, eligible, _).
test(no_adverse_effect_does_not_owe_both, fail) :-
    status_of(no_adverse_effect_commission_only, authority_and_individual_notification_due, _).
test(demonstrated_protection_does_not_owe_both, fail) :-
    status_of(adverse_effect_with_demonstrated_protection, authority_and_individual_notification_due, _).
test(consequences_missing_is_not_all_met, fail) :-
    authority_content_of(authority_notification_missing_consequences, all_requirements_met, _).
test(contact_point_missing_is_not_all_met, fail) :-
    subscriber_content_of(subscriber_notification_missing_contact_point, all_requirements_met, _).
test(an_unsure_breach_is_not_eligible, fail) :-
    verdict_of(unsure_breach, eligible, _).

cp_test_names([every_subject_has_exactly_one_verdict, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, a_final_verdict_is_in_the_status_values, checklist_and_resolvable_hold_on_the_baseline_fixture, the_public_interface_resolves_on_the_baseline_fixture, not_a_provider_is_ineligible, provider_with_no_breach_is_ineligible, a_confirmed_breach_in_time_is_eligible, exactly_72_hours_is_eligible, in_time_but_unduly_delayed, seventy_three_hours_without_reasons, late_with_justified_reasons_is_eligible, late_with_unjustified_reasons, not_a_provider_owes_nothing, no_breach_owes_nothing, a_commission_requirement_owes_both, no_adverse_effect_owes_the_commission_only, an_unprotected_adverse_effect_owes_both, demonstrated_protection_owes_the_commission_only, the_commission_requirement_is_asked_first, a_full_notification_to_the_commission, consequences_missing_from_the_commission_notification, a_full_notification_to_the_subscriber, contact_point_missing_from_the_subscriber_notification, a_content_gap_leaves_the_verdict_eligible, the_contradictory_pair_is_refused, the_contradictory_pair_is_refused_by_the_status_query, a_duplicate_key_is_refused, negative_hours_are_refused, a_missing_provider_is_asked_for, an_unsure_breach_is_referred, an_unknown_variable_key_is_named_as_given, a_well_formed_fixture_has_no_problem, a_non_list_profile_is_wrong_type, the_provenance_constructor_builds_for_a_deciding_clause, the_provenance_item_ends_a_referral_context, the_status_facade_gives_the_verdict, the_decide_facade_gives_one_term, the_checklist_carries_each_cited_answer]).
cp_test_fail_names([not_a_provider_is_not_eligible, a_confirmed_breach_in_time_is_not_ineligible, in_time_but_unduly_delayed_is_not_eligible, seventy_three_hours_without_reasons_is_not_eligible, late_with_unjustified_reasons_is_not_eligible, no_adverse_effect_does_not_owe_both, demonstrated_protection_does_not_owe_both, consequences_missing_is_not_all_met, contact_point_missing_is_not_all_met, an_unsure_breach_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
