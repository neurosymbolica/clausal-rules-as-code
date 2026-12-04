% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_kernel, [nis2_incident_reporting_input_problems/2]).
:- use_module(m__eu_nis2_incident_reporting_citations, [citation/2, citation_vocabulary/1, implements/1]).

test(the_significance_atoms_are_distinct) :-
    dif(significant, not_significant).
test(the_timeliness_results_are_distinct) :-
    dif(on_time, late(hour_limit)),
    dif(late(hour_limit), late(without_undue_delay)).
test(the_waiting_keys_are_distinct) :-
    dif(trust_service_provider_incident_affects_trust_services, incident_ongoing_at_final_report_due).
test(the_status_compounds_are_distinct) :-
    dif(indeterminate([severe_operational_disruption_or_financial_loss]), input_problems([wrong_type(profile)])).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = nis2_incident_reporting_verdict(significant, [cite(eu_dir_2022_2555_art_23_3_a)]),
    Verdict = nis2_incident_reporting_verdict(Status, Citations),
    Status == significant,
    Citations == [cite(eu_dir_2022_2555_art_23_3_a)].
test(the_step_term_destructures) :-
    Step = step_due(incident_notification, hours_after_awareness(72), cite(eu_dir_2022_2555_art_23_4_b)),
    Step = step_due(StepName, hours_after_awareness(LimitHours), cite(CitationKey)),
    StepName == incident_notification,
    LimitHours == 72,
    CitationKey == eu_dir_2022_2555_art_23_4_b.
test(the_indeterminate_compound_names_one_key) :-
    Status = indeterminate([considerable_damage_to_other_persons]),
    Status = indeterminate([MissingKey]),
    MissingKey == considerable_damage_to_other_persons.
test(the_referral_compound_destructures) :-
    Status = needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])]),
    Status = needs_legal_review(open_textured(InputKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    InputKey == severe_operational_disruption_or_financial_loss,
    CitationKey == eu_dir_2022_2555_art_23_3_a,
    Pairs == [severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false].
test(the_limb_a_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_23_3_a, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_limb_a_citation_is_an_answer_key) :-
    citation_vocabulary(eu_dir_2022_2555_art_23_3_a).
test(the_paragraph_marker_implements) :-
    implements(eu_dir_2022_2555_art_23_1).
test(every_answer_key_is_recorded) :-
    findall(Key, citation_vocabulary(Key), Keys),
    length(Keys, 9),
    findall(Key, (citation_vocabulary(Key), citation(Key, _)), Recorded),
    length(Recorded, 9).
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, nis2_incident_reporting_input_problems([attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(trust_service_provider_incident_affects_trust_services, false), attribute(incident_classified_as_significant, true)], Problems), Answers),
    Answers == [[]].
test(the_empty_profile_has_no_problem) :-
    findall(Problems, nis2_incident_reporting_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    findall(Problems, nis2_incident_reporting_input_problems([attribute(trust_service_provider_incident_affects_trust_services, unsure)], Problems), Answers),
    Answers == [[wrong_type(trust_service_provider_incident_affects_trust_services)]].
test(a_repeated_key_is_a_duplicate_not_a_wrong_type) :-
    findall(Problems, nis2_incident_reporting_input_problems([attribute(considerable_damage_to_other_persons, true), attribute(considerable_damage_to_other_persons, maybe)], Problems), Answers),
    Answers == [[duplicate_key(considerable_damage_to_other_persons)]].
test(an_unknown_key_comes_after_the_contract_problems) :-
    findall(Problems, nis2_incident_reporting_input_problems([attribute(entity_class, essential), attribute(incident_ongoing_at_final_report_due, unsure), attribute(entity_class, important)], Problems), Answers),
    Answers == [[wrong_type(incident_ongoing_at_final_report_due), unknown_key(entity_class)]].
test(a_term_that_is_not_a_list_is_a_wrong_profile) :-
    findall(Problems, nis2_incident_reporting_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_a_wrong_profile) :-
    findall(Problems, nis2_incident_reporting_input_problems(_Unbound, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_key_is_a_wrong_profile) :-
    findall(Problems, nis2_incident_reporting_input_problems([attribute(_UnboundKey, true)], Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(the_verdict_term_does_not_carry_another_status, fail) :-
    Verdict = nis2_incident_reporting_verdict(significant, []),
    Verdict = nis2_incident_reporting_verdict(not_significant, _).
test(the_paragraph_marker_is_not_an_answer_key, fail) :-
    citation_vocabulary(eu_dir_2022_2555_art_23_1).
test(a_shortened_citation_is_not_recorded, fail) :-
    citation(art_23_4_b, _).
test(a_well_formed_profile_is_not_a_wrong_profile, fail) :-
    nis2_incident_reporting_input_problems([attribute(severe_operational_disruption_or_financial_loss, true)], [wrong_type(profile)]).

cp_test_names([the_significance_atoms_are_distinct, the_timeliness_results_are_distinct, the_waiting_keys_are_distinct, the_status_compounds_are_distinct, the_verdict_term_carries_status_and_citations, the_step_term_destructures, the_indeterminate_compound_names_one_key, the_referral_compound_destructures, the_limb_a_citation_is_recorded, the_limb_a_citation_is_an_answer_key, the_paragraph_marker_implements, every_answer_key_is_recorded, a_well_formed_profile_has_no_problem, the_empty_profile_has_no_problem, a_crisp_key_given_unsure_is_wrong_type, a_repeated_key_is_a_duplicate_not_a_wrong_type, an_unknown_key_comes_after_the_contract_problems, a_term_that_is_not_a_list_is_a_wrong_profile, an_unbound_profile_is_a_wrong_profile, an_unbound_key_is_a_wrong_profile]).
cp_test_fail_names([the_verdict_term_does_not_carry_another_status, the_paragraph_marker_is_not_an_answer_key, a_shortened_citation_is_not_recorded, a_well_formed_profile_is_not_a_wrong_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
