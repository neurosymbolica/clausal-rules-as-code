% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_citations, [citation/2, implements/1]).

test(the_identification_result_carries_its_point) :-
    Result = listed_for_tlpt(point_g),
    Result = listed_for_tlpt(Point),
    Point == point_g.
test(the_exclusion_result_carries_its_ground) :-
    Result = excluded_from_tlpt(article_16_1_entity),
    Result = excluded_from_tlpt(Ground),
    Ground == article_16_1_entity.
test(the_duty_result_carries_its_frequency) :-
    Result = tlpt_required(at_least_every_three_years),
    Result = tlpt_required(Frequency),
    Frequency == at_least_every_three_years.
test(the_no_duty_result_carries_its_ground) :-
    Result = no_tlpt_duty(not_identified),
    Result = no_tlpt_duty(Ground),
    Ground == not_identified.
test(the_required_result_carries_its_duties) :-
    Result = required([use_testers_of_highest_suitability_and_reputability, ensure_contracts_with_external_testers_protect_tlpt_results]),
    Result = required([FirstDuty|OtherDuties]),
    FirstDuty == use_testers_of_highest_suitability_and_reputability,
    OtherDuties == [ensure_contracts_with_external_testers_protect_tlpt_results].
test(the_outstanding_result_carries_its_duties) :-
    Result = outstanding([use_external_threat_intelligence_provider]),
    Result = outstanding(Duties),
    Duties == [use_external_threat_intelligence_provider].
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([tlpt_tester_kind]),
    Status = indeterminate([MissingKey]),
    MissingKey == tlpt_tester_kind.
test(the_referral_status_destructures) :-
    Status = needs_legal_review(open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)), [inputs_relied_on([testers_are_of_highest_suitability_and_reputability - unsure])]),
    Status = needs_legal_review(open_textured(Input, cite(Citation)), [inputs_relied_on(Pairs)]),
    Input == testers_are_of_highest_suitability_and_reputability,
    Citation == eu_reg_2022_2554_art_27_1_a,
    Pairs == [testers_are_of_highest_suitability_and_reputability - unsure].
test(the_identification_answers_are_distinct) :-
    dif(listed_for_tlpt(point_a), not_listed_for_tlpt),
    dif(excluded_from_tlpt(microenterprise), not_listed_for_tlpt).
test(the_grounds_are_distinct) :-
    dif(article_16_1_entity, microenterprise),
    dif(microenterprise, not_identified),
    dif(article_16_1_entity, not_identified).
test(the_frequencies_are_distinct) :-
    dif(at_least_every_three_years, frequency_set_by_competent_authority).
test(the_tester_answers_are_distinct) :-
    dif(complete, incomplete),
    dif(none_outstanding, outstanding([])).
test(the_tester_kinds_are_distinct) :-
    dif(external_testers, internal_testers).
test(a_well_formed_profile_has_no_input_problem) :-
    dora_tlpt_input_problems([attribute(tlpt_tester_kind, internal_testers), attribute(financial_entity_is_microenterprise, false)], Problems),
    Problems == [].
test(a_wrong_tester_kind_is_an_input_problem) :-
    dora_tlpt_input_problems([attribute(tlpt_tester_kind, contractors)], Problems),
    Problems == [wrong_type(tlpt_tester_kind)].
test(the_duty_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_26_1, _Record).
test(the_list_citation_is_recorded) :-
    citation(eu_reg_2025_1190_art_2_2_g, _Record).
test(the_tester_citation_is_implemented) :-
    implements(eu_reg_2022_2554_art_27_1).

test(the_identification_point_is_not_another_point, fail) :-
    listed_for_tlpt(point_g) = listed_for_tlpt(point_a).
test(a_wrong_tester_kind_is_not_well_formed, fail) :-
    dora_tlpt_input_problems([attribute(tlpt_tester_kind, contractors)], []).
test(an_invented_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([the_identification_result_carries_its_point, the_exclusion_result_carries_its_ground, the_duty_result_carries_its_frequency, the_no_duty_result_carries_its_ground, the_required_result_carries_its_duties, the_outstanding_result_carries_its_duties, the_indeterminate_status_names_one_key, the_referral_status_destructures, the_identification_answers_are_distinct, the_grounds_are_distinct, the_frequencies_are_distinct, the_tester_answers_are_distinct, the_tester_kinds_are_distinct, a_well_formed_profile_has_no_input_problem, a_wrong_tester_kind_is_an_input_problem, the_duty_citation_is_recorded, the_list_citation_is_recorded, the_tester_citation_is_implemented]).
cp_test_fail_names([the_identification_point_is_not_another_point, a_wrong_tester_kind_is_not_well_formed, an_invented_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
