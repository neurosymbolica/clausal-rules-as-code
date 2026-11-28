% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [decide_dora_ict_third_party_contract_policy_assessment_and_exit/2, dora_ict_third_party_contract_policy_assessment_and_exit_status/2, dora_ict_third_party_contract_policy_assessment_and_exit_checklist/2, dora_ict_third_party_contract_policy_assessment_and_exit_decision_resolvable/1, dora_ict_third_party_contract_policy_assessment_and_exit_status_values/1]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_subject/1, dora_ict_third_party_contract_policy_assessment_and_exit_profile_for/2, dora_ict_third_party_contract_policy_assessment_and_exit_assess/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [ict_third_party_contract_policy_assessment_and_exit_duties_required/3, ict_third_party_contract_policy_assessment_and_exit_duties_complete/3, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_queries, [dora_ict_third_party_contract_policy_assessment_and_exit_profile_keys/1, dora_ict_third_party_contract_policy_assessment_and_exit_what_if/4, dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check/3, dora_ict_third_party_contract_policy_assessment_and_exit_eligibility/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_kernel, [dora_ict_third_party_contract_policy_assessment_and_exit_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_expected/3]).

query_answers(required, Profile, Answers) :-
    findall(Result, ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, _), Answers).
query_answers(complete, Profile, Answers) :-
    findall(Result, ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, _), Answers).
query_answers(outstanding, Profile, Answers) :-
    findall(Result, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, _), Answers).

fixture_matches(Query, Subject) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(Subject, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_expected(Subject, Query, Expected),
    query_answers(Query, Profile, Answers),
    Answers == [Expected].

all_subjects(Subjects) :-
    findall(Subject, dora_ict_third_party_contract_policy_assessment_and_exit_subject(Subject), Subjects),
    Subjects = [_|_].

subject_profile(Subject, Profile) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(Subject, Profile).

status_in_vocabulary(Subject) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(Subject, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(Status, _)),
    dora_ict_third_party_contract_policy_assessment_and_exit_status_values(StatusValues),
    functor(Status, StatusName, _),
    member(StatusName, StatusValues).

well_formed_checklist(Subject) :-
    subject_profile(Subject, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, Problems),
    checklist_when(Problems, Profile).

checklist_when([], Profile) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items),
    length(Items, 42),
    maplist(cited_item, Items).
checklist_when([_|_], _).

cited_item(item(_, _, cite(_))).

complete_citations(Subject, Citations) :-
    subject_profile(Subject, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, _, Citations).

test(every_fixture_answers_its_expected_required_result) :-
    all_subjects(Subjects),
    maplist(fixture_matches(required), Subjects).
test(every_fixture_answers_its_expected_complete_result) :-
    all_subjects(Subjects),
    maplist(fixture_matches(complete), Subjects).
test(every_fixture_answers_its_expected_outstanding_result) :-
    all_subjects(Subjects),
    maplist(fixture_matches(outstanding), Subjects).
test(every_fixture_verdict_is_in_the_status_vocabulary) :-
    all_subjects(Subjects),
    maplist(status_in_vocabulary, Subjects).
test(every_well_formed_fixture_has_a_cited_checklist_of_forty_two_items) :-
    all_subjects(Subjects),
    maplist(well_formed_checklist, Subjects).
test(every_fixture_is_resolvable) :-
    all_subjects(Subjects),
    maplist(subject_profile, Subjects, Profiles),
    maplist(dora_ict_third_party_contract_policy_assessment_and_exit_decision_resolvable, Profiles).
test(an_article_16_1_entity_needs_no_policy) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(exempt_article_16_1_entity, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(policy_not_required, [cite(eu_reg_2022_2554_art_28_2)])).
test(near_miss_entity_outside_the_exemptions_is_complete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(all_performed_without_intra_group, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(complete, Citations)),
    length(Citations, 17).
test(a_microenterprise_needs_no_policy) :-
    subject_profile(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_status(Profile, policy_not_required).
test(an_unsure_microenterprise_value_is_refused) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(microenterprise_unsure_is_wrong_type, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(input_problems([wrong_type(financial_entity_is_microenterprise)]), [])).
test(an_absent_article_16_1_key_is_asked_first) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(article_16_1_absent, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(near_miss_absent_article_16_1_key_with_microenterprise_is_exempt) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(article_16_1_absent_microenterprise_true, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(policy_not_required, [cite(eu_reg_2022_2554_art_28_2)])).
test(a_duty_not_performed_is_incomplete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(renewal_process_not_performed, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(incomplete, Citations)),
    length(Citations, 17).
test(a_false_duty_decides_before_absent_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(one_duty_false_others_absent, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(incomplete, _)).
test(near_miss_true_duty_with_absent_keys_asks_the_first_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(one_duty_true_others_absent, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(indeterminate([policy_requires_business_needs_defined_before_arrangement]), [])).
test(the_triggered_duty_false_counts_when_intra_group_services_are_used) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(several_outstanding, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(incomplete, _)).
test(near_miss_the_triggered_duty_false_drops_out_without_intra_group_services) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(intra_group_duty_false_trigger_false, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(complete, _)).
test(an_unsure_judgement_goes_to_a_lawyer) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(unsure_exit_plan_circumstances, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(needs_legal_review(open_textured(exit_plan_takes_into_account_listed_circumstances, cite(eu_reg_2024_1773_art_10)), [inputs_relied_on(Pairs)]), [])),
    length(Pairs, 45).
test(near_miss_unsure_beside_a_false_duty_is_incomplete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(unsure_beside_false, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(incomplete, _)).
test(near_miss_unsure_beside_an_absent_key_names_the_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(unsure_beside_absent, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(indeterminate([policy_specifies_renewal_process]), [])).
test(an_unsure_point_duty_refers_with_its_point_citation) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(unsure_point_duty, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(needs_legal_review(open_textured(policy_ensures_provider_reports, cite(eu_reg_2024_1773_art_9_2_a)), _), [])).
test(a_referral_context_holds_only_inputs_relied_on) :-
    subject_profile(unsure_point_duty, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, needs_legal_review(_, Context), []),
    Context = [inputs_relied_on(_)].
test(the_trigger_waits_behind_an_absent_applying_duty_in_complete) :-
    subject_profile(trigger_behind_absent_renewal, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, indeterminate([policy_specifies_renewal_process]), []).
test(the_trigger_is_first_in_outstanding) :-
    subject_profile(trigger_behind_absent_renewal, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, indeterminate([ict_services_provided_by_intra_group_service_providers]), []).
test(near_miss_a_false_intra_group_duty_brings_the_trigger_forward) :-
    subject_profile(intra_group_duty_false_trigger_absent, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, indeterminate([ict_services_provided_by_intra_group_service_providers]), []).
test(the_fixed_citations_do_not_depend_on_the_trigger) :-
    complete_citations(all_performed_with_intra_group, WithTrigger),
    complete_citations(all_performed_without_intra_group, WithoutTrigger),
    clausal_msort(WithTrigger, SortedWith),
    clausal_msort(WithoutTrigger, SortedWithout),
    SortedWith == SortedWithout,
    member(cite(eu_reg_2024_1773_art_7_2), SortedWith).
test(required_cites_seventeen_paragraphs_with_intra_group_services) :-
    subject_profile(all_performed_with_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, required(_), Citations),
    length(Citations, 17).
test(required_cites_sixteen_paragraphs_without_intra_group_services) :-
    subject_profile(all_performed_without_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, required(_), Citations),
    length(Citations, 16).
test(outstanding_cites_each_outstanding_duty_once) :-
    subject_profile(several_outstanding, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, outstanding(_), Citations),
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2024_1773_art_7_2), cite(eu_reg_2024_1773_art_8_4), cite(eu_reg_2024_1773_art_9_2), cite(eu_reg_2024_1773_art_9_2_a)],
    length(Citations, 4).
test(a_status_compound_has_no_citations) :-
    subject_profile(article_16_1_absent, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, _, Citations),
    Citations == [].
test(the_checklist_marks_the_failing_duty_with_its_citation) :-
    subject_profile(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items),
    member(item(renewal_process, unmet(duty_not_performed), cite(eu_reg_2024_1773_art_8_4)), Items),
    member(item(objective_intra_group_conditions, inapplicable, cite(eu_reg_2024_1773_art_7_2)), Items),
    member(item(business_needs_defined_before_arrangement, met, cite(eu_reg_2024_1773_art_5_1)), Items).
test(eligibility_is_complete_when_every_duty_is_performed) :-
    subject_profile(all_performed_with_intra_group, Profile),
    findall(Decision, dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, Decision), Decisions),
    Decisions == [complete].
test(eligibility_is_incomplete_when_a_duty_fails) :-
    subject_profile(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, incomplete).
test(eligibility_is_undetermined_when_keys_are_absent) :-
    subject_profile(one_duty_true_others_absent, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, undetermined).
test(eligibility_of_an_exempt_entity) :-
    subject_profile(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, policy_not_required).
test(eligibility_of_a_malformed_profile) :-
    subject_profile(not_an_attribute_list, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, input_problems([wrong_type(profile)])).
test(the_intra_group_duty_binds_when_intra_group_services_are_used) :-
    subject_profile(all_performed_with_intra_group, Profile),
    findall(Verdict, dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, objective_intra_group_conditions, Verdict), Verdicts),
    Verdicts == [required].
test(near_miss_the_intra_group_duty_does_not_bind_without_them) :-
    subject_profile(all_performed_without_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, objective_intra_group_conditions, not_required).
test(an_exempt_entity_need_not_adopt_the_policy) :-
    subject_profile(exempt_article_16_1_entity, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, adopt_policy, not_required).
test(near_miss_a_non_exempt_entity_must_adopt_the_policy) :-
    subject_profile(all_performed_without_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, adopt_policy, required).
test(an_absent_trigger_leaves_the_compliance_check_open) :-
    subject_profile(trigger_absent_all_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, renewal_process, indeterminate([ict_services_provided_by_intra_group_service_providers])).
test(performing_the_missing_duty_makes_the_duties_complete) :-
    subject_profile(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, policy_specifies_renewal_process, true, complete).
test(becoming_a_microenterprise_removes_the_policy) :-
    subject_profile(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, financial_entity_is_microenterprise, true, policy_not_required).
test(the_schema_lists_forty_five_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_keys(ProfileKeys),
    length(ProfileKeys, 45).
test(a_well_formed_fixture_has_no_problems) :-
    subject_profile(all_performed_with_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, []).
test(a_repeated_contract_key_is_duplicate_key_whatever_its_values) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, true), attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [duplicate_key(financial_entity_is_microenterprise)].
test(near_miss_a_single_contract_key_is_not_duplicate_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, true)], Problems),
    Problems == [].
test(an_unbound_key_is_reported_as_given) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(UnboundKey, anything)], [unknown_key(ReportedKey)]),
    ReportedKey == UnboundKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(7, x), attribute(7.0, y)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(policy_specifies_renewal_process, _)], [wrong_type(policy_specifies_renewal_process)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, false)|_], [wrong_type(profile)]).
test(a_unsure_trigger_is_wrong_type) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(ict_services_provided_by_intra_group_service_providers, unsure)], [wrong_type(ict_services_provided_by_intra_group_service_providers)]).
test(near_miss_a_unsure_judgement_is_well_typed) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(policy_specifies_renewal_process, unsure)], []).

test(an_article_16_1_entity_is_not_complete, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(exempt_article_16_1_entity, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(complete, _)).
test(near_miss_entity_outside_the_exemptions_is_not_exempt, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(all_performed_without_intra_group, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(policy_not_required, _)).
test(a_duty_not_performed_is_not_complete, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_assess(renewal_process_not_performed, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(complete, _)).
test(a_referral_context_carries_no_provenance_item, fail) :-
    subject_profile(unsure_point_duty, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, needs_legal_review(_, Context), []),
    member(provenance(_, _), Context).
test(required_without_intra_group_services_does_not_cite_article_7_2, fail) :-
    subject_profile(all_performed_without_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, required(_), Citations),
    member(cite(eu_reg_2024_1773_art_7_2), Citations).
test(a_malformed_profile_has_no_checklist, fail) :-
    subject_profile(malformed_profile, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, _).
test(an_unknown_action_has_no_compliance_verdict, fail) :-
    subject_profile(all_performed_without_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, eat_lunch, _).

cp_test_names([every_fixture_answers_its_expected_required_result, every_fixture_answers_its_expected_complete_result, every_fixture_answers_its_expected_outstanding_result, every_fixture_verdict_is_in_the_status_vocabulary, every_well_formed_fixture_has_a_cited_checklist_of_forty_two_items, every_fixture_is_resolvable, an_article_16_1_entity_needs_no_policy, near_miss_entity_outside_the_exemptions_is_complete, a_microenterprise_needs_no_policy, an_unsure_microenterprise_value_is_refused, an_absent_article_16_1_key_is_asked_first, near_miss_absent_article_16_1_key_with_microenterprise_is_exempt, a_duty_not_performed_is_incomplete, a_false_duty_decides_before_absent_keys, near_miss_true_duty_with_absent_keys_asks_the_first_key, the_triggered_duty_false_counts_when_intra_group_services_are_used, near_miss_the_triggered_duty_false_drops_out_without_intra_group_services, an_unsure_judgement_goes_to_a_lawyer, near_miss_unsure_beside_a_false_duty_is_incomplete, near_miss_unsure_beside_an_absent_key_names_the_key, an_unsure_point_duty_refers_with_its_point_citation, a_referral_context_holds_only_inputs_relied_on, the_trigger_waits_behind_an_absent_applying_duty_in_complete, the_trigger_is_first_in_outstanding, near_miss_a_false_intra_group_duty_brings_the_trigger_forward, the_fixed_citations_do_not_depend_on_the_trigger, required_cites_seventeen_paragraphs_with_intra_group_services, required_cites_sixteen_paragraphs_without_intra_group_services, outstanding_cites_each_outstanding_duty_once, a_status_compound_has_no_citations, the_checklist_marks_the_failing_duty_with_its_citation, eligibility_is_complete_when_every_duty_is_performed, eligibility_is_incomplete_when_a_duty_fails, eligibility_is_undetermined_when_keys_are_absent, eligibility_of_an_exempt_entity, eligibility_of_a_malformed_profile, the_intra_group_duty_binds_when_intra_group_services_are_used, near_miss_the_intra_group_duty_does_not_bind_without_them, an_exempt_entity_need_not_adopt_the_policy, near_miss_a_non_exempt_entity_must_adopt_the_policy, an_absent_trigger_leaves_the_compliance_check_open, performing_the_missing_duty_makes_the_duties_complete, becoming_a_microenterprise_removes_the_policy, the_schema_lists_forty_five_keys, a_well_formed_fixture_has_no_problems, a_repeated_contract_key_is_duplicate_key_whatever_its_values, near_miss_a_single_contract_key_is_not_duplicate_key, an_unbound_key_is_reported_as_given, two_distinct_unbound_keys_are_two_keys, an_integer_and_a_float_key_are_two_keys, an_unbound_value_of_a_contract_key_is_wrong_type, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_unsure_trigger_is_wrong_type, near_miss_a_unsure_judgement_is_well_typed]).
cp_test_fail_names([an_article_16_1_entity_is_not_complete, near_miss_entity_outside_the_exemptions_is_not_exempt, a_duty_not_performed_is_not_complete, a_referral_context_carries_no_provenance_item, required_without_intra_group_services_does_not_cite_article_7_2, a_malformed_profile_has_no_checklist, an_unknown_action_has_no_compliance_verdict]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
