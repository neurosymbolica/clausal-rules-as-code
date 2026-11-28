% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [decide_dora_rts_asset_management_and_cryptography/2, dora_rts_asset_management_and_cryptography_status/2, dora_rts_asset_management_and_cryptography_checklist/2, dora_rts_asset_management_and_cryptography_decision_resolvable/1, dora_rts_asset_management_and_cryptography_status_values/1]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_subject/1, dora_rts_asset_management_and_cryptography_profile_for/2, dora_rts_asset_management_and_cryptography_assess/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [rts_asset_management_and_cryptography_duties_required/3, rts_asset_management_and_cryptography_duties_complete/3, rts_asset_management_and_cryptography_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_queries, [dora_rts_asset_management_and_cryptography_profile_keys/1, dora_rts_asset_management_and_cryptography_what_if/4]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_kernel, [dora_rts_asset_management_and_cryptography_input_problems/2]).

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

near_miss(non_microenterprise_all_performed, non_microenterprise_legacy_records_missing).
near_miss(microenterprise_legacy_records_missing, non_microenterprise_legacy_records_missing).
near_miss(microenterprise_legacy_records_missing, microenterprise_certificate_register_missing).
near_miss(article_16_1_entity, not_article_16_1_entity_all_false).
near_miss(non_microenterprise_all_performed, gate_unstated).
near_miss(non_microenterprise_all_performed, unsure_certificate_renewal).
near_miss(trigger_unstated_legacy_performed, trigger_unstated_legacy_unsure).
near_miss(one_duty_false_others_unstated, one_duty_performed_others_unstated).
near_miss(non_microenterprise_all_performed, several_duties_outstanding).
near_miss(microenterprise_all_performed, microenterprise_stated_unsure).
near_miss(non_microenterprise_all_performed, unknown_key_given).
near_miss(non_microenterprise_all_performed, gate_stated_twice).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_asset_management_and_cryptography_subject(Subject), Subjects).

single_status(Subject, Status) :-
    findall(Found, dora_rts_asset_management_and_cryptography_assess(Subject, dora_rts_asset_management_and_cryptography_verdict(Found, _)), Statuses),
    length(Statuses, 1),
    Statuses = [Status].

resolves_as_expected(Subject) :-
    expected_status(Subject, Expected),
    single_status(Subject, Status),
    subsumes_term(Expected, Status).

control_differs(Positive - Control) :-
    single_status(Positive, PositiveStatus),
    single_status(Control, ControlStatus),
    dif(PositiveStatus, ControlStatus).

status_name_is_known(Subject) :-
    single_status(Subject, Status),
    functor(Status, Name, _),
    dora_rts_asset_management_and_cryptography_status_values(StatusValues),
    member(Name, StatusValues).

checklist_non_empty(Subject) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    dora_rts_asset_management_and_cryptography_checklist(Profile, [_FirstItem|_OtherItems]).

resolvable(Subject) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    dora_rts_asset_management_and_cryptography_decision_resolvable(Profile).

profile_of(Subject, Profile) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile).

fixed_citation_set([cite(eu_reg_2024_1774_art_4_1), cite(eu_reg_2024_1774_art_4_2), cite(eu_reg_2024_1774_art_5_1), cite(eu_reg_2024_1774_art_5_2), cite(eu_reg_2024_1774_art_6_1), cite(eu_reg_2024_1774_art_6_2), cite(eu_reg_2024_1774_art_6_3), cite(eu_reg_2024_1774_art_6_4), cite(eu_reg_2024_1774_art_6_5), cite(eu_reg_2024_1774_art_7_1), cite(eu_reg_2024_1774_art_7_2), cite(eu_reg_2024_1774_art_7_3), cite(eu_reg_2024_1774_art_7_4), cite(eu_reg_2024_1774_art_7_5)]).

same_citation_set(Citations, Expected) :-
    clausal_msort(Citations, SortedCitations),
    clausal_msort(Expected, SortedExpected),
    SortedCitations == SortedExpected.

scored_context([inputs_relied_on(Pairs)], [inputs_relied_on(Pairs)]).
scored_context([inputs_relied_on(Pairs), provenance(_Clause, _Citations)], [inputs_relied_on(Pairs)]).

test(every_subject_has_an_expected_status) :-
    all_subjects(Subjects),
    length(Subjects, 17),
    maplist(expected_status_known, Subjects).
test(every_subject_resolves_to_its_expected_status_once) :-
    all_subjects(Subjects),
    maplist(resolves_as_expected, Subjects).
test(every_near_miss_control_gets_another_status) :-
    findall(Positive - Control, near_miss(Positive, Control), Pairs),
    Pairs = [_|_],
    maplist(control_differs, Pairs).
test(every_status_is_in_the_status_vocabulary) :-
    all_subjects(Subjects),
    maplist(status_name_is_known, Subjects).
test(every_checklist_is_non_empty) :-
    all_subjects(Subjects),
    maplist(checklist_non_empty, Subjects).
test(every_subject_is_resolvable) :-
    all_subjects(Subjects),
    maplist(resolvable, Subjects).
test(all_performed_non_microenterprise_is_complete_with_the_fixed_citations) :-
    dora_rts_asset_management_and_cryptography_assess(non_microenterprise_all_performed, dora_rts_asset_management_and_cryptography_verdict(complete, Citations)),
    fixed_citation_set(Expected),
    same_citation_set(Citations, Expected).
test(legacy_records_missing_non_microenterprise_is_incomplete) :-
    dora_rts_asset_management_and_cryptography_assess(non_microenterprise_legacy_records_missing, dora_rts_asset_management_and_cryptography_verdict(incomplete, Citations)),
    fixed_citation_set(Expected),
    same_citation_set(Citations, Expected).
test(legacy_records_missing_microenterprise_is_complete) :-
    profile_of(microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, complete).
test(article_16_1_entity_is_simplified_framework_entity) :-
    dora_rts_asset_management_and_cryptography_assess(article_16_1_entity, dora_rts_asset_management_and_cryptography_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(gate_unstated_asks_the_gate) :-
    dora_rts_asset_management_and_cryptography_assess(gate_unstated, dora_rts_asset_management_and_cryptography_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(unsure_renewal_goes_to_a_lawyer_with_every_pair) :-
    dora_rts_asset_management_and_cryptography_assess(unsure_certificate_renewal, dora_rts_asset_management_and_cryptography_verdict(needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), [inputs_relied_on(Pairs)]), [])),
    length(Pairs, 26),
    Pairs = [financial_entity_is_article_16_1_entity - false, financial_entity_is_microenterprise - false|_],
    last(Pairs, certificates_renewed_promptly_before_expiration - unsure).
test(provenance_item_is_optional_and_unscored) :-
    profile_of(unsure_certificate_renewal, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), Context), []),
    scored_context(Context, Scored),
    Scored == Context,
    WithProvenance = [inputs_relied_on(Pairs), provenance(complete_after_unsure, [cite(eu_reg_2024_1774_art_7_5)])],
    Context = [inputs_relied_on(Pairs)],
    scored_context(WithProvenance, ScoredWithProvenance),
    ScoredWithProvenance == Context.
test(trigger_unstated_with_legacy_performed_is_complete) :-
    profile_of(trigger_unstated_legacy_performed, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, complete).
test(trigger_unstated_with_legacy_unsure_asks_the_trigger) :-
    profile_of(trigger_unstated_legacy_unsure, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, indeterminate([financial_entity_is_microenterprise])),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(one_false_duty_decides_incomplete_before_absent_keys) :-
    profile_of(one_duty_false_others_unstated, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, incomplete).
test(one_performed_duty_asks_the_next_always_duty_key) :-
    profile_of(one_duty_performed_others_unstated, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, indeterminate([asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle])).
test(input_problems_come_first) :-
    dora_rts_asset_management_and_cryptography_assess(microenterprise_stated_unsure, dora_rts_asset_management_and_cryptography_verdict(input_problems([wrong_type(financial_entity_is_microenterprise)]), [])),
    dora_rts_asset_management_and_cryptography_assess(unknown_key_given, dora_rts_asset_management_and_cryptography_verdict(input_problems([unknown_key(financial_entity_type)]), [])),
    dora_rts_asset_management_and_cryptography_assess(gate_stated_twice, dora_rts_asset_management_and_cryptography_verdict(input_problems([duplicate_key(financial_entity_is_article_16_1_entity)]), [])).
test(input_check_is_clean_on_a_well_formed_fixture) :-
    profile_of(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_input_problems(Profile, []).
test(input_check_names_the_problem) :-
    profile_of(microenterprise_stated_unsure, Profile),
    dora_rts_asset_management_and_cryptography_input_problems(Profile, [wrong_type(financial_entity_is_microenterprise)]).
test(input_check_refuses_a_non_list) :-
    dora_rts_asset_management_and_cryptography_input_problems(not_a_list, [wrong_type(profile)]).
test(required_lists_twenty_four_duties_for_a_non_microenterprise) :-
    profile_of(non_microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), Citations),
    length(Duties, 24),
    Duties = [ict_asset_management_policy, ict_asset_lifecycle_monitoring_and_management, ict_asset_records, legacy_ict_system_risk_assessment_records|_],
    last(Duties, prompt_certificate_renewal),
    fixed_citation_set(Expected),
    same_citation_set(Citations, Expected).
test(required_lists_twenty_three_duties_for_a_microenterprise) :-
    profile_of(microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), Citations),
    length(Duties, 23),
    Duties = [ict_asset_management_policy, ict_asset_lifecycle_monitoring_and_management, ict_asset_records, ict_asset_management_procedure|_],
    member(cite(eu_reg_2024_1774_art_4_2), Citations).
test(outstanding_lists_the_failing_duties_in_duty_order) :-
    profile_of(several_duties_outstanding, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding(Duties), Citations),
    Duties == [cryptographic_technique_selection_criteria, mitigation_where_leading_practices_not_followed, certificate_register],
    same_citation_set(Citations, [cite(eu_reg_2024_1774_art_6_3), cite(eu_reg_2024_1774_art_7_4)]).
test(outstanding_names_the_legacy_duty) :-
    profile_of(non_microenterprise_legacy_records_missing, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding([legacy_ict_system_risk_assessment_records]), [cite(eu_reg_2024_1774_art_4_2_c)]).
test(none_outstanding_when_all_performed) :-
    profile_of(non_microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 14).
test(complete_query_agrees_with_the_facade) :-
    profile_of(several_duties_outstanding, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, incomplete, _),
    decide_dora_rts_asset_management_and_cryptography(Profile, dora_rts_asset_management_and_cryptography_verdict(incomplete, _)).
test(checklist_cites_every_duty_item) :-
    profile_of(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_checklist(Profile, Items),
    length(Items, 25),
    Items = [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|_],
    member(item(certificate_register, met, cite(eu_reg_2024_1774_art_7_4)), Items),
    maplist(item_is_cited, Items).
test(checklist_marks_the_missing_register_unmet) :-
    profile_of(microenterprise_certificate_register_missing, Profile),
    dora_rts_asset_management_and_cryptography_checklist(Profile, Items),
    member(item(certificate_register, unmet(certificate_register_created_maintained_and_kept_up_to_date), cite(eu_reg_2024_1774_art_7_4)), Items),
    member(item(legacy_ict_system_risk_assessment_records, inapplicable, cite(eu_reg_2024_1774_art_4_2_c)), Items).
test(what_if_performing_the_legacy_duty_makes_it_complete) :-
    profile_of(non_microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, asset_policy_prescribes_records_for_legacy_system_risk_assessment, true, complete).
test(what_if_becoming_a_microenterprise_makes_it_complete) :-
    profile_of(non_microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, financial_entity_is_microenterprise, true, complete).
test(what_if_keeping_the_legacy_duty_unperformed_stays_incomplete) :-
    profile_of(non_microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, asset_policy_prescribes_records_for_legacy_system_risk_assessment, false, incomplete).
test(profile_keys_are_the_twenty_six_contract_keys) :-
    dora_rts_asset_management_and_cryptography_profile_keys(Keys),
    length(Keys, 26),
    Keys = [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise|_].

expected_status_known(Subject) :-
    expected_status(Subject, _).

test(all_performed_non_microenterprise_is_not_incomplete, fail) :-
    dora_rts_asset_management_and_cryptography_assess(non_microenterprise_all_performed, dora_rts_asset_management_and_cryptography_verdict(incomplete, _)).
test(legacy_records_missing_microenterprise_is_not_incomplete, fail) :-
    profile_of(microenterprise_legacy_records_missing, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, incomplete).
test(article_16_1_entity_is_not_incomplete, fail) :-
    dora_rts_asset_management_and_cryptography_assess(article_16_1_entity, dora_rts_asset_management_and_cryptography_verdict(incomplete, _)).
test(gate_unstated_is_not_complete, fail) :-
    dora_rts_asset_management_and_cryptography_assess(gate_unstated, dora_rts_asset_management_and_cryptography_verdict(complete, _)).
test(provenance_item_is_not_part_of_the_scored_pairs, fail) :-
    profile_of(unsure_certificate_renewal, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, needs_legal_review(_, [inputs_relied_on(Pairs)]), []),
    member(provenance(_, _), Pairs).
test(required_for_a_microenterprise_omits_the_legacy_duty, fail) :-
    profile_of(microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), _),
    member(legacy_ict_system_risk_assessment_records, Duties).

item_is_cited(item(_, _, cite(_))).

cp_test_names([every_subject_has_an_expected_status, every_subject_resolves_to_its_expected_status_once, every_near_miss_control_gets_another_status, every_status_is_in_the_status_vocabulary, every_checklist_is_non_empty, every_subject_is_resolvable, all_performed_non_microenterprise_is_complete_with_the_fixed_citations, legacy_records_missing_non_microenterprise_is_incomplete, legacy_records_missing_microenterprise_is_complete, article_16_1_entity_is_simplified_framework_entity, gate_unstated_asks_the_gate, unsure_renewal_goes_to_a_lawyer_with_every_pair, provenance_item_is_optional_and_unscored, trigger_unstated_with_legacy_performed_is_complete, trigger_unstated_with_legacy_unsure_asks_the_trigger, one_false_duty_decides_incomplete_before_absent_keys, one_performed_duty_asks_the_next_always_duty_key, input_problems_come_first, input_check_is_clean_on_a_well_formed_fixture, input_check_names_the_problem, input_check_refuses_a_non_list, required_lists_twenty_four_duties_for_a_non_microenterprise, required_lists_twenty_three_duties_for_a_microenterprise, outstanding_lists_the_failing_duties_in_duty_order, outstanding_names_the_legacy_duty, none_outstanding_when_all_performed, complete_query_agrees_with_the_facade, checklist_cites_every_duty_item, checklist_marks_the_missing_register_unmet, what_if_performing_the_legacy_duty_makes_it_complete, what_if_becoming_a_microenterprise_makes_it_complete, what_if_keeping_the_legacy_duty_unperformed_stays_incomplete, profile_keys_are_the_twenty_six_contract_keys]).
cp_test_fail_names([all_performed_non_microenterprise_is_not_incomplete, legacy_records_missing_microenterprise_is_not_incomplete, article_16_1_entity_is_not_incomplete, gate_unstated_is_not_complete, provenance_item_is_not_part_of_the_scored_pairs, required_for_a_microenterprise_omits_the_legacy_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
