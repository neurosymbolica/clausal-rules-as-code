% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [decide_zdijz_request_deadlines/2, zdijz_request_deadlines_status/2, zdijz_request_deadlines_checklist/2, zdijz_request_deadlines_decision_resolvable/1, zdijz_request_deadlines_status_values/1, request_period_end/3, working_day_offset/3]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_subject/1, zdijz_request_deadlines_profile_for/2, zdijz_request_deadlines_assess/2]).
:- use_module(m__si_zdijz_request_deadlines_queries, [outside_date_range/0]).
:- use_module(m__si_zdijz_request_deadlines_queries, [zdijz_request_deadlines_lookup/3, zdijz_request_deadlines_compliance/3, zdijz_request_deadlines_supplement_period_lawful/3, zdijz_request_deadlines_deadline/3, zdijz_request_deadlines_what_if/4, zdijz_request_deadlines_profile_keys/1]).

expected_headline(march_request, ends(date(2026, 3, 30))).
expected_headline(march_request_closed_end, ends(date(2026, 3, 31))).
expected_headline(supplement_march, ends(date(2026, 4, 7))).
expected_headline(supplement_march_closed, ends(date(2026, 4, 7))).
expected_headline(answer_on_last_day, ends(date(2026, 3, 30))).
expected_headline(answer_day_after_last_day, ends(date(2026, 3, 30))).
expected_headline(authority_decision_march, ends(date(2026, 3, 16))).
expected_headline(company_letter_march, ends(date(2026, 3, 16))).
expected_headline(company_letter_late, ends(date(2026, 3, 30))).
expected_headline(company_letter_on_last_day, ends(date(2026, 3, 30))).
expected_headline(served_twenty_second_january, ends(date(2026, 2, 2))).
expected_headline(served_twenty_third_january, ends(date(2026, 2, 2))).
expected_headline(served_twenty_second_january_closed, ends(date(2026, 2, 2))).
expected_headline(extension_within_limit, ends(date(2026, 3, 30))).
expected_headline(extension_resolution_late, ends(date(2026, 3, 30))).
expected_headline(extension_served_late, ends(date(2026, 3, 30))).
expected_headline(extension_thirty_days, ends(date(2026, 3, 30))).
expected_headline(extension_thirty_one_days, ends(date(2026, 3, 30))).
expected_headline(year_end_uncovered, input_problems([work_free_days_do_not_cover(2027)])).
expected_headline(year_end_covered, ends(date(2027, 1, 11))).
expected_headline(mixed_body_request, not_in_scope).
expected_headline(class_missing, indeterminate([authority_class])).
expected_headline(calendar_years_missing, indeterminate([work_free_days_years])).
expected_headline(bad_types, input_problems([wrong_type(answer)])).
expected_headline(desk_offset_backward, ends(date(2026, 3, 30))).
expected_headline(desk_offset_zero, ends(date(2026, 3, 30))).
expected_headline(desk_offset_forward, ends(date(2026, 3, 30))).

headline_holds(Subject) :-
    expected_headline(Subject, Expected),
    zdijz_request_deadlines_assess(Subject, zdijz_request_deadlines_verdict(Result, _Citations)),
    Result == Expected.

headline_in_vocabulary(Subject) :-
    zdijz_request_deadlines_assess(Subject, zdijz_request_deadlines_verdict(Result, _Citations)),
    functor(Result, ResultName, _),
    zdijz_request_deadlines_status_values(StatusValues),
    member(ResultName, StatusValues).

checklist_complete(Subject) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    zdijz_request_deadlines_decision_resolvable(Profile),
    findall(Items, zdijz_request_deadlines_checklist(Profile, Items), Checklists),
    Checklists = [[FirstItem|OtherItems]],
    length([FirstItem|OtherItems], 8).

every_query_answers_once(Subject) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    maplist(query_answers_once(Profile), [request_period_end, extension_resolution_deadline, extension_limit_end, extension_check, deemed_refusal_date, appeal_window, supplement_period_minimum, working_day_offset]).

query_answers_once(Profile, QueryName) :-
    findall(Answer, zdijz_request_deadlines_lookup(Profile, QueryName, Answer), Answers),
    length(Answers, 1).

query_result(Subject, QueryName, Result, Citations) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    zdijz_request_deadlines_checklist(Profile, Items),
    member(item(QueryName, Result, Citations), Items).

all_subjects(Subjects) :-
    findall(Subject, zdijz_request_deadlines_subject(Subject), Subjects).

test(every_subject_has_an_expected_headline) :-
    all_subjects(Subjects),
    length(Subjects, 27),
    maplist(headline_holds, Subjects).
test(every_headline_is_in_the_status_vocabulary) :-
    all_subjects(Subjects),
    maplist(headline_in_vocabulary, Subjects).
test(every_subject_has_a_full_checklist) :-
    all_subjects(Subjects),
    maplist(checklist_complete, Subjects).
test(every_query_answers_exactly_once_for_every_subject) :-
    all_subjects(Subjects),
    maplist(every_query_answers_once, Subjects).
test(the_status_projects_the_verdict) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_status(Profile, ends(date(2026, 3, 30))),
    decide_zdijz_request_deadlines(Profile, zdijz_request_deadlines_verdict(ends(date(2026, 3, 30)), Citations)),
    sort([cite(si_zdijz_npb14_art_1_1), cite(si_zdijz_npb14_art_15_2), cite(si_zdijz_npb14_art_23), cite(si_zup_npb14_art_100_2), cite(si_zup_npb14_art_101_2), cite(si_zdijz_npb14_art_18_1)], Expected),
    Citations == Expected.
test(the_march_period_ends_on_the_thirtieth) :-
    zdijz_request_deadlines_assess(march_request, zdijz_request_deadlines_verdict(ends(date(2026, 3, 30)), _)).
test(a_closed_last_day_moves_the_end) :-
    zdijz_request_deadlines_assess(march_request_closed_end, zdijz_request_deadlines_verdict(ends(date(2026, 3, 31)), _)).
test(the_resolution_deadline_of_the_march_request) :-
    query_result(march_request, extension_resolution_deadline, ends(date(2026, 3, 23)), _).
test(the_extension_limit_of_the_march_request_skips_the_holidays) :-
    query_result(march_request, extension_limit_end, ends(date(2026, 5, 14)), Citations),
    member(cite(si_zdijz_npb14_art_24_1), Citations).
test(silence_is_refused_the_day_after_the_period) :-
    query_result(march_request, deemed_refusal_date, deemed_refused(date(2026, 3, 31)), Citations),
    member(cite(si_zdijz_npb14_art_22_8), Citations).
test(a_closed_last_day_moves_the_day_of_refusal) :-
    query_result(march_request_closed_end, deemed_refusal_date, deemed_refused(date(2026, 4, 1)), _).
test(an_answer_on_the_last_day_is_not_a_refusal) :-
    query_result(answer_on_last_day, deemed_refusal_date, not_deemed_refused, _).
test(an_answer_a_day_late_is_a_refusal) :-
    query_result(answer_day_after_last_day, deemed_refusal_date, deemed_refused(date(2026, 3, 31)), _).
test(a_company_letter_on_the_last_day_is_not_a_refusal) :-
    query_result(company_letter_on_last_day, deemed_refusal_date, not_deemed_refused, _).
test(a_late_company_letter_has_no_computed_day) :-
    query_result(company_letter_late, deemed_refusal_date, refusal_day_not_computed(letter_sending_date_not_in_profile), Citations),
    member(cite(si_zdijz_npb14_art_26a_4), Citations).
test(an_extension_on_both_boundaries_is_within_the_limit) :-
    query_result(extension_within_limit, extension_check, within_limit, _).
test(a_resolution_a_day_after_the_fifteenth_working_day_is_late) :-
    query_result(extension_resolution_late, extension_check, resolution_late, _).
test(a_resolution_served_after_the_period_is_not_served) :-
    query_result(extension_served_late, extension_check, not_served, _).
test(thirty_working_days_are_within_the_limit) :-
    query_result(extension_thirty_days, extension_check, within_limit, _).
test(thirty_one_working_days_exceed_the_limit) :-
    query_result(extension_thirty_one_days, extension_check, exceeds_limit, _).
test(no_extension_is_recorded_for_the_march_request) :-
    query_result(march_request, extension_check, no_extension, _).
test(a_valid_extension_moves_the_day_of_refusal) :-
    query_result(extension_within_limit, deemed_refusal_date, deemed_refused(date(2026, 4, 15)), Citations),
    member(cite(si_zdijz_npb14_art_24_1), Citations),
    member(cite(si_zdijz_npb14_art_24_2), Citations).
test(the_longest_valid_extension_ends_on_the_fiftieth_working_day) :-
    query_result(extension_thirty_days, deemed_refusal_date, deemed_refused(date(2026, 5, 15)), _).
test(an_extension_too_long_goes_to_a_lawyer) :-
    query_result(extension_thirty_one_days, deemed_refusal_date, needs_legal_review(extension_validity([exceeds_limit]), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 11),
    member(extension_working_days - 31, Pairs).
test(a_late_resolution_goes_to_a_lawyer) :-
    query_result(extension_resolution_late, deemed_refusal_date, needs_legal_review(extension_validity([resolution_late]), [inputs_relied_on(Pairs)]), []),
    Pairs = [authority_class - public_body, received_date - date(2026, 3, 2), supplement_requested - false, extension_adopted - true, extension_resolution_date - date(2026, 3, 24), extension_served_date - date(2026, 3, 30), extension_working_days - 10, answer - none, work_free_days - _, work_free_days_years - [2026], authority_closed_days - []].
test(an_unserved_resolution_goes_to_a_lawyer) :-
    query_result(extension_served_late, deemed_refusal_date, needs_legal_review(extension_validity([not_served]), _), []).
test(a_late_resolution_reaches_the_silence_window_as_a_referral) :-
    query_result(extension_resolution_late, appeal_window, needs_legal_review(extension_validity([resolution_late]), _), []).
test(silence_opens_a_window_whose_end_goes_to_a_lawyer) :-
    query_result(march_request, appeal_window, window(opens(date(2026, 3, 31)), needs_legal_review(silence_appeal_end, [inputs_relied_on(Pairs)])), Citations),
    member(cite(si_zup_npb14_art_222_5), Citations),
    Pairs = [authority_class - public_body, received_date - date(2026, 3, 2), supplement_requested - false, extension_adopted - false, answer - none, work_free_days - _, work_free_days_years - [2026], authority_closed_days - []].
test(silence_after_a_valid_extension_opens_after_the_extended_end) :-
    query_result(extension_within_limit, appeal_window, window(opens(date(2026, 4, 15)), needs_legal_review(silence_appeal_end, _)), Citations),
    member(cite(si_zdijz_npb14_art_24_1), Citations).
test(access_given_is_no_refusal) :-
    query_result(answer_on_last_day, appeal_window, no_refusal, _).
test(an_authority_decision_has_twenty_one_days) :-
    query_result(authority_decision_march, appeal_window, window(opens(date(2026, 3, 10)), ends(date(2026, 3, 31))), Citations),
    member(cite(si_zup_npb14_art_235_1), Citations).
test(a_company_letter_has_fifteen_days) :-
    query_result(company_letter_march, appeal_window, window(opens(date(2026, 3, 10)), ends(date(2026, 3, 25))), Citations),
    member(cite(si_zdijz_npb14_art_26a_2), Citations).
test(a_decision_served_on_the_twenty_second_of_january_is_not_computed) :-
    query_result(served_twenty_second_january, appeal_window, window_not_computed(served_before_zup_i), Citations),
    sort([cite(si_zup_i_art_80_2), cite(si_zup_i_art_87)], Expected),
    Citations == Expected.
test(a_decision_served_on_the_twenty_third_of_january_has_the_transition_window) :-
    query_result(served_twenty_third_january, appeal_window, window(opens(date(2026, 1, 23)), ends(date(2026, 2, 13))), Citations),
    member(cite(si_zup_i_art_80_2), Citations),
    member(cite(si_zup_i_art_64_1), Citations).
test(a_closed_old_end_brings_the_twenty_second_into_the_transition) :-
    query_result(served_twenty_second_january_closed, appeal_window, window(opens(date(2026, 1, 22)), ends(date(2026, 2, 12))), _).
test(the_supplement_minimum_is_the_third_working_day) :-
    query_result(supplement_march, supplement_period_minimum, ends(date(2026, 3, 11)), _).
test(a_closed_third_day_moves_the_supplement_minimum) :-
    query_result(supplement_march_closed, supplement_period_minimum, ends(date(2026, 3, 12)), _).
test(no_supplement_was_requested_in_march) :-
    query_result(march_request, supplement_period_minimum, no_supplement_requested, _).
test(the_desk_counts_one_working_day_back) :-
    query_result(desk_offset_backward, working_day_offset, ends(date(2026, 2, 27)), []).
test(the_desk_count_of_zero_is_the_day_itself) :-
    query_result(desk_offset_zero, working_day_offset, ends(date(2026, 3, 7)), []).
test(the_desk_counts_one_working_day_forward) :-
    query_result(desk_offset_forward, working_day_offset, ends(date(2026, 3, 9)), []).
test(the_desk_count_needs_its_day) :-
    query_result(march_request, working_day_offset, indeterminate([offset_from]), []).
test(outside_date_range_is_a_root_atom) :-
    outside_date_range.
test(a_count_past_the_last_date_is_outside_date_range) :-
    working_day_offset([attribute(offset_from, date(9999, 12, 31)), attribute(offset_working_days, 1), attribute(work_free_days, []), attribute(work_free_days_years, [9999])], input_problems([outside_date_range]), []).
test(a_count_before_the_first_date_is_outside_date_range) :-
    working_day_offset([attribute(offset_from, date(1, 1, 1)), attribute(offset_working_days, -1), attribute(work_free_days, []), attribute(work_free_days_years, [1])], input_problems([outside_date_range]), []).
test(a_count_inside_the_range_gives_its_date) :-
    working_day_offset([attribute(offset_from, date(9999, 12, 30)), attribute(offset_working_days, 1), attribute(work_free_days, []), attribute(work_free_days_years, [9999])], ends(date(9999, 12, 31)), []).
test(duplicate_key_is_a_constructor_term) :-
    Problem = duplicate_key(authority_class),
    Problem = duplicate_key(Key),
    Key == authority_class.
test(a_repeated_class_is_a_duplicate_key) :-
    request_period_end([attribute(authority_class, public_body), attribute(received_date, date(2026, 3, 2)), attribute(authority_class, public_body)], input_problems([duplicate_key(authority_class)]), []).
test(a_repeated_key_with_a_bad_value_is_only_a_duplicate_key) :-
    request_period_end([attribute(answer, maybe), attribute(answer, none)], input_problems([duplicate_key(answer)]), []).
test(a_mixed_body_is_not_in_scope_on_every_classed_query) :-
    query_result(mixed_body_request, deemed_refusal_date, not_in_scope, [cite(si_zdijz_npb14_art_1a_8)]),
    query_result(mixed_body_request, appeal_window, not_in_scope, [cite(si_zdijz_npb14_art_1a_8)]).
test(a_mixed_body_desk_count_reads_no_class) :-
    query_result(mixed_body_request, working_day_offset, indeterminate([offset_from]), []).
test(an_uncovered_year_stops_the_count) :-
    query_result(year_end_uncovered, deemed_refusal_date, input_problems([work_free_days_do_not_cover(2027)]), []).
test(bad_types_are_refused_on_every_query) :-
    zdijz_request_deadlines_profile_for(bad_types, Profile),
    zdijz_request_deadlines_checklist(Profile, Items),
    maplist(refused_item, Items).
test(the_profile_keys_are_the_sixteen_contract_keys) :-
    zdijz_request_deadlines_profile_keys(ProfileKeys),
    length(ProfileKeys, 16).
test(the_lookup_names_a_query) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_lookup(Profile, request_period_end, answer(ends(date(2026, 3, 30)), _)).
test(the_lookup_refuses_an_unknown_query) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_lookup(Profile, colour, answer(input_problems([unknown_query(colour)]), [])).
test(the_compliance_check_is_the_extension_check) :-
    zdijz_request_deadlines_profile_for(extension_thirty_days, Profile),
    zdijz_request_deadlines_compliance(Profile, within_limit, _).
test(the_compliance_check_flags_thirty_one_days) :-
    zdijz_request_deadlines_profile_for(extension_thirty_one_days, Profile),
    zdijz_request_deadlines_compliance(Profile, exceeds_limit, _).
test(a_proposed_supplement_end_on_the_minimum_is_lawful) :-
    zdijz_request_deadlines_profile_for(supplement_march, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 11), verdict(lawful, _)).
test(the_same_proposed_end_is_too_short_when_the_day_is_closed) :-
    zdijz_request_deadlines_profile_for(supplement_march_closed, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 11), verdict(too_short, _)).
test(no_supplement_means_no_proposed_period_to_judge) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_supplement_period_lawful(Profile, date(2026, 3, 11), verdict(no_supplement_requested, _)).
test(the_deadline_gives_the_date_and_its_consequence) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_deadline(Profile, request_period_end, deadline(ends(date(2026, 3, 30)), _, consequence(request_counts_as_refused, ConsequenceCitations))),
    member(cite(si_zdijz_npb14_art_22_8), ConsequenceCitations).
test(the_desk_count_is_not_a_deadline_of_law) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_deadline(Profile, working_day_offset, deadline(input_problems([unknown_deadline(working_day_offset)]), [], no_consequence)).
test(what_if_the_request_arrived_a_day_later) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_what_if(Profile, received_date, date(2026, 3, 3), ends(date(2026, 3, 31))).
test(what_if_the_body_were_mixed) :-
    zdijz_request_deadlines_profile_for(march_request, Profile),
    zdijz_request_deadlines_what_if(Profile, authority_class, mixed_body, not_in_scope).

test(a_closed_last_day_does_not_end_on_the_thirtieth, fail) :-
    zdijz_request_deadlines_assess(march_request_closed_end, zdijz_request_deadlines_verdict(ends(date(2026, 3, 30)), _)).
test(silence_is_refused_without_extension_cites, fail) :-
    query_result(march_request, deemed_refusal_date, _, Citations),
    member(cite(si_zdijz_npb14_art_24_1), Citations).
test(an_answer_a_day_late_is_not_an_answer_in_time, fail) :-
    query_result(answer_day_after_last_day, deemed_refusal_date, not_deemed_refused, _).
test(a_late_company_letter_is_not_answered_in_time, fail) :-
    query_result(company_letter_late, deemed_refusal_date, not_deemed_refused, _).
test(a_resolution_a_day_late_is_not_within_the_limit, fail) :-
    query_result(extension_resolution_late, extension_check, within_limit, _).
test(thirty_one_working_days_are_not_within_the_limit, fail) :-
    query_result(extension_thirty_one_days, extension_check, within_limit, _).
test(an_authority_decision_after_zup_i_has_no_transition_cites, fail) :-
    query_result(authority_decision_march, appeal_window, _, Citations),
    member(cite(si_zup_i_art_80_2), Citations).
test(a_company_letter_does_not_have_twenty_one_days, fail) :-
    query_result(company_letter_march, appeal_window, window(_, ends(date(2026, 3, 31))), _).
test(a_decision_served_on_the_twenty_third_of_january_is_computed, fail) :-
    query_result(served_twenty_third_january, appeal_window, window_not_computed(_), _).
test(a_closed_third_day_is_not_the_supplement_minimum, fail) :-
    query_result(supplement_march_closed, supplement_period_minimum, ends(date(2026, 3, 11)), _).
test(a_count_inside_the_range_is_not_outside_date_range, fail) :-
    working_day_offset([attribute(offset_from, date(9999, 12, 30)), attribute(offset_working_days, 1), attribute(work_free_days, []), attribute(work_free_days_years, [9999])], input_problems([outside_date_range]), _).
test(a_single_class_is_not_a_duplicate_key, fail) :-
    request_period_end([attribute(authority_class, public_body)], input_problems([duplicate_key(authority_class)]), _).
test(a_public_body_is_in_scope, fail) :-
    query_result(march_request, request_period_end, not_in_scope, _).
test(a_covered_year_is_computed, fail) :-
    query_result(year_end_covered, request_period_end, input_problems(_), _).

refused_item(item(_, input_problems([wrong_type(answer)]), [])).

cp_test_names([every_subject_has_an_expected_headline, every_headline_is_in_the_status_vocabulary, every_subject_has_a_full_checklist, every_query_answers_exactly_once_for_every_subject, the_status_projects_the_verdict, the_march_period_ends_on_the_thirtieth, a_closed_last_day_moves_the_end, the_resolution_deadline_of_the_march_request, the_extension_limit_of_the_march_request_skips_the_holidays, silence_is_refused_the_day_after_the_period, a_closed_last_day_moves_the_day_of_refusal, an_answer_on_the_last_day_is_not_a_refusal, an_answer_a_day_late_is_a_refusal, a_company_letter_on_the_last_day_is_not_a_refusal, a_late_company_letter_has_no_computed_day, an_extension_on_both_boundaries_is_within_the_limit, a_resolution_a_day_after_the_fifteenth_working_day_is_late, a_resolution_served_after_the_period_is_not_served, thirty_working_days_are_within_the_limit, thirty_one_working_days_exceed_the_limit, no_extension_is_recorded_for_the_march_request, a_valid_extension_moves_the_day_of_refusal, the_longest_valid_extension_ends_on_the_fiftieth_working_day, an_extension_too_long_goes_to_a_lawyer, a_late_resolution_goes_to_a_lawyer, an_unserved_resolution_goes_to_a_lawyer, a_late_resolution_reaches_the_silence_window_as_a_referral, silence_opens_a_window_whose_end_goes_to_a_lawyer, silence_after_a_valid_extension_opens_after_the_extended_end, access_given_is_no_refusal, an_authority_decision_has_twenty_one_days, a_company_letter_has_fifteen_days, a_decision_served_on_the_twenty_second_of_january_is_not_computed, a_decision_served_on_the_twenty_third_of_january_has_the_transition_window, a_closed_old_end_brings_the_twenty_second_into_the_transition, the_supplement_minimum_is_the_third_working_day, a_closed_third_day_moves_the_supplement_minimum, no_supplement_was_requested_in_march, the_desk_counts_one_working_day_back, the_desk_count_of_zero_is_the_day_itself, the_desk_counts_one_working_day_forward, the_desk_count_needs_its_day, outside_date_range_is_a_root_atom, a_count_past_the_last_date_is_outside_date_range, a_count_before_the_first_date_is_outside_date_range, a_count_inside_the_range_gives_its_date, duplicate_key_is_a_constructor_term, a_repeated_class_is_a_duplicate_key, a_repeated_key_with_a_bad_value_is_only_a_duplicate_key, a_mixed_body_is_not_in_scope_on_every_classed_query, a_mixed_body_desk_count_reads_no_class, an_uncovered_year_stops_the_count, bad_types_are_refused_on_every_query, the_profile_keys_are_the_sixteen_contract_keys, the_lookup_names_a_query, the_lookup_refuses_an_unknown_query, the_compliance_check_is_the_extension_check, the_compliance_check_flags_thirty_one_days, a_proposed_supplement_end_on_the_minimum_is_lawful, the_same_proposed_end_is_too_short_when_the_day_is_closed, no_supplement_means_no_proposed_period_to_judge, the_deadline_gives_the_date_and_its_consequence, the_desk_count_is_not_a_deadline_of_law, what_if_the_request_arrived_a_day_later, what_if_the_body_were_mixed]).
cp_test_fail_names([a_closed_last_day_does_not_end_on_the_thirtieth, silence_is_refused_without_extension_cites, an_answer_a_day_late_is_not_an_answer_in_time, a_late_company_letter_is_not_answered_in_time, a_resolution_a_day_late_is_not_within_the_limit, thirty_one_working_days_are_not_within_the_limit, an_authority_decision_after_zup_i_has_no_transition_cites, a_company_letter_does_not_have_twenty_one_days, a_decision_served_on_the_twenty_third_of_january_is_computed, a_closed_third_day_is_not_the_supplement_minimum, a_count_inside_the_range_is_not_outside_date_range, a_single_class_is_not_a_duplicate_key, a_public_body_is_in_scope, a_covered_year_is_computed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
