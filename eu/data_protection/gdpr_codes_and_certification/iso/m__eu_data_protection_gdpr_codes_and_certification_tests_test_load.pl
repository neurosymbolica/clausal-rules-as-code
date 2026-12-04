% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_kernel, [gdpr_codes_and_certification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_citations, [citation/2, implements/1]).

test(the_kernel_input_check_accepts_an_empty_profile) :-
    gdpr_codes_and_certification_input_problems([], []).
test(the_kernel_input_check_names_a_wrong_type) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_withdrawn, unsure)], [wrong_type(certification_withdrawn)]).
test(the_kernel_input_check_gives_one_answer) :-
    findall(Problems, gdpr_codes_and_certification_input_problems([attribute(certification_issuer, other_issuer)], Problems), Answers),
    Answers == [[]].
test(the_certification_result_carries_validity_and_transfer) :-
    Result = certification_result(within_maximum_period, transfer_conditions_met),
    Result = certification_result(Validity, Transfer),
    Validity == within_maximum_period,
    Transfer == transfer_conditions_met.
test(the_code_result_carries_the_two_duties_in_order) :-
    Result = code_result(monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons]), not_relied_on_for_transfers),
    Result = code_result(monitoring_by_accredited_body(Duties), Transfer),
    Duties == [take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons],
    Transfer == not_relied_on_for_transfers.
test(the_referral_term_carries_key_citation_and_pairs) :-
    Result = needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)), [inputs_relied_on([certification_requirements_not_met - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == certification_requirements_not_met,
    CitationKey == eu_reg_2016_679_art_42_7,
    Pairs == [certification_requirements_not_met - unsure].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([certification_issuer]),
    Result = indeterminate([MissingKey]),
    MissingKey == certification_issuer.
test(the_input_problems_term_carries_its_list) :-
    Result = input_problems([wrong_type(check_date)]),
    Result = input_problems([Problem]),
    Problem == wrong_type(check_date).
test(the_scaffold_verdict_term_carries_status_and_citations) :-
    Verdict = gdpr_codes_and_certification_verdict(accreditation_conditions_met, [cite(eu_reg_2016_679_art_41_1)]),
    Verdict = gdpr_codes_and_certification_verdict(Status, Citations),
    Status == accreditation_conditions_met,
    Citations == [cite(eu_reg_2016_679_art_41_1)].
test(the_validity_atoms_are_distinct) :-
    Atoms = [not_yet_issued, maximum_period_ended, not_issued_by_competent_issuer, criteria_not_approved, issued_without_informing_supervisory_authority, withdrawn, withdrawal_required, within_maximum_period],
    sort(Atoms, Sorted),
    length(Atoms, Count),
    length(Sorted, Count).
test(the_transfer_atoms_are_distinct) :-
    dif(not_relied_on_for_transfers, transfer_conditions_not_met),
    dif(transfer_conditions_not_met, transfer_conditions_met),
    dif(not_relied_on_for_transfers, transfer_conditions_met).
test(the_monitoring_atoms_are_distinct) :-
    Atoms = [article_41_not_applicable, not_a_code_under_article_40_2, code_not_approved, monitoring_mechanisms_missing, no_accredited_monitoring_body],
    sort(Atoms, Sorted),
    length(Atoms, Count),
    length(Sorted, Count).
test(the_accreditation_atoms_are_distinct) :-
    Atoms = [not_yet_accredited, maximum_period_ended, accreditation_revoked, not_accredited_by_entity_named_in_article_43_1, accreditation_conditions_not_met, revocation_required, accreditation_conditions_met],
    sort(Atoms, Sorted),
    length(Atoms, Count),
    length(Sorted, Count).
test(the_conditions_met_atom_is_not_revocation_required) :-
    dif(accreditation_conditions_met, revocation_required).
test(the_three_year_period_citation_is_recorded) :-
    ThreeYearKey = eu_reg_2016_679_art_42_7,
    citation(ThreeYearKey, [label - _, ref - _, verbatim - _]).
test(the_five_year_period_citation_is_recorded) :-
    FiveYearKey = eu_reg_2016_679_art_43_4,
    citation(FiveYearKey, _Record).
test(every_referral_citation_is_recorded) :-
    implements(eu_reg_2016_679_art_40_2),
    implements(eu_reg_2016_679_art_41_2_a),
    implements(eu_reg_2016_679_art_41_2_d),
    implements(eu_reg_2016_679_art_41_5),
    implements(eu_reg_2016_679_art_42_7),
    implements(eu_reg_2016_679_art_43_2_a),
    implements(eu_reg_2016_679_art_43_2_e),
    implements(eu_reg_2016_679_art_43_7).

test(a_well_typed_profile_is_not_refused, fail) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_issuer, other_issuer)], [_|_]).
test(an_unrecorded_citation_does_not_resolve, fail) :-
    UnrecordedKey = eu_todo_primary_source,
    citation(UnrecordedKey, _).

cp_test_names([the_kernel_input_check_accepts_an_empty_profile, the_kernel_input_check_names_a_wrong_type, the_kernel_input_check_gives_one_answer, the_certification_result_carries_validity_and_transfer, the_code_result_carries_the_two_duties_in_order, the_referral_term_carries_key_citation_and_pairs, the_indeterminate_term_names_one_key, the_input_problems_term_carries_its_list, the_scaffold_verdict_term_carries_status_and_citations, the_validity_atoms_are_distinct, the_transfer_atoms_are_distinct, the_monitoring_atoms_are_distinct, the_accreditation_atoms_are_distinct, the_conditions_met_atom_is_not_revocation_required, the_three_year_period_citation_is_recorded, the_five_year_period_citation_is_recorded, every_referral_citation_is_recorded]).
cp_test_fail_names([a_well_typed_profile_is_not_refused, an_unrecorded_citation_does_not_resolve]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
