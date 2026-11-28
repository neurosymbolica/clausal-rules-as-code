% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_kernel, [uk_gdpr_arts_33_34_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_citations, [citation/2, implements/1]).

test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_requirement_atoms_are_distinct) :-
    dif(without_undue_delay, reasons_for_delay).
test(the_content_results_are_distinct) :-
    dif(all_requirements_met, requirements_not_met([nature_of_breach])),
    dif(requirements_not_met([contact_point]), information_to_follow_in_phases([contact_point])).
test(the_statuses_are_distinct) :-
    dif(indeterminate([party_role]), input_problems([wrong_type(profile)])),
    dif(indeterminate([party_role]), needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])])).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = breach_notification_verdict_verdict(eligible, [cite(uk_gdpr_art_33_1)]),
    Verdict = breach_notification_verdict_verdict(Status, Citations),
    Status == eligible,
    Citations == [cite(uk_gdpr_art_33_1)].
test(the_requirement_not_met_verdict_destructures) :-
    Verdict = breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(uk_gdpr_art_33_1)]),
    Verdict = breach_notification_verdict_verdict(notification_requirement_not_met(Requirement), _),
    Requirement == reasons_for_delay.
test(a_defaulted_controller_list_destructures) :-
    Obligation = [notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])],
    Obligation = [notify_supervisory_authority(cite(First)), document_breach(cite(Second)), no_communication_required(cite(Third)), inputs_relied_on([Key - Value])],
    First == uk_gdpr_art_33_1,
    Second == uk_gdpr_art_33_5,
    Third == uk_gdpr_art_34_1,
    Key == supervisory_authority_decision_on_communication,
    Value == no_decision.
test(a_timing_referral_destructures) :-
    Verdict = needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), [inputs_relied_on([hours_elapsed - 80, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - unsure])]),
    Verdict = needs_legal_review(open_textured(Judgement, cite(CitationKey)), [inputs_relied_on([hours_elapsed - Hours|_])]),
    Judgement == delay_justified_by_reasons,
    CitationKey == uk_gdpr_art_33_1,
    Hours == 80.
test(the_primary_citation_is_recorded) :-
    citation(uk_gdpr_art_33_1, Record),
    Record = [label - _, ref - Reference, verbatim - _],
    Reference == 'uk-eur-2016-679-revised-2026-09-30#article-33-1'.
test(the_obligation_citations_are_recorded) :-
    implements(uk_gdpr_art_33_2),
    implements(uk_gdpr_art_33_5),
    implements(uk_gdpr_art_34_1),
    implements(uk_gdpr_art_34_3),
    implements(uk_gdpr_art_34_3_c),
    implements(uk_gdpr_art_34_4).
test(the_definition_of_the_commission_is_recorded) :-
    citation(uk_gdpr_art_4_1_a2a, _).
test(the_input_check_accepts_a_well_formed_profile) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, controller)], Problems),
    Problems == [].
test(the_input_check_refuses_a_non_list) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(the_input_check_names_a_wrong_type) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, auditor)], Problems),
    Problems == [wrong_type(party_role)].

test(a_shortened_citation_is_not_recorded, fail) :-
    citation(art_33_1, _).
test(a_wrong_type_profile_is_not_problem_free, fail) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, auditor)], []).

cp_test_names([the_verdict_atoms_are_distinct, the_requirement_atoms_are_distinct, the_content_results_are_distinct, the_statuses_are_distinct, the_verdict_term_carries_status_and_citations, the_requirement_not_met_verdict_destructures, a_defaulted_controller_list_destructures, a_timing_referral_destructures, the_primary_citation_is_recorded, the_obligation_citations_are_recorded, the_definition_of_the_commission_is_recorded, the_input_check_accepts_a_well_formed_profile, the_input_check_refuses_a_non_list, the_input_check_names_a_wrong_type]).
cp_test_fail_names([a_shortened_citation_is_not_recorded, a_wrong_type_profile_is_not_problem_free]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
