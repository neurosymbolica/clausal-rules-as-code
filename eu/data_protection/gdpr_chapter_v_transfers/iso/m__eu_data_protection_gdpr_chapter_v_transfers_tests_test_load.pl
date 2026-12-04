% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2, gdpr_chapter_v_transfers_outcome/2, gdpr_chapter_v_transfers_outside_fact_state/3, gdpr_chapter_v_transfers_public_powers_defeater/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_citations, [citation/2, implements/1]).

test(the_outcome_term_builds_and_destructures) :-
    Outcome = outcome(art45_adequacy, eligible, art45_adequacy),
    Outcome = outcome(Requirement, Verdict, Basis),
    Requirement == art45_adequacy,
    Verdict == eligible,
    Basis == art45_adequacy.
test(the_indeterminate_compound_destructures) :-
    Verdict = indeterminate([safeguard_in_place]),
    Verdict = indeterminate(MissingKeys),
    MissingKeys == [safeguard_in_place].
test(the_referral_compound_destructures) :-
    Verdict = needs_legal_review(open_textured(safeguard_in_place, cite(eu_reg_2016_679_art_46)), [inputs_relied_on([safeguard_in_place - unsure])]),
    Verdict = needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Input == safeguard_in_place,
    CitationKey == eu_reg_2016_679_art_46,
    Pairs == [safeguard_in_place - unsure].
test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_basis_atoms_are_distinct) :-
    dif(art45_adequacy, art46_safeguards),
    dif(art46_safeguards, art49_derogation),
    dif(art45_adequacy, art49_derogation),
    dif(art49_derogation, none).
test(the_adequacy_target_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_45_3, _Record).
test(the_safeguards_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_46, _Record).
test(a_recorded_key_implements) :-
    implements(eu_reg_2016_679_art_49_1_second_subpara).
test(an_empty_profile_has_no_input_problem) :-
    gdpr_chapter_v_transfers_input_problems([], Problems),
    Problems == [].
test(a_list_of_non_attributes_is_a_profile_problem) :-
    gdpr_chapter_v_transfers_input_problems([foo], Problems),
    Problems == [wrong_type(profile)].
test(an_absent_outside_fact_reads_absent) :-
    gdpr_chapter_v_transfers_outside_fact_state([], adequacy_decision_in_force, State),
    State == absent.
test(an_absent_public_powers_key_does_not_defeat) :-
    gdpr_chapter_v_transfers_public_powers_defeater([], Defeated),
    Defeated == false.
test(attested_adequacy_gives_one_eligible_outcome) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Outcome), Outcomes),
    Outcomes == [outcome(art45_adequacy, eligible, art45_adequacy)].
test(an_empty_profile_refers_the_absent_adequacy_decision) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([], Outcome), Outcomes),
    Outcomes == [outcome(art46_safeguards, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([adequacy_decision_in_force - absent])]), none)].

test(eligible_is_not_ineligible, fail) :-
    eligible = ineligible.
test(an_unrecorded_key_does_not_implement, fail) :-
    implements(eu_reg_2016_679_art_96).
test(attested_adequacy_is_not_ineligible, fail) :-
    gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], outcome(_, ineligible, _)).

cp_test_names([the_outcome_term_builds_and_destructures, the_indeterminate_compound_destructures, the_referral_compound_destructures, the_verdict_atoms_are_distinct, the_basis_atoms_are_distinct, the_adequacy_target_citation_is_recorded, the_safeguards_citation_is_recorded, a_recorded_key_implements, an_empty_profile_has_no_input_problem, a_list_of_non_attributes_is_a_profile_problem, an_absent_outside_fact_reads_absent, an_absent_public_powers_key_does_not_defeat, attested_adequacy_gives_one_eligible_outcome, an_empty_profile_refers_the_absent_adequacy_decision]).
cp_test_fail_names([eligible_is_not_ineligible, an_unrecorded_key_does_not_implement, attested_adequacy_is_not_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
