% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_citations, [citation/2, implements/1]).

test(the_breach_definition_citation_is_recorded) :-
    citation(adgm_dpr_2021_s_62_1_def_personaldatabreach, _Record).
test(the_scope_citations_are_recorded) :-
    citation(adgm_dpr_2021_s_2_1, _MaterialRecord),
    citation(adgm_dpr_2021_s_2_2, _ExclusionRecord),
    citation(adgm_dpr_2021_s_2_2_a, _HouseholdRecord),
    citation(adgm_dpr_2021_s_2_2_b, _CriminalRecord),
    citation(adgm_dpr_2021_s_3_1, _TerritorialRecord).
test(the_content_citations_are_recorded) :-
    citation(adgm_dpr_2021_s_32_3, _ContentRecord),
    citation(adgm_dpr_2021_s_32_3_a, _ItemARecord),
    citation(adgm_dpr_2021_s_32_3_b, _ItemBRecord),
    citation(adgm_dpr_2021_s_32_3_c, _ItemCRecord),
    citation(adgm_dpr_2021_s_32_3_d, _ItemDRecord),
    citation(adgm_dpr_2021_s_32_4, _PhasesRecord).
test(the_data_subject_citations_are_recorded) :-
    citation(adgm_dpr_2021_s_33_1, _CommunicationRecord),
    citation(adgm_dpr_2021_s_33_3, _ExceptionRecord),
    citation(adgm_dpr_2021_s_33_3_a, _ProtectionRecord),
    citation(adgm_dpr_2021_s_33_3_b, _SubsequentRecord),
    citation(adgm_dpr_2021_s_33_3_c, _EffortRecord).
test(a_recorded_key_is_implemented) :-
    implements(adgm_dpr_2021_s_32_5).
test(an_empty_profile_has_no_problem) :-
    adgm_dpr_breach_notification_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    adgm_dpr_breach_notification_input_problems([attribute(processing_within_material_scope, true), attribute(actor_role, controller), attribute(hours_from_awareness_to_notification, 72)], Problems),
    Problems == [].
test(a_non_list_profile_is_wrong_type) :-
    adgm_dpr_breach_notification_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, adgm_dpr_breach_notification_input_problems([attribute(colour, blue)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(an_unsure_boolean_key_is_wrong_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(notification_describes_measures, unsure)], Problems),
    Problems == [wrong_type(notification_describes_measures)].
test(the_duties_term_carries_its_list) :-
    Result = duties_due([controller_notifies_commissioner, controller_documents_breach]),
    Result = duties_due(Duties),
    Duties == [controller_notifies_commissioner, controller_documents_breach].
test(the_timing_terms_carry_their_arguments) :-
    Met = timing_met(within_72_hours),
    Met = timing_met(How),
    How == within_72_hours,
    NotMet = timing_not_met([undue_delay, no_reasons_for_delay]),
    NotMet = timing_not_met(Failures),
    Failures == [undue_delay, no_reasons_for_delay].
test(the_missing_item_term_carries_its_item) :-
    Result = missing_item(item_b_contact_point),
    Result = missing_item(Item),
    Item == item_b_contact_point.
test(the_period_end_term_carries_day_and_hour) :-
    Result = period_end(Day, 11),
    Result = period_end(Day, EndHour),
    EndHour == 11.
test(the_other_reading_label_carries_its_atom) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(Basis),
    Basis == start_of_hour.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(adgm_dpr_2021_s_32_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on([PairKey - PairValue])]),
    Key == breach_unlikely_to_result_in_risk,
    Citation == adgm_dpr_2021_s_32_1,
    PairKey == breach_unlikely_to_result_in_risk,
    PairValue == unsure,
    citation(Citation, _Record).
test(the_not_governed_here_term_destructures) :-
    Result = needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_3_1)]), [inputs_relied_on([processing_in_context_of_adgm_establishment - false])]),
    Result = needs_legal_review(not_governed_here([cite(Citation)]), [inputs_relied_on([Key - Value])]),
    Citation == adgm_dpr_2021_s_3_1,
    Key == processing_in_context_of_adgm_establishment,
    Value == false.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([actor_role]),
    Result = indeterminate([Key]),
    Key == actor_role.
test(the_input_problems_term_carries_its_list) :-
    Result = input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(awareness_date), wrong_type(awareness_hour)].
test(the_final_atoms_are_distinct) :-
    dif(none_required, complete),
    dif(within_72_hours, later_than_72_hours_with_reasons),
    dif(undue_delay, later_than_72_hours_although_feasible),
    dif(later_than_72_hours_although_feasible, no_reasons_for_delay),
    dif(undue_delay, no_reasons_for_delay).
test(the_duty_atoms_are_distinct) :-
    Duties = [processor_notifies_controller, controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject, public_communication_instead],
    sort(Duties, Sorted),
    length(Sorted, 5).
test(the_item_atoms_are_distinct) :-
    Items = [item_a_nature_of_breach, item_b_contact_point, item_c_likely_consequences, item_d_measures_taken_or_proposed],
    sort(Items, Sorted),
    length(Sorted, 4).
test(the_role_atoms_are_distinct) :-
    dif(controller, processor).
test(the_status_compounds_are_distinct) :-
    dif(indeterminate([actor_role]), input_problems([wrong_type(actor_role)])),
    dif(timing_met(within_72_hours), timing_not_met([undue_delay])).
test(a_met_timing_is_a_met_timing) :-
    timing_met(within_72_hours) = timing_met(_).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(adgm_dpr_2021_s_32_6).
test(an_unrecorded_key_has_no_record, fail) :-
    citation(adgm_dpr_2021_s_32_6, _Record).
test(an_unsure_boolean_key_is_not_well_formed, fail) :-
    adgm_dpr_breach_notification_input_problems([attribute(notification_describes_measures, unsure)], []).
test(a_met_timing_is_not_a_failed_timing, fail) :-
    timing_met(within_72_hours) = timing_not_met(_).

cp_test_names([the_breach_definition_citation_is_recorded, the_scope_citations_are_recorded, the_content_citations_are_recorded, the_data_subject_citations_are_recorded, a_recorded_key_is_implemented, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_non_list_profile_is_wrong_type, the_input_check_gives_exactly_one_answer, an_unsure_boolean_key_is_wrong_type, the_duties_term_carries_its_list, the_timing_terms_carry_their_arguments, the_missing_item_term_carries_its_item, the_period_end_term_carries_day_and_hour, the_other_reading_label_carries_its_atom, the_referral_term_destructures, the_not_governed_here_term_destructures, the_indeterminate_term_names_one_key, the_input_problems_term_carries_its_list, the_final_atoms_are_distinct, the_duty_atoms_are_distinct, the_item_atoms_are_distinct, the_role_atoms_are_distinct, the_status_compounds_are_distinct, a_met_timing_is_a_met_timing]).
cp_test_fail_names([an_unrecorded_key_is_not_implemented, an_unrecorded_key_has_no_record, an_unsure_boolean_key_is_not_well_formed, a_met_timing_is_not_a_failed_timing]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
