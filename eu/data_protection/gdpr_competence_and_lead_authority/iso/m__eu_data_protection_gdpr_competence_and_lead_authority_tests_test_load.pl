% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_citations, [citation/2, implements/1]).

test(the_competence_result_carries_outcome_and_authority) :-
    Result = competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)),
    Result = competence_result(Outcome, Authority),
    Outcome == lead_authority_of_the_main_or_single_establishment,
    Authority = supervisory_authority_of(MemberState),
    MemberState == ireland.
test(the_competence_result_may_name_no_authority) :-
    Result = competence_result(gdpr_does_not_apply, no_authority_named),
    Result = competence_result(Outcome, Authority),
    Outcome == gdpr_does_not_apply,
    Authority == no_authority_named.
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([gdpr_applies]),
    Status = indeterminate(MissingKeys),
    MissingKeys = [MissingKey],
    MissingKey == gdpr_applies.
test(the_referral_carries_reason_and_pairs) :-
    Status = needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure])]),
    Status = needs_legal_review(Reason, Context),
    Reason = open_textured(Key, cite(CitationKey)),
    Key == subject_matter_relates_only_to_establishment_in_seized_member_state,
    CitationKey == eu_reg_2016_679_art_56_2,
    Context = [inputs_relied_on(Pairs)],
    Pairs == [gdpr_applies - applies, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure].
test(the_input_problems_status_carries_its_list) :-
    Status = input_problems([duplicate_key(gdpr_applies), wrong_type(interlocutor_member_state), unknown_key(colour)]),
    Status = input_problems(Problems),
    Problems == [duplicate_key(gdpr_applies), wrong_type(interlocutor_member_state), unknown_key(colour)].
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
    dif(no_authority_named, supervisory_authority_of(_)).
test(the_lead_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_56_1, _Record).
test(the_referral_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_56_2, Record),
    Record = [label - _, ref - _, verbatim - _].
test(every_citation_the_queries_return_is_recorded) :-
    implements(eu_reg_2016_679_art_55_1),
    implements(eu_reg_2016_679_art_55_2),
    implements(eu_reg_2016_679_art_56_1),
    implements(eu_reg_2016_679_art_56_2),
    implements(eu_reg_2016_679_art_56_3),
    implements(eu_reg_2016_679_art_56_4),
    implements(eu_reg_2016_679_art_56_5),
    implements(eu_reg_2016_679_art_56_6).
test(the_input_check_accepts_a_well_formed_profile) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, applies), attribute(cross_border_processing, met)], []).
test(the_input_check_names_a_wrong_type) :-
    gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, true)], [wrong_type(gdpr_applies)]).
test(the_input_check_gives_one_answer) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(colour, red)], Problems), Answers),
    Answers == [[unknown_key(colour)]].

test(the_two_interlocutor_outcomes_do_not_unify, fail) :-
    is_the_sole_interlocutor = is_not_the_sole_interlocutor.
test(a_shortened_citation_is_not_recorded, fail) :-
    citation(gdpr_art_56_1, _).

cp_test_names([the_competence_result_carries_outcome_and_authority, the_competence_result_may_name_no_authority, the_indeterminate_status_names_one_key, the_referral_carries_reason_and_pairs, the_input_problems_status_carries_its_list, the_lead_outcomes_are_distinct, the_case_outcomes_are_distinct, the_interlocutor_outcomes_are_distinct, no_authority_named_is_not_an_authority_compound, the_lead_citation_is_recorded, the_referral_citation_is_recorded, every_citation_the_queries_return_is_recorded, the_input_check_accepts_a_well_formed_profile, the_input_check_names_a_wrong_type, the_input_check_gives_one_answer]).
cp_test_fail_names([the_two_interlocutor_outcomes_do_not_unify, a_shortened_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
