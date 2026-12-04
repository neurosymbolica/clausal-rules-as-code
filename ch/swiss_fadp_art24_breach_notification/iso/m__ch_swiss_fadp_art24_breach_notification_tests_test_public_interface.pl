% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [decide_swiss_fadp_art24_breach_notification/2, swiss_fadp_art24_breach_notification_status/2, swiss_fadp_art24_breach_notification_checklist/2, swiss_fadp_art24_breach_notification_decision_resolvable/1, swiss_fadp_art24_breach_notification_status_values/1, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, compare_swiss_eu_authority_notification/5, breach_report_content_check/3, data_subject_information_content_check/3, time_and_duration/0, categories_and_approximate_number_of_personal_data/0, categories_and_approximate_number_of_data_subjects/0, consequences_including_risks/0, measures_taken_or_planned/0, provenance/2, duplicate_key/1]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_fixtures, [swiss_fadp_art24_breach_notification_subject/1, swiss_fadp_art24_breach_notification_profile_for/2, swiss_fadp_art24_breach_notification_assess/2]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_kernel, [swiss_fadp_art24_breach_notification_input_problems/2]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_queries, [swiss_fadp_art24_breach_notification_what_if/4, swiss_fadp_art24_breach_notification_obligations/2]).

expected_status(high_risk_breach, authority_notification_required).
expected_status(low_risk_breach, authority_notification_not_required).
expected_status(no_breach, authority_notification_not_required).
expected_status(breach_absent_risk_unsure, indeterminate([breach_of_data_security])).
expected_status(breach_risk_unsure, needs_legal_review(open_textured(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, cite(ch_fadp_art_24_1)), [inputs_relied_on([breach_of_data_security - true, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights - unsure])])).
expected_status(information_owed_without_exception, indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights])).
expected_status(information_owed_with_announcement, indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights])).
expected_status(information_neither_necessary_nor_requested, indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights])).
expected_status(commissioner_request_with_announcement, indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights])).
expected_status(information_request_missing, indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights])).
expected_status(swiss_and_eu_both_required, authority_notification_required).
expected_status(swiss_not_required_eu_required, authority_notification_not_required).
expected_status(swiss_open_eu_not_required, indeterminate([breach_of_data_security])).
expected_status(report_complete, indeterminate([breach_of_data_security])).
expected_status(report_missing_contact, indeterminate([breach_of_data_security])).
expected_status(report_missing_nature_and_contact, indeterminate([breach_of_data_security])).
expected_status(report_absent_beats_unsure, indeterminate([breach_of_data_security])).
expected_status(information_content_complete, indeterminate([breach_of_data_security])).
expected_status(information_content_language_missing, indeterminate([breach_of_data_security])).
expected_status(information_content_language_unsure, indeterminate([breach_of_data_security])).
expected_status(crisp_key_given_unsure, input_problems([wrong_type(commissioner_requested_information_of_data_subject)])).
expected_status(todo_baseline_subject, authority_notification_required).

subject_has_its_expected_status(Subject) :-
    expected_status(Subject, ExpectedStatus),
    findall(Status, swiss_fadp_art24_breach_notification_assess(Subject, swiss_fadp_art24_breach_notification_verdict(Status, _)), Statuses),
    Statuses == [ExpectedStatus].

subject_has_a_checklist(Subject) :-
    swiss_fadp_art24_breach_notification_profile_for(Subject, Profile),
    swiss_fadp_art24_breach_notification_decision_resolvable(Profile),
    swiss_fadp_art24_breach_notification_checklist(Profile, [_FirstItem|_OtherItems]).

subject_queries_answer_once(Subject) :-
    swiss_fadp_art24_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, swiss_controller_report_to_commissioner(Profile, Result, Citations), ControllerAnswers),
    length(ControllerAnswers, 1),
    findall(Result - Citations, swiss_processor_report_to_controller(Profile, Result, Citations), ProcessorAnswers),
    length(ProcessorAnswers, 1),
    findall(Result - Citations, swiss_information_of_data_subject(Profile, Result, Citations), InformationAnswers),
    length(InformationAnswers, 1),
    findall(Result - Citations, eu_controller_notification_to_supervisory_authority(Profile, Result, Citations), UnionAnswers),
    length(UnionAnswers, 1),
    findall(Difference, compare_swiss_eu_authority_notification(Profile, _, _, Difference, _), Differences),
    length(Differences, 1),
    findall(Result - Citations, breach_report_content_check(Profile, Result, Citations), ReportAnswers),
    length(ReportAnswers, 1),
    findall(Result - Citations, data_subject_information_content_check(Profile, Result, Citations), ContentAnswers),
    length(ContentAnswers, 1),
    findall(Problems, swiss_fadp_art24_breach_notification_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

profile_of(Subject, Profile) :-
    swiss_fadp_art24_breach_notification_profile_for(Subject, Profile).

test(every_subject_has_an_expected_status) :-
    findall(Subject, swiss_fadp_art24_breach_notification_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected,
    length(Subjects, 22).
test(every_subject_resolves_to_its_expected_status_exactly_once) :-
    findall(Subject, swiss_fadp_art24_breach_notification_subject(Subject), Subjects),
    maplist(subject_has_its_expected_status, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, swiss_fadp_art24_breach_notification_subject(Subject), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(every_query_answers_every_subject_exactly_once) :-
    findall(Subject, swiss_fadp_art24_breach_notification_subject(Subject), Subjects),
    maplist(subject_queries_answer_once, Subjects).
test(high_risk_breach_must_be_reported) :-
    swiss_fadp_art24_breach_notification_assess(high_risk_breach, swiss_fadp_art24_breach_notification_verdict(Status, Citations)),
    Status == authority_notification_required,
    Citations == [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)],
    swiss_fadp_art24_breach_notification_status_values(StatusValues),
    member(Status, StatusValues).
test(low_risk_breach_need_not_be_reported) :-
    profile_of(low_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_status(Profile, Status),
    Status == authority_notification_not_required.
test(high_risk_checklist_cites_each_item) :-
    profile_of(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_checklist(Profile, ChecklistItems),
    ChecklistItems == [item(breach_of_data_security, met, cite(ch_fadp_art_5_h)), item(likely_high_risk_to_personality_or_fundamental_rights, met, cite(ch_fadp_art_24_1))].
test(low_risk_checklist_marks_the_risk_unmet) :-
    profile_of(low_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_checklist(Profile, [_, item(likely_high_risk_to_personality_or_fundamental_rights, Status, cite(ch_fadp_art_24_1))]),
    Status == unmet(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights).
test(processor_reports_a_low_risk_breach) :-
    profile_of(low_risk_breach, Profile),
    swiss_processor_report_to_controller(Profile, Result, Citations),
    Result == report_to_controller_required,
    Citations == [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)].
test(processor_need_not_report_no_breach) :-
    profile_of(no_breach, Profile),
    swiss_processor_report_to_controller(Profile, report_to_controller_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]).
test(processor_breach_absent_is_named) :-
    profile_of(breach_absent_risk_unsure, Profile),
    swiss_processor_report_to_controller(Profile, Result, Citations),
    Result == indeterminate([breach_of_data_security]),
    Citations == [].
test(information_owed_without_exception_is_required) :-
    profile_of(information_owed_without_exception, Profile),
    swiss_information_of_data_subject(Profile, Result, Citations),
    Result == information_of_data_subject_required,
    Citations == [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)].
test(information_with_announcement_may_be_restricted) :-
    profile_of(information_owed_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, Result, _),
    Result == information_of_data_subject_may_be_restricted_deferred_or_omitted.
test(information_neither_necessary_nor_requested_is_not_required) :-
    profile_of(information_neither_necessary_nor_requested, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]).
test(commissioner_request_reaches_the_exception) :-
    profile_of(commissioner_request_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, Result, _),
    Result == information_of_data_subject_may_be_restricted_deferred_or_omitted.
test(information_request_missing_is_named) :-
    profile_of(information_request_missing, Profile),
    swiss_information_of_data_subject(Profile, Result, Citations),
    Result == indeterminate([commissioner_requested_information_of_data_subject]),
    Citations == [].
test(comparison_same_when_both_require) :-
    profile_of(swiss_and_eu_both_required, Profile),
    compare_swiss_eu_authority_notification(Profile, SwissResult, UnionResult, Difference, ChangedBy),
    SwissResult == authority_notification_required,
    UnionResult == authority_notification_required,
    Difference == same,
    ChangedBy == [].
test(comparison_differs_on_the_thresholds) :-
    profile_of(swiss_not_required_eu_required, Profile),
    compare_swiss_eu_authority_notification(Profile, SwissResult, UnionResult, Difference, ChangedBy),
    SwissResult == authority_notification_not_required,
    UnionResult == authority_notification_required,
    Difference == differs,
    clausal_msort(ChangedBy, SortedChangedBy),
    clausal_msort([cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)], ExpectedChangedBy),
    SortedChangedBy == ExpectedChangedBy.
test(comparison_not_comparable_keeps_each_side) :-
    profile_of(swiss_open_eu_not_required, Profile),
    compare_swiss_eu_authority_notification(Profile, SwissResult, UnionResult, Difference, ChangedBy),
    SwissResult == indeterminate([breach_of_data_security]),
    UnionResult == authority_notification_not_required,
    Difference == not_comparable,
    ChangedBy == [].
test(eu_notification_required_with_its_citation) :-
    profile_of(swiss_not_required_eu_required, Profile),
    eu_controller_notification_to_supervisory_authority(Profile, authority_notification_required, [cite(eu_reg_2016_679_art_33_1)]).
test(report_complete_meets_the_requirements) :-
    profile_of(report_complete, Profile),
    breach_report_content_check(Profile, Result, Citations),
    Result == all_requirements_met,
    clausal_msort(Citations, SortedCitations),
    clausal_msort([cite(ch_fadp_art_24_2), cite(ch_fadp_ord_art_15_1), cite(ch_fadp_ord_art_15_1_a), cite(ch_fadp_ord_art_15_1_b), cite(ch_fadp_ord_art_15_1_c), cite(ch_fadp_ord_art_15_1_d), cite(ch_fadp_ord_art_15_1_e), cite(ch_fadp_ord_art_15_1_f), cite(ch_fadp_ord_art_15_1_g)], ExpectedCitations),
    SortedCitations == ExpectedCitations.
test(report_missing_contact_lists_the_contact) :-
    profile_of(report_missing_contact, Profile),
    breach_report_content_check(Profile, Result, [_|_]),
    Result == requirements_not_met([contact_person]).
test(report_missing_items_listed_in_letter_order) :-
    profile_of(report_missing_nature_and_contact, Profile),
    breach_report_content_check(Profile, Result, _),
    Result == requirements_not_met([nature_of_breach, contact_person]).
test(report_absent_key_named_before_unsure) :-
    profile_of(report_absent_beats_unsure, Profile),
    breach_report_content_check(Profile, Result, Citations),
    Result == indeterminate([report_states_nature_of_breach]),
    Citations == [].
test(report_missing_letters_b_to_f_listed_in_letter_order) :-
    time_and_duration,
    categories_and_approximate_number_of_personal_data,
    categories_and_approximate_number_of_data_subjects,
    consequences_including_risks,
    measures_taken_or_planned,
    breach_report_content_check([attribute(report_states_nature_of_breach, true), attribute(report_states_time_and_duration_so_far_as_possible, false), attribute(report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, false), attribute(report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, false), attribute(report_states_consequences_including_risks, false), attribute(report_states_measures_taken_or_planned, false), attribute(report_states_contact_person, true)], Result, [_|_]),
    Result == requirements_not_met([time_and_duration, categories_and_approximate_number_of_personal_data, categories_and_approximate_number_of_data_subjects, consequences_including_risks, measures_taken_or_planned]).
test(report_unsure_personal_data_categories_are_referred) :-
    breach_report_content_check([attribute(report_states_nature_of_breach, true), attribute(report_states_time_and_duration_so_far_as_possible, true), attribute(report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, unsure), attribute(report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, unsure), attribute(report_states_consequences_including_risks, true), attribute(report_states_measures_taken_or_planned, true), attribute(report_states_contact_person, true)], Result, Citations),
    Result = needs_legal_review(open_textured(ReferredKey, Citation), [inputs_relied_on(_)]),
    ReferredKey == report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible,
    Citation == cite(ch_fadp_ord_art_15_1_c),
    Citations == [].
test(information_content_complete_meets_the_requirements) :-
    profile_of(information_content_complete, Profile),
    data_subject_information_content_check(Profile, Result, Citations),
    Result == all_requirements_met,
    clausal_msort(Citations, SortedCitations),
    clausal_msort([cite(ch_fadp_ord_art_15_1_a), cite(ch_fadp_ord_art_15_1_e), cite(ch_fadp_ord_art_15_1_f), cite(ch_fadp_ord_art_15_1_g), cite(ch_fadp_ord_art_15_3)], ExpectedCitations),
    SortedCitations == ExpectedCitations.
test(information_content_language_missing_is_listed) :-
    profile_of(information_content_language_missing, Profile),
    data_subject_information_content_check(Profile, Result, _),
    Result == requirements_not_met([simple_and_understandable_language]).
test(information_content_unsure_language_is_referred) :-
    profile_of(information_content_language_unsure, Profile),
    data_subject_information_content_check(Profile, Result, Citations),
    Result == needs_legal_review(open_textured(data_subject_information_in_simple_and_understandable_language, cite(ch_fadp_ord_art_15_3)), [inputs_relied_on([data_subject_information_states_nature_of_breach - true, data_subject_information_states_consequences_including_risks - true, data_subject_information_states_measures_taken_or_planned - true, data_subject_information_states_contact_person - true, data_subject_information_in_simple_and_understandable_language - unsure])]),
    Citations == [].
test(information_content_missing_consequences_and_measures_listed) :-
    data_subject_information_content_check([attribute(data_subject_information_states_nature_of_breach, true), attribute(data_subject_information_states_consequences_including_risks, false), attribute(data_subject_information_states_measures_taken_or_planned, false), attribute(data_subject_information_states_contact_person, true), attribute(data_subject_information_in_simple_and_understandable_language, true)], Result, [_|_]),
    Result == requirements_not_met([consequences_including_risks, measures_taken_or_planned]).
test(crisp_key_given_unsure_is_an_input_problem_everywhere) :-
    profile_of(crisp_key_given_unsure, Profile),
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    Problems == [wrong_type(commissioner_requested_information_of_data_subject)],
    swiss_processor_report_to_controller(Profile, input_problems(Problems), []),
    swiss_information_of_data_subject(Profile, input_problems(Problems), []),
    eu_controller_notification_to_supervisory_authority(Profile, input_problems(Problems), []),
    breach_report_content_check(Profile, input_problems(Problems), []),
    data_subject_information_content_check(Profile, input_problems(Problems), []),
    compare_swiss_eu_authority_notification(Profile, input_problems(Problems), input_problems(Problems), not_comparable, []).
test(a_well_formed_fixture_has_no_input_problem) :-
    profile_of(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_input_problems(Profile, []).
test(a_repeated_key_is_a_duplicate_key_everywhere) :-
    duplicate_key(breach_of_data_security),
    Profile = [attribute(breach_of_data_security, true), attribute(breach_of_data_security, false)],
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    Problems == [duplicate_key(breach_of_data_security)],
    swiss_controller_report_to_commissioner(Profile, input_problems(Problems), []),
    breach_report_content_check(Profile, input_problems(Problems), []).
test(provenance_constructor_holds_on_bound_terms) :-
    provenance(ch_fadp_art_24_1, pinned_unit_text).
test(high_risk_breach_obligations_surface_the_report) :-
    profile_of(high_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_obligations(Profile, Obligations),
    length(Obligations, 4),
    Obligations = [ControllerObligation, ProcessorObligation|_],
    ControllerObligation == obligation(controller_report_to_commissioner, authority_notification_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]),
    ProcessorObligation == obligation(processor_report_to_controller, report_to_controller_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]).
test(what_if_the_risk_were_high_flips_the_low_risk_breach) :-
    profile_of(low_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_what_if(Profile, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true, NewStatus),
    NewStatus == authority_notification_required.

test(low_risk_breach_is_not_required, fail) :-
    profile_of(low_risk_breach, Profile),
    swiss_fadp_art24_breach_notification_status(Profile, authority_notification_required).
test(no_breach_is_not_required, fail) :-
    profile_of(no_breach, Profile),
    decide_swiss_fadp_art24_breach_notification(Profile, swiss_fadp_art24_breach_notification_verdict(authority_notification_required, _)).
test(unsure_risk_is_referred_not_settled, fail) :-
    profile_of(breach_risk_unsure, Profile),
    swiss_fadp_art24_breach_notification_status(Profile, authority_notification_required).
test(processor_no_breach_is_not_required, fail) :-
    profile_of(no_breach, Profile),
    swiss_processor_report_to_controller(Profile, report_to_controller_required, _).
test(information_with_announcement_is_not_plainly_required, fail) :-
    profile_of(information_owed_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_required, _).
test(comparison_differing_profile_is_not_same, fail) :-
    profile_of(swiss_not_required_eu_required, Profile),
    compare_swiss_eu_authority_notification(Profile, _, _, same, _).
test(report_missing_contact_is_not_all_met, fail) :-
    profile_of(report_missing_contact, Profile),
    breach_report_content_check(Profile, all_requirements_met, _).
test(report_missing_letters_b_to_f_is_not_all_met, fail) :-
    breach_report_content_check([attribute(report_states_nature_of_breach, true), attribute(report_states_time_and_duration_so_far_as_possible, false), attribute(report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, false), attribute(report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, false), attribute(report_states_consequences_including_risks, false), attribute(report_states_measures_taken_or_planned, false), attribute(report_states_contact_person, true)], all_requirements_met, _).
test(information_content_language_missing_is_not_all_met, fail) :-
    profile_of(information_content_language_missing, Profile),
    data_subject_information_content_check(Profile, all_requirements_met, _).
test(a_repeated_key_gets_no_final_answer, fail) :-
    swiss_controller_report_to_commissioner([attribute(breach_of_data_security, true), attribute(breach_of_data_security, true)], authority_notification_not_required, _).
test(duplicate_key_constructor_needs_an_atom, fail) :-
    duplicate_key(_).
test(provenance_constructor_needs_bound_terms, fail) :-
    provenance(_, pinned_unit_text).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_its_expected_status_exactly_once, every_subject_has_a_non_empty_checklist, every_query_answers_every_subject_exactly_once, high_risk_breach_must_be_reported, low_risk_breach_need_not_be_reported, high_risk_checklist_cites_each_item, low_risk_checklist_marks_the_risk_unmet, processor_reports_a_low_risk_breach, processor_need_not_report_no_breach, processor_breach_absent_is_named, information_owed_without_exception_is_required, information_with_announcement_may_be_restricted, information_neither_necessary_nor_requested_is_not_required, commissioner_request_reaches_the_exception, information_request_missing_is_named, comparison_same_when_both_require, comparison_differs_on_the_thresholds, comparison_not_comparable_keeps_each_side, eu_notification_required_with_its_citation, report_complete_meets_the_requirements, report_missing_contact_lists_the_contact, report_missing_items_listed_in_letter_order, report_absent_key_named_before_unsure, report_missing_letters_b_to_f_listed_in_letter_order, report_unsure_personal_data_categories_are_referred, information_content_complete_meets_the_requirements, information_content_language_missing_is_listed, information_content_unsure_language_is_referred, information_content_missing_consequences_and_measures_listed, crisp_key_given_unsure_is_an_input_problem_everywhere, a_well_formed_fixture_has_no_input_problem, a_repeated_key_is_a_duplicate_key_everywhere, provenance_constructor_holds_on_bound_terms, high_risk_breach_obligations_surface_the_report, what_if_the_risk_were_high_flips_the_low_risk_breach]).
cp_test_fail_names([low_risk_breach_is_not_required, no_breach_is_not_required, unsure_risk_is_referred_not_settled, processor_no_breach_is_not_required, information_with_announcement_is_not_plainly_required, comparison_differing_profile_is_not_same, report_missing_contact_is_not_all_met, report_missing_letters_b_to_f_is_not_all_met, information_content_language_missing_is_not_all_met, a_repeated_key_gets_no_final_answer, duplicate_key_constructor_needs_an_atom, provenance_constructor_needs_bound_terms]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
