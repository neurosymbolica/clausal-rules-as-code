% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_typed_profile_has_no_problem) :-
    Profile = [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, not_yet_decided), attribute(interlocutor_member_state, germany)],
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(no_establishment_identified_is_well_typed) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(main_or_single_establishment_member_state, no_main_or_single_establishment_identified)], []).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(profile_text, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_not_a_profile) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_not_a_profile) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies)|_], [wrong_type(profile)]).
test(an_item_that_is_not_an_attribute_is_not_a_profile) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), gdpr_applies - applies], [wrong_type(profile)]).
test(a_scope_key_given_true_is_wrong_type) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, true)], Problems), Answers),
    Answers == [[wrong_type(gdpr_applies)]].
test(the_crisp_key_given_unsure_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(processing_by_body_acting_on_article_6_1_c_or_e, unsure)], [wrong_type(processing_by_body_acting_on_article_6_1_c_or_e)]).
test(a_state_outside_the_union_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(seized_authority_member_state, norway)], [wrong_type(seized_authority_member_state)]).
test(no_establishment_identified_is_not_a_member_state) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(interlocutor_member_state, no_main_or_single_establishment_identified)], [wrong_type(interlocutor_member_state)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(cross_border_processing, _)], [wrong_type(cross_border_processing)]).
test(a_repeated_key_is_a_duplicate_and_not_wrong_type) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), attribute(gdpr_applies, true)], Problems), Answers),
    Answers == [[duplicate_key(gdpr_applies)]].
test(a_key_outside_the_contract_is_unknown_once) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(colour, red), attribute(colour, _)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(an_unbound_key_is_named_as_given) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(Key, anything)], Problems),
    Problems = [unknown_key(Found)],
    Found == Key.
test(a_compound_key_holding_a_variable_is_not_a_profile) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(region(_), anything)], [wrong_type(profile)]).
test(the_final_answer_carries_outcome_and_authority) :-
    Result = competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)),
    Result = competence_result(Outcome, supervisory_authority_of(MemberState)),
    Outcome == lead_authority_of_the_main_or_single_establishment,
    MemberState == ireland.
test(a_final_answer_may_name_no_authority) :-
    Result = competence_result(article_55_2_applies, no_authority_named),
    Result = competence_result(_, Authority),
    Authority == no_authority_named.
test(the_open_answer_names_one_key) :-
    Result = indeterminate([gdpr_applies]),
    Result = indeterminate([Key]),
    Key == gdpr_applies.
test(the_referral_carries_its_key_citation_and_pairs) :-
    Result = needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == subject_matter_relates_only_to_establishment_in_seized_member_state,
    CitationKey == eu_reg_2016_679_art_56_2,
    Pairs = [_, LastPair],
    LastPair == subject_matter_relates_only_to_establishment_in_seized_member_state - unsure,
    citation(CitationKey, _).
test(the_input_problems_answer_wraps_the_list) :-
    Result = input_problems([unknown_key(colour), wrong_type(gdpr_applies), duplicate_key(lead_authority_decision)]),
    Result = input_problems([First|Rest]),
    First == unknown_key(colour),
    length(Rest, 2).
test(the_lead_outcomes_are_distinct) :-
    dif(gdpr_does_not_apply, article_55_2_applies),
    dif(article_55_2_applies, no_lead_processing_not_cross_border),
    dif(no_lead_processing_not_cross_border, no_lead_main_or_single_establishment_not_identified),
    dif(no_lead_main_or_single_establishment_not_identified, lead_authority_of_the_main_or_single_establishment).
test(the_case_outcomes_are_distinct) :-
    dif(seized_authority_is_the_lead, not_a_local_case_lead_authority_handles),
    dif(not_a_local_case_lead_authority_handles, local_case_handled_by_the_lead_under_article_60),
    dif(local_case_handled_by_the_lead_under_article_60, local_case_handled_by_the_informing_authority),
    dif(local_case_handled_by_the_informing_authority, local_case_awaiting_the_lead_decision).
test(the_interlocutor_outcomes_are_distinct) :-
    dif(is_the_sole_interlocutor, is_not_the_sole_interlocutor).
test(no_authority_named_is_not_an_authority_compound) :-
    dif(no_authority_named, supervisory_authority_of(ireland)).
test(the_lead_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_56_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(every_returned_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_55_1, _),
    citation(eu_reg_2016_679_art_55_2, _),
    citation(eu_reg_2016_679_art_56_1, _),
    citation(eu_reg_2016_679_art_56_2, _),
    citation(eu_reg_2016_679_art_56_3, _),
    citation(eu_reg_2016_679_art_56_4, _),
    citation(eu_reg_2016_679_art_56_5, _),
    citation(eu_reg_2016_679_art_56_6, _).
test(the_deferred_courts_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_55_3, _).
test(the_marker_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_56_6).

test(a_well_typed_profile_has_no_wrong_type, fail) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies)], [wrong_type(gdpr_applies)]).
test(the_marker_fails_for_a_key_not_recorded, fail) :-
    implements(eu_reg_2016_679_art_56_7).

cp_test_names([an_empty_profile_has_no_problem, a_well_typed_profile_has_no_problem, no_establishment_identified_is_well_typed, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_partial_list_is_not_a_profile, an_item_that_is_not_an_attribute_is_not_a_profile, a_scope_key_given_true_is_wrong_type, the_crisp_key_given_unsure_is_wrong_type, a_state_outside_the_union_is_wrong_type, no_establishment_identified_is_not_a_member_state, an_unbound_value_of_a_contract_key_is_wrong_type, a_repeated_key_is_a_duplicate_and_not_wrong_type, a_key_outside_the_contract_is_unknown_once, an_unbound_key_is_named_as_given, a_compound_key_holding_a_variable_is_not_a_profile, the_final_answer_carries_outcome_and_authority, a_final_answer_may_name_no_authority, the_open_answer_names_one_key, the_referral_carries_its_key_citation_and_pairs, the_input_problems_answer_wraps_the_list, the_lead_outcomes_are_distinct, the_case_outcomes_are_distinct, the_interlocutor_outcomes_are_distinct, no_authority_named_is_not_an_authority_compound, the_lead_citation_is_recorded, every_returned_citation_is_recorded, the_deferred_courts_citation_is_recorded, the_marker_succeeds_for_a_recorded_key]).
cp_test_fail_names([a_well_typed_profile_has_no_wrong_type, the_marker_fails_for_a_key_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
