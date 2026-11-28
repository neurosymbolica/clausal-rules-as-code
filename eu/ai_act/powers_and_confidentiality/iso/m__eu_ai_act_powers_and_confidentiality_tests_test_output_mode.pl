% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, real_world_testing_measure/4, testing_decision_statement/4, decide_powers_and_confidentiality/2, powers_and_confidentiality_status/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).

same_citation_set(Citations, Expected) :-
    sort(Citations, CitationSet),
    sort(Expected, CitationSet).

statement(Value, attested(Value, attestation(host_service, recorded_moment, statement_supplied, none))).

test(the_baseline_request_yields_exactly_one_status) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    findall(Status, powers_and_confidentiality_status(Request, Status), Statuses),
    Statuses == [required].
test(the_baseline_verdict_carries_a_citation) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    decide_powers_and_confidentiality(Request, powers_and_confidentiality_verdict(_Status, _Result, _Basis, [_FirstCitation|_OtherCitations])).
test(point_a_verdict_in_full) :-
    powers_and_confidentiality_assess(gpai_same_provider_on_the_general_date, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == competence_allocated,
    Result == ai_office_exclusively_competent_under_article_75_1_a,
    Basis == [],
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]).
test(point_b_verdict_carries_the_platform_statement) :-
    statement(true, Platform),
    powers_and_confidentiality_assess(designated_platform_only, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == competence_allocated,
    Result == ai_office_exclusively_competent_under_article_75_1_b,
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Platform)],
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)]).
test(not_exclusively_competent_cites_every_point) :-
    powers_and_confidentiality_assess(undesignated_platform_control, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == competence_not_allocated,
    Result == ai_office_not_exclusively_competent,
    Basis == [],
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a), cite(eu_reg_2024_1689_art_75_1_a_i), cite(eu_reg_2024_1689_art_75_1_a_ii), cite(eu_reg_2024_1689_art_75_1_a_iii), cite(eu_reg_2024_1689_art_75_1_a_iv), cite(eu_reg_2024_1689_art_75_1_b)]).
test(article_74_7_verdict_carries_the_identification) :-
    statement(true, Identification),
    powers_and_confidentiality_assess(financial_institution_with_article_74_7_identification, powers_and_confidentiality_verdict(_, Result, Basis, Citations)),
    Result == authority_identified_by_the_member_state_under_article_74_7,
    Basis == [outside_fact(member_state_identified_another_authority_under_article_74_7, Identification)],
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_74_6), cite(eu_reg_2024_1689_art_74_7)]).
test(article_74_3_verdict_carries_the_designation) :-
    statement(true, Designation),
    powers_and_confidentiality_assess(annex_i_section_a_with_article_74_3_designation, powers_and_confidentiality_verdict(_, Result, Basis, Citations)),
    Result == authority_designated_by_the_member_state_under_article_74_3,
    Basis == [outside_fact(member_state_designated_another_authority_under_article_74_3, Designation)],
    Citations == [cite(eu_reg_2024_1689_art_74_3)].
test(financial_supervisor_verdict_has_empty_basis) :-
    powers_and_confidentiality_assess(financial_institution_without_identification, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == competence_allocated,
    Result == national_financial_supervisory_authority,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_74_6)].
test(source_code_verdict_in_full) :-
    powers_and_confidentiality_assess(source_code_all_conditions, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == required,
    Result == source_code_access_to_be_granted,
    Basis == [],
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]).
test(absent_platform_referral_in_full) :-
    powers_and_confidentiality_assess(absent_platform_designation_referred, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == needs_legal_review,
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)), [resolution(cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065), not_attempted), inputs_relied_on([part_of_a_designated_very_large_online_platform_or_search_engine - absent, in_direct_connection_with_the_provision_of_financial_services - false])]),
    Basis == [],
    Citations == [].
test(unsure_connection_referral_in_full) :-
    powers_and_confidentiality_assess(unsure_direct_connection_referred, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == needs_legal_review,
    Result == needs_legal_review(open_textured(in_direct_connection_with_the_provision_of_financial_services, cite(eu_reg_2024_1689_art_75_1_a_iii)), [inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - unsure])]),
    Basis == [],
    Citations == [].
test(missing_key_verdict_in_full) :-
    powers_and_confidentiality_assess(missing_operator_key_named_first, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == indeterminate,
    Result == indeterminate([supervised_operator_is_the_provider_or_in_the_providers_undertaking]),
    Basis == [],
    Citations == [].
test(input_problems_verdict_in_full) :-
    powers_and_confidentiality_assess(duplicate_and_unknown_keys, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == input_problems,
    Result == input_problems([duplicate_key(informed_of_a_serious_incident), unknown_key(colour)]),
    Basis == [],
    Citations == [].
test(general_date_boundary) :-
    powers_and_confidentiality_assess(gpai_same_provider_the_day_before, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Status == not_applicable,
    Result == not_applicable_on_date,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(article_78_boundary_on_the_day) :-
    powers_and_confidentiality_assess(confidentiality_on_the_article_78_date, powers_and_confidentiality_verdict(required, bound_to_respect_confidentiality_under_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)])).
test(article_78_boundary_the_day_before) :-
    powers_and_confidentiality_assess(confidentiality_the_day_before_the_article_78_date, powers_and_confidentiality_verdict(not_applicable, not_applicable_on_date, [], Citations)),
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
test(annex_iii_boundary_on_the_day) :-
    powers_and_confidentiality_assess(annex_iii_point_6_on_the_annex_iii_date, powers_and_confidentiality_verdict(_, Result, [], Citations)),
    Result == data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680,
    Citations == [cite(eu_reg_2024_1689_art_74_8)].
test(annex_iii_boundary_the_day_before) :-
    powers_and_confidentiality_assess(annex_iii_point_6_the_day_before, powers_and_confidentiality_verdict(_, Result, [], Citations)),
    Result == national_market_surveillance_authority,
    Citations == [cite(eu_reg_2024_1689_art_74_1)].
test(annex_iii_material_access_the_day_before) :-
    powers_and_confidentiality_assess(material_access_the_day_before_the_annex_iii_date, powers_and_confidentiality_verdict(_, Result, [], Citations)),
    Result == not_applicable_on_date,
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(annex_i_boundary_on_the_day) :-
    powers_and_confidentiality_assess(material_access_on_the_annex_i_date, powers_and_confidentiality_verdict(required, full_access_to_be_granted_by_the_provider, [], [cite(eu_reg_2024_1689_art_74_12)])).
test(annex_i_boundary_the_day_before) :-
    powers_and_confidentiality_assess(material_access_the_day_before_the_annex_i_date, powers_and_confidentiality_verdict(_, Result, [], Citations)),
    Result == not_applicable_on_date,
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(disclosure_annex_iii_boundary_the_day_before) :-
    powers_and_confidentiality_assess(consultation_the_day_before_the_annex_iii_date, powers_and_confidentiality_verdict(_, Result, [], Citations)),
    Result == not_applicable_on_date,
    same_citation_set(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(decision_statement_enumerates_four_answers) :-
    findall(Result, (member(Grounds, [true, false]), member(Challenge, [true, false]), testing_decision_statement([attribute(decision_indicates_the_grounds, Grounds), attribute(decision_indicates_how_to_challenge_it, Challenge)], date(2026, 9, 1), Result, _)), Results),
    Results == [meets_article_76_4, does_not_indicate_how_to_challenge_it, does_not_indicate_the_grounds, indicates_neither_the_grounds_nor_how_to_challenge_it].
test(union_institution_status_enumerates_three_authorities) :-
    statement(false, Designation),
    statement(false, Identification),
    findall(Result, (member(Institution, [not_a_union_institution_body_office_or_agency, union_institution_body_office_or_agency, court_of_justice_acting_in_its_judicial_capacity]), market_surveillance_authority([attribute(union_institution_status, Institution), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false), attribute(member_state_designated_another_authority_under_article_74_3, Designation), attribute(member_state_identified_another_authority_under_article_74_7, Identification)], date(2026, 9, 1), Result, _, _)), Results),
    Results == [national_market_surveillance_authority, european_data_protection_supervisor, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity].
test(grounds_judgement_enumerates_three_answers) :-
    findall(Result, (member(Grounds, [true, false, unsure]), real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, Grounds)], date(2026, 9, 1), Result, _)), Results),
    Results == [may_suspend_terminate_or_require_modification, no_measure_under_article_76_3, needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])])].
test(a_query_with_every_output_unbound_answers_once) :-
    findall(Result - Basis - Citations, ai_office_competence([], date(2026, 9, 1), Result, Basis, Citations), Answers),
    Answers = [OnlyAnswer],
    OnlyAnswer == indeterminate([supervised_operator_is_the_provider_or_in_the_providers_undertaking]) - [] - [].

cp_test_names([the_baseline_request_yields_exactly_one_status, the_baseline_verdict_carries_a_citation, point_a_verdict_in_full, point_b_verdict_carries_the_platform_statement, not_exclusively_competent_cites_every_point, article_74_7_verdict_carries_the_identification, article_74_3_verdict_carries_the_designation, financial_supervisor_verdict_has_empty_basis, source_code_verdict_in_full, absent_platform_referral_in_full, unsure_connection_referral_in_full, missing_key_verdict_in_full, input_problems_verdict_in_full, general_date_boundary, article_78_boundary_on_the_day, article_78_boundary_the_day_before, annex_iii_boundary_on_the_day, annex_iii_boundary_the_day_before, annex_iii_material_access_the_day_before, annex_i_boundary_on_the_day, annex_i_boundary_the_day_before, disclosure_annex_iii_boundary_the_day_before, decision_statement_enumerates_four_answers, union_institution_status_enumerates_three_authorities, grounds_judgement_enumerates_three_answers, a_query_with_every_output_unbound_answers_once]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
