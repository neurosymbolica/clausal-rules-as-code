% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_kernel, [gdpr_representation_and_suspension_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_representation_and_suspension_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_typed_profile_has_no_problem) :-
    Profile = [attribute(body_is_not_for_profit, true), attribute(body_properly_constituted_under_member_state_law, unsure), attribute(other_proceedings_concern_same_subject_matter, false), attribute(member_state_law_provides_for_mandated_compensation_claims, attested(true, attestation(host, moment, reason, none)))],
    findall(Problems, gdpr_representation_and_suspension_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, gdpr_representation_and_suspension_input_problems(not_a_list, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, gdpr_representation_and_suspension_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(body_is_not_for_profit, unsure)], Problems),
    Problems == [wrong_type(body_is_not_for_profit)].
test(a_crisp_key_given_true_is_not_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(body_is_not_for_profit, true)], Problems),
    Problems == [].
test(an_outside_fact_given_bare_true_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(law_of_court_first_seized_permits_consolidation, true)], Problems),
    Problems == [wrong_type(law_of_court_first_seized_permits_consolidation)].
test(a_judgement_key_given_an_attested_term_is_wrong_type) :-
    gdpr_representation_and_suspension_input_problems([attribute(other_proceedings_concern_same_subject_matter, attested(true, attestation(host, moment, reason, none)))], Problems),
    Problems == [wrong_type(other_proceedings_concern_same_subject_matter)].
test(a_repeated_contract_key_is_one_duplicate_key) :-
    gdpr_representation_and_suspension_input_problems([attribute(court_is_competent_court, true), attribute(court_is_competent_court, unsure)], Problems),
    Problems == [duplicate_key(court_is_competent_court)].
test(contract_problems_come_before_unknown_keys) :-
    gdpr_representation_and_suspension_input_problems([attribute(stray_key, true), attribute(court_is_court_first_seized, maybe), attribute(stray_key, false)], Problems),
    Problems == [wrong_type(court_is_court_first_seized), unknown_key(stray_key)].
test(the_absent_referral_term_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_81_3), cite(court_first_seized_jurisdiction_statement)), [resolution(cite(court_first_seized_jurisdiction_statement), not_attempted), inputs_relied_on([court_first_seized_has_jurisdiction_over_the_actions - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, Status), inputs_relied_on(Pairs)]),
    Citation == cite(eu_reg_2016_679_art_81_3),
    Status == not_attempted,
    Pairs == [court_first_seized_has_jurisdiction_over_the_actions - absent].
test(the_open_textured_term_destructures) :-
    Result = needs_legal_review(open_textured(other_proceedings_concern_same_subject_matter, cite(eu_reg_2016_679_art_81_2)), [inputs_relied_on([other_proceedings_concern_same_subject_matter - unsure])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == other_proceedings_concern_same_subject_matter,
    Citation == cite(eu_reg_2016_679_art_81_2),
    Pairs == [other_proceedings_concern_same_subject_matter - unsure].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([court_is_competent_court]),
    Result = indeterminate([Key]),
    Key == court_is_competent_court.
test(the_basis_item_copies_the_attested_term) :-
    Attested = attested(false, attestation(host, moment, reason, url(address, retrieved))),
    Item = outside_fact(law_of_court_first_seized_permits_consolidation, Attested),
    Item = outside_fact(Key, Copied),
    Key == law_of_court_first_seized_permits_consolidation,
    Copied == Attested.
test(the_mandate_verdict_atoms_are_distinct) :-
    dif(may_act_on_mandate, may_not_act_on_mandate),
    dif(may_act_without_mandate, may_not_act_without_mandate).
test(the_court_verdict_atoms_are_distinct) :-
    dif(contact_duty_applies, contact_duty_does_not_apply),
    dif(may_suspend_proceedings, suspension_not_available),
    dif(may_decline_jurisdiction, declining_jurisdiction_not_available).
test(all_ten_verdict_atoms_are_different) :-
    Atoms = [may_act_on_mandate, may_not_act_on_mandate, may_act_without_mandate, may_not_act_without_mandate, contact_duty_applies, contact_duty_does_not_apply, may_suspend_proceedings, suspension_not_available, may_decline_jurisdiction, declining_jurisdiction_not_available],
    sort(Atoms, Sorted),
    length(Sorted, 10).
test(the_article_80_1_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_80_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(every_citation_key_of_the_order_is_recorded) :-
    citation(eu_reg_2016_679_art_80_1, _),
    citation(eu_reg_2016_679_art_80_2, _),
    citation(eu_reg_2016_679_art_81_1, _),
    citation(eu_reg_2016_679_art_81_2, _),
    citation(eu_reg_2016_679_art_81_3, _).
test(every_referral_target_is_recorded_without_a_verbatim) :-
    citation(member_state_law_on_mandated_compensation_claims_statement, [label - _, ref - _]),
    citation(member_state_law_on_action_without_mandate_statement, [label - _, ref - _]),
    citation(court_first_seized_jurisdiction_statement, [label - _, ref - _]),
    citation(consolidation_under_law_of_court_first_seized_statement, [label - _, ref - _]).
test(each_citation_key_is_recorded_once) :-
    findall(Key, citation(Key, _), Keys),
    clausal_msort(Keys, Sorted),
    Sorted == [consolidation_under_law_of_court_first_seized_statement, court_first_seized_jurisdiction_statement, eu_reg_2016_679_art_80_1, eu_reg_2016_679_art_80_2, eu_reg_2016_679_art_81_1, eu_reg_2016_679_art_81_2, eu_reg_2016_679_art_81_3, member_state_law_on_action_without_mandate_statement, member_state_law_on_mandated_compensation_claims_statement].
test(the_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_81_3).

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2016_679_art_82_1).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _).

cp_test_names([an_empty_profile_has_no_problem, a_well_typed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_crisp_key_given_unsure_is_wrong_type, a_crisp_key_given_true_is_not_wrong_type, an_outside_fact_given_bare_true_is_wrong_type, a_judgement_key_given_an_attested_term_is_wrong_type, a_repeated_contract_key_is_one_duplicate_key, contract_problems_come_before_unknown_keys, the_absent_referral_term_destructures, the_open_textured_term_destructures, the_indeterminate_term_names_one_key, the_basis_item_copies_the_attested_term, the_mandate_verdict_atoms_are_distinct, the_court_verdict_atoms_are_distinct, all_ten_verdict_atoms_are_different, the_article_80_1_citation_is_recorded, every_citation_key_of_the_order_is_recorded, every_referral_target_is_recorded_without_a_verbatim, each_citation_key_is_recorded_once, the_marker_holds_for_a_recorded_key]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key, the_placeholder_citation_is_gone]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
