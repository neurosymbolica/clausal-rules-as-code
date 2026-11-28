% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [ict_change_management_duties_required/3, ict_change_management_duties_complete/3, ict_change_management_duties_outstanding/3, decide_dora_rts_change_management/2, dora_rts_change_management_status/2, dora_rts_change_management_checklist/2, dora_rts_change_management_decision_resolvable/1, dora_rts_change_management_status_values/1]).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_queries, [dora_rts_change_management_what_if/4]).
:- use_module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_subject/1, dora_rts_change_management_profile_for/2, dora_rts_change_management_assess/2]).

fixed_citations_sorted([cite(eu_reg_2024_1774_art_17_1), cite(eu_reg_2024_1774_art_17_2)]).

subject_status(Subject, Status, Citations) :-
    dora_rts_change_management_assess(Subject, dora_rts_change_management_verdict(Status, Citations)).

has_fixed_citations(Citations) :-
    fixed_citations_sorted(Fixed),
    clausal_msort(Citations, Fixed).

item_cited(item(_, _, cite(_))).

answers_once(Subject) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    findall(Result - Citations, ict_change_management_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, ict_change_management_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, ict_change_management_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_change_management_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

checklist_cited(Subject) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    dora_rts_change_management_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_cited, [FirstItem|OtherItems]).

resolvable(Subject) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    dora_rts_change_management_decision_resolvable(Profile).

test(an_article_16_1_entity_is_a_simplified_framework_entity) :-
    subject_status(article_16_1_entity, simplified_framework_entity, Citations),
    Citations == [cite(eu_reg_2022_2554_art_16_1)].
test(the_article_16_1_control_is_complete) :-
    subject_status(article_16_1_entity_control, complete, Citations),
    has_fixed_citations(Citations).
test(an_article_16_1_entity_has_no_required_duties) :-
    dora_rts_change_management_profile_for(article_16_1_entity, Profile),
    ict_change_management_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_change_management_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(an_absent_gate_is_named_first) :-
    subject_status(gate_absent, indeterminate([financial_entity_is_article_16_1_entity]), Citations),
    Citations == [].
test(an_absent_gate_is_named_in_every_query) :-
    dora_rts_change_management_profile_for(gate_absent, Profile),
    ict_change_management_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    ict_change_management_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(a_credit_institution_with_every_element_is_complete) :-
    subject_status(credit_institution_all_performed, complete, Citations),
    has_fixed_citations(Citations).
test(one_element_not_performed_is_incomplete) :-
    subject_status(credit_institution_one_not_performed, incomplete, Citations),
    has_fixed_citations(Citations).
test(the_element_not_performed_is_outstanding) :-
    dora_rts_change_management_profile_for(credit_institution_one_not_performed, Profile),
    ict_change_management_duties_outstanding(Profile, outstanding([independence_of_change_approval_functions]), [cite(eu_reg_2024_1774_art_17_1)]).
test(every_element_performed_leaves_none_outstanding) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    ict_change_management_duties_outstanding(Profile, none_outstanding, Citations),
    has_fixed_citations(Citations).
test(a_credit_institution_has_the_thirteen_elements) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    ict_change_management_duties_required(Profile, required(Duties), Citations),
    length(Duties, 13),
    Duties = [verification_of_ict_security_requirements|_],
    last(Duties, impact_of_change_on_ict_security_measures),
    Citations == [cite(eu_reg_2024_1774_art_17_1)].
test(a_tested_central_counterparty_is_complete) :-
    subject_status(central_counterparty_tested_after_significant_changes, complete, Citations),
    has_fixed_citations(Citations).
test(a_tested_central_counterparty_has_fifteen_duties) :-
    dora_rts_change_management_profile_for(central_counterparty_tested_after_significant_changes, Profile),
    ict_change_management_duties_required(Profile, required(Duties), Citations),
    length(Duties, 15),
    append(_, [stringent_testing_after_significant_changes, central_counterparty_involvement_of_parties_in_testing], Duties),
    has_fixed_citations(Citations).
test(parties_not_involved_is_incomplete) :-
    subject_status(central_counterparty_parties_not_involved, incomplete, Citations),
    has_fixed_citations(Citations).
test(parties_not_involved_is_outstanding_under_article_17_2) :-
    dora_rts_change_management_profile_for(central_counterparty_parties_not_involved, Profile),
    ict_change_management_duties_outstanding(Profile, outstanding([central_counterparty_involvement_of_parties_in_testing]), [cite(eu_reg_2024_1774_art_17_2)]).
test(no_significant_changes_is_complete_without_testing) :-
    subject_status(central_counterparty_no_significant_changes, complete, Citations),
    has_fixed_citations(Citations).
test(no_significant_changes_gives_thirteen_duties) :-
    dora_rts_change_management_profile_for(central_counterparty_no_significant_changes, Profile),
    ict_change_management_duties_required(Profile, required(Duties), _),
    length(Duties, 13).
test(significant_changes_untested_asks_for_the_testing) :-
    subject_status(central_counterparty_significant_changes_untested, indeterminate([ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions]), []).
test(testing_not_performed_by_a_depository_is_incomplete) :-
    subject_status(central_securities_depository_testing_not_performed, incomplete, Citations),
    has_fixed_citations(Citations).
test(testing_not_performed_is_outstanding) :-
    dora_rts_change_management_profile_for(central_securities_depository_testing_not_performed, Profile),
    ict_change_management_duties_outstanding(Profile, outstanding([stringent_testing_after_significant_changes]), [cite(eu_reg_2024_1774_art_17_2)]).
test(testing_performed_by_a_depository_is_complete) :-
    subject_status(central_securities_depository_testing_performed, complete, Citations),
    has_fixed_citations(Citations).
test(with_no_significant_changes_the_type_is_not_asked) :-
    subject_status(entity_type_absent_no_significant_changes, complete, Citations),
    has_fixed_citations(Citations).
test(with_no_significant_changes_required_lists_thirteen) :-
    dora_rts_change_management_profile_for(entity_type_absent_no_significant_changes, Profile),
    ict_change_management_duties_required(Profile, required(Duties), _),
    length(Duties, 13).
test(with_significant_changes_the_type_is_asked) :-
    subject_status(entity_type_absent_significant_changes, indeterminate([dora_entity_type]), []).
test(with_significant_changes_required_asks_the_type) :-
    dora_rts_change_management_profile_for(entity_type_absent_significant_changes, Profile),
    ict_change_management_duties_required(Profile, indeterminate([dora_entity_type]), []).
test(a_false_testing_key_makes_the_type_decide_alone) :-
    subject_status(false_testing_with_entity_type_absent, indeterminate([dora_entity_type]), []).
test(without_significant_changes_the_first_element_is_named) :-
    subject_status(false_testing_without_significant_changes, indeterminate([change_procedures_verify_whether_ict_security_requirements_met]), []).
test(an_unsure_element_goes_to_a_lawyer) :-
    subject_status(quality_assurance_unsure, needs_legal_review(open_textured(change_roles_described_for_effective_quality_assurance, cite(eu_reg_2024_1774_art_17_1)), [inputs_relied_on(Pairs)]), Citations),
    Citations == [],
    length(Pairs, 15),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - credit_institution|_],
    member(change_roles_described_for_effective_quality_assurance - unsure, Pairs).
test(duplicate_and_unknown_keys_are_input_problems) :-
    subject_status(duplicate_and_unknown_keys, input_problems([duplicate_key(dora_entity_type), unknown_key(entity_size_band)]), []).
test(the_input_check_names_the_same_problems) :-
    dora_rts_change_management_profile_for(duplicate_and_unknown_keys, Profile),
    dora_rts_change_management_input_problems(Profile, [duplicate_key(dora_entity_type), unknown_key(entity_size_band)]).
test(a_well_formed_control_has_no_input_problem) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_input_problems(Profile, []).
test(a_list_with_a_pair_is_not_an_attribute_list) :-
    subject_status(not_an_attribute_list, input_problems([wrong_type(profile)]), []).
test(the_provenance_term_builds_and_destructures) :-
    Term = provenance(complete_after_failing, [cite(eu_reg_2024_1774_art_17_1)]),
    Term = provenance(Clause, Citations),
    Clause == complete_after_failing,
    Citations == [cite(eu_reg_2024_1774_art_17_1)].
test(the_referral_context_may_carry_a_provenance_item) :-
    Context = [inputs_relied_on([financial_entity_is_article_16_1_entity - false]), provenance(complete_after_missing, [])],
    Context = [inputs_relied_on(Pairs)|_],
    Pairs == [financial_entity_is_article_16_1_entity - false].
test(the_status_projection_matches_the_verdict) :-
    dora_rts_change_management_profile_for(central_counterparty_parties_not_involved, Profile),
    dora_rts_change_management_status(Profile, incomplete).
test(final_statuses_are_in_the_status_vocabulary) :-
    dora_rts_change_management_status_values(StatusValues),
    subject_status(credit_institution_all_performed, CompleteStatus, _),
    subject_status(credit_institution_one_not_performed, IncompleteStatus, _),
    subject_status(article_16_1_entity, GateStatus, _),
    member(CompleteStatus, StatusValues),
    member(IncompleteStatus, StatusValues),
    member(GateStatus, StatusValues).
test(the_checklist_has_a_row_per_duty_and_the_gate) :-
    dora_rts_change_management_profile_for(credit_institution_all_performed, Profile),
    dora_rts_change_management_checklist(Profile, Items),
    length(Items, 17),
    member(item(verification_of_ict_security_requirements, met, cite(eu_reg_2024_1774_art_17_1)), Items),
    member(item(stringent_testing_after_significant_changes, inapplicable, cite(eu_reg_2024_1774_art_17_2)), Items).
test(every_checklist_is_non_empty_and_cited) :-
    findall(Subject, dora_rts_change_management_subject(Subject), Subjects),
    maplist(checklist_cited, Subjects).
test(what_if_the_gate_is_stated_false) :-
    dora_rts_change_management_profile_for(gate_absent, Profile),
    dora_rts_change_management_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).
test(what_if_the_gate_is_stated_true) :-
    dora_rts_change_management_profile_for(gate_absent, Profile),
    dora_rts_change_management_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(every_subject_is_resolvable) :-
    findall(Subject, dora_rts_change_management_subject(Subject), Subjects),
    maplist(resolvable, Subjects).
test(every_query_answers_exactly_once_for_every_subject) :-
    findall(Subject, dora_rts_change_management_subject(Subject), Subjects),
    length(Subjects, 18),
    maplist(answers_once, Subjects).
test(every_subject_has_exactly_one_verdict) :-
    findall(Subject - Verdict, (dora_rts_change_management_subject(Subject), dora_rts_change_management_assess(Subject, Verdict)), Verdicts),
    length(Verdicts, 18).

test(an_article_16_1_entity_is_not_complete, fail) :-
    subject_status(article_16_1_entity, complete, _).
test(the_article_16_1_control_is_not_a_simplified_framework_entity, fail) :-
    subject_status(article_16_1_entity_control, simplified_framework_entity, _).
test(an_absent_gate_is_not_complete, fail) :-
    subject_status(gate_absent, complete, _).
test(a_credit_institution_with_every_element_is_not_incomplete, fail) :-
    subject_status(credit_institution_all_performed, incomplete, _).
test(one_element_not_performed_is_not_complete, fail) :-
    subject_status(credit_institution_one_not_performed, complete, _).
test(parties_not_involved_is_not_complete, fail) :-
    subject_status(central_counterparty_parties_not_involved, complete, _).
test(significant_changes_untested_is_not_complete, fail) :-
    subject_status(central_counterparty_significant_changes_untested, complete, _).
test(testing_performed_by_a_depository_is_not_incomplete, fail) :-
    subject_status(central_securities_depository_testing_performed, incomplete, _).
test(with_significant_changes_and_no_type_it_is_not_complete, fail) :-
    subject_status(entity_type_absent_significant_changes, complete, _).
test(without_significant_changes_the_type_is_not_named, fail) :-
    subject_status(false_testing_without_significant_changes, indeterminate([dora_entity_type]), _).
test(an_unsure_element_is_not_complete, fail) :-
    subject_status(quality_assurance_unsure, complete, _).
test(a_list_with_a_pair_has_problems, fail) :-
    dora_rts_change_management_profile_for(not_an_attribute_list, Profile),
    dora_rts_change_management_input_problems(Profile, []).

cp_test_names([an_article_16_1_entity_is_a_simplified_framework_entity, the_article_16_1_control_is_complete, an_article_16_1_entity_has_no_required_duties, an_absent_gate_is_named_first, an_absent_gate_is_named_in_every_query, a_credit_institution_with_every_element_is_complete, one_element_not_performed_is_incomplete, the_element_not_performed_is_outstanding, every_element_performed_leaves_none_outstanding, a_credit_institution_has_the_thirteen_elements, a_tested_central_counterparty_is_complete, a_tested_central_counterparty_has_fifteen_duties, parties_not_involved_is_incomplete, parties_not_involved_is_outstanding_under_article_17_2, no_significant_changes_is_complete_without_testing, no_significant_changes_gives_thirteen_duties, significant_changes_untested_asks_for_the_testing, testing_not_performed_by_a_depository_is_incomplete, testing_not_performed_is_outstanding, testing_performed_by_a_depository_is_complete, with_no_significant_changes_the_type_is_not_asked, with_no_significant_changes_required_lists_thirteen, with_significant_changes_the_type_is_asked, with_significant_changes_required_asks_the_type, a_false_testing_key_makes_the_type_decide_alone, without_significant_changes_the_first_element_is_named, an_unsure_element_goes_to_a_lawyer, duplicate_and_unknown_keys_are_input_problems, the_input_check_names_the_same_problems, a_well_formed_control_has_no_input_problem, a_list_with_a_pair_is_not_an_attribute_list, the_provenance_term_builds_and_destructures, the_referral_context_may_carry_a_provenance_item, the_status_projection_matches_the_verdict, final_statuses_are_in_the_status_vocabulary, the_checklist_has_a_row_per_duty_and_the_gate, every_checklist_is_non_empty_and_cited, what_if_the_gate_is_stated_false, what_if_the_gate_is_stated_true, every_subject_is_resolvable, every_query_answers_exactly_once_for_every_subject, every_subject_has_exactly_one_verdict]).
cp_test_fail_names([an_article_16_1_entity_is_not_complete, the_article_16_1_control_is_not_a_simplified_framework_entity, an_absent_gate_is_not_complete, a_credit_institution_with_every_element_is_not_incomplete, one_element_not_performed_is_not_complete, parties_not_involved_is_not_complete, significant_changes_untested_is_not_complete, testing_performed_by_a_depository_is_not_incomplete, with_significant_changes_and_no_type_it_is_not_complete, without_significant_changes_the_type_is_not_named, an_unsure_element_is_not_complete, a_list_with_a_pair_has_problems]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
