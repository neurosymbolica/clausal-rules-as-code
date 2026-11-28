% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [decide_dora_ict_third_party_contract_policy/2, dora_ict_third_party_contract_policy_status/2, dora_ict_third_party_contract_policy_checklist/2, dora_ict_third_party_contract_policy_decision_resolvable/1, dora_ict_third_party_contract_policy_status_values/1]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_subject/1, dora_ict_third_party_contract_policy_profile_for/2, dora_ict_third_party_contract_policy_assess/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [ict_third_party_contract_policy_duties_required/3, ict_third_party_contract_policy_duties_complete/3, ict_third_party_contract_policy_duties_outstanding/3]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_kernel, [dora_ict_third_party_contract_policy_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_queries, [dora_ict_third_party_contract_policy_what_if/4, dora_ict_third_party_contract_policy_eligibility/3, dora_ict_third_party_contract_policy_compliance_check/3, dora_ict_third_party_contract_policy_profile_keys/1]).

expected_status(all_duties_performed_not_parent, complete).
expected_status(one_duty_not_performed, incomplete).
expected_status(all_duties_performed_parent_undertaking, complete).
expected_status(group_duty_not_performed_parent_undertaking, incomplete).
expected_status(group_duty_not_performed_not_parent, complete).
expected_status(exempt_microenterprise, policy_not_required).
expected_status(exempt_article_16_1_entity, policy_not_required).
expected_status(nothing_stated, indeterminate).
expected_status(microenterprise_not_stated, indeterminate).
expected_status(one_duty_not_stated, indeterminate).
expected_status(parent_status_not_stated_group_duty_not_performed, indeterminate).
expected_status(parent_status_not_stated_group_duty_performed, complete).
expected_status(one_duty_unsure, needs_legal_review).
expected_status(unknown_key_given, input_problems).
expected_status(fact_key_given_unsure, input_problems).
expected_status(duty_key_given_twice, input_problems).

subject_has_status(Subject - Status) :-
    findall(Found, dora_ict_third_party_contract_policy_assess(Subject, dora_ict_third_party_contract_policy_verdict(Found, _)), Statuses),
    Statuses == [Status].

subject_profile(Subject, Profile) :-
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile).

answers_once(Subject) :-
    subject_profile(Subject, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, ict_third_party_contract_policy_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_ict_third_party_contract_policy_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

has_cited_checklist(Subject) :-
    subject_profile(Subject, Profile),
    dora_ict_third_party_contract_policy_checklist(Profile, [FirstItem|OtherItems]),
    maplist(cited_item, [FirstItem|OtherItems]).

cited_item(item(_, _, cite(_))).

provenance_item(provenance(_Clause, _Citations)).

resolves_to_a_known_status(Subject) :-
    subject_profile(Subject, Profile),
    dora_ict_third_party_contract_policy_decision_resolvable(Profile),
    dora_ict_third_party_contract_policy_status(Profile, Status),
    dora_ict_third_party_contract_policy_status_values(StatusValues),
    member(Status, StatusValues).

fixed_citation_set([cite(eu_reg_2022_2554_art_28_2), cite(eu_reg_2024_1773_art_1), cite(eu_reg_2024_1773_art_2), cite(eu_reg_2024_1773_art_3_1), cite(eu_reg_2024_1773_art_3_2), cite(eu_reg_2024_1773_art_3_3), cite(eu_reg_2024_1773_art_3_4), cite(eu_reg_2024_1773_art_3_5), cite(eu_reg_2024_1773_art_3_6), cite(eu_reg_2024_1773_art_3_7), cite(eu_reg_2024_1773_art_3_8), cite(eu_reg_2024_1773_art_4)]).

test(every_subject_has_an_expectation) :-
    findall(Subject, dora_ict_third_party_contract_policy_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected.
test(each_subject_gets_its_expected_status) :-
    findall(Subject - Status, expected_status(Subject, Status), Pairs),
    maplist(subject_has_status, Pairs).
test(every_subject_answers_each_query_once) :-
    findall(Subject, dora_ict_third_party_contract_policy_subject(Subject), Subjects),
    maplist(answers_once, Subjects).
test(every_subject_has_a_cited_checklist) :-
    findall(Subject, dora_ict_third_party_contract_policy_subject(Subject), Subjects),
    maplist(has_cited_checklist, Subjects).
test(every_subject_resolves_to_a_known_status) :-
    findall(Subject, dora_ict_third_party_contract_policy_subject(Subject), Subjects),
    maplist(resolves_to_a_known_status, Subjects).
test(all_performed_is_complete) :-
    dora_ict_third_party_contract_policy_assess(all_duties_performed_not_parent, dora_ict_third_party_contract_policy_verdict(complete, Citations)),
    fixed_citation_set(Fixed),
    clausal_msort(Citations, SortedCitations),
    clausal_msort(Fixed, SortedFixed),
    SortedCitations == SortedFixed.
test(one_duty_not_performed_is_incomplete_with_fixed_citations) :-
    dora_ict_third_party_contract_policy_assess(one_duty_not_performed, dora_ict_third_party_contract_policy_verdict(incomplete, Citations)),
    fixed_citation_set(Fixed),
    clausal_msort(Citations, SortedCitations),
    clausal_msort(Fixed, SortedFixed),
    SortedCitations == SortedFixed.
test(parent_with_group_duty_not_performed_is_incomplete) :-
    dora_ict_third_party_contract_policy_assess(group_duty_not_performed_parent_undertaking, dora_ict_third_party_contract_policy_verdict(incomplete, _)).
test(non_parent_with_group_duty_not_performed_is_complete) :-
    dora_ict_third_party_contract_policy_assess(group_duty_not_performed_not_parent, dora_ict_third_party_contract_policy_verdict(complete, _)).
test(microenterprise_needs_no_policy) :-
    subject_profile(exempt_microenterprise, Profile),
    ict_third_party_contract_policy_duties_required(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]),
    ict_third_party_contract_policy_duties_complete(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]),
    ict_third_party_contract_policy_duties_outstanding(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
test(article_16_1_entity_needs_no_policy) :-
    dora_ict_third_party_contract_policy_assess(exempt_article_16_1_entity, dora_ict_third_party_contract_policy_verdict(policy_not_required, [cite(eu_reg_2022_2554_art_28_2)])).
test(nothing_stated_asks_article_16_first) :-
    subject_profile(nothing_stated, Profile),
    ict_third_party_contract_policy_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    ict_third_party_contract_policy_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    ict_third_party_contract_policy_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(microenterprise_is_asked_second) :-
    subject_profile(microenterprise_not_stated, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(absent_duty_key_is_named) :-
    subject_profile(one_duty_not_stated, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, indeterminate([policy_sets_out_reporting_frequency]), []),
    ict_third_party_contract_policy_duties_outstanding(Profile, indeterminate([policy_sets_out_reporting_frequency]), []).
test(trigger_asked_when_group_duty_not_performed) :-
    subject_profile(parent_status_not_stated_group_duty_not_performed, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []),
    ict_third_party_contract_policy_duties_outstanding(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(trigger_not_needed_when_group_duty_performed) :-
    subject_profile(parent_status_not_stated_group_duty_performed, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, complete, _),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, _),
    ict_third_party_contract_policy_duties_required(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(unsure_judgement_is_referred) :-
    subject_profile(one_duty_unsure, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, needs_legal_review(open_textured(policy_requires_assessment_of_provider_sufficient_resources, cite(eu_reg_2024_1773_art_3_4)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 36),
    ict_third_party_contract_policy_duties_outstanding(Profile, needs_legal_review(open_textured(policy_requires_assessment_of_provider_sufficient_resources, cite(eu_reg_2024_1773_art_3_4)), _), []).
test(referral_context_items_are_relied_inputs_then_provenance) :-
    subject_profile(one_duty_unsure, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, needs_legal_review(_, [FirstItem|OtherItems]), []),
    FirstItem = inputs_relied_on(_),
    maplist(provenance_item, OtherItems),
    ict_third_party_contract_policy_duties_outstanding(Profile, needs_legal_review(_, [OutstandingFirst|OutstandingOthers]), []),
    OutstandingFirst = inputs_relied_on(_),
    maplist(provenance_item, OutstandingOthers).
test(provenance_term_has_clause_and_citations) :-
    Item = provenance(complete_missing_step, [cite(eu_reg_2024_1773_art_3_4)]),
    provenance_item(Item),
    functor(Item, provenance, 2).
test(required_without_group_duty) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_required(Profile, required(Duties), Citations),
    length(Duties, 32),
    length(Citations, 11).
test(required_with_group_duty) :-
    subject_profile(all_duties_performed_parent_undertaking, Profile),
    ict_third_party_contract_policy_duties_required(Profile, required([FirstDuty|OtherDuties]), Citations),
    FirstDuty == strategy_on_ict_third_party_risk,
    length([FirstDuty|OtherDuties], 33),
    member(group_application_of_policy, OtherDuties),
    length(Citations, 12).
test(outstanding_lists_the_failing_duty) :-
    subject_profile(one_duty_not_performed, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([reporting_frequency]), [cite(eu_reg_2024_1773_art_3_5)]).
test(outstanding_group_duty_for_parent) :-
    subject_profile(group_duty_not_performed_parent_undertaking, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([group_application_of_policy]), [cite(eu_reg_2024_1773_art_2)]).
test(no_outstanding_group_duty_for_non_parent) :-
    subject_profile(group_duty_not_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 12).
test(well_formed_profile_has_no_problem) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_input_problems(Profile, []).
test(unknown_key_is_an_input_problem) :-
    subject_profile(unknown_key_given, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, input_problems([unknown_key(dora_entity_type)]), []).
test(unsure_fact_key_is_wrong_type) :-
    subject_profile(fact_key_given_unsure, Profile),
    ict_third_party_contract_policy_duties_required(Profile, input_problems([wrong_type(financial_entity_is_microenterprise)]), []).
test(repeated_key_is_a_duplicate) :-
    subject_profile(duty_key_given_twice, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, input_problems([duplicate_key(policy_sets_out_reporting_frequency)]), []).
test(non_list_profile_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems(not_a_profile, [wrong_type(profile)]).
test(profile_keys_are_the_thirty_six) :-
    dora_ict_third_party_contract_policy_profile_keys(Keys),
    length(Keys, 36).
test(non_exempt_entity_is_eligible_with_cited_checklist) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, Checklist),
    length(Checklist, 33),
    maplist(cited_item, Checklist).
test(exempt_entity_is_ineligible) :-
    subject_profile(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, ineligible, [_|_]).
test(unstated_exemption_is_indeterminate) :-
    subject_profile(nothing_stated, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, indeterminate, [_|_]).
test(unstated_trigger_still_eligible) :-
    subject_profile(parent_status_not_stated_group_duty_performed, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, _).
test(applying_duty_is_obligatory) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, obligatory).
test(group_duty_not_obligatory_for_non_parent) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, not_obligatory).
test(group_duty_obligatory_for_parent) :-
    subject_profile(all_duties_performed_parent_undertaking, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, obligatory).
test(exemption_defeats_the_duty) :-
    subject_profile(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, not_obligatory).
test(unstated_trigger_leaves_group_duty_undetermined) :-
    subject_profile(parent_status_not_stated_group_duty_performed, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, undetermined),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, obligatory).
test(unstated_exemption_leaves_duty_undetermined) :-
    subject_profile(nothing_stated, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, undetermined).
test(what_if_performing_the_duty_completes) :-
    subject_profile(one_duty_not_performed, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, policy_sets_out_reporting_frequency, true, complete).
test(what_if_microenterprise_needs_no_policy) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, financial_entity_is_microenterprise, true, policy_not_required).
test(what_if_adds_an_absent_key) :-
    subject_profile(nothing_stated, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, financial_entity_is_article_16_1_entity, true, policy_not_required).
test(status_of_exempt_entity) :-
    subject_profile(exempt_article_16_1_entity, Profile),
    dora_ict_third_party_contract_policy_status(Profile, policy_not_required).
test(facade_verdict_of_parent_undertaking) :-
    subject_profile(all_duties_performed_parent_undertaking, Profile),
    decide_dora_ict_third_party_contract_policy(Profile, dora_ict_third_party_contract_policy_verdict(complete, _)).

test(all_performed_is_not_incomplete, fail) :-
    dora_ict_third_party_contract_policy_assess(all_duties_performed_not_parent, dora_ict_third_party_contract_policy_verdict(incomplete, _)).
test(one_duty_not_performed_is_not_complete, fail) :-
    dora_ict_third_party_contract_policy_assess(one_duty_not_performed, dora_ict_third_party_contract_policy_verdict(complete, _)).
test(non_parent_with_group_duty_not_performed_is_not_incomplete, fail) :-
    dora_ict_third_party_contract_policy_assess(group_duty_not_performed_not_parent, dora_ict_third_party_contract_policy_verdict(incomplete, _)).
test(non_exempt_entity_is_not_policy_not_required, fail) :-
    dora_ict_third_party_contract_policy_assess(all_duties_performed_not_parent, dora_ict_third_party_contract_policy_verdict(policy_not_required, _)).
test(trigger_not_needed_is_not_indeterminate, fail) :-
    dora_ict_third_party_contract_policy_assess(parent_status_not_stated_group_duty_performed, dora_ict_third_party_contract_policy_verdict(indeterminate, _)).
test(unsure_judgement_is_not_complete, fail) :-
    dora_ict_third_party_contract_policy_assess(one_duty_unsure, dora_ict_third_party_contract_policy_verdict(complete, _)).
test(relied_inputs_item_is_not_a_provenance_item, fail) :-
    provenance_item(inputs_relied_on([])).
test(required_without_group_duty_omits_it, fail) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_required(Profile, required(Duties), _),
    member(group_application_of_policy, Duties).
test(exempt_entity_is_not_eligible, fail) :-
    subject_profile(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, _).
test(exemption_defeats_the_duty_not_obligatory, fail) :-
    subject_profile(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, obligatory).
test(an_unlisted_action_has_no_compliance_verdict, fail) :-
    subject_profile(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, an_unlisted_action, _).

cp_test_names([every_subject_has_an_expectation, each_subject_gets_its_expected_status, every_subject_answers_each_query_once, every_subject_has_a_cited_checklist, every_subject_resolves_to_a_known_status, all_performed_is_complete, one_duty_not_performed_is_incomplete_with_fixed_citations, parent_with_group_duty_not_performed_is_incomplete, non_parent_with_group_duty_not_performed_is_complete, microenterprise_needs_no_policy, article_16_1_entity_needs_no_policy, nothing_stated_asks_article_16_first, microenterprise_is_asked_second, absent_duty_key_is_named, trigger_asked_when_group_duty_not_performed, trigger_not_needed_when_group_duty_performed, unsure_judgement_is_referred, referral_context_items_are_relied_inputs_then_provenance, provenance_term_has_clause_and_citations, required_without_group_duty, required_with_group_duty, outstanding_lists_the_failing_duty, outstanding_group_duty_for_parent, no_outstanding_group_duty_for_non_parent, well_formed_profile_has_no_problem, unknown_key_is_an_input_problem, unsure_fact_key_is_wrong_type, repeated_key_is_a_duplicate, non_list_profile_is_wrong_type, profile_keys_are_the_thirty_six, non_exempt_entity_is_eligible_with_cited_checklist, exempt_entity_is_ineligible, unstated_exemption_is_indeterminate, unstated_trigger_still_eligible, applying_duty_is_obligatory, group_duty_not_obligatory_for_non_parent, group_duty_obligatory_for_parent, exemption_defeats_the_duty, unstated_trigger_leaves_group_duty_undetermined, unstated_exemption_leaves_duty_undetermined, what_if_performing_the_duty_completes, what_if_microenterprise_needs_no_policy, what_if_adds_an_absent_key, status_of_exempt_entity, facade_verdict_of_parent_undertaking]).
cp_test_fail_names([all_performed_is_not_incomplete, one_duty_not_performed_is_not_complete, non_parent_with_group_duty_not_performed_is_not_incomplete, non_exempt_entity_is_not_policy_not_required, trigger_not_needed_is_not_indeterminate, unsure_judgement_is_not_complete, relied_inputs_item_is_not_a_provenance_item, required_without_group_duty_omits_it, exempt_entity_is_not_eligible, exemption_defeats_the_duty_not_obligatory, an_unlisted_action_has_no_compliance_verdict]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
