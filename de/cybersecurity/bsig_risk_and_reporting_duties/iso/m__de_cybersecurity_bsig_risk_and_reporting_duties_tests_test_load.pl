% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, bsig_risk_and_reporting_duties_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(entity_class, besonders_wichtige_einrichtung), attribute(event_is_security_incident, true), attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, attested(false, attestation(host, moment, reason, none)))],
    findall(Problems, bsig_risk_and_reporting_duties_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    findall(Problems, bsig_risk_and_reporting_duties_input_problems(profile_term, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_entity_class_outside_its_atoms_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(entity_class, required)], Problems),
    Problems == [wrong_type(entity_class)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(operator_of_critical_facility, unsure)], Problems),
    Problems == [wrong_type(operator_of_critical_facility)].
test(a_judgement_key_given_unsure_is_well_formed) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(damage_culpably_caused, unsure)], Problems),
    Problems == [].
test(a_repeated_contract_key_is_duplicate_key_only) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(entity_class, neither), attribute(entity_class, other_value)], Problems),
    Problems == [duplicate_key(entity_class)].
test(a_key_outside_the_contract_is_unknown_key) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(turnover_band, small), attribute(turnover_band, large)], Problems),
    Problems == [unknown_key(turnover_band)].
test(an_outside_fact_that_is_not_attested_is_wrong_type) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(significant_incident_defined_by_regulation_under_section_56_absatz_5, true)], Problems),
    Problems == [wrong_type(significant_incident_defined_by_regulation_under_section_56_absatz_5)].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = bsig_risk_and_reporting_duties_verdict(applies, [cite(de_bsig_30_1_1)]),
    Verdict = bsig_risk_and_reporting_duties_verdict(Status, Citations),
    Status == applies,
    Citations == [cite(de_bsig_30_1_1)].
test(the_steps_term_carries_step_limit_and_citation) :-
    Result = steps([step_due(early_initial_report, hours_after_awareness(24), cite(de_bsig_32_1_1_nr_1))]),
    Result = steps([step_due(Step, hours_after_awareness(Hours), cite(Key))]),
    Step == early_initial_report,
    Hours == 24,
    Key == de_bsig_32_1_1_nr_1.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(damage_culpably_caused, cite(de_bsig_38_2_1)), [inputs_relied_on([damage_culpably_caused - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == damage_culpably_caused,
    Citation == de_bsig_38_2_1,
    Pairs == [damage_culpably_caused - unsure].
test(the_period_end_term_destructures) :-
    Result = ends(date(2027, 2, 28)),
    Result = ends(date(Year, Month, Day)),
    Year == 2027,
    Month == 2,
    Day == 28.
test(the_verdict_atoms_are_distinct) :-
    dif(applies, does_not_apply),
    dif(applies, applies_with_priority_of_commission_implementing_act),
    dif(significant, not_significant),
    dif(met, not_met),
    dif(on_time, late(hour_limit)),
    dif(liable_under_company_law_rules, liable_under_this_act),
    dif(must_inform_recipients_without_undue_delay, no_duty).
test(the_early_initial_report_citation_is_recorded) :-
    citation(de_bsig_32_1_1_nr_1, Record),
    Record = [label - _, ref - Reference, verbatim - _],
    Reference == 'de-bsig-2025#sec32-p1-s1-i1'.
test(a_recorded_key_is_implemented) :-
    implements(de_bsig_32_1_1_nr_4).

test(a_wrong_value_is_not_a_well_formed_profile, fail) :-
    bsig_risk_and_reporting_duties_input_problems([attribute(entity_class, required)], []).
test(two_verdict_atoms_are_not_the_same, fail) :-
    applies = does_not_apply.
test(a_placeholder_key_is_not_recorded, fail) :-
    implements(de_todo_primary_source).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_entity_class_outside_its_atoms_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, a_judgement_key_given_unsure_is_well_formed, a_repeated_contract_key_is_duplicate_key_only, a_key_outside_the_contract_is_unknown_key, an_outside_fact_that_is_not_attested_is_wrong_type, the_verdict_term_carries_status_and_citations, the_steps_term_carries_step_limit_and_citation, the_referral_term_destructures, the_period_end_term_destructures, the_verdict_atoms_are_distinct, the_early_initial_report_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([a_wrong_value_is_not_a_well_formed_profile, two_verdict_atoms_are_not_the_same, a_placeholder_key_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
