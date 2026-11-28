% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_checklist/2, dora_rts_physical_hr_identity_and_access_decision_resolvable/1, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_subject/1, dora_rts_physical_hr_identity_and_access_profile_for/2, dora_rts_physical_hr_identity_and_access_assess/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_queries, [dora_rts_physical_hr_identity_and_access_what_if/4, dora_rts_physical_hr_identity_and_access_profile_keys/1]).

expected_status(every_duty_performed, complete).
expected_status(clear_desk_policy_not_performed, incomplete).
expected_status(reporting_channels_not_performed, incomplete).
expected_status(identity_records_not_performed, incomplete).
expected_status(segregation_of_duties_not_performed, incomplete).
expected_status(several_duties_not_performed, incomplete).
expected_status(every_duty_not_performed, incomplete).
expected_status(simplified_framework_entity_with_duties, simplified_framework_entity).
expected_status(simplified_framework_entity_alone, simplified_framework_entity).
expected_status(gate_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
expected_status(first_duty_not_stated, indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented])).
expected_status(last_duty_not_stated, indeterminate([automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate])).
expected_status(first_duty_not_stated_and_segregation_not_performed, incomplete).
expected_status(segregation_of_duties_unsure, needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(_)])).
expected_status(segregation_unsure_and_retention_not_stated, indeterminate([retention_period_for_the_purposes_of_point_e_i_established])).
expected_status(segregation_unsure_and_clear_desk_not_performed, incomplete).
expected_status(repeated_gate_key, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])).
expected_status(unsure_gate_value, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
expected_status(numeric_duty_value, input_problems([wrong_type(access_control_policy_contains_segregation_of_duties)])).
expected_status(unknown_colour_key, input_problems([unknown_key(colour)])).
expected_status(profile_not_a_list, input_problems([wrong_type(profile)])).

fixed_citation_set(Sorted) :-
    clausal_msort([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)], Sorted).

subject_profile(Subject, Profile) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile).

one_status(Subject, Status) :-
    findall(Found, dora_rts_physical_hr_identity_and_access_status_of(Subject, Found), [Status]).

dora_rts_physical_hr_identity_and_access_status_of(Subject, Status) :-
    dora_rts_physical_hr_identity_and_access_assess(Subject, dora_rts_physical_hr_identity_and_access_verdict(Status, _Citations)).

subject_meets_expectation(Subject) :-
    expected_status(Subject, Expected),
    one_status(Subject, Status),
    Status = Expected.

test(every_subject_has_an_expectation_and_meets_it) :-
    findall(Subject, dora_rts_physical_hr_identity_and_access_subject(Subject), Subjects),
    length(Subjects, 21),
    maplist(subject_meets_expectation, Subjects).
test(every_subject_is_resolvable) :-
    findall(Profile, (dora_rts_physical_hr_identity_and_access_subject(Subject), subject_profile(Subject, Profile)), Profiles),
    maplist(dora_rts_physical_hr_identity_and_access_decision_resolvable, Profiles).
test(every_duty_performed_is_complete_with_the_fixed_citations) :-
    dora_rts_physical_hr_identity_and_access_assess(every_duty_performed, dora_rts_physical_hr_identity_and_access_verdict(complete, Citations)),
    clausal_msort(Citations, Sorted),
    fixed_citation_set(Sorted).
test(every_duty_performed_is_a_final_status_value) :-
    one_status(every_duty_performed, Status),
    dora_rts_physical_hr_identity_and_access_status_values(Values),
    member(Status, Values).
test(one_false_duty_is_incomplete) :-
    one_status(segregation_of_duties_not_performed, incomplete).
test(incomplete_carries_the_fixed_citations) :-
    dora_rts_physical_hr_identity_and_access_assess(clear_desk_policy_not_performed, dora_rts_physical_hr_identity_and_access_verdict(incomplete, Citations)),
    clausal_msort(Citations, Sorted),
    fixed_citation_set(Sorted).
test(a_false_article_18_duty_is_incomplete) :-
    one_status(clear_desk_policy_not_performed, incomplete).
test(a_false_article_19_duty_is_incomplete) :-
    one_status(reporting_channels_not_performed, incomplete).
test(a_false_article_20_duty_is_incomplete) :-
    one_status(identity_records_not_performed, incomplete).
test(a_false_duty_decides_before_an_absent_key) :-
    one_status(first_duty_not_stated_and_segregation_not_performed, incomplete).
test(a_false_duty_decides_before_an_unsure_key) :-
    one_status(segregation_unsure_and_clear_desk_not_performed, incomplete).
test(the_gate_true_is_a_simplified_framework_entity_citing_article_16_1) :-
    dora_rts_physical_hr_identity_and_access_assess(simplified_framework_entity_with_duties, dora_rts_physical_hr_identity_and_access_verdict(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(the_gate_alone_is_enough) :-
    one_status(simplified_framework_entity_alone, simplified_framework_entity).
test(the_gate_absent_is_asked_first) :-
    dora_rts_physical_hr_identity_and_access_assess(gate_not_stated, dora_rts_physical_hr_identity_and_access_verdict(indeterminate([financial_entity_is_article_16_1_entity]), [])).
test(an_empty_profile_asks_for_the_gate) :-
    physical_hr_identity_and_access_duties_outstanding([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(the_first_absent_duty_key_is_named) :-
    dora_rts_physical_hr_identity_and_access_assess(first_duty_not_stated, dora_rts_physical_hr_identity_and_access_verdict(indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented]), [])).
test(the_last_absent_duty_key_is_named) :-
    one_status(last_duty_not_stated, indeterminate([automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate])).
test(an_unsure_duty_is_referred_with_all_pairs) :-
    subject_profile(segregation_of_duties_unsure, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_complete(Profile, Result, Citations), Answers),
    Answers = [needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(Pairs)]) - []],
    length(Pairs, 37),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    member(access_control_policy_contains_segregation_of_duties - unsure, Pairs).
test(an_absent_key_is_named_before_an_unsure_one_is_referred) :-
    one_status(segregation_unsure_and_retention_not_stated, indeterminate([retention_period_for_the_purposes_of_point_e_i_established])).
test(a_referral_context_may_carry_an_unscored_provenance_item) :-
    subject_profile(segregation_of_duties_unsure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Reason = open_textured(_, cite(_)),
    Context = [inputs_relied_on(Pairs), provenance(physical_hr_identity_and_access_duties_complete, [cite(eu_reg_2024_1774_art_21_b)])],
    Context = [inputs_relied_on(_), provenance(Clause, ProvenanceCitations)],
    Clause == physical_hr_identity_and_access_duties_complete,
    ProvenanceCitations == [cite(eu_reg_2024_1774_art_21_b)].
test(every_duty_performed_has_none_outstanding) :-
    subject_profile(every_duty_performed, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), [none_outstanding - Citations]),
    clausal_msort(Citations, Sorted),
    fixed_citation_set(Sorted).
test(one_false_duty_is_outstanding_with_its_point_key_only) :-
    subject_profile(segregation_of_duties_not_performed, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([segregation_of_duties]) - [cite(eu_reg_2024_1774_art_21_b)]].
test(several_false_duties_are_outstanding_in_duty_order_each_key_once) :-
    subject_profile(several_duties_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(Duties), Citations),
    Duties == [clear_desk_policy_for_papers, segregation_of_duties, retention_period_for_point_e_i, dedicated_administrative_accounts],
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1774_art_18_2_e_i), cite(eu_reg_2024_1774_art_21_b), cite(eu_reg_2024_1774_art_21)], Expected),
    Sorted == Expected.
test(every_duty_false_is_every_duty_outstanding) :-
    subject_profile(every_duty_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(Duties), Citations),
    length(Duties, 36),
    length(Citations, 31).
test(outstanding_asks_the_absent_key_despite_a_false_one) :-
    subject_profile(first_duty_not_stated_and_segregation_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, indeterminate([physical_and_environmental_security_policy_specified_documented_and_implemented]), []).
test(outstanding_refers_an_unsure_key_despite_a_false_one) :-
    subject_profile(segregation_unsure_and_clear_desk_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on(_)]), []).
test(outstanding_with_the_gate_true_is_a_simplified_framework_entity) :-
    subject_profile(simplified_framework_entity_with_duties, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(required_lists_all_thirty_six_duties_in_duty_order) :-
    subject_profile(every_duty_not_performed, Profile),
    findall(Result - Citations, physical_hr_identity_and_access_duties_required(Profile, Result, Citations), [required(Duties) - Citations]),
    length(Duties, 36),
    Duties = [physical_and_environmental_security_policy, physical_security_policy_design_basis|_],
    last(Duties, automated_privileged_access_management),
    clausal_msort(Citations, Sorted),
    fixed_citation_set(Sorted).
test(required_with_the_gate_true_is_a_simplified_framework_entity) :-
    subject_profile(simplified_framework_entity_alone, Profile),
    physical_hr_identity_and_access_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(required_checks_a_present_duty_key) :-
    subject_profile(numeric_duty_value, Profile),
    physical_hr_identity_and_access_duties_required(Profile, input_problems([wrong_type(access_control_policy_contains_segregation_of_duties)]), []).
test(a_well_formed_profile_has_no_problem) :-
    subject_profile(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []).
test(a_duplicate_gate_is_duplicate_key_only) :-
    subject_profile(repeated_gate_key, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(an_unsure_gate_is_wrong_type) :-
    subject_profile(unsure_gate_value, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [wrong_type(financial_entity_is_article_16_1_entity)]).
test(an_unknown_key_is_named) :-
    subject_profile(unknown_colour_key, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [unknown_key(colour)]).
test(a_non_list_profile_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems(not_an_attribute_list, [wrong_type(profile)]).
test(an_unbound_key_is_named_as_that_variable) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(Key, red)], [unknown_key(Named)]),
    Named == Key.
test(two_unbound_keys_are_two_unknown_keys) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(_, red), attribute(_, blue)], Problems),
    length(Problems, 2).
test(an_unbound_profile_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems(_, [wrong_type(profile)]).
test(input_problems_come_before_the_gate) :-
    physical_hr_identity_and_access_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(the_checklist_has_the_gate_row_and_every_duty_each_cited) :-
    subject_profile(segregation_of_duties_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    length(Items, 37),
    maplist(cited_item, Items),
    member(item(segregation_of_duties, unmet(access_control_policy_contains_segregation_of_duties), cite(eu_reg_2024_1774_art_21_b)), Items).
test(the_checklist_marks_an_unsure_duty_unknown) :-
    subject_profile(segregation_of_duties_unsure, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    member(item(segregation_of_duties, unknown([access_control_policy_contains_segregation_of_duties]), cite(eu_reg_2024_1774_art_21_b)), Items).
test(the_checklist_of_a_complete_entity_is_all_met) :-
    subject_profile(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, [FirstItem|OtherItems]),
    maplist(met_item, [FirstItem|OtherItems]).
test(what_if_a_duty_turns_false_the_entity_is_incomplete) :-
    subject_profile(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, false, incomplete).
test(what_if_the_false_duty_turns_true_the_entity_is_complete) :-
    subject_profile(segregation_of_duties_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, true, complete).
test(the_profile_schema_is_the_contract) :-
    dora_rts_physical_hr_identity_and_access_profile_keys(Keys),
    length(Keys, 37).

test(every_duty_performed_is_not_incomplete, fail) :-
    dora_rts_physical_hr_identity_and_access_status([attribute(financial_entity_is_article_16_1_entity, false)], complete).
test(one_false_duty_is_incomplete_not_complete, fail) :-
    subject_profile(segregation_of_duties_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).
test(the_gate_true_is_not_incomplete_despite_a_false_duty, fail) :-
    one_status(simplified_framework_entity_with_duties, incomplete).
test(an_unsure_duty_is_not_complete, fail) :-
    one_status(segregation_of_duties_unsure, complete).
test(every_duty_false_never_cites_the_article_19_whole_article_key, fail) :-
    subject_profile(every_duty_not_performed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding(_), Citations),
    member(cite(eu_reg_2024_1774_art_19), Citations).
test(required_with_the_gate_true_lists_no_duties, fail) :-
    subject_profile(simplified_framework_entity_alone, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required(_), _).
test(a_profile_with_input_problems_has_no_checklist, fail) :-
    subject_profile(unknown_colour_key, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, _).

cited_item(item(_, _, cite(_))).

met_item(item(_, met, cite(_))).

cp_test_names([every_subject_has_an_expectation_and_meets_it, every_subject_is_resolvable, every_duty_performed_is_complete_with_the_fixed_citations, every_duty_performed_is_a_final_status_value, one_false_duty_is_incomplete, incomplete_carries_the_fixed_citations, a_false_article_18_duty_is_incomplete, a_false_article_19_duty_is_incomplete, a_false_article_20_duty_is_incomplete, a_false_duty_decides_before_an_absent_key, a_false_duty_decides_before_an_unsure_key, the_gate_true_is_a_simplified_framework_entity_citing_article_16_1, the_gate_alone_is_enough, the_gate_absent_is_asked_first, an_empty_profile_asks_for_the_gate, the_first_absent_duty_key_is_named, the_last_absent_duty_key_is_named, an_unsure_duty_is_referred_with_all_pairs, an_absent_key_is_named_before_an_unsure_one_is_referred, a_referral_context_may_carry_an_unscored_provenance_item, every_duty_performed_has_none_outstanding, one_false_duty_is_outstanding_with_its_point_key_only, several_false_duties_are_outstanding_in_duty_order_each_key_once, every_duty_false_is_every_duty_outstanding, outstanding_asks_the_absent_key_despite_a_false_one, outstanding_refers_an_unsure_key_despite_a_false_one, outstanding_with_the_gate_true_is_a_simplified_framework_entity, required_lists_all_thirty_six_duties_in_duty_order, required_with_the_gate_true_is_a_simplified_framework_entity, required_checks_a_present_duty_key, a_well_formed_profile_has_no_problem, a_duplicate_gate_is_duplicate_key_only, an_unsure_gate_is_wrong_type, an_unknown_key_is_named, a_non_list_profile_is_wrong_type, an_unbound_key_is_named_as_that_variable, two_unbound_keys_are_two_unknown_keys, an_unbound_profile_is_wrong_type, input_problems_come_before_the_gate, the_checklist_has_the_gate_row_and_every_duty_each_cited, the_checklist_marks_an_unsure_duty_unknown, the_checklist_of_a_complete_entity_is_all_met, what_if_a_duty_turns_false_the_entity_is_incomplete, what_if_the_false_duty_turns_true_the_entity_is_complete, the_profile_schema_is_the_contract]).
cp_test_fail_names([every_duty_performed_is_not_incomplete, one_false_duty_is_incomplete_not_complete, the_gate_true_is_not_incomplete_despite_a_false_duty, an_unsure_duty_is_not_complete, every_duty_false_never_cites_the_article_19_whole_article_key, required_with_the_gate_true_lists_no_duties, a_profile_with_input_problems_has_no_checklist]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
