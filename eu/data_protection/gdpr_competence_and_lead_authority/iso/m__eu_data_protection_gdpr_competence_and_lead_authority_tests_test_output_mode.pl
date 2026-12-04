% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_status/2, lead_authority_check/3, case_handling_check/3, interlocutor_check/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_profile_for/2]).

read_out(Query, Subject, Answers) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    findall(Status, gdpr_competence_and_lead_authority_status(Profile, Status), Statuses),
    Statuses == [lead_authority_of_the_main_or_single_establishment].
test(the_verdict_carries_a_citation) :-
    gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(a_status_verdict_carries_no_citation) :-
    gdpr_competence_and_lead_authority_profile_for(scope_near_miss_missing, Profile),
    findall(Verdict, decide_gdpr_competence_and_lead_authority(Profile, Verdict), Verdicts),
    Verdicts == [gdpr_competence_and_lead_authority_verdict(indeterminate([gdpr_applies]), [])].
test(the_lead_query_reads_out_the_lead) :-
    read_out(lead_authority_check, lead_in_ireland, Answers),
    Answers == [competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)) - [cite(eu_reg_2016_679_art_56_1)]].
test(the_lead_query_reads_out_no_lead_for_processing_not_cross_border) :-
    read_out(lead_authority_check, lead_near_miss_not_cross_border, [Result - Citations]),
    Result == competence_result(no_lead_processing_not_cross_border, no_authority_named),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]).
test(the_case_query_reads_out_the_member_state_concerned) :-
    read_out(case_handling_check, public_task_processing, Answers),
    Answers == [competence_result(article_55_2_applies, supervisory_authority_of(france)) - [cite(eu_reg_2016_679_art_55_2)]].
test(the_case_query_reads_out_the_lead_for_a_case_that_is_not_local) :-
    read_out(case_handling_check, not_local_case, [Result - Citations]),
    Result == competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)]).
test(the_case_query_reads_out_the_lead_that_decides_to_handle) :-
    read_out(case_handling_check, local_lead_handles, [Result - Citations]),
    Result == competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)]).
test(the_case_query_reads_out_the_informing_authority) :-
    read_out(case_handling_check, local_informing_handles, [Result - Citations]),
    Result == competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
test(the_case_query_reads_out_the_referral_with_its_pairs) :-
    read_out(case_handling_check, judgement_unsure, Answers),
    Answers == [needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, processing_by_body_acting_on_article_6_1_c_or_e - false, cross_border_processing - met, main_or_single_establishment_member_state - ireland, seized_authority_member_state - france, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure, substantially_affects_data_subjects_only_in_seized_member_state - false, lead_authority_decision - decided_to_handle])]) - []].
test(the_case_query_reads_out_the_missing_decision_first) :-
    read_out(case_handling_check, judgement_unsure_near_miss_decision_missing, Answers),
    Answers == [indeterminate([lead_authority_decision]) - []].
test(the_interlocutor_query_reads_out_the_sole_interlocutor) :-
    read_out(interlocutor_check, sole_interlocutor_yes, Answers),
    Answers == [competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)) - [cite(eu_reg_2016_679_art_56_6)]].
test(the_interlocutor_query_reads_out_another_authority) :-
    read_out(interlocutor_check, sole_interlocutor_no, Answers),
    Answers == [competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)) - [cite(eu_reg_2016_679_art_56_6)]].
test(the_interlocutor_query_reads_out_a_missing_interlocutor_key) :-
    read_out(interlocutor_check, lead_in_ireland, Answers),
    Answers == [indeterminate([interlocutor_member_state]) - []].
test(every_query_reads_out_the_input_problems) :-
    read_out(case_handling_check, malformed, [Result - Citations]),
    Result = input_problems(Problems),
    clausal_msort(Problems, [duplicate_key(gdpr_applies), unknown_key(colour)]),
    Citations == [].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, a_status_verdict_carries_no_citation, the_lead_query_reads_out_the_lead, the_lead_query_reads_out_no_lead_for_processing_not_cross_border, the_case_query_reads_out_the_member_state_concerned, the_case_query_reads_out_the_lead_for_a_case_that_is_not_local, the_case_query_reads_out_the_lead_that_decides_to_handle, the_case_query_reads_out_the_informing_authority, the_case_query_reads_out_the_referral_with_its_pairs, the_case_query_reads_out_the_missing_decision_first, the_interlocutor_query_reads_out_the_sole_interlocutor, the_interlocutor_query_reads_out_another_authority, the_interlocutor_query_reads_out_a_missing_interlocutor_key, every_query_reads_out_the_input_problems]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
