% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [decide_dora_rts_asset_management_and_cryptography/2, dora_rts_asset_management_and_cryptography_status/2, rts_asset_management_and_cryptography_duties_required/3, rts_asset_management_and_cryptography_duties_complete/3, rts_asset_management_and_cryptography_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_subject/1, dora_rts_asset_management_and_cryptography_profile_for/2]).

expected_status(non_microenterprise_all_performed, complete).
expected_status(non_microenterprise_legacy_records_missing, incomplete).
expected_status(microenterprise_all_performed, complete).
expected_status(microenterprise_legacy_records_missing, complete).
expected_status(microenterprise_certificate_register_missing, incomplete).
expected_status(article_16_1_entity, simplified_framework_entity).
expected_status(not_article_16_1_entity_all_false, incomplete).
expected_status(gate_unstated, indeterminate([financial_entity_is_article_16_1_entity])).
expected_status(unsure_certificate_renewal, needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), [inputs_relied_on(_Pairs)])).
expected_status(trigger_unstated_legacy_performed, complete).
expected_status(trigger_unstated_legacy_unsure, indeterminate([financial_entity_is_microenterprise])).
expected_status(one_duty_false_others_unstated, incomplete).
expected_status(one_duty_performed_others_unstated, indeterminate([asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle])).
expected_status(several_duties_outstanding, incomplete).
expected_status(microenterprise_stated_unsure, input_problems([wrong_type(financial_entity_is_microenterprise)])).
expected_status(unknown_key_given, input_problems([unknown_key(financial_entity_type)])).
expected_status(gate_stated_twice, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    findall(Status, dora_rts_asset_management_and_cryptography_status(Profile, Status), [Status]),
    Status = Expected.

subject_profile(Subject, Profile) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile).

test(every_subject_reads_out_its_expected_status) :-
    findall(Subject, dora_rts_asset_management_and_cryptography_subject(Subject), Subjects),
    maplist(subject_has_expected_status, Subjects).
test(the_verdict_carries_a_citation) :-
    subject_profile(non_microenterprise_all_performed, Profile),
    decide_dora_rts_asset_management_and_cryptography(Profile, dora_rts_asset_management_and_cryptography_verdict(complete, [_FirstCitation|_OtherCitations])).
test(required_reads_out_twenty_four_duties_for_a_non_microenterprise) :-
    subject_profile(non_microenterprise_all_performed, Profile),
    findall(Result - Citations, rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations), [required(Duties) - RequiredCitations]),
    length(Duties, 24),
    Duties = [ict_asset_management_policy, ict_asset_lifecycle_monitoring_and_management, ict_asset_records, legacy_ict_system_risk_assessment_records, ict_asset_management_procedure|_],
    last(Duties, prompt_certificate_renewal),
    length(RequiredCitations, 14).
test(required_reads_out_twenty_three_duties_for_a_microenterprise) :-
    subject_profile(microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), Citations),
    length(Duties, 23),
    Duties = [ict_asset_management_policy, ict_asset_lifecycle_monitoring_and_management, ict_asset_records, ict_asset_management_procedure|_],
    length(Citations, 14),
    member(cite(eu_reg_2024_1774_art_4_2), Citations).
test(required_reads_out_the_gate_answer) :-
    subject_profile(article_16_1_entity, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations),
    Result == simplified_framework_entity,
    Citations == [cite(eu_reg_2022_2554_art_16_1)].
test(required_asks_the_trigger_when_it_is_unstated) :-
    subject_profile(trigger_unstated_legacy_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations),
    Result == indeterminate([financial_entity_is_microenterprise]),
    Citations == [].
test(outstanding_reads_out_the_failing_duties_in_duty_order) :-
    subject_profile(several_duties_outstanding, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([cryptographic_technique_selection_criteria, mitigation_where_leading_practices_not_followed, certificate_register]),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_6_3), cite(eu_reg_2024_1774_art_7_4)]).
test(outstanding_reads_out_none_outstanding) :-
    subject_profile(microenterprise_legacy_records_missing, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations),
    Result == none_outstanding,
    length(Citations, 14).
test(outstanding_reads_out_the_legacy_duty_for_a_non_microenterprise) :-
    subject_profile(non_microenterprise_legacy_records_missing, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([legacy_ict_system_risk_assessment_records]),
    Citations == [cite(eu_reg_2024_1774_art_4_2_c)].
test(outstanding_asks_the_trigger_despite_a_false_duty) :-
    subject_profile(one_duty_false_others_unstated, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations),
    Result == indeterminate([financial_entity_is_microenterprise]),
    Citations == [].
test(complete_refers_with_every_present_pair_in_root_order) :-
    subject_profile(unsure_certificate_renewal, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, needs_legal_review(_Reason, [inputs_relied_on(Pairs)]), []),
    length(Pairs, 26),
    Pairs = [financial_entity_is_article_16_1_entity - false, financial_entity_is_microenterprise - false|_],
    last(Pairs, certificates_renewed_promptly_before_expiration - unsure).
test(input_problems_read_out_with_empty_citations) :-
    subject_profile(gate_stated_twice, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, Result, Citations),
    Result == input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]),
    Citations == [].

cp_test_names([every_subject_reads_out_its_expected_status, the_verdict_carries_a_citation, required_reads_out_twenty_four_duties_for_a_non_microenterprise, required_reads_out_twenty_three_duties_for_a_microenterprise, required_reads_out_the_gate_answer, required_asks_the_trigger_when_it_is_unstated, outstanding_reads_out_the_failing_duties_in_duty_order, outstanding_reads_out_none_outstanding, outstanding_reads_out_the_legacy_duty_for_a_non_microenterprise, outstanding_asks_the_trigger_despite_a_false_duty, complete_refers_with_every_present_pair_in_root_order, input_problems_read_out_with_empty_citations]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
