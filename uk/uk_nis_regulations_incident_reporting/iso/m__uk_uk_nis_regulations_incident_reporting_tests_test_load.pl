% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_citations, [citation/2, implements/1, citation_vocabulary/1]).

test(the_input_check_answers_a_well_formed_profile_once) :-
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, true), attribute(digital_service_provider_has_information_to_assess_impact, true)], Problems), Answers),
    Answers == [[]].
test(the_input_check_names_an_unknown_key_once) :-
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems([attribute(colour, red)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(the_input_check_names_a_bad_enumeration_value) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, banana)], [wrong_type(entity_class)]).
test(a_non_list_profile_is_wrong_type_profile) :-
    uk_nis_regulations_incident_reporting_input_problems(not_a_list, [wrong_type(profile)]).
test(the_significance_atoms_are_distinct) :-
    dif(significant, not_significant).
test(the_recipient_atoms_are_distinct) :-
    dif(designated_competent_authority, information_commission).
test(the_lateness_requirements_are_distinct) :-
    dif(hour_limit, without_undue_delay).
test(the_entity_classes_are_distinct) :-
    dif(operator_of_essential_services, relevant_digital_service_provider).
test(on_time_is_not_late) :-
    dif(on_time, late(hour_limit)).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = uk_nis_regulations_incident_reporting_verdict(significant, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]),
    Verdict = uk_nis_regulations_incident_reporting_verdict(Status, Citations),
    Status == significant,
    Citations == [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)].
test(the_step_term_carries_its_four_parts) :-
    Step = step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a)),
    Step = step_due(StepName, Recipient, hours_after_awareness(Hours), cite(Key)),
    StepName == incident_notification,
    Recipient == information_commission,
    Hours == 72,
    Key == uk_si_2018_506_reg_12_6_a.
test(the_referral_term_carries_reason_and_context) :-
    Status = needs_legal_review(open_textured(provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)), [inputs_relied_on([provider_notification_without_undue_delay - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == provider_notification_without_undue_delay,
    Citation == uk_si_2018_506_reg_12_6_a,
    Pairs == [provider_notification_without_undue_delay - unsure].
test(the_indeterminate_term_names_one_key) :-
    Status = indeterminate([entity_class]),
    Status = indeterminate([Key]),
    Key == entity_class.
test(the_operator_notification_citation_is_recorded) :-
    citation(uk_si_2018_506_reg_11_3_b_i, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_provider_notification_citation_is_recorded) :-
    citation(uk_si_2018_506_reg_12_6_a, _Record).
test(every_vocabulary_key_implements) :-
    citation_vocabulary(Keys),
    maplist(implements, Keys).

test(a_well_formed_profile_has_no_problem_list_of_its_own, fail) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services)], [_|_]).
test(an_invented_citation_does_not_implement, fail) :-
    implements(uk_nis_reg_11).

cp_test_names([the_input_check_answers_a_well_formed_profile_once, the_input_check_names_an_unknown_key_once, the_input_check_names_a_bad_enumeration_value, a_non_list_profile_is_wrong_type_profile, the_significance_atoms_are_distinct, the_recipient_atoms_are_distinct, the_lateness_requirements_are_distinct, the_entity_classes_are_distinct, on_time_is_not_late, the_verdict_term_carries_status_and_citations, the_step_term_carries_its_four_parts, the_referral_term_carries_reason_and_context, the_indeterminate_term_names_one_key, the_operator_notification_citation_is_recorded, the_provider_notification_citation_is_recorded, every_vocabulary_key_implements]).
cp_test_fail_names([a_well_formed_profile_has_no_problem_list_of_its_own, an_invented_citation_does_not_implement]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
