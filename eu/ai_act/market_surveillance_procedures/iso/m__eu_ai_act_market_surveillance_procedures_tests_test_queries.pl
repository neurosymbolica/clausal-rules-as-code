% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_market_surveillance_procedures_queries, [market_surveillance_procedures_profile_keys/1, market_surveillance_procedures_what_if/4, market_surveillance_procedures_obligation/4, market_surveillance_procedures_rule/2, not_applicable_on_date/0, union_safeguard_procedure/0]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_kernel, [market_surveillance_procedures_input_problems/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [safeguard_time_limit/5]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    market_surveillance_procedures_profile_keys(ProfileKeys),
    ProfileKeys == [authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance, corrective_action_under_article_79_adequate_and_in_time, classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk, corrective_action_under_article_80_adequate_and_in_time, brought_into_compliance_within_the_article_80_period, authority_established_misclassification_to_circumvent, high_risk_classification, authority_found_that_the_compliant_system_presents_a_risk, ce_marking_state, eu_declaration_of_conformity_state, registration_in_the_eu_database_carried_out, authorised_representative_required, authorised_representative_appointed, technical_documentation_available, non_compliance_persists_after_the_period, objection_raised_within_the_period, non_compliance_with_the_article_5_prohibition].
test(the_input_check_is_re_exported) :-
    market_surveillance_procedures_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(what_if_adequate_action_flips_provisional_measures) :-
    market_surveillance_procedures_profile_for(risk_provisional_measures, Profile),
    market_surveillance_procedures_what_if(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), corrective_action_under_article_79_adequate_and_in_time, true, market_surveillance_procedures_verdict(Result, _Basis, _Citations)),
    Result == relevant_operator_must_take_corrective_action.
test(what_if_unsure_refers_to_a_lawyer) :-
    market_surveillance_procedures_profile_for(risk_provisional_measures, Profile),
    market_surveillance_procedures_what_if(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), corrective_action_under_article_79_adequate_and_in_time, unsure, market_surveillance_procedures_verdict(Result, Basis, Citations)),
    Result == needs_legal_review(open_textured(corrective_action_under_article_79_adequate_and_in_time, cite(eu_reg_2024_1689_art_79_5)), [inputs_relied_on([corrective_action_under_article_79_adequate_and_in_time - unsure])]),
    Basis == [],
    Citations == [].
test(what_if_adds_an_absent_key) :-
    market_surveillance_procedures_what_if(request(safeguard_time_limit, [], [objection_period, date(2026, 9, 1)]), non_compliance_with_the_article_5_prohibition, true, market_surveillance_procedures_verdict(Result, _Basis, _Citations)),
    Result == thirty_days_from_receipt_of_the_notification.
test(what_if_replaces_every_occurrence) :-
    market_surveillance_procedures_what_if(request(safeguard_time_limit, [attribute(non_compliance_with_the_article_5_prohibition, true), attribute(non_compliance_with_the_article_5_prohibition, true)], [commission_decision_period, date(2026, 9, 1)]), non_compliance_with_the_article_5_prohibition, false, market_surveillance_procedures_verdict(Result, _Basis, _Citations)),
    Result == six_months_from_the_notification.
test(what_if_to_a_wrong_value_is_an_input_problem) :-
    market_surveillance_procedures_what_if(request(safeguard_time_limit, [], [objection_period, date(2026, 9, 1)]), non_compliance_with_the_article_5_prohibition, unsure, market_surveillance_procedures_verdict(Result, _Basis, _Citations)),
    Result == input_problems([wrong_type(non_compliance_with_the_article_5_prohibition)]).
test(provisional_measures_are_the_authority_duty) :-
    market_surveillance_procedures_profile_for(risk_provisional_measures, Profile),
    market_surveillance_procedures_obligation(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), Bearer, Duty, Citations),
    Bearer == market_surveillance_authority,
    Duty == provisional_measures_required,
    sort(Citations, [cite(eu_reg_2024_1689_art_79_2), cite(eu_reg_2024_1689_art_79_5)]).
test(corrective_action_is_the_operator_duty) :-
    market_surveillance_procedures_profile_for(risk_corrective_action, Profile),
    market_surveillance_procedures_obligation(request(risk_procedure_status, Profile, [date(2026, 9, 1)]), relevant_operator, relevant_operator_must_take_corrective_action, _Citations).
test(ending_formal_non_compliance_is_the_provider_duty) :-
    market_surveillance_procedures_profile_for(formal_ce_marking_not_affixed, Profile),
    market_surveillance_procedures_obligation(request(formal_non_compliance_status, Profile, [date(2028, 1, 1)]), provider, provider_must_end_the_non_compliance, _Citations).
test(the_union_safeguard_procedure_is_the_commission_step) :-
    market_surveillance_procedures_profile_for(provisional_objection_raised, Profile),
    market_surveillance_procedures_obligation(request(provisional_measure_status, Profile, [date(2026, 11, 30), date(2026, 10, 1)]), commission, union_safeguard_procedure, _Citations).
test(the_commission_decision_period_for_article_5_is_sixty_days) :-
    safeguard_time_limit([attribute(non_compliance_with_the_article_5_prohibition, true)], commission_decision_period, date(2027, 1, 1), Result, Citations),
    Result == sixty_days_from_the_notification,
    Citations == [cite(eu_reg_2024_1689_art_81_1)].
test(the_rule_of_article_79_8) :-
    market_surveillance_procedures_rule(eu_reg_2024_1689_art_79_8, Gloss),
    Gloss == measure_deemed_justified_without_objection_within_three_months_or_thirty_days_for_article_5.
test(the_rule_of_article_113_names_the_general_date) :-
    market_surveillance_procedures_rule(eu_reg_2024_1689_art_113, regulation_applies_from_2_august_2026).
test(result_atoms_are_defined) :-
    not_applicable_on_date,
    union_safeguard_procedure.
test(result_constructors_build_terms) :-
    Missing = indeterminate([high_risk_classification]),
    functor(Missing, indeterminate, 1),
    Review = needs_legal_review(open_textured(brought_into_compliance_within_the_article_80_period, cite(eu_reg_2024_1689_art_80_4)), []),
    functor(Review, needs_legal_review, 2),
    Review = needs_legal_review(open_textured(Judgement, _Citation), _Context),
    Judgement == brought_into_compliance_within_the_article_80_period.

test(not_applicable_on_date_imposes_no_duty, fail) :-
    market_surveillance_procedures_obligation(request(risk_procedure_status, [], [date(2026, 8, 1)]), _Bearer, _Duty, _Citations).
test(a_fine_answer_is_not_a_duty, fail) :-
    market_surveillance_procedures_profile_for(fine_both_grounds, Profile),
    market_surveillance_procedures_obligation(request(classification_fine_status, Profile, [date(2027, 12, 2)]), _Bearer, _Duty, _Citations).
test(an_unknown_provision_has_no_rule, fail) :-
    market_surveillance_procedures_rule(art_79_8, _Gloss).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_is_re_exported, what_if_adequate_action_flips_provisional_measures, what_if_unsure_refers_to_a_lawyer, what_if_adds_an_absent_key, what_if_replaces_every_occurrence, what_if_to_a_wrong_value_is_an_input_problem, provisional_measures_are_the_authority_duty, corrective_action_is_the_operator_duty, ending_formal_non_compliance_is_the_provider_duty, the_union_safeguard_procedure_is_the_commission_step, the_commission_decision_period_for_article_5_is_sixty_days, the_rule_of_article_79_8, the_rule_of_article_113_names_the_general_date, result_atoms_are_defined, result_constructors_build_terms]).
cp_test_fail_names([not_applicable_on_date_imposes_no_duty, a_fine_answer_is_not_a_duty, an_unknown_provision_has_no_rule]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
