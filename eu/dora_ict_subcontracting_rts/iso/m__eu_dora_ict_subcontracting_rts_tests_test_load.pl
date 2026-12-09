% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_citations, [citation/2, implements/1]).

test(the_required_term_carries_its_duties) :-
    Result = required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified]),
    Result = required(Duties),
    Duties == [size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([periodic_risk_assessment]),
    Result = outstanding(Duties),
    Duties == [periodic_risk_assessment].
test(the_permitted_grounds_term_carries_its_grounds) :-
    Result = permitted_termination_grounds([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted]),
    Result = permitted_termination_grounds(Grounds),
    length(Grounds, 3).
test(the_cases_occurred_term_carries_its_grounds) :-
    Result = cases_occurred([subcontracting_of_service_not_explicitly_permitted]),
    Result = cases_occurred(Grounds),
    Grounds == [subcontracting_of_service_not_explicitly_permitted].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([supports_critical_or_important_function]),
    Result = indeterminate([Key]),
    Key == supports_critical_or_important_function.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on([supports_critical_or_important_function - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == supports_critical_or_important_function,
    Citation == cite(eu_reg_2022_2554_art_30_5),
    Pairs == [supports_critical_or_important_function - unsure].
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([unknown_key(dora_entity_type)]),
    Result = input_problems(Problems),
    Problems == [unknown_key(dora_entity_type)].
test(the_completeness_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, no_critical_or_important_function_supported),
    dif(incomplete, no_critical_or_important_function_supported).
test(the_outstanding_and_case_atoms_are_distinct) :-
    dif(none_outstanding, no_case_occurred),
    dif(none_outstanding, no_critical_or_important_function_supported),
    dif(no_case_occurred, no_critical_or_important_function_supported).
test(the_ground_atoms_are_distinct) :-
    dif(material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval),
    dif(material_changes_implemented_despite_objection, subcontracting_of_service_not_explicitly_permitted),
    dif(material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted).
test(a_well_formed_profile_has_no_problem) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, unsure), attribute(subcontracting_of_critical_or_important_function_services_permitted, true)], Problems),
    Problems == [].
test(an_empty_profile_has_no_problem) :-
    dora_ict_subcontracting_rts_input_problems([], Problems),
    Problems == [].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    dora_ict_subcontracting_rts_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_ict_subcontracting_rts_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_key_of_another_order_is_unknown) :-
    dora_ict_subcontracting_rts_input_problems([attribute(dora_entity_type, credit_institution)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(an_unsure_trigger_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(financial_entity_is_responsible_parent_undertaking, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_responsible_parent_undertaking)].
test(a_repeated_key_is_a_duplicate_only) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true), attribute(supports_critical_or_important_function, maybe)], Problems),
    Problems == [duplicate_key(supports_critical_or_important_function)].
test(the_input_check_yields_one_solution) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems([attribute(provider_implemented_recorded_changes, true)], Problems), Solutions),
    Solutions == [[]].
test(the_scope_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_30_5, _Record).
test(the_article_one_citation_is_recorded) :-
    citation(eu_reg_2025_532_art_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_article_six_citation_is_implemented) :-
    implements(eu_reg_2025_532_art_6).

test(an_unsure_scope_judgement_is_not_wrong_type, fail) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, unsure)], [wrong_type(supports_critical_or_important_function)]).
test(an_unrecorded_citation_is_not_implemented, fail) :-
    implements(eu_reg_2025_532_art_7).

cp_test_names([the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_permitted_grounds_term_carries_its_grounds, the_cases_occurred_term_carries_its_grounds, the_indeterminate_term_names_one_key, the_referral_term_carries_reason_and_context, the_input_problems_term_carries_its_problems, the_completeness_atoms_are_distinct, the_outstanding_and_case_atoms_are_distinct, the_ground_atoms_are_distinct, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_key_of_another_order_is_unknown, an_unsure_trigger_is_wrong_type, a_repeated_key_is_a_duplicate_only, the_input_check_yields_one_solution, the_scope_citation_is_recorded, the_article_one_citation_is_recorded, the_article_six_citation_is_implemented]).
cp_test_fail_names([an_unsure_scope_judgement_is_not_wrong_type, an_unrecorded_citation_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
