% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_kernel, [swiss_fadp_art24_breach_notification_input_problems/2, key_state/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_citations, [citation/2, implements/1]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = swiss_fadp_art24_breach_notification_verdict(authority_notification_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]),
    Verdict = swiss_fadp_art24_breach_notification_verdict(Status, Citations),
    Status == authority_notification_required,
    Citations == [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)].
test(the_indeterminate_status_holds_one_key) :-
    Status = indeterminate([breach_of_data_security]),
    Status = indeterminate([MissingKey]),
    MissingKey == breach_of_data_security.
test(the_referral_status_destructures) :-
    Status = needs_legal_review(open_textured(breach_of_data_security, cite(ch_fadp_art_5_h)), [inputs_relied_on([breach_of_data_security - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == breach_of_data_security,
    CitationKey == ch_fadp_art_5_h,
    Pairs == [breach_of_data_security - unsure].
test(the_content_result_holds_its_items_in_order) :-
    Result = requirements_not_met([nature_of_breach, contact_person]),
    Result = requirements_not_met(Items),
    Items == [nature_of_breach, contact_person].
test(the_input_problems_status_destructures) :-
    Status = input_problems([wrong_type(profile)]),
    Status = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_authority_atoms_are_distinct) :-
    dif(authority_notification_required, authority_notification_not_required).
test(the_processor_atoms_are_distinct) :-
    dif(report_to_controller_required, report_to_controller_not_required).
test(the_information_atoms_are_distinct) :-
    dif(information_of_data_subject_required, information_of_data_subject_not_required),
    dif(information_of_data_subject_required, information_of_data_subject_may_be_restricted_deferred_or_omitted),
    dif(information_of_data_subject_not_required, information_of_data_subject_may_be_restricted_deferred_or_omitted).
test(the_comparison_atoms_are_distinct) :-
    dif(same, differs),
    dif(same, not_comparable),
    dif(differs, not_comparable).
test(the_met_atom_is_not_the_unmet_compound) :-
    dif(all_requirements_met, requirements_not_met([nature_of_breach])).
test(the_primary_citation_is_recorded) :-
    citation(ch_fadp_art_24_1, _Record).
test(the_definition_citation_is_recorded) :-
    citation(ch_fadp_art_5_h, _Record).
test(the_eu_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_33_1, _Record).
test(the_content_citations_are_recorded) :-
    implements(ch_fadp_art_24_2),
    implements(ch_fadp_ord_art_15_1),
    implements(ch_fadp_ord_art_15_1_a),
    implements(ch_fadp_ord_art_15_1_b),
    implements(ch_fadp_ord_art_15_1_c),
    implements(ch_fadp_ord_art_15_1_d),
    implements(ch_fadp_ord_art_15_1_e),
    implements(ch_fadp_ord_art_15_1_f),
    implements(ch_fadp_ord_art_15_1_g),
    implements(ch_fadp_ord_art_15_3).
test(a_well_formed_profile_has_no_problem) :-
    swiss_fadp_art24_breach_notification_input_problems([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, unsure), attribute(commissioner_requested_information_of_data_subject, false)], []).
test(a_well_formed_profile_gives_one_answer) :-
    findall(Problems, swiss_fadp_art24_breach_notification_input_problems([attribute(personal_data_breach, true)], Problems), AllProblems),
    AllProblems == [[]].
test(a_non_list_profile_is_wrong_type) :-
    swiss_fadp_art24_breach_notification_input_problems(profile_text, [wrong_type(profile)]).
test(key_state_reads_a_present_value) :-
    key_state([attribute(breach_of_data_security, true)], breach_of_data_security, true).

test(the_content_items_in_another_order_are_another_term, fail) :-
    requirements_not_met([nature_of_breach, contact_person]) == requirements_not_met([contact_person, nature_of_breach]).
test(a_placeholder_citation_is_not_recorded, fail) :-
    citation(ch_todo_primary_source, _Record).
test(key_state_present_true_is_not_false, fail) :-
    key_state([attribute(breach_of_data_security, true)], breach_of_data_security, false).

cp_test_names([the_verdict_term_carries_status_and_citations, the_indeterminate_status_holds_one_key, the_referral_status_destructures, the_content_result_holds_its_items_in_order, the_input_problems_status_destructures, the_authority_atoms_are_distinct, the_processor_atoms_are_distinct, the_information_atoms_are_distinct, the_comparison_atoms_are_distinct, the_met_atom_is_not_the_unmet_compound, the_primary_citation_is_recorded, the_definition_citation_is_recorded, the_eu_citation_is_recorded, the_content_citations_are_recorded, a_well_formed_profile_has_no_problem, a_well_formed_profile_gives_one_answer, a_non_list_profile_is_wrong_type, key_state_reads_a_present_value]).
cp_test_fail_names([the_content_items_in_another_order_are_another_term, a_placeholder_citation_is_not_recorded, key_state_present_true_is_not_false]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
