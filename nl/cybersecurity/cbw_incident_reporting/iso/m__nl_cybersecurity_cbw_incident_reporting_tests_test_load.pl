% SPDX-License-Identifier: EUPL-1.2
:- module(m__nl_cybersecurity_cbw_incident_reporting_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_kernel, [cbw_incident_reporting_input_problems/2]).
:- use_module(m__nl_cybersecurity_cbw_incident_reporting_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    cbw_incident_reporting_input_problems([], []).
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, cbw_incident_reporting_input_problems([attribute(entity_class, essential_entity)], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    cbw_incident_reporting_input_problems([attribute(entity_class, important_entity), attribute(within_dutch_scope_under_article_4, true), attribute(event_is_incident, true), attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(equivalent_sector_specific_union_reporting_act, attested(false, attestation(by, at, reason, none))), attribute(significance_criteria_not_pinned_apply, attested(true, attestation(by, at, reason, none)))], []).
test(a_term_that_is_not_a_list_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems(profile, [wrong_type(profile)]).
test(an_unbound_profile_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems(_Unbound, [wrong_type(profile)]).
test(a_list_with_a_foreign_element_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(entity_class, neither), entity_class], [wrong_type(profile)]).
test(an_unknown_key_is_named_once) :-
    cbw_incident_reporting_input_problems([attribute(sector, energy), attribute(sector, water)], [unknown_key(sector)]).
test(a_crisp_key_given_unsure_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(root_name_server, unsure)], [wrong_type(root_name_server)]).
test(a_judgement_key_given_unsure_is_well_formed) :-
    cbw_incident_reporting_input_problems([attribute(considerable_damage_to_other_entities, unsure)], []).
test(an_unknown_entity_class_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services)], [wrong_type(entity_class)]).
test(a_bare_outside_fact_value_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(equivalent_sector_specific_union_reporting_act, true)], [wrong_type(equivalent_sector_specific_union_reporting_act)]).
test(a_short_attestation_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(significance_criteria_not_pinned_apply, attested(true, attestation(by, at, reason)))], [wrong_type(significance_criteria_not_pinned_apply)]).
test(a_repeated_key_is_a_duplicate_and_not_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(event_is_incident, true), attribute(event_is_incident, maybe)], [duplicate_key(event_is_incident)]).
test(contract_problems_come_before_unknown_keys) :-
    cbw_incident_reporting_input_problems([attribute(colour, red), attribute(provides_trust_service, yes), attribute(entity_class, other)], [wrong_type(entity_class), wrong_type(provides_trust_service), unknown_key(colour)]).
test(an_unbound_value_of_a_contract_key_is_the_wrong_type) :-
    cbw_incident_reporting_input_problems([attribute(interim_report_requested, _Unbound)], [wrong_type(interim_report_requested)]).
test(an_absent_key_is_not_a_problem) :-
    cbw_incident_reporting_input_problems([attribute(event_is_incident, false)], []).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = cbw_incident_reporting_verdict(report_required, [cite(nl_cbw_25_1)]),
    Verdict = cbw_incident_reporting_verdict(Status, Citations),
    Status == report_required,
    Citations == [cite(nl_cbw_25_1)].
test(the_ground_term_destructures) :-
    Result = not_reportable(excluded_article_6),
    Result = not_reportable(Ground),
    Ground == excluded_article_6.
test(the_step_term_destructures) :-
    Step = step_due(incident_notification, hours_after_awareness(72), [csirt, competent_authority], cite(nl_cbw_27_1)),
    Step = step_due(StepName, hours_after_awareness(Hours), Recipients, cite(Key)),
    StepName == incident_notification,
    Hours == 72,
    Recipients == [csirt, competent_authority],
    Key == nl_cbw_27_1.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(nl_cbw_31_1), cite(nl_cbw_31_equivalent_union_reporting_act_statement)), [resolution(cite(nl_cbw_31_equivalent_union_reporting_act_statement), not_attempted), inputs_relied_on([entity_class - essential_entity, equivalent_sector_specific_union_reporting_act - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Resolution), inputs_relied_on(Pairs)]),
    Citation == nl_cbw_31_1,
    Resolution == not_attempted,
    Pairs == [entity_class - essential_entity, equivalent_sector_specific_union_reporting_act - absent].
test(the_facade_status_atoms_are_distinct) :-
    dif(report_required, report_not_required),
    dif(report_required, facts_missing),
    dif(report_required, referred_to_lawyer),
    dif(report_required, input_rejected),
    dif(report_not_required, facts_missing),
    dif(report_not_required, referred_to_lawyer),
    dif(report_not_required, input_rejected),
    dif(facts_missing, referred_to_lawyer),
    dif(facts_missing, input_rejected),
    dif(referred_to_lawyer, input_rejected).
test(the_order_result_atoms_are_distinct) :-
    dif(significant, not_significant),
    dif(reportable, no_reporting_duty),
    dif(on_time, late(hour_limit)),
    dif(late(hour_limit), late(without_delay)),
    dif(met, not_met),
    dif(must_inform_recipients_without_delay, no_duty).
test(the_duty_citation_is_recorded) :-
    citation(nl_cbw_25_1, Record),
    Record = [label - _Label, ref - _Reference, verbatim - _Verbatim].
test(a_besluit_citation_is_recorded) :-
    citation(nl_cbesluit_24_a, _Record).
test(a_referral_target_is_recorded_without_verbatim) :-
    citation(nl_cbw_25_significance_criteria_statement, Record),
    Record = [label - _Label, ref - _Reference].
test(implements_a_recorded_key) :-
    implements(nl_cbw_29_2).

test(a_well_formed_profile_is_not_reported_as_a_problem, fail) :-
    cbw_incident_reporting_input_problems([attribute(entity_class, neither)], [_|_]).
test(a_final_answer_is_not_a_status_compound, fail) :-
    reportable = indeterminate(_Keys).
test(an_unrecorded_key_does_not_resolve, fail) :-
    citation(nl_cbw_25, _Record).

cp_test_names([an_empty_profile_has_no_problem, the_input_check_gives_exactly_one_answer, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_the_wrong_type, an_unbound_profile_is_the_wrong_type, a_list_with_a_foreign_element_is_the_wrong_type, an_unknown_key_is_named_once, a_crisp_key_given_unsure_is_the_wrong_type, a_judgement_key_given_unsure_is_well_formed, an_unknown_entity_class_is_the_wrong_type, a_bare_outside_fact_value_is_the_wrong_type, a_short_attestation_is_the_wrong_type, a_repeated_key_is_a_duplicate_and_not_the_wrong_type, contract_problems_come_before_unknown_keys, an_unbound_value_of_a_contract_key_is_the_wrong_type, an_absent_key_is_not_a_problem, the_verdict_term_carries_status_and_citations, the_ground_term_destructures, the_step_term_destructures, the_referral_term_destructures, the_facade_status_atoms_are_distinct, the_order_result_atoms_are_distinct, the_duty_citation_is_recorded, a_besluit_citation_is_recorded, a_referral_target_is_recorded_without_verbatim, implements_a_recorded_key]).
cp_test_fail_names([a_well_formed_profile_is_not_reported_as_a_problem, a_final_answer_is_not_a_status_compound, an_unrecorded_key_does_not_resolve]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
