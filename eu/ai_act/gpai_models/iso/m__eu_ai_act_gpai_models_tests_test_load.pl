% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_kernel, [gpai_models_input_problems/2]).
:- use_module(m__eu_ai_act_gpai_models_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, gpai_models_input_problems([], Problems), Solutions),
    Solutions == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, false), attribute(cumulative_training_computation_in_floating_point_operations, 10000000000000000000000001), attribute(high_impact_capabilities, unsure), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, false), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, false), attribute(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, false), attribute(parameters_weights_architecture_and_usage_information_made_publicly_available, true), attribute(provider_established_in_a_third_country, true), attribute(placed_on_the_market_before_2_august_2025, false)],
    findall(Problems, gpai_models_input_problems(Profile, Problems), Solutions),
    Solutions == [[]].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    findall(Problems, gpai_models_input_problems(model, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_a_profile) :-
    findall(Problems, gpai_models_input_problems(_, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(a_list_with_a_foreign_element_is_not_a_profile) :-
    findall(Problems, gpai_models_input_problems([attribute(general_purpose_ai_model, true), general_purpose_ai_model], Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    findall(Problems, gpai_models_input_problems([attribute(provider_established_in_a_third_country, unsure)], Problems), Solutions),
    Solutions == [[wrong_type(provider_established_in_a_third_country)]].
test(a_judgement_key_given_unsure_is_well_typed) :-
    findall(Problems, gpai_models_input_problems([attribute(general_purpose_ai_model, unsure)], Problems), Solutions),
    Solutions == [[]].
test(a_negative_computation_is_a_wrong_type) :-
    findall(Problems, gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, -1)], Problems), Solutions),
    Solutions == [[wrong_type(cumulative_training_computation_in_floating_point_operations)]].
test(a_float_computation_is_a_wrong_type) :-
    findall(Problems, gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, 1.0e+25)], Problems), Solutions),
    Solutions == [[wrong_type(cumulative_training_computation_in_floating_point_operations)]].
test(an_unbound_value_is_a_wrong_type) :-
    findall(Problems, gpai_models_input_problems([attribute(high_impact_capabilities, _)], Problems), Solutions),
    Solutions == [[wrong_type(high_impact_capabilities)]].
test(a_repeated_key_is_a_duplicate_and_never_a_wrong_type) :-
    findall(Problems, gpai_models_input_problems([attribute(provider_established_in_a_third_country, true), attribute(provider_established_in_a_third_country, maybe)], Problems), Solutions),
    Solutions == [[duplicate_key(provider_established_in_a_third_country)]].
test(contract_problems_come_before_unknown_keys) :-
    findall(Problems, gpai_models_input_problems([attribute(turnover, 12), attribute(general_purpose_ai_model, maybe), attribute(turnover, 13)], Problems), Solutions),
    Solutions == [[wrong_type(general_purpose_ai_model), unknown_key(turnover)]].
test(a_key_that_is_not_an_atom_is_unknown_as_given) :-
    findall(Problems, gpai_models_input_problems([attribute(42, true)], Problems), Solutions),
    Solutions == [[unknown_key(42)]].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = gpai_models_verdict(general_purpose_ai_model_with_systemic_risk, [cite(eu_reg_2024_1689_art_51_1)]),
    Verdict = gpai_models_verdict(Status, Citations),
    Status == general_purpose_ai_model_with_systemic_risk,
    Citations == [cite(eu_reg_2024_1689_art_51_1)].
test(the_referral_term_destructures) :-
    Referral = needs_legal_review(open_textured(high_impact_capabilities, cite(eu_reg_2024_1689_art_51_1_a)), [inputs_relied_on([general_purpose_ai_model - true, high_impact_capabilities - unsure])]),
    Referral = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == high_impact_capabilities,
    Citation == eu_reg_2024_1689_art_51_1_a,
    Pairs == [general_purpose_ai_model - true, high_impact_capabilities - unsure].
test(the_missing_key_term_holds_one_bare_key) :-
    Status = indeterminate([general_purpose_ai_model]),
    Status = indeterminate([Key]),
    Key == general_purpose_ai_model.
test(the_classification_atoms_are_distinct) :-
    dif(general_purpose_ai_model_with_systemic_risk, general_purpose_ai_model_without_systemic_risk),
    dif(not_applicable_on_date, not_a_general_purpose_ai_model).
test(the_notification_atoms_are_distinct) :-
    dif(notification_after_the_time_limit, notification_within_the_time_limit),
    dif(no_notification_duty, notification_within_the_time_limit).
test(the_obligation_atoms_are_distinct) :-
    dif(obligation_applies, compliance_required_by_2_august_2027),
    dif(obligation_applies, obligation_does_not_apply).
test(the_threshold_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_51_2, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_notification_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_52_1, _).
test(the_annex_xii_citation_is_recorded) :-
    citation(eu_reg_2024_1689_annex_xii_2_c, _).
test(a_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1689_art_113_b).

test(a_well_formed_profile_is_not_refused, fail) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, true)], [_|_]).
test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1689_art_51_two).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_list_with_a_foreign_element_is_not_a_profile, a_crisp_key_given_unsure_is_a_wrong_type, a_judgement_key_given_unsure_is_well_typed, a_negative_computation_is_a_wrong_type, a_float_computation_is_a_wrong_type, an_unbound_value_is_a_wrong_type, a_repeated_key_is_a_duplicate_and_never_a_wrong_type, contract_problems_come_before_unknown_keys, a_key_that_is_not_an_atom_is_unknown_as_given, the_verdict_term_carries_status_and_citations, the_referral_term_destructures, the_missing_key_term_holds_one_bare_key, the_classification_atoms_are_distinct, the_notification_atoms_are_distinct, the_obligation_atoms_are_distinct, the_threshold_citation_is_recorded, the_notification_citation_is_recorded, the_annex_xii_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([a_well_formed_profile_is_not_refused, an_unrecorded_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
