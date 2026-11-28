% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_is_list/1, clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3, decide_dora_rts_review_report_format/2, dora_rts_review_report_format_status/2, dora_rts_review_report_format_checklist/2, dora_rts_review_report_format_decision_resolvable/1, dora_rts_review_report_format_status_values/1]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2, dora_rts_review_report_format_assess/2]).

expected_status(complete_report_all_triggers, complete).
expected_status(incomplete_report_conclusions_missing, incomplete).
expected_status(simplified_framework_entity_report, simplified_framework_entity).
expected_status(report_not_requested, framework_review_report_not_requested).
expected_status(gate_unanswered, indeterminate([financial_entity_is_article_16_1_entity])).
expected_status(request_unanswered, indeterminate([authority_requested_framework_review_report])).
expected_status(microenterprise_without_internal_audit, complete).
expected_status(non_microenterprise_without_internal_audit, incomplete).
expected_status(no_uncorrected_weaknesses_without_explanation, complete).
expected_status(uncorrected_weaknesses_without_explanation, incomplete).
expected_status(gate_given_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
expected_status(trigger_decides_alone, indeterminate([identified_weaknesses_not_subject_to_corrective_measures])).
expected_status(trigger_behind_present_key, indeterminate([review_report_in_searchable_electronic_format])).

subject_has_expected_status(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, dora_rts_review_report_format_assess(Subject, dora_rts_review_report_format_verdict(Status, _)), Statuses),
    Statuses == [Expected].

subject_answers_once_per_query(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Problems, dora_rts_review_report_format_input_problems(Profile, Problems), ProblemAnswers),
    length(ProblemAnswers, 1).

subject_has_cited_checklist(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    dora_rts_review_report_format_checklist(Profile, [FirstItem|OtherItems]),
    maplist(item_is_cited, [FirstItem|OtherItems]).

item_is_cited(item(_, _, Citations)) :-
    clausal_is_list(Citations).

fixed_citations_sorted([cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).

test(every_subject_with_an_expected_status_gets_it) :-
    findall(Subject, expected_status(Subject, _), Subjects),
    length(Subjects, 13),
    maplist(subject_has_expected_status, Subjects).
test(every_subject_answers_exactly_once) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    length(Subjects, 14),
    maplist(subject_answers_once_per_query, Subjects).
test(every_subject_has_a_non_empty_cited_checklist) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    maplist(subject_has_cited_checklist, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    maplist(subject_profile_resolvable, Subjects).
test(final_statuses_are_in_the_status_vocabulary) :-
    dora_rts_review_report_format_status_values(StatusValues),
    dora_rts_review_report_format_assess(complete_report_all_triggers, dora_rts_review_report_format_verdict(CompleteStatus, _)),
    member(CompleteStatus, StatusValues),
    dora_rts_review_report_format_assess(incomplete_report_conclusions_missing, dora_rts_review_report_format_verdict(IncompleteStatus, _)),
    member(IncompleteStatus, StatusValues).
test(complete_report_is_complete_with_the_fixed_citations) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, Citations),
    clausal_msort(Citations, Sorted),
    fixed_citations_sorted(Fixed),
    Sorted == Fixed.
test(complete_report_requires_all_twenty_nine_duties) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), Citations),
    length(Duties, 29),
    Duties = [report_in_searchable_electronic_format|_],
    last(Duties, report_uses_external_sources),
    sort(Citations, Distinct),
    length(Distinct, 27).
test(complete_report_has_none_outstanding) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, none_outstanding, Citations),
    clausal_msort(Citations, Sorted),
    fixed_citations_sorted(Fixed),
    Sorted == Fixed.
test(complete_report_checklist_has_twenty_nine_met_items) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    length(Items, 29),
    findall(DutyAtom, member(item(DutyAtom, met, _), Items), MetDuties),
    length(MetDuties, 29).
test(missing_conclusions_is_outstanding_alone) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([report_states_conclusions]),
    Citations == [cite(eu_reg_2024_1774_art_27_2_j)].
test(missing_conclusions_checklist_marks_it_unmet) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(report_states_conclusions, unmet(review_report_states_conclusions), [cite(eu_reg_2024_1774_art_27_2_j)]), Items).
test(gate_true_cites_dora_article_16_1) :-
    dora_rts_review_report_format_profile_for(simplified_framework_entity_report, Profile),
    ict_risk_framework_review_report_duties_required(Profile, simplified_framework_entity, Citations),
    Citations == [cite(eu_reg_2022_2554_art_16_1)],
    ict_risk_framework_review_report_duties_outstanding(Profile, simplified_framework_entity, _).
test(not_requested_cites_nothing) :-
    dora_rts_review_report_format_profile_for(report_not_requested, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, framework_review_report_not_requested, Citations),
    Citations == [],
    ict_risk_framework_review_report_duties_required(Profile, framework_review_report_not_requested, []).
test(gate_unanswered_is_asked_by_every_query) :-
    dora_rts_review_report_format_profile_for(gate_unanswered, Profile),
    ict_risk_framework_review_report_duties_required(Profile, RequiredResult, []),
    RequiredResult == indeterminate([financial_entity_is_article_16_1_entity]),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, []),
    OutstandingResult == indeterminate([financial_entity_is_article_16_1_entity]).
test(request_unanswered_is_asked_after_the_gate) :-
    dora_rts_review_report_format_profile_for(request_unanswered, Profile),
    ict_risk_framework_review_report_duties_required(Profile, Result, []),
    Result == indeterminate([authority_requested_framework_review_report]).
test(microenterprise_needs_twenty_eight_duties_without_internal_audit) :-
    dora_rts_review_report_format_profile_for(microenterprise_without_internal_audit, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), _),
    length(Duties, 28),
    dora_rts_review_report_format_checklist(Profile, Items),
    member(item(report_uses_internal_audit_results, inapplicable, _), Items).
test(non_microenterprise_internal_audit_is_outstanding) :-
    dora_rts_review_report_format_profile_for(non_microenterprise_without_internal_audit, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([report_uses_internal_audit_results]),
    Citations == [cite(eu_reg_2024_1774_art_27_2_l_i)].
test(no_uncorrected_weaknesses_has_none_outstanding) :-
    dora_rts_review_report_format_profile_for(no_uncorrected_weaknesses_without_explanation, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, none_outstanding, _).
test(uncorrected_weaknesses_explanation_is_outstanding) :-
    dora_rts_review_report_format_profile_for(uncorrected_weaknesses_without_explanation, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, _),
    Result == outstanding([report_explains_residual_risk_acceptance]).
test(unsure_context_is_referred_with_all_pairs) :-
    dora_rts_review_report_format_profile_for(context_judgement_unsure, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, Citations),
    Citations == [],
    Result = needs_legal_review(Reason, [inputs_relied_on(Pairs)|_]),
    Reason == open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)),
    length(Pairs, 36),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    member(review_report_describes_context - unsure, Pairs).
test(unsure_context_with_a_false_duty_is_incomplete) :-
    dora_rts_review_report_format_profile_for(context_judgement_unsure, Profile),
    dora_rts_review_report_format_input_problems(Profile, []),
    findall(Changed, (member(Attribute, Profile), switch_conclusions(Attribute, Changed)), Hypothesis),
    ict_risk_framework_review_report_duties_complete(Hypothesis, incomplete, _).
test(referral_context_is_inputs_relied_on_optionally_with_provenance) :-
    dora_rts_review_report_format_profile_for(context_judgement_unsure, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, []),
    Result = needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), Context),
    context_is_well_formed(Context),
    maplist(context_item_allowed, Context).
test(a_context_carrying_provenance_is_well_formed) :-
    dora_rts_review_report_format_profile_for(context_judgement_unsure, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, needs_legal_review(_, [inputs_relied_on(Pairs)|_]), []),
    Extended = [inputs_relied_on(Pairs), provenance(refer_or_complete, [cite(eu_reg_2024_1774_art_27_2_a_ii)])],
    context_is_well_formed(Extended),
    maplist(context_item_allowed, Extended).
test(well_formed_fixture_has_no_input_problems) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    dora_rts_review_report_format_input_problems(Profile, Problems),
    Problems == [].
test(unsure_gate_is_wrong_type) :-
    dora_rts_review_report_format_profile_for(gate_given_unsure, Profile),
    dora_rts_review_report_format_input_problems(Profile, Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)],
    ict_risk_framework_review_report_duties_required(Profile, input_problems(Problems), []).
test(duplicate_and_unknown_keys_in_order) :-
    Profile = [attribute(colour, blue), attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, true)],
    dora_rts_review_report_format_input_problems(Profile, Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(colour)].
test(non_list_profile_is_wrong_type) :-
    dora_rts_review_report_format_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(trigger_with_false_duty_key_is_named_first) :-
    dora_rts_review_report_format_profile_for(trigger_decides_alone, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, []),
    Result == indeterminate([identified_weaknesses_not_subject_to_corrective_measures]).
test(trigger_with_true_duty_key_waits) :-
    dora_rts_review_report_format_profile_for(trigger_behind_present_key, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, []),
    Result == indeterminate([review_report_in_searchable_electronic_format]).
test(outstanding_names_the_first_trigger) :-
    dora_rts_review_report_format_profile_for(trigger_behind_present_key, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, Result, []),
    Result == indeterminate([financial_entity_is_microenterprise]).

subject_profile_resolvable(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    dora_rts_review_report_format_decision_resolvable(Profile).

test(complete_report_is_not_incomplete, fail) :-
    dora_rts_review_report_format_status_of(complete_report_all_triggers, incomplete).
test(missing_conclusions_is_not_complete, fail) :-
    dora_rts_review_report_format_status_of(incomplete_report_conclusions_missing, complete).
test(gate_true_is_not_complete, fail) :-
    dora_rts_review_report_format_status_of(simplified_framework_entity_report, complete).
test(not_requested_is_not_complete, fail) :-
    dora_rts_review_report_format_status_of(report_not_requested, complete).
test(microenterprise_duties_omit_internal_audit, fail) :-
    dora_rts_review_report_format_profile_for(microenterprise_without_internal_audit, Profile),
    ict_risk_framework_review_report_duties_required(Profile, required(Duties), _),
    member(report_uses_internal_audit_results, Duties).
test(unsure_context_is_not_complete, fail) :-
    dora_rts_review_report_format_status_of(context_judgement_unsure, complete).
test(a_provenance_item_without_a_citation_list_is_rejected, fail) :-
    context_item_allowed(provenance(refer_or_complete, not_a_list)).

dora_rts_review_report_format_status_of(Subject, Status) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    dora_rts_review_report_format_status(Profile, Status).

switch_conclusions(attribute(review_report_states_conclusions, _), attribute(review_report_states_conclusions, false)).
switch_conclusions(attribute(ProfileKey, KeyValue), attribute(ProfileKey, KeyValue)) :-
    dif(ProfileKey, review_report_states_conclusions).

context_item_allowed(inputs_relied_on(Pairs)) :-
    clausal_is_list(Pairs).
context_item_allowed(provenance(Clause, Citations)) :-
    nonvar(Clause),
    clausal_is_list(Citations).

context_is_well_formed([inputs_relied_on(Pairs)]) :-
    clausal_is_list(Pairs).
context_is_well_formed([inputs_relied_on(Pairs), provenance(Clause, Citations)]) :-
    clausal_is_list(Pairs),
    context_item_allowed(provenance(Clause, Citations)).

cp_test_names([every_subject_with_an_expected_status_gets_it, every_subject_answers_exactly_once, every_subject_has_a_non_empty_cited_checklist, every_subject_is_resolvable, final_statuses_are_in_the_status_vocabulary, complete_report_is_complete_with_the_fixed_citations, complete_report_requires_all_twenty_nine_duties, complete_report_has_none_outstanding, complete_report_checklist_has_twenty_nine_met_items, missing_conclusions_is_outstanding_alone, missing_conclusions_checklist_marks_it_unmet, gate_true_cites_dora_article_16_1, not_requested_cites_nothing, gate_unanswered_is_asked_by_every_query, request_unanswered_is_asked_after_the_gate, microenterprise_needs_twenty_eight_duties_without_internal_audit, non_microenterprise_internal_audit_is_outstanding, no_uncorrected_weaknesses_has_none_outstanding, uncorrected_weaknesses_explanation_is_outstanding, unsure_context_is_referred_with_all_pairs, unsure_context_with_a_false_duty_is_incomplete, referral_context_is_inputs_relied_on_optionally_with_provenance, a_context_carrying_provenance_is_well_formed, well_formed_fixture_has_no_input_problems, unsure_gate_is_wrong_type, duplicate_and_unknown_keys_in_order, non_list_profile_is_wrong_type, trigger_with_false_duty_key_is_named_first, trigger_with_true_duty_key_waits, outstanding_names_the_first_trigger]).
cp_test_fail_names([complete_report_is_not_incomplete, missing_conclusions_is_not_complete, gate_true_is_not_complete, not_requested_is_not_complete, microenterprise_duties_omit_internal_audit, unsure_context_is_not_complete, a_provenance_item_without_a_citation_list_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
