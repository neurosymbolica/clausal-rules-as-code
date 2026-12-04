% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [decide_gdpr_codes_and_certification/2, gdpr_codes_and_certification_status/2, certification_status/5, code_monitoring_status/3, accreditation_status/6]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_subject/1, gdpr_codes_and_certification_profile_for/2, gdpr_codes_and_certification_assess/2]).

certification_results(IssuedOn, CheckDate, Results) :-
    gdpr_codes_and_certification_profile_for(certification_within_maximum_period, Profile),
    findall(Result, certification_status(Profile, IssuedOn, CheckDate, Result, _Citations), Results).

certification_body_results(AccreditedOn, CheckDate, Results) :-
    gdpr_codes_and_certification_profile_for(certification_body_conditions_met_on_last_day, Profile),
    findall(Result, accreditation_status(Profile, certification_body, AccreditedOn, CheckDate, Result, _Citations), Results).

monitoring_body_results(AccreditedOn, CheckDate, Results) :-
    gdpr_codes_and_certification_profile_for(monitoring_body_conditions_met, Profile),
    findall(Result, accreditation_status(Profile, monitoring_body, AccreditedOn, CheckDate, Result, _Citations), Results).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    findall(Status, gdpr_codes_and_certification_status(Profile, Status), Statuses),
    Statuses == [code_result].
test(the_verdict_carries_a_citation) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    decide_gdpr_codes_and_certification(Profile, gdpr_codes_and_certification_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(code_query_yields_one_answer_with_its_citations) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    findall(Result - Citations, code_monitoring_status(Profile, Result, Citations), Answers),
    Answers = [_Result - AnswerCitations],
    clausal_msort(AnswerCitations, SortedCitations),
    SortedCitations == [cite(eu_reg_2016_679_art_40_2), cite(eu_reg_2016_679_art_40_3), cite(eu_reg_2016_679_art_40_4), cite(eu_reg_2016_679_art_40_5), cite(eu_reg_2016_679_art_40_9), cite(eu_reg_2016_679_art_41_1), cite(eu_reg_2016_679_art_41_4), cite(eu_reg_2016_679_art_41_6)].
test(certification_on_issue_day_is_within) :-
    certification_results(date(2024, 1, 1), date(2024, 1, 1), Results),
    Results == [certification_result(within_maximum_period, not_relied_on_for_transfers)].
test(certification_day_before_issue_is_not_yet_issued) :-
    certification_results(date(2024, 1, 1), date(2023, 12, 31), Results),
    Results == [certification_result(not_yet_issued, not_relied_on_for_transfers)].
test(certification_last_day_is_within) :-
    certification_results(date(2024, 1, 1), date(2027, 1, 1), Results),
    Results == [certification_result(within_maximum_period, not_relied_on_for_transfers)].
test(certification_day_after_last_day_has_ended) :-
    certification_results(date(2024, 1, 1), date(2027, 1, 2), Results),
    Results == [certification_result(maximum_period_ended, not_relied_on_for_transfers)].
test(certification_leap_day_start_last_day_is_twenty_eighth) :-
    certification_results(date(2024, 2, 29), date(2027, 2, 28), Results),
    Results == [certification_result(within_maximum_period, not_relied_on_for_transfers)].
test(certification_leap_day_start_ended_on_first_of_march) :-
    certification_results(date(2024, 2, 29), date(2027, 3, 1), Results),
    Results == [certification_result(maximum_period_ended, not_relied_on_for_transfers)].
test(certification_last_day_beyond_year_9999_raises_nothing) :-
    certification_results(date(9998, 6, 1), date(9999, 12, 31), Results),
    Results == [certification_result(within_maximum_period, not_relied_on_for_transfers)].
test(certification_body_last_day_is_met) :-
    certification_body_results(date(2020, 1, 1), date(2025, 1, 1), Results),
    Results == [accreditation_conditions_met].
test(certification_body_day_after_last_day_has_ended) :-
    certification_body_results(date(2020, 1, 1), date(2025, 1, 2), Results),
    Results == [maximum_period_ended].
test(certification_body_leap_day_start_last_day_is_twenty_eighth) :-
    certification_body_results(date(2020, 2, 29), date(2025, 2, 28), Results),
    Results == [accreditation_conditions_met].
test(certification_body_leap_day_start_ended_on_first_of_march) :-
    certification_body_results(date(2020, 2, 29), date(2025, 3, 1), Results),
    Results == [maximum_period_ended].
test(certification_body_day_before_accreditation) :-
    certification_body_results(date(2020, 1, 1), date(2019, 12, 31), Results),
    Results == [not_yet_accredited].
test(monitoring_body_has_no_maximum_period) :-
    monitoring_body_results(date(2020, 1, 1), date(2100, 1, 1), Results),
    Results == [accreditation_conditions_met].
test(monitoring_body_on_accreditation_day_is_met) :-
    monitoring_body_results(date(2020, 1, 1), date(2020, 1, 1), Results),
    Results == [accreditation_conditions_met].
test(monitoring_body_day_before_accreditation) :-
    monitoring_body_results(date(2020, 1, 1), date(2019, 12, 31), Results),
    Results == [not_yet_accredited].
test(monitoring_body_referral_reads_out_its_pairs) :-
    gdpr_codes_and_certification_profile_for(monitoring_body_independence_unsure, Profile),
    findall(Result, accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, _Citations), Results),
    Results == [needs_legal_review(open_textured(monitoring_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_41_2_a)), [inputs_relied_on([monitoring_body_accreditation_revoked - false, monitoring_body_independence_and_expertise_demonstrated - unsure, monitoring_body_eligibility_monitoring_and_review_procedures_established - true, monitoring_body_complaint_procedures_and_structures_established - true, monitoring_body_no_conflict_of_interests_demonstrated - true, monitoring_body_actions_infringe_regulation - false])])].
test(assess_enumerates_every_subject_once) :-
    findall(Subject, gdpr_codes_and_certification_subject(Subject), Subjects),
    findall(Subject, gdpr_codes_and_certification_assess(Subject, _Verdict), AssessedSubjects),
    AssessedSubjects == Subjects.

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, code_query_yields_one_answer_with_its_citations, certification_on_issue_day_is_within, certification_day_before_issue_is_not_yet_issued, certification_last_day_is_within, certification_day_after_last_day_has_ended, certification_leap_day_start_last_day_is_twenty_eighth, certification_leap_day_start_ended_on_first_of_march, certification_last_day_beyond_year_9999_raises_nothing, certification_body_last_day_is_met, certification_body_day_after_last_day_has_ended, certification_body_leap_day_start_last_day_is_twenty_eighth, certification_body_leap_day_start_ended_on_first_of_march, certification_body_day_before_accreditation, monitoring_body_has_no_maximum_period, monitoring_body_on_accreditation_day_is_met, monitoring_body_day_before_accreditation, monitoring_body_referral_reads_out_its_pairs, assess_enumerates_every_subject_once]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
