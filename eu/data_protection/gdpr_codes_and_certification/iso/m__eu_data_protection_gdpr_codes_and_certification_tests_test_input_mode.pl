% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [certification_status/5, code_monitoring_status/3, accreditation_status/6, gdpr_codes_and_certification_status/2, gdpr_codes_and_certification_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_kernel, [gdpr_codes_and_certification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_status(Profile, code_result).
test(certification_answer_bound) :-
    gdpr_codes_and_certification_profile_for(certification_within_maximum_period, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), certification_result(within_maximum_period, not_relied_on_for_transfers), Citations),
    clausal_msort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2016_679_art_42_2), cite(eu_reg_2016_679_art_42_4), cite(eu_reg_2016_679_art_42_5), cite(eu_reg_2016_679_art_42_7), cite(eu_reg_2016_679_art_43_1)].
test(code_answer_bound) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    code_monitoring_status(Profile, code_result(monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons]), not_relied_on_for_transfers), Citations),
    length(Citations, 8).
test(monitoring_body_answer_bound) :-
    gdpr_codes_and_certification_profile_for(monitoring_body_conditions_met, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), accreditation_conditions_met, Citations),
    length(Citations, 7).
test(certification_body_answer_bound) :-
    gdpr_codes_and_certification_profile_for(certification_body_conditions_met_on_last_day, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), accreditation_conditions_met, Citations),
    length(Citations, 11).
test(an_unbound_profile_is_refused) :-
    code_monitoring_status(_Profile, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(a_partial_profile_is_refused) :-
    certification_status([attribute(certification_withdrawn, false)|_Rest], date(2024, 1, 1), date(2025, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(an_atom_inside_a_date_is_wrong_type) :-
    certification_status([], date(2024, 1, first), date(2025, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(issued_on)]),
    Citations == [].
test(an_unbound_check_date_is_wrong_type) :-
    certification_status([], date(2024, 1, 1), _CheckDate, Result, Citations),
    Result == input_problems([wrong_type(check_date)]),
    Citations == [].
test(a_thirteenth_month_is_wrong_type) :-
    accreditation_status([], certification_body, date(2020, 13, 1), date(2021, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(accredited_on)]),
    Citations == [].
test(argument_problems_follow_profile_problems) :-
    accreditation_status([attribute(stray, 1)], _Body, date(2020, 2, 30), date(2021, 1, 1), Result, Citations),
    Result == input_problems([unknown_key(stray), wrong_type(body), wrong_type(accredited_on)]),
    Citations == [].
test(unsure_for_a_crisp_key_is_wrong_type) :-
    code_monitoring_status([attribute(processing_by_public_authority_or_body, unsure)], Result, Citations),
    Result == input_problems([wrong_type(processing_by_public_authority_or_body)]),
    Citations == [].
test(an_unread_key_is_still_checked) :-
    gdpr_codes_and_certification_profile_for(certification_within_maximum_period, Profile),
    append(Profile, [attribute(code_has_general_validity, maybe)], CheckedProfile),
    certification_status(CheckedProfile, date(2024, 1, 1), date(2026, 12, 31), Result, Citations),
    Result == input_problems([wrong_type(code_has_general_validity)]),
    Citations == [].
test(the_input_check_accepts_a_fixture_profile) :-
    gdpr_codes_and_certification_profile_for(certification_body_conditions_met_on_last_day, Profile),
    gdpr_codes_and_certification_input_problems(Profile, []).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, code_result),
    gdpr_codes_and_certification_status(Profile, Other).
test(certification_wrong_answer_bound_is_rejected, fail) :-
    gdpr_codes_and_certification_profile_for(certification_within_maximum_period, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), certification_result(maximum_period_ended, _Transfer), _Citations).
test(code_answer_with_duties_reversed_is_rejected, fail) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    code_monitoring_status(Profile, code_result(monitoring_by_accredited_body([inform_supervisory_authority_of_actions_and_reasons, take_appropriate_action_on_infringement]), not_relied_on_for_transfers), _Citations).
test(certification_body_bound_as_revoked_is_rejected, fail) :-
    gdpr_codes_and_certification_profile_for(certification_body_conditions_met_on_last_day, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), accreditation_revoked, _Citations).
test(a_well_formed_profile_reaches_the_ladder, fail) :-
    code_monitoring_status([attribute(processing_by_public_authority_or_body, true)], input_problems(_Problems), _Citations).

cp_test_names([status_holds_with_the_verdict_bound, certification_answer_bound, code_answer_bound, monitoring_body_answer_bound, certification_body_answer_bound, an_unbound_profile_is_refused, a_partial_profile_is_refused, an_atom_inside_a_date_is_wrong_type, an_unbound_check_date_is_wrong_type, a_thirteenth_month_is_wrong_type, argument_problems_follow_profile_problems, unsure_for_a_crisp_key_is_wrong_type, an_unread_key_is_still_checked, the_input_check_accepts_a_fixture_profile]).
cp_test_fail_names([every_other_bound_status_is_rejected, certification_wrong_answer_bound_is_rejected, code_answer_with_duties_reversed_is_rejected, certification_body_bound_as_revoked_is_rejected, a_well_formed_profile_reaches_the_ladder]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
