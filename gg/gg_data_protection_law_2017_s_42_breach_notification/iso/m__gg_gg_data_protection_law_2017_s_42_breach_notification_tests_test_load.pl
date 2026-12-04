% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_citations, [citation/2, citation_vocabulary/1, implements/1]).

test(the_kernel_input_check_accepts_an_empty_profile) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([], []).
test(the_kernel_input_check_accepts_a_well_formed_profile) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(personal_data_breach_occurred, true), attribute(party_role, controller), attribute(hours_from_awareness_to_notification, 72)], []).
test(the_kernel_input_check_names_a_wrong_role) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, banana)], [wrong_type(party_role)]).
test(the_kernel_input_check_names_an_unknown_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_kernel_input_check_refuses_a_non_list_profile) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(banana, [wrong_type(profile)]).
test(the_kernel_input_check_has_exactly_one_answer) :-
    findall(Problems, gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, processor)], Problems), Answers),
    Answers == [[]].
test(the_verdict_term_carries_result_and_citations) :-
    Verdict = gg_data_protection_law_2017_s_42_breach_notification_verdict(duties_due([processor_notifies_controller]), [cite(gg_dp_law_2017_s_42_p_1)]),
    Verdict = gg_data_protection_law_2017_s_42_breach_notification_verdict(Result, Citations),
    Result = duties_due(Duties),
    Duties == [processor_notifies_controller],
    Citations == [cite(gg_dp_law_2017_s_42_p_1)].
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on([PairKey - PairValue])]),
    Key == personal_data_breach_occurred,
    Citation == gg_dp_law_2017_s_111_p_1_def_personaldatabreach,
    PairKey == personal_data_breach_occurred,
    PairValue == unsure.
test(the_period_end_term_destructures) :-
    PeriodEnd = period_end(date(2026, 12, 4), 11),
    PeriodEnd = period_end(date(Year, Month, Day), EndHour),
    Year == 2026,
    Month == 12,
    Day == 4,
    EndHour == 11.
test(the_other_reading_label_destructures) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(Label),
    Label == start_of_hour.
test(the_notice_terms_destructure) :-
    Met = notice_requirements_met(within_72_hours),
    Met = notice_requirements_met(How),
    How == within_72_hours,
    NotMet = notice_requirements_not_met([not_in_writing, later_than_72_hours_although_practicable]),
    NotMet = notice_requirements_not_met(Failures),
    Failures == [not_in_writing, later_than_72_hours_although_practicable],
    Missing = missing_item(item_e_reasons_for_delay),
    Missing = missing_item(Item),
    Item == item_e_reasons_for_delay.
test(the_status_terms_destructure) :-
    Missing = indeterminate([party_role]),
    Missing = indeterminate([Key]),
    Key == party_role,
    Refused = input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]),
    Refused = input_problems(Problems),
    Problems == [wrong_type(awareness_date), wrong_type(awareness_hour)].
test(the_final_atoms_are_distinct) :-
    dif(none_required, not_a_personal_data_breach),
    dif(none_required, complete),
    dif(complete, not_a_personal_data_breach).
test(the_duty_atoms_are_distinct) :-
    Duties = [processor_notifies_controller, controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject, controller_publishes_notice_or_equivalent_step],
    sort(Duties, Sorted),
    length(Sorted, 5).
test(the_failure_atoms_are_distinct) :-
    Failures = [not_in_writing, not_as_soon_as_practicable, later_than_72_hours_although_practicable],
    sort(Failures, Sorted),
    length(Sorted, 3).
test(the_how_atoms_are_distinct) :-
    dif(within_72_hours, later_than_72_hours_not_practicable).
test(the_item_atoms_are_distinct) :-
    Items = [item_a_nature_of_breach, item_b_contact_point, item_c_likely_consequences, item_d_measures_taken_or_proposed, item_e_reasons_for_delay],
    sort(Items, Sorted),
    length(Sorted, 5).
test(the_facade_status_atoms_are_distinct) :-
    Statuses = [notification_duties_arise, no_notification_duty, not_a_personal_data_breach, facts_missing, referred_to_lawyer, input_rejected],
    sort(Statuses, Sorted),
    length(Sorted, 6).
test(the_role_atoms_are_distinct) :-
    dif(controller, processor).
test(a_duty_atom_is_itself) :-
    controller_notifies_authority == controller_notifies_authority.
test(the_72_hour_citation_is_recorded) :-
    citation(gg_dp_law_2017_s_42_p_2_b, _Record).
test(the_counting_reading_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_a, _Record).
test(a_recorded_key_is_implemented) :-
    implements(gg_dp_law_2017_s_43_p_5).
test(every_vocabulary_key_resolves) :-
    citation_vocabulary(Keys),
    maplist(implements, Keys).
test(the_vocabulary_holds_the_breach_definition) :-
    citation_vocabulary(Keys),
    memberchk(gg_dp_law_2017_s_111_p_1_def_personaldatabreach, Keys).

test(the_kernel_input_check_does_not_accept_a_wrong_role, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, banana)], []).
test(a_duty_atom_is_not_another, fail) :-
    controller_notifies_authority == controller_keeps_written_record.
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(gg_todo_primary_source).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(gg_todo_primary_source, _Record).

cp_test_names([the_kernel_input_check_accepts_an_empty_profile, the_kernel_input_check_accepts_a_well_formed_profile, the_kernel_input_check_names_a_wrong_role, the_kernel_input_check_names_an_unknown_key, the_kernel_input_check_refuses_a_non_list_profile, the_kernel_input_check_has_exactly_one_answer, the_verdict_term_carries_result_and_citations, the_referral_term_destructures, the_period_end_term_destructures, the_other_reading_label_destructures, the_notice_terms_destructure, the_status_terms_destructure, the_final_atoms_are_distinct, the_duty_atoms_are_distinct, the_failure_atoms_are_distinct, the_how_atoms_are_distinct, the_item_atoms_are_distinct, the_facade_status_atoms_are_distinct, the_role_atoms_are_distinct, a_duty_atom_is_itself, the_72_hour_citation_is_recorded, the_counting_reading_citation_is_recorded, a_recorded_key_is_implemented, every_vocabulary_key_resolves, the_vocabulary_holds_the_breach_definition]).
cp_test_fail_names([the_kernel_input_check_does_not_accept_a_wrong_role, a_duty_atom_is_not_another, an_unrecorded_key_is_not_implemented, the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
