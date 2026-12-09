% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_citations, [citation/2, implements/1]).

test(the_kernel_input_check_loads) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(hours_from_awareness_to_notification, 72)], []).
test(the_input_check_has_exactly_one_answer) :-
    findall(Problems, gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, unsure), attribute(other, 1)], Problems), Answers),
    Answers == [[wrong_type(party_role), unknown_key(other)]].
test(a_non_list_profile_is_wrong_type_profile) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(profile, [wrong_type(profile)]).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = gg_data_protection_law_2017_s_42_breach_notification_verdict(required, [cite(gg_dp_law_2017_s_42_p_2)]),
    Verdict = gg_data_protection_law_2017_s_42_breach_notification_verdict(Status, Citations),
    Status == required,
    Citations == [cite(gg_dp_law_2017_s_42_p_2)].
test(the_duties_due_term_destructures) :-
    Result = duties_due([controller_notifies_authority, controller_keeps_written_record]),
    Result = duties_due(Duties),
    Duties == [controller_notifies_authority, controller_keeps_written_record].
test(the_notice_requirements_terms_destructure) :-
    Met = notice_requirements_met(within_72_hours),
    Met = notice_requirements_met(How),
    How == within_72_hours,
    NotMet = notice_requirements_not_met([not_in_writing, not_as_soon_as_practicable]),
    NotMet = notice_requirements_not_met(Failures),
    Failures == [not_in_writing, not_as_soon_as_practicable].
test(the_missing_item_term_destructures) :-
    Result = missing_item(item_e_reasons_for_delay),
    Result = missing_item(Item),
    Item == item_e_reasons_for_delay.
test(the_period_end_term_destructures) :-
    End = period_end(date(2026, 12, 4), 11),
    End = period_end(date(Year, Month, Day), EndHour),
    Year == 2026,
    Month == 12,
    Day == 4,
    EndHour == 11.
test(the_reading_term_destructures) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(Label),
    Label == start_of_hour.
test(the_referral_term_destructures) :-
    Status = needs_legal_review(open_textured(personal_data_breach, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on([PairKey - PairValue])]),
    Key == personal_data_breach,
    CitationKey == gg_dp_law_2017_s_111_p_1_def_personaldatabreach,
    PairKey == personal_data_breach,
    PairValue == unsure.
test(the_indeterminate_and_input_problems_terms_destructure) :-
    Missing = indeterminate([party_role]),
    Missing = indeterminate([MissingKey]),
    MissingKey == party_role,
    Problems = input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]),
    Problems = input_problems([First, Second]),
    First == wrong_type(awareness_date),
    Second == wrong_type(awareness_hour).
test(the_final_atoms_are_distinct) :-
    dif(none_required, not_a_personal_data_breach),
    dif(none_required, complete),
    dif(not_a_personal_data_breach, complete).
test(the_position_atoms_are_distinct) :-
    dif(within_72_hours, after_72_hours).
test(the_how_atoms_are_distinct) :-
    dif(within_72_hours, later_than_72_hours_not_practicable).
test(the_failure_atoms_are_distinct) :-
    dif(not_in_writing, not_as_soon_as_practicable),
    dif(not_in_writing, later_than_72_hours_although_practicable),
    dif(not_as_soon_as_practicable, later_than_72_hours_although_practicable).
test(the_duty_atoms_are_distinct) :-
    Duties = [processor_notifies_controller, controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject, controller_publishes_notice_or_equivalent_step],
    sort(Duties, Sorted),
    length(Sorted, Count),
    Count == 5.
test(the_item_atoms_are_distinct) :-
    Items = [item_a_nature_of_breach, item_b_contact_point, item_c_likely_consequences, item_d_measures_taken_or_proposed, item_e_reasons_for_delay],
    sort(Items, Sorted),
    length(Sorted, Count),
    Count == 5.
test(the_slice_status_atoms_are_distinct) :-
    Statuses = [required, not_required, not_a_personal_data_breach, indeterminate, needs_legal_review, input_problems],
    sort(Statuses, Sorted),
    length(Sorted, Count),
    Count == 6.
test(the_breach_definition_citation_is_recorded) :-
    citation(gg_dp_law_2017_s_111_p_1_def_personaldatabreach, Record),
    member(label - _, Record).
test(the_72_hour_citation_is_recorded) :-
    citation(gg_dp_law_2017_s_42_p_2_b, _).
test(the_published_notice_citation_is_implemented) :-
    implements(gg_dp_law_2017_s_43_p_5).

test(a_well_formed_profile_is_not_wrong_type_profile, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([], [wrong_type(profile)]).
test(an_unrecorded_citation_does_not_resolve, fail) :-
    citation(gg_todo_primary_source, _).

cp_test_names([the_kernel_input_check_loads, a_well_formed_profile_has_no_problem, the_input_check_has_exactly_one_answer, a_non_list_profile_is_wrong_type_profile, the_verdict_term_carries_status_and_citations, the_duties_due_term_destructures, the_notice_requirements_terms_destructure, the_missing_item_term_destructures, the_period_end_term_destructures, the_reading_term_destructures, the_referral_term_destructures, the_indeterminate_and_input_problems_terms_destructure, the_final_atoms_are_distinct, the_position_atoms_are_distinct, the_how_atoms_are_distinct, the_failure_atoms_are_distinct, the_duty_atoms_are_distinct, the_item_atoms_are_distinct, the_slice_status_atoms_are_distinct, the_breach_definition_citation_is_recorded, the_72_hour_citation_is_recorded, the_published_notice_citation_is_implemented]).
cp_test_fail_names([a_well_formed_profile_is_not_wrong_type_profile, an_unrecorded_citation_does_not_resolve]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
