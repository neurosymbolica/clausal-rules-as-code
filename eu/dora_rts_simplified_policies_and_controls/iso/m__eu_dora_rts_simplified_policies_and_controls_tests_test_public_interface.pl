% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [decide_dora_rts_simplified_policies_and_controls/2, dora_rts_simplified_policies_and_controls_status/2, dora_rts_simplified_policies_and_controls_checklist/2, dora_rts_simplified_policies_and_controls_decision_resolvable/1, dora_rts_simplified_policies_and_controls_status_values/1]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_subject/1, dora_rts_simplified_policies_and_controls_profile_for/2, dora_rts_simplified_policies_and_controls_assess/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [simplified_policies_and_controls_duties_required/3, simplified_policies_and_controls_duties_complete/3, simplified_policies_and_controls_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_kernel, [dora_rts_simplified_policies_and_controls_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_queries, [dora_rts_simplified_policies_and_controls_what_if/4, dora_rts_simplified_policies_and_controls_compliance_check/3, dora_rts_simplified_policies_and_controls_profile_keys/1]).

subject_statuses(Subject, Statuses) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    findall(Status, dora_rts_simplified_policies_and_controls_status(Profile, Status), Statuses).

subject_citations(Subject, Citations) :-
    dora_rts_simplified_policies_and_controls_assess(Subject, dora_rts_simplified_policies_and_controls_verdict(_, Citations)).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_simplified_policies_and_controls_subject(Subject), Subjects).

decides_once(Subject) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    findall(Verdict, decide_dora_rts_simplified_policies_and_controls(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

has_checklist(Subject) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, [_|_]).

cited_item(item(_, _, cite(_))).

fixed_twenty(Citations) :-
    sort(Citations, Sorted),
    length(Sorted, 20),
    member(cite(eu_reg_2022_2554_art_16_1), Sorted),
    member(cite(eu_reg_2024_1774_art_32_3), Sorted),
    member(cite(eu_reg_2024_1774_art_35), Sorted).

with_provenance(Pairs, Clause, Citations, [inputs_relied_on(Pairs), provenance(Clause, Citations)]).

test(fourteen_subjects_are_registered) :-
    all_subjects(Subjects),
    length(Subjects, 14).
test(every_subject_decides_exactly_once) :-
    all_subjects(Subjects),
    maplist(decides_once, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    all_subjects(Subjects),
    maplist(has_checklist, Subjects).
test(every_subject_is_resolvable) :-
    all_subjects(Subjects),
    maplist(dora_rts_simplified_policies_and_controls_profile_for, Subjects, Profiles),
    maplist(dora_rts_simplified_policies_and_controls_decision_resolvable, Profiles).
test(all_duties_performed_is_complete) :-
    subject_statuses(all_duties_performed, Statuses),
    Statuses == [complete].
test(all_duties_performed_is_a_final_status_value) :-
    subject_statuses(all_duties_performed, [Status]),
    dora_rts_simplified_policies_and_controls_status_values(Values),
    member(Status, Values).
test(all_duties_performed_cites_the_fixed_twenty) :-
    subject_citations(all_duties_performed, Citations),
    fixed_twenty(Citations).
test(one_duty_not_performed_is_incomplete) :-
    subject_statuses(one_duty_not_performed, Statuses),
    Statuses == [incomplete].
test(one_duty_not_performed_cites_the_fixed_twenty) :-
    subject_citations(one_duty_not_performed, Citations),
    fixed_twenty(Citations).
test(article_16_1_entity_false_is_not_article_16_1_entity) :-
    subject_statuses(article_16_1_entity_false, Statuses),
    Statuses == [not_article_16_1_entity].
test(article_16_1_entity_false_cites_article_16_1_only) :-
    subject_citations(article_16_1_entity_false, Citations),
    Citations == [cite(eu_reg_2022_2554_art_16_1)].
test(gate_not_stated_asks_for_the_gate) :-
    subject_statuses(gate_not_stated, Statuses),
    Statuses == [indeterminate([financial_entity_is_article_16_1_entity])].
test(gate_not_stated_has_no_citations) :-
    subject_citations(gate_not_stated, Citations),
    Citations == [].
test(gate_not_stated_is_asked_before_a_duty_not_performed) :-
    subject_statuses(gate_not_stated_with_duty_not_performed, Statuses),
    Statuses == [indeterminate([financial_entity_is_article_16_1_entity])].
test(one_duty_not_stated_names_that_key) :-
    subject_statuses(one_duty_not_stated, Statuses),
    Statuses == [indeterminate([user_accountability_ensured])].
test(one_duty_unsure_goes_to_a_lawyer) :-
    subject_statuses(one_duty_unsure, [Status]),
    Status = needs_legal_review(open_textured(premises_and_data_centres_protected, cite(eu_reg_2024_1774_art_32_2)), [inputs_relied_on(Pairs)]),
    length(Pairs, 52),
    Pairs = [financial_entity_is_article_16_1_entity - true|_],
    member(premises_and_data_centres_protected - unsure, Pairs).
test(one_duty_unsure_has_no_citations) :-
    subject_citations(one_duty_unsure, Citations),
    Citations == [].
test(provenance_is_the_optional_unscored_context_item) :-
    subject_statuses(one_duty_unsure, [needs_legal_review(Reason, [inputs_relied_on(Pairs)])]),
    Reason = open_textured(premises_and_data_centres_protected, cite(eu_reg_2024_1774_art_32_2)),
    with_provenance(Pairs, complete_route, [cite(eu_reg_2024_1774_art_32_2)], Context),
    Context = [inputs_relied_on(ScoredPairs)|Optional],
    ScoredPairs == Pairs,
    Optional = [provenance(complete_route, [cite(eu_reg_2024_1774_art_32_2)])],
    functor(provenance(complete_route, []), provenance, 2).
test(an_absent_key_is_named_before_an_unsure_one) :-
    subject_statuses(unsure_with_later_duty_not_stated, Statuses),
    Statuses == [indeterminate([teleworking_and_private_device_measures_implemented])].
test(a_duty_not_performed_decides_before_an_unsure_one) :-
    subject_statuses(duty_not_performed_and_duty_unsure, Statuses),
    Statuses == [incomplete].
test(two_duties_not_performed_is_incomplete) :-
    subject_statuses(two_duties_not_performed, Statuses),
    Statuses == [incomplete].
test(microenterprise_key_is_an_unknown_key) :-
    subject_statuses(microenterprise_key_given, Statuses),
    Statuses == [input_problems([unknown_key(financial_entity_is_microenterprise)])].
test(gate_given_twice_is_a_duplicate_key) :-
    subject_statuses(gate_given_twice, Statuses),
    Statuses == [input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])].
test(gate_unsure_is_a_wrong_type) :-
    subject_statuses(gate_unsure, Statuses),
    Statuses == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)])].
test(not_an_attribute_list_is_a_wrong_type_profile) :-
    subject_statuses(not_an_attribute_list, Statuses),
    Statuses == [input_problems([wrong_type(profile)])].
test(required_lists_all_fifty_one_duties_in_order) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 51),
    Duties = [internal_governance_and_control_framework|_],
    last(Duties, teleworking_and_private_devices),
    fixed_twenty(Citations).
test(required_for_a_non_entity_is_not_article_16_1_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_required(Profile, Result, Citations), Answers),
    Answers == [not_article_16_1_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(complete_query_agrees_with_the_verdict) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    findall(Result, simplified_policies_and_controls_duties_complete(Profile, Result, _), Results),
    Results == [incomplete].
test(outstanding_none_when_all_performed) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Result, simplified_policies_and_controls_duties_outstanding(Profile, Result, _), Results),
    Results == [none_outstanding].
test(outstanding_lists_one_duty_with_its_citation) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([teleworking_and_private_devices]) - [cite(eu_reg_2024_1774_art_35)]].
test(outstanding_lists_two_duties_in_duty_order) :-
    dora_rts_simplified_policies_and_controls_profile_for(two_duties_not_performed, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations), [Result - Citations]),
    Result == outstanding([protection_of_premises_and_data_centres, secure_data_deletion]),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_32_2), cite(eu_reg_2024_1774_art_32_3), cite(eu_reg_2024_1774_art_35)].
test(outstanding_refers_where_complete_decides) :-
    dora_rts_simplified_policies_and_controls_profile_for(duty_not_performed_and_duty_unsure, Profile),
    findall(Result, simplified_policies_and_controls_duties_outstanding(Profile, Result, []), [Result]),
    Result = needs_legal_review(open_textured(user_accountability_ensured, cite(eu_reg_2024_1774_art_33)), [inputs_relied_on(_)]).
test(input_check_refuses_a_non_list) :-
    dora_rts_simplified_policies_and_controls_input_problems(entity_without_profile, Problems),
    Problems == [wrong_type(profile)].
test(input_check_accepts_the_performed_profile) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_input_problems(Profile, []).
test(profile_keys_are_fifty_two) :-
    dora_rts_simplified_policies_and_controls_profile_keys(Keys),
    length(Keys, 52).
test(checklist_cites_every_item) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, Items),
    length(Items, 52),
    maplist(cited_item, Items).
test(checklist_marks_the_duty_not_performed) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, Items),
    member(item(teleworking_and_private_devices, unmet(not_performed), cite(eu_reg_2024_1774_art_35)), Items).
test(what_if_performing_the_missing_duty_completes) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    findall(Status, dora_rts_simplified_policies_and_controls_what_if(Profile, teleworking_and_private_device_measures_implemented, true, Status), Statuses),
    Statuses == [complete].
test(what_if_the_gate_is_false) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_what_if(Profile, financial_entity_is_article_16_1_entity, false, not_article_16_1_entity).
test(omitting_a_duty_is_forbidden_for_an_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Verdict, dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(event_logging), Verdict), Verdicts),
    Verdicts == [compliance(forbidden, [cite(eu_reg_2024_1774_art_34)])].
test(performing_a_duty_is_permitted_for_an_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_compliance_check(Profile, perform(event_logging), compliance(permitted, _)).
test(omitting_a_duty_is_permitted_for_a_non_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(event_logging), compliance(permitted, [cite(eu_reg_2022_2554_art_16_1)])).

test(one_duty_not_performed_is_not_complete, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, complete).
test(article_16_1_entity_false_is_not_complete, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, complete).
test(gate_not_stated_with_duty_not_performed_is_not_incomplete, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(gate_not_stated_with_duty_not_performed, Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, incomplete).
test(the_referral_carries_no_provenance_item, fail) :-
    subject_statuses(one_duty_unsure, [needs_legal_review(_, Context)]),
    member(provenance(_, _), Context).
test(microenterprise_key_given_is_not_complete, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(microenterprise_key_given, Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, complete).
test(checklist_of_all_performed_has_no_unmet_item, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, Items),
    member(item(_, unmet(_), _), Items).
test(omitting_a_duty_is_not_forbidden_for_a_non_entity, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(event_logging), compliance(forbidden, _)).

cp_test_names([fourteen_subjects_are_registered, every_subject_decides_exactly_once, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, all_duties_performed_is_complete, all_duties_performed_is_a_final_status_value, all_duties_performed_cites_the_fixed_twenty, one_duty_not_performed_is_incomplete, one_duty_not_performed_cites_the_fixed_twenty, article_16_1_entity_false_is_not_article_16_1_entity, article_16_1_entity_false_cites_article_16_1_only, gate_not_stated_asks_for_the_gate, gate_not_stated_has_no_citations, gate_not_stated_is_asked_before_a_duty_not_performed, one_duty_not_stated_names_that_key, one_duty_unsure_goes_to_a_lawyer, one_duty_unsure_has_no_citations, provenance_is_the_optional_unscored_context_item, an_absent_key_is_named_before_an_unsure_one, a_duty_not_performed_decides_before_an_unsure_one, two_duties_not_performed_is_incomplete, microenterprise_key_is_an_unknown_key, gate_given_twice_is_a_duplicate_key, gate_unsure_is_a_wrong_type, not_an_attribute_list_is_a_wrong_type_profile, required_lists_all_fifty_one_duties_in_order, required_for_a_non_entity_is_not_article_16_1_entity, complete_query_agrees_with_the_verdict, outstanding_none_when_all_performed, outstanding_lists_one_duty_with_its_citation, outstanding_lists_two_duties_in_duty_order, outstanding_refers_where_complete_decides, input_check_refuses_a_non_list, input_check_accepts_the_performed_profile, profile_keys_are_fifty_two, checklist_cites_every_item, checklist_marks_the_duty_not_performed, what_if_performing_the_missing_duty_completes, what_if_the_gate_is_false, omitting_a_duty_is_forbidden_for_an_entity, performing_a_duty_is_permitted_for_an_entity, omitting_a_duty_is_permitted_for_a_non_entity]).
cp_test_fail_names([one_duty_not_performed_is_not_complete, article_16_1_entity_false_is_not_complete, gate_not_stated_with_duty_not_performed_is_not_incomplete, the_referral_carries_no_provenance_item, microenterprise_key_given_is_not_complete, checklist_of_all_performed_has_no_unmet_item, omitting_a_duty_is_not_forbidden_for_a_non_entity]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
