% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_citations, [citation/2, implements/1]).

test(the_input_check_accepts_an_empty_profile) :-
    uk_gdpr_art27_representative_input_problems([], []).
test(the_input_check_accepts_a_good_profile) :-
    uk_gdpr_art27_representative_input_problems([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, unsure), attribute(party_role, processor)], []).
test(the_input_check_refuses_a_non_list) :-
    uk_gdpr_art27_representative_input_problems(profile, [wrong_type(profile)]).
test(the_input_check_names_a_wrong_type) :-
    uk_gdpr_art27_representative_input_problems([attribute(representative_designated, unsure)], [wrong_type(representative_designated)]).
test(the_input_check_gives_one_answer) :-
    findall(Problems, uk_gdpr_art27_representative_input_problems([attribute(colour, blue)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(the_territorial_atoms_are_distinct) :-
    dif(applies_by_establishment, applies_by_targeting),
    dif(applies_by_establishment, applies_by_public_international_law),
    dif(applies_by_establishment, territorial_scope_not_met),
    dif(applies_by_targeting, applies_by_public_international_law),
    dif(applies_by_targeting, territorial_scope_not_met),
    dif(applies_by_public_international_law, territorial_scope_not_met).
test(the_duty_atoms_are_distinct) :-
    dif(required, exempt_art27_2_b),
    dif(required, exempt_art27_2_a),
    dif(required, not_applicable),
    dif(exempt_art27_2_b, exempt_art27_2_a),
    dif(exempt_art27_2_b, not_applicable),
    dif(exempt_art27_2_a, not_applicable).
test(the_check_atoms_are_distinct) :-
    dif(no_representative_designated, all_requirements_met),
    dif(designation_in_writing, representative_in_united_kingdom),
    dif(designation_in_writing, mandate_to_be_addressed_by_commission_and_data_subjects),
    dif(designation_in_writing, mandate_on_all_issues_related_to_processing),
    dif(representative_in_united_kingdom, mandate_to_be_addressed_by_commission_and_data_subjects),
    dif(representative_in_united_kingdom, mandate_on_all_issues_related_to_processing),
    dif(mandate_to_be_addressed_by_commission_and_data_subjects, mandate_on_all_issues_related_to_processing).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)]),
    Verdict = uk_gdpr_art27_representative_verdict(Status, Citations),
    Status == required,
    Citations == [cite(uk_gdpr_art_27_1)].
test(the_requirements_not_met_term_carries_its_items) :-
    Result = requirements_not_met([designation_in_writing, mandate_on_all_issues_related_to_processing]),
    Result = requirements_not_met(Items),
    Items == [designation_in_writing, mandate_on_all_issues_related_to_processing].
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([public_authority_or_body]),
    Result = indeterminate([Key]),
    Key == public_authority_or_body.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(occasional_processing, cite(uk_gdpr_art_27_2_a)), [inputs_relied_on([established_in_united_kingdom - false, occasional_processing - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == occasional_processing,
    CitationKey == uk_gdpr_art_27_2_a,
    Pairs == [established_in_united_kingdom - false, occasional_processing - unsure].
test(the_input_problems_term_carries_its_problems) :-
    Result = input_problems([duplicate_key(party_role), unknown_key(colour)]),
    Result = input_problems(Problems),
    Problems == [duplicate_key(party_role), unknown_key(colour)].
test(the_duty_citation_is_recorded) :-
    citation(uk_gdpr_art_27_1, Record),
    member(label - _, Record),
    member(ref - _, Record),
    member(verbatim - _, Record).
test(the_territorial_citations_are_recorded) :-
    citation(uk_gdpr_art_3_1, _),
    citation(uk_gdpr_art_3_2, _),
    citation(uk_gdpr_art_3_3, _).
test(the_marker_key_is_recorded) :-
    implements(uk_gdpr_art_27_5).

test(a_good_profile_is_not_refused, fail) :-
    uk_gdpr_art27_representative_input_problems([attribute(party_role, controller)], [_|_]).
test(the_same_atom_is_not_distinct, fail) :-
    dif(required, required).
test(an_omitted_paragraph_is_not_recorded, fail) :-
    citation(uk_gdpr_art_27_3, _).

cp_test_names([the_input_check_accepts_an_empty_profile, the_input_check_accepts_a_good_profile, the_input_check_refuses_a_non_list, the_input_check_names_a_wrong_type, the_input_check_gives_one_answer, the_territorial_atoms_are_distinct, the_duty_atoms_are_distinct, the_check_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_requirements_not_met_term_carries_its_items, the_indeterminate_term_carries_one_key, the_referral_term_carries_reason_and_context, the_input_problems_term_carries_its_problems, the_duty_citation_is_recorded, the_territorial_citations_are_recorded, the_marker_key_is_recorded]).
cp_test_fail_names([a_good_profile_is_not_refused, the_same_atom_is_not_distinct, an_omitted_paragraph_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
