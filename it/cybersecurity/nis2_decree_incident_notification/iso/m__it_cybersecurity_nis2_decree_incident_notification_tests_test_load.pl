% SPDX-License-Identifier: EUPL-1.2
:- module(m__it_cybersecurity_nis2_decree_incident_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_kernel, [nis2_decree_incident_notification_input_problems/2]).
:- use_module(m__it_cybersecurity_nis2_decree_incident_notification_citations, [citation/2, implements/1]).

test(the_duty_citation_is_recorded) :-
    citation(it_dlgs_138_2024_art_25_1, _Record).
test(the_significance_citation_is_recorded) :-
    citation(it_dlgs_138_2024_art_25_4, _Record).
test(the_pre_notification_record_has_label_ref_and_verbatim) :-
    citation(it_dlgs_138_2024_art_25_5_a, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(the_referral_target_is_recorded) :-
    citation(it_dlgs_138_2024_article_25_application_statement, _Record).
test(the_marker_holds_for_a_recorded_key) :-
    implements(it_dlgs_138_2024_art_38_14).
test(the_marker_holds_for_a_provision_marker_key) :-
    implements(it_dlgs_138_2024_capo_iv).
test(the_significance_atoms_are_distinct) :-
    dif(significant, not_significant).
test(the_duty_atoms_are_distinct) :-
    dif(notifiable, no_notification_duty),
    dif(no_notification_duty, no_duty).
test(the_timeliness_atoms_are_distinct) :-
    dif(on_time, late(hour_limit)),
    dif(late(hour_limit), late(undue_delay)).
test(the_deadline_atoms_are_distinct) :-
    dif(met, not_met),
    dif(not_met, no_representable_end).
test(the_voluntary_atoms_are_distinct) :-
    dif(possible(csirt_italia), not_provided_for).
test(the_band_atoms_are_distinct) :-
    dif(essential_entity_band, important_entity_band),
    dif(public_administration_essential_band, public_administration_important_band).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = nis2_decree_incident_notification_verdict(not_notifiable(not_significant), [cite(it_dlgs_138_2024_art_25_1)]),
    Verdict = nis2_decree_incident_notification_verdict(not_notifiable(Ground), Citations),
    Ground == not_significant,
    Citations == [cite(it_dlgs_138_2024_art_25_1)].
test(the_step_term_destructures) :-
    Result = steps([step_due(pre_notification, hours_after_awareness(24), csirt_italia, cite(it_dlgs_138_2024_art_25_5_a))]),
    Result = steps([step_due(Step, hours_after_awareness(Hours), Recipient, cite(Key))]),
    Step == pre_notification,
    Hours == 24,
    Recipient == csirt_italia,
    citation(Key, _Record).
test(the_referral_term_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(it_dlgs_138_2024_art_42_1_c), cite(it_dlgs_138_2024_article_25_application_statement)), [resolution(cite(it_dlgs_138_2024_article_25_application_statement), not_attempted), inputs_relied_on([entity_class - essential_entity, article_25_obligations_apply_to_entity - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Status), inputs_relied_on(Pairs)]),
    Citation == it_dlgs_138_2024_art_42_1_c,
    Status == not_attempted,
    Pairs == [entity_class - essential_entity, article_25_obligations_apply_to_entity - absent].
test(an_empty_profile_has_no_problem) :-
    findall(Problems, nis2_decree_incident_notification_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, essential_entity), attribute(under_italian_jurisdiction, true), attribute(event_is_incident, unsure), attribute(article_25_obligations_apply_to_entity, attested(true, attestation(host, moment, reason, none)))], Problems),
    Problems == [].
test(a_well_formed_profile_has_exactly_one_answer) :-
    findall(Problems, nis2_decree_incident_notification_input_problems([attribute(entity_class, neither), attribute(trust_service_provider, false)], Problems), Answers),
    Answers == [[]].
test(a_crisp_key_refuses_unsure) :-
    nis2_decree_incident_notification_input_problems([attribute(trust_service_provider, unsure)], Problems),
    Problems == [wrong_type(trust_service_provider)].
test(an_unknown_class_atom_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, critical_entity)], Problems),
    Problems == [wrong_type(entity_class)].
test(a_repeated_key_is_a_duplicate_not_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, essential_entity), attribute(entity_class, banana)], Problems),
    Problems == [duplicate_key(entity_class)].
test(contract_problems_come_before_unknown_keys) :-
    nis2_decree_incident_notification_input_problems([attribute(sector, energy), attribute(event_is_incident, maybe), attribute(sector, water)], Problems),
    Problems == [wrong_type(event_is_incident), unknown_key(sector)].
test(an_unbound_key_is_named_as_given) :-
    nis2_decree_incident_notification_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(an_outside_fact_with_an_unbound_attestation_part_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(acn_terms_under_article_31_differ, attested(false, attestation(_, moment, reason, none)))], Problems),
    Problems == [wrong_type(acn_terms_under_article_31_differ)].
test(an_outside_fact_given_bare_is_wrong_type) :-
    nis2_decree_incident_notification_input_problems([attribute(article_25_obligations_apply_to_entity, true)], Problems),
    Problems == [wrong_type(article_25_obligations_apply_to_entity)].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    nis2_decree_incident_notification_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    findall(Problems, nis2_decree_incident_notification_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_list_with_a_stray_element_is_not_a_profile) :-
    nis2_decree_incident_notification_input_problems([attribute(entity_class, neither), entity_class], Problems),
    Problems == [wrong_type(profile)].

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(it_dlgs_138_2024_art_25_99).
test(a_crisp_key_with_true_is_not_wrong_type, fail) :-
    nis2_decree_incident_notification_input_problems([attribute(trust_service_provider, true)], [wrong_type(trust_service_provider)]).

cp_test_names([the_duty_citation_is_recorded, the_significance_citation_is_recorded, the_pre_notification_record_has_label_ref_and_verbatim, the_referral_target_is_recorded, the_marker_holds_for_a_recorded_key, the_marker_holds_for_a_provision_marker_key, the_significance_atoms_are_distinct, the_duty_atoms_are_distinct, the_timeliness_atoms_are_distinct, the_deadline_atoms_are_distinct, the_voluntary_atoms_are_distinct, the_band_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_step_term_destructures, the_referral_term_destructures, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_well_formed_profile_has_exactly_one_answer, a_crisp_key_refuses_unsure, an_unknown_class_atom_is_wrong_type, a_repeated_key_is_a_duplicate_not_wrong_type, contract_problems_come_before_unknown_keys, an_unbound_key_is_named_as_given, an_outside_fact_with_an_unbound_attestation_part_is_wrong_type, an_outside_fact_given_bare_is_wrong_type, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_list_with_a_stray_element_is_not_a_profile]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key, a_crisp_key_with_true_is_not_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
