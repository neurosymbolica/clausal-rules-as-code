% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_kernel, [gdpr_churches_and_religious_associations_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_citations, [citation/2, implements/1]).

well_formed_profile([attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, unsure), attribute(rules_applied_at_entry_into_force_of_the_regulation, attested(true, attestation(host, moment, reason, none))), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, true), attribute(specific_authority_fulfils_chapter_vi_conditions, attested(false, attestation(host, moment, reason, url(address, retrieved))))]).

test(the_article_91_1_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_91_1, _Record).
test(the_article_91_2_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_91_2, _Record).
test(the_outside_fact_targets_are_recorded) :-
    citation(rules_applied_at_entry_into_force_statement, _EntryRecord),
    citation(chapter_vi_conditions_statement, _ChapterRecord).
test(the_article_91_1_record_carries_label_ref_and_verbatim) :-
    citation(eu_reg_2016_679_art_91_1, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(implements_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_91_1).
test(the_continuation_atoms_are_distinct) :-
    dif(church_rules_may_continue_to_apply, church_rules_not_covered_by_article_91_1).
test(the_supervision_atoms_are_distinct) :-
    Atoms = [article_91_2_not_engaged, subject_to_independent_supervisory_authority, specific_supervisory_authority_permitted, specific_supervisory_authority_not_permitted],
    sort(Atoms, Sorted),
    length(Sorted, Count),
    Count == 4.
test(the_six_result_atoms_are_distinct) :-
    Atoms = [church_rules_may_continue_to_apply, church_rules_not_covered_by_article_91_1, article_91_2_not_engaged, subject_to_independent_supervisory_authority, specific_supervisory_authority_permitted, specific_supervisory_authority_not_permitted],
    sort(Atoms, Sorted),
    length(Sorted, Count),
    Count == 6.
test(the_indeterminate_status_carries_one_key) :-
    Result = indeterminate([supervisory_authority_is_specific]),
    Result = indeterminate([Key]),
    Key == supervisory_authority_is_specific.
test(the_cross_reference_referral_builds_and_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)), [resolution(cite(rules_applied_at_entry_into_force_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_applied_at_entry_into_force_of_the_regulation - absent, rules_brought_into_line_with_the_regulation - true])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Resolution), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2016_679_art_91_1,
    Target == rules_applied_at_entry_into_force_statement,
    Resolution == not_attempted,
    length(Pairs, PairCount),
    PairCount == 3.
test(the_open_textured_referral_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == rules_brought_into_line_with_the_regulation,
    Citation == eu_reg_2016_679_art_91_1,
    Pairs == [comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - unsure].
test(the_basis_copies_the_attested_value) :-
    Attested = attested(true, attestation(host, moment, reason, document(upload, digest))),
    Basis = [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, Attested)],
    Basis = [outside_fact(Key, Copied)],
    Key == rules_applied_at_entry_into_force_of_the_regulation,
    Copied == Attested.
test(the_facade_verdict_term_carries_status_and_citations) :-
    Verdict = gdpr_churches_and_religious_associations_verdict(church_rules_may_continue_to_apply, [cite(eu_reg_2016_679_art_91_1)]),
    Verdict = gdpr_churches_and_religious_associations_verdict(Status, Citations),
    Status == church_rules_may_continue_to_apply,
    Citations == [cite(eu_reg_2016_679_art_91_1)].
test(a_well_formed_profile_has_no_problem) :-
    well_formed_profile(Profile),
    gdpr_churches_and_religious_associations_input_problems(Profile, []).
test(a_well_formed_profile_gives_exactly_one_answer) :-
    well_formed_profile(Profile),
    findall(Problems, gdpr_churches_and_religious_associations_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([], Problems), Answers),
    Answers == [[]].
test(an_unsure_crisp_key_is_a_wrong_type) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([attribute(supervisory_authority_is_specific, unsure)], Problems), Answers),
    Answers == [[wrong_type(supervisory_authority_is_specific)]].
test(an_unsure_judgement_is_not_a_problem) :-
    gdpr_churches_and_religious_associations_input_problems([attribute(rules_brought_into_line_with_the_regulation, unsure)], []).
test(a_bare_outside_fact_is_a_wrong_type) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([attribute(rules_applied_at_entry_into_force_of_the_regulation, true)], Problems), Answers),
    Answers == [[wrong_type(rules_applied_at_entry_into_force_of_the_regulation)]].
test(an_unbound_attestation_argument_is_a_wrong_type) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([attribute(specific_authority_fulfils_chapter_vi_conditions, attested(true, attestation(host, _Moment, reason, none)))], Problems), Answers),
    Answers == [[wrong_type(specific_authority_fulfils_chapter_vi_conditions)]].
test(a_repeated_key_is_a_duplicate_key_only) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([attribute(rules_applied_in_a_member_state, true), attribute(rules_applied_in_a_member_state, unsure)], Problems), Answers),
    Answers == [[duplicate_key(rules_applied_in_a_member_state)]].
test(an_unknown_key_comes_after_the_contract_keys) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([attribute(colour, red), attribute(colour, blue), attribute(rules_applied_in_a_member_state, maybe)], Problems), Answers),
    Answers == [[wrong_type(rules_applied_in_a_member_state), unknown_key(colour)]].
test(an_atom_is_not_an_attribute_list) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems(profile_atom, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_foreign_element_makes_the_profile_wrong) :-
    findall(Problems, gdpr_churches_and_religious_associations_input_problems([attribute(rules_applied_in_a_member_state, true), pair(colour, red)], Problems), Answers),
    Answers == [[wrong_type(profile)]].

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_article_91_1_citation_is_recorded, the_article_91_2_citation_is_recorded, the_outside_fact_targets_are_recorded, the_article_91_1_record_carries_label_ref_and_verbatim, implements_succeeds_for_a_recorded_key, the_continuation_atoms_are_distinct, the_supervision_atoms_are_distinct, the_six_result_atoms_are_distinct, the_indeterminate_status_carries_one_key, the_cross_reference_referral_builds_and_destructures, the_open_textured_referral_builds_and_destructures, the_basis_copies_the_attested_value, the_facade_verdict_term_carries_status_and_citations, a_well_formed_profile_has_no_problem, a_well_formed_profile_gives_exactly_one_answer, an_empty_profile_has_no_problem, an_unsure_crisp_key_is_a_wrong_type, an_unsure_judgement_is_not_a_problem, a_bare_outside_fact_is_a_wrong_type, an_unbound_attestation_argument_is_a_wrong_type, a_repeated_key_is_a_duplicate_key_only, an_unknown_key_comes_after_the_contract_keys, an_atom_is_not_an_attribute_list, an_unbound_profile_is_not_an_attribute_list, a_foreign_element_makes_the_profile_wrong]).
cp_test_fail_names([implements_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
