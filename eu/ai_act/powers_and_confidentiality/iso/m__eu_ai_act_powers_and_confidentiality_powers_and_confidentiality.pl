% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, real_world_testing_measure/4, testing_decision_statement/4, confidentiality_duty/4, confidential_disclosure_consultation/4, decide_powers_and_confidentiality/2, powers_and_confidentiality_status/2, powers_and_confidentiality_checklist/2, powers_and_confidentiality_decision_resolvable/1, powers_and_confidentiality_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2, group_pairs_by_key/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_citations, [implements/1]).

application_date(enforcement_chapter_ix, date(2026, 8, 2), cite(eu_reg_2024_1689_art_113)).
application_date(confidentiality_article_78, date(2025, 8, 2), cite(eu_reg_2024_1689_art_113_b)).
application_date(annex_iii_classification, date(2027, 12, 2), cite(eu_reg_2024_1689_art_113_c_i)).
application_date(annex_i_classification, date(2028, 8, 2), cite(eu_reg_2024_1689_art_113_c_ii)).

outside_fact_row(part_of_a_designated_very_large_online_platform_or_search_engine, cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)).
outside_fact_row(member_state_designated_another_authority_under_article_74_3, cite(eu_reg_2024_1689_art_74_3), cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3)).
outside_fact_row(member_state_identified_another_authority_under_article_74_7, cite(eu_reg_2024_1689_art_74_7), cite(member_state_identification_of_a_market_surveillance_authority_under_article_74_7)).

referral_citation(ai_office_competence, in_direct_connection_with_the_provision_of_financial_services, eu_reg_2024_1689_art_75_1_a_iii).
referral_citation(market_surveillance_authority, in_direct_connection_with_the_provision_of_financial_services, eu_reg_2024_1689_art_74_6).
referral_citation(provider_material_access, access_necessary_to_fulfil_the_tasks, eu_reg_2024_1689_art_74_12).
referral_citation(provider_material_access, source_code_access_necessary_to_assess_conformity, eu_reg_2024_1689_art_74_13_a).
referral_citation(provider_material_access, verification_on_data_and_documentation_exhausted_or_insufficient, eu_reg_2024_1689_art_74_13_b).
referral_citation(fundamental_rights_body_access, access_necessary_for_the_mandate_within_the_jurisdiction, eu_reg_2024_1689_art_77_1).
referral_citation(fundamental_rights_body_access, documentation_insufficient_to_ascertain_an_infringement, eu_reg_2024_1689_art_77_3).
referral_citation(real_world_testing_measure, grounds_that_the_testing_conditions_are_not_met, eu_reg_2024_1689_art_76_3).
referral_citation(confidential_disclosure_consultation, disclosure_would_jeopardise_public_and_national_security_interests, eu_reg_2024_1689_art_78_3).

key_kind(union_institution_status, enumeration([not_a_union_institution_body_office_or_agency, union_institution_body_office_or_agency, court_of_justice_acting_in_its_judicial_capacity])).
key_kind(supervised_operator_is_the_provider_or_in_the_providers_undertaking, crisp).
key_kind(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, crisp).
key_kind(part_of_a_designated_very_large_online_platform_or_search_engine, outside).
key_kind(high_risk_classification, enumeration([high_risk_under_annex_iii, high_risk_under_annex_i_only, not_high_risk])).
key_kind(annex_iii_area, enumeration([annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_1_other_use, annex_iii_point_2, annex_iii_point_3, annex_iii_point_4, annex_iii_point_5, annex_iii_point_6, annex_iii_point_7, annex_iii_point_8_administration_of_justice, annex_iii_point_8_other_part, not_referred_to_in_annex_iii])).
key_kind(annex_i_product, enumeration([annex_i_section_a, annex_i_section_b, not_related_to_an_annex_i_product])).
key_kind(provider_category, enumeration([law_enforcement_or_border_management_authority, regulated_financial_institution, other_provider])).
key_kind(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, crisp).
key_kind(in_direct_connection_with_the_provision_of_financial_services, judgement).
key_kind(member_state_designated_another_authority_under_article_74_3, outside).
key_kind(member_state_identified_another_authority_under_article_74_7, outside).
key_kind(access_necessary_to_fulfil_the_tasks, judgement).
key_kind(reasoned_request_for_source_code_made, crisp).
key_kind(source_code_access_necessary_to_assess_conformity, judgement).
key_kind(verification_on_data_and_documentation_exhausted_or_insufficient, judgement).
key_kind(body_supervises_or_enforces_union_law_protecting_fundamental_rights, crisp).
key_kind(information_created_or_maintained_under_this_regulation, crisp).
key_kind(access_necessary_for_the_mandate_within_the_jurisdiction, judgement).
key_kind(reasoned_request_for_testing_made, crisp).
key_kind(documentation_insufficient_to_ascertain_an_infringement, judgement).
key_kind(informed_of_a_serious_incident, crisp).
key_kind(grounds_that_the_testing_conditions_are_not_met, judgement).
key_kind(decision_indicates_the_grounds, crisp).
key_kind(decision_indicates_how_to_challenge_it, crisp).
key_kind(involved_in_the_application_of_this_regulation, crisp).
key_kind(obtained_in_carrying_out_its_tasks_and_activities, crisp).
key_kind(exchanged_on_a_confidential_basis_between_competent_authorities, crisp).
key_kind(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, crisp).
key_kind(disclosure_would_jeopardise_public_and_national_security_interests, judgement).

kind_domain(enumeration(Atoms), Atoms).
kind_domain(crisp, [true, false]).
kind_domain(judgement, [true, false]).
kind_domain(outside, [true, false]).

query_keys(ai_office_competence, [supervised_operator_is_the_provider_or_in_the_providers_undertaking, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, part_of_a_designated_very_large_online_platform_or_search_engine, high_risk_classification, annex_iii_area, annex_i_product, provider_category, in_direct_connection_with_the_provision_of_financial_services]).
query_keys(market_surveillance_authority, [union_institution_status, high_risk_classification, annex_iii_area, annex_i_product, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, in_direct_connection_with_the_provision_of_financial_services, member_state_designated_another_authority_under_article_74_3, member_state_identified_another_authority_under_article_74_7]).
query_keys(provider_material_access, [high_risk_classification, access_necessary_to_fulfil_the_tasks, reasoned_request_for_source_code_made, source_code_access_necessary_to_assess_conformity, verification_on_data_and_documentation_exhausted_or_insufficient]).
query_keys(fundamental_rights_body_access, [high_risk_classification, body_supervises_or_enforces_union_law_protecting_fundamental_rights, information_created_or_maintained_under_this_regulation, access_necessary_for_the_mandate_within_the_jurisdiction, reasoned_request_for_testing_made, documentation_insufficient_to_ascertain_an_infringement]).
query_keys(real_world_testing_measure, [informed_of_a_serious_incident, grounds_that_the_testing_conditions_are_not_met]).
query_keys(testing_decision_statement, [decision_indicates_the_grounds, decision_indicates_how_to_challenge_it]).
query_keys(confidentiality_duty, [involved_in_the_application_of_this_regulation, obtained_in_carrying_out_its_tasks_and_activities]).
query_keys(confidential_disclosure_consultation, [high_risk_classification, annex_iii_area, exchanged_on_a_confidential_basis_between_competent_authorities, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, disclosure_would_jeopardise_public_and_national_security_interests]).

step_answer(ai_office_competence, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
step_answer(ai_office_competence, other_deployer, ai_office_not_competent_for_this_deployer, [], [cite(eu_reg_2024_1689_art_75_1)]).
step_answer(ai_office_competence, point_a, ai_office_exclusively_competent_under_article_75_1_a, [], [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]).
step_answer(ai_office_competence, point_b, ai_office_exclusively_competent_under_article_75_1_b, [part_of_a_designated_very_large_online_platform_or_search_engine], [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)]).
step_answer(ai_office_competence, otherwise, ai_office_not_exclusively_competent, [], [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a), cite(eu_reg_2024_1689_art_75_1_a_i), cite(eu_reg_2024_1689_art_75_1_a_ii), cite(eu_reg_2024_1689_art_75_1_a_iii), cite(eu_reg_2024_1689_art_75_1_a_iv), cite(eu_reg_2024_1689_art_75_1_b)]).
step_answer(market_surveillance_authority, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
step_answer(market_surveillance_authority, court_of_justice, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity, [], [cite(eu_reg_2024_1689_art_74_9)]).
step_answer(market_surveillance_authority, union_body, european_data_protection_supervisor, [], [cite(eu_reg_2024_1689_art_74_9)]).
step_answer(market_surveillance_authority, data_protection, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680, [], [cite(eu_reg_2024_1689_art_74_8)]).
step_answer(market_surveillance_authority, financial_identified, authority_identified_by_the_member_state_under_article_74_7, [member_state_identified_another_authority_under_article_74_7], [cite(eu_reg_2024_1689_art_74_6), cite(eu_reg_2024_1689_art_74_7)]).
step_answer(market_surveillance_authority, financial, national_financial_supervisory_authority, [], [cite(eu_reg_2024_1689_art_74_6)]).
step_answer(market_surveillance_authority, section_a_designated, authority_designated_by_the_member_state_under_article_74_3, [member_state_designated_another_authority_under_article_74_3], [cite(eu_reg_2024_1689_art_74_3)]).
step_answer(market_surveillance_authority, section_a, sectoral_market_surveillance_authority_under_annex_i_section_a, [], [cite(eu_reg_2024_1689_art_74_3)]).
step_answer(market_surveillance_authority, otherwise, national_market_surveillance_authority, [], [cite(eu_reg_2024_1689_art_74_1)]).
step_answer(provider_material_access, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
step_answer(provider_material_access, not_high_risk, not_a_high_risk_ai_system, [], [cite(eu_reg_2024_1689_art_74_12), cite(eu_reg_2024_1689_art_74_13)]).
step_answer(provider_material_access, annex_iii_early, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
step_answer(provider_material_access, annex_i_early, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
step_answer(provider_material_access, documentation_granted, full_access_to_be_granted_by_the_provider, [], [cite(eu_reg_2024_1689_art_74_12)]).
step_answer(provider_material_access, documentation_refused, no_access_right_under_article_74_12, [], [cite(eu_reg_2024_1689_art_74_12)]).
step_answer(provider_material_access, source_code_granted, source_code_access_to_be_granted, [], [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]).
step_answer(provider_material_access, otherwise, no_source_code_access_under_article_74_13, [], [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]).
step_answer(fundamental_rights_body_access, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
step_answer(fundamental_rights_body_access, not_a_body, not_a_body_under_article_77_1, [], [cite(eu_reg_2024_1689_art_77_1)]).
step_answer(fundamental_rights_body_access, information_granted, access_to_be_granted_by_the_market_surveillance_authority, [], [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
step_answer(fundamental_rights_body_access, information_refused, no_access_right_under_article_77_1, [], [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
step_answer(fundamental_rights_body_access, not_high_risk, not_a_high_risk_ai_system, [], [cite(eu_reg_2024_1689_art_77_3)]).
step_answer(fundamental_rights_body_access, annex_iii_early, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
step_answer(fundamental_rights_body_access, annex_i_early, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
step_answer(fundamental_rights_body_access, testing_organised, testing_to_be_organised_by_the_market_surveillance_authority, [], [cite(eu_reg_2024_1689_art_77_3)]).
step_answer(fundamental_rights_body_access, otherwise, no_testing_duty_under_article_77_3, [], [cite(eu_reg_2024_1689_art_77_3)]).
step_answer(real_world_testing_measure, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
step_answer(real_world_testing_measure, measure, may_suspend_terminate_or_require_modification, [], [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
step_answer(real_world_testing_measure, otherwise, no_measure_under_article_76_3, [], [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
step_answer(testing_decision_statement, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
step_answer(testing_decision_statement, both_stated, meets_article_76_4, [], [cite(eu_reg_2024_1689_art_76_4)]).
step_answer(testing_decision_statement, grounds_only, does_not_indicate_how_to_challenge_it, [], [cite(eu_reg_2024_1689_art_76_4)]).
step_answer(testing_decision_statement, challenge_only, does_not_indicate_the_grounds, [], [cite(eu_reg_2024_1689_art_76_4)]).
step_answer(testing_decision_statement, otherwise, indicates_neither_the_grounds_nor_how_to_challenge_it, [], [cite(eu_reg_2024_1689_art_76_4)]).
step_answer(confidentiality_duty, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
step_answer(confidentiality_duty, bound, bound_to_respect_confidentiality_under_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)]).
step_answer(confidentiality_duty, otherwise, not_bound_by_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)]).
step_answer(confidential_disclosure_consultation, before_application, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
step_answer(confidential_disclosure_consultation, annex_iii_early, not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
step_answer(confidential_disclosure_consultation, not_exchanged, no_prior_consultation_required_under_article_78_3, [], [cite(eu_reg_2024_1689_art_78_3)]).
step_answer(confidential_disclosure_consultation, not_listed_system, no_prior_consultation_required_under_article_78_3, [], [cite(eu_reg_2024_1689_art_78_3)]).
step_answer(confidential_disclosure_consultation, consultation, prior_consultation_of_the_originating_authority_and_the_deployer_required, [], [cite(eu_reg_2024_1689_art_78_3)]).
step_answer(confidential_disclosure_consultation, otherwise, no_prior_consultation_required_under_article_78_3, [], [cite(eu_reg_2024_1689_art_78_3)]).

query_argument(ai_office_competence, none).
query_argument(market_surveillance_authority, none).
query_argument(provider_material_access, item(_)).
query_argument(fundamental_rights_body_access, request(_)).
query_argument(real_world_testing_measure, none).
query_argument(testing_decision_statement, none).
query_argument(confidentiality_duty, none).
query_argument(confidential_disclosure_consultation, none).

ai_office_competence(Profile, AssessmentDate, Result, Basis, Citations) :-
    run_query(ai_office_competence, Profile, none, AssessmentDate, Result, Basis, Citations).

market_surveillance_authority(Profile, AssessmentDate, Result, Basis, Citations) :-
    run_query(market_surveillance_authority, Profile, none, AssessmentDate, Result, Basis, Citations).

provider_material_access(Profile, ItemArgument, AssessmentDate, Result, Citations) :-
    run_query(provider_material_access, Profile, item(ItemArgument), AssessmentDate, Result, _Basis, Citations).

fundamental_rights_body_access(Profile, RequestArgument, AssessmentDate, Result, Citations) :-
    run_query(fundamental_rights_body_access, Profile, request(RequestArgument), AssessmentDate, Result, _Basis, Citations).

real_world_testing_measure(Profile, AssessmentDate, Result, Citations) :-
    run_query(real_world_testing_measure, Profile, none, AssessmentDate, Result, _Basis, Citations).

testing_decision_statement(Profile, AssessmentDate, Result, Citations) :-
    run_query(testing_decision_statement, Profile, none, AssessmentDate, Result, _Basis, Citations).

confidentiality_duty(Profile, AssessmentDate, Result, Citations) :-
    run_query(confidentiality_duty, Profile, none, AssessmentDate, Result, _Basis, Citations).

confidential_disclosure_consultation(Profile, AssessmentDate, Result, Citations) :-
    run_query(confidential_disclosure_consultation, Profile, none, AssessmentDate, Result, _Basis, Citations).

run_query(Query, Profile, Arguments, AssessmentDate, Result, Basis, Citations) :-
    query_problems(Profile, Arguments, AssessmentDate, Problems),
    answer_for(Problems, Query, Profile, Arguments, AssessmentDate, Result, Basis, Citations).

query_problems(Profile, Arguments, AssessmentDate, Problems) :-
    powers_and_confidentiality_input_problems(Profile, ProfileProblems),
    argument_problems(Arguments, ArgumentProblems),
    date_problems(AssessmentDate, DateProblems),
    append(ProfileProblems, ArgumentProblems, EarlierProblems),
    append(EarlierProblems, DateProblems, Problems).

answer_for([], Query, Profile, Arguments, AssessmentDate, Result, Basis, Citations) :-
    determine(Query, Profile, Arguments, AssessmentDate, Result, Basis, Citations).
answer_for([Problem|Problems], _, _, _, _, input_problems([Problem|Problems]), [], []).

argument_problems(none, []).
argument_problems(item(ItemArgument), Problems) :-
    atom_in_t(ItemArgument, [documentation_and_data_sets, source_code], Known),
    argument_problem(Known, wrong_type(item), Problems).
argument_problems(request(RequestArgument), Problems) :-
    atom_in_t(RequestArgument, [information_or_documentation, testing_of_the_high_risk_ai_system], Known),
    argument_problem(Known, wrong_type(request), Problems).

argument_problem(true, _, []).
argument_problem(false, Problem, [Problem]).

atom_in_t(GivenTerm, _, false) :-
    var(GivenTerm).
atom_in_t(GivenTerm, Atoms, Truth) :-
    nonvar(GivenTerm),
    memberd_t(GivenTerm, Atoms, Truth).

date_problems(AssessmentDate, []) :-
    calendar_day_t(AssessmentDate, true).
date_problems(AssessmentDate, [wrong_type(assessment_date)]) :-
    calendar_day_t(AssessmentDate, false).

calendar_day_t(GivenTerm, false) :-
    var(GivenTerm).
calendar_day_t(GivenTerm, Truth) :-
    nonvar(GivenTerm),
    functor(GivenTerm, FunctorName, FunctorArity),
    date_shape_t(FunctorName, FunctorArity, Shape),
    shaped_day_t(Shape, GivenTerm, Truth).

date_shape_t(FunctorName, FunctorArity, Truth) :-
    equal_t(FunctorName, date, NameTruth),
    equal_t(FunctorArity, 3, ArityTruth),
    truth_and(NameTruth, ArityTruth, Truth).

shaped_day_t(false, _, false).
shaped_day_t(true, date(YearNumber, MonthNumber, DayNumber), Truth) :-
    integer_t(YearNumber, YearInteger),
    integer_t(MonthNumber, MonthInteger),
    integer_t(DayNumber, DayInteger),
    all_t([YearInteger, MonthInteger, DayInteger], Integers),
    integer_day_t(Integers, YearNumber, MonthNumber, DayNumber, Truth).

integer_t(GivenTerm, false) :-
    var(GivenTerm).
integer_t(GivenTerm, Truth) :-
    nonvar(GivenTerm),
    findall(found, integer(GivenTerm), Found),
    found_truth(Found, Truth).

found_truth([], false).
found_truth([found], true).

integer_day_t(false, _, _, _, false).
integer_day_t(true, YearNumber, MonthNumber, DayNumber, Truth) :-
    range_t(YearNumber, 1, 9999, YearTruth),
    range_t(MonthNumber, 1, 12, MonthTruth),
    month_day_t(MonthTruth, YearNumber, MonthNumber, DayNumber, DayTruth),
    truth_and(YearTruth, DayTruth, Truth).

month_day_t(false, _, _, _, false).
month_day_t(true, YearNumber, MonthNumber, DayNumber, Truth) :-
    leap_year_t(YearNumber, LeapYear),
    month_length(MonthNumber, LeapYear, LastDay),
    range_t(DayNumber, 1, LastDay, Truth).

leap_year_t(YearNumber, Truth) :-
    FourRemainder #= YearNumber mod 4,
    HundredRemainder #= YearNumber mod 100,
    FourHundredRemainder #= YearNumber mod 400,
    leap_from_remainders(FourRemainder, HundredRemainder, FourHundredRemainder, Truth).

leap_from_remainders(_, _, 0, true).
leap_from_remainders(_, 0, FourHundredRemainder, false) :-
    FourHundredRemainder #> 0.
leap_from_remainders(0, HundredRemainder, _, true) :-
    HundredRemainder #> 0.
leap_from_remainders(FourRemainder, _, _, false) :-
    FourRemainder #> 0.

month_length(2, true, 29).
month_length(2, false, 28).
month_length(MonthNumber, _, 31) :-
    member(MonthNumber, [1, 3, 5, 7, 8, 10, 12]).
month_length(MonthNumber, _, 30) :-
    member(MonthNumber, [4, 6, 9, 11]).

range_t(Number, LowBound, HighBound, true) :-
    Number #>= LowBound,
    Number #=< HighBound.
range_t(Number, LowBound, _, false) :-
    Number #< LowBound.
range_t(Number, _, HighBound, false) :-
    Number #> HighBound.

determine(Query, Profile, Arguments, AssessmentDate, Result, Basis, Citations) :-
    query_keys(Query, QueryKeys),
    maplist(key_entry(Profile), QueryKeys, Entries),
    findall(completion_answer(Valuation, AnswerKey, Answer), (completion(Entries, Valuation), ladder(Query, Valuation, Arguments, AssessmentDate, Answer), answer_key(Answer, AnswerKey)), Completions),
    findall(AnswerKey, member(completion_answer(_, AnswerKey, _), Completions), AnswerKeys),
    sort(AnswerKeys, DistinctAnswers),
    settle(DistinctAnswers, Query, Profile, Entries, Completions, Result, Basis, Citations).

key_entry(Profile, KeyName, entry(KeyName, KeyKind, State, Choices)) :-
    key_kind(KeyName, KeyKind),
    key_state(Profile, KeyName, State),
    choices(KeyKind, State, Choices).

key_state(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
key_state(Profile, KeyName, present(Value)) :-
    profile_get(Profile, KeyName, Value).

choices(KeyKind, absent, Domain) :-
    kind_domain(KeyKind, Domain).
choices(judgement, present(unsure), [true, false]).
choices(judgement, present(Value), [Value]) :-
    dif(Value, unsure).
choices(crisp, present(Value), [Value]).
choices(enumeration(_), present(Value), [Value]).
choices(outside, present(attested(Value, _)), [Value]).

completion([], []).
completion([entry(KeyName, _, _, Choices)|Entries], [KeyName - Value|Valuation]) :-
    member(Value, Choices),
    completion(Entries, Valuation).

answer_key(answer(Result, _, Citations), Result - SortedCitations) :-
    sort(Citations, SortedCitations).

settle([_], _, Profile, _, [completion_answer(_, _, answer(Result, BasisKeys, Citations))|_], Result, Basis, Citations) :-
    maplist(basis_term(Profile), BasisKeys, Basis).
settle([_, _|_], Query, _, Entries, Completions, Result, [], []) :-
    status_result(Query, Entries, Completions, Result).

basis_term(Profile, KeyName, outside_fact(KeyName, Attested)) :-
    profile_get(Profile, KeyName, Attested).

status_result(Query, Entries, Completions, Result) :-
    findall(free_key(KeyName, KeyKind, Freedom, Rests), (member(Entry, Entries), free_entry(Entry, KeyName, KeyKind, Freedom), witness_rests(Completions, KeyName, Rests)), FreeKeys),
    findall(free_key(KeyName, KeyKind, absent, Rests), (member(free_key(KeyName, KeyKind, absent, Rests), FreeKeys), dif(KeyKind, outside), Rests = [_|_]), MissingCandidates),
    missing_status(MissingCandidates, Query, Entries, FreeKeys, Result).

free_entry(entry(KeyName, KeyKind, absent, _), KeyName, KeyKind, absent).
free_entry(entry(KeyName, judgement, present(unsure), _), KeyName, judgement, unsure).

witness_rests(Completions, KeyName, Rests) :-
    findall(Remainder - (Value - AnswerKey), (member(completion_answer(Valuation, AnswerKey, _), Completions), select(KeyName - Value, Valuation, Remainder)), Pairs),
    keysort(Pairs, SortedPairs),
    group_pairs_by_key(SortedPairs, Groups),
    findall(Remainder, (member(Remainder - Members, Groups), answers_differ(Members)), Rests).

answers_differ(Members) :-
    pairs_values(Members, AnswerKeys),
    sort(AnswerKeys, [_, _|_]).

missing_status([Candidate|Candidates], _, _, _, indeterminate([KeyName])) :-
    named_missing_key([Candidate|Candidates], KeyName).
missing_status([], Query, Entries, FreeKeys, Result) :-
    findall(KeyName, member(free_key(KeyName, outside, absent, [_|_]), FreeKeys), AbsentOutsideFacts),
    outside_status(AbsentOutsideFacts, Query, Entries, FreeKeys, Result).

named_missing_key(Candidates, KeyName) :-
    findall(CandidateKey, (member(Candidate, Candidates), Candidate = free_key(CandidateKey, _, _, _), behind_some_t(Candidate, Candidates, false)), NotBehind),
    first_named(NotBehind, Candidates, KeyName).

first_named([KeyName|_], _, KeyName).
first_named([], [free_key(KeyName, _, _, _)|_], KeyName).

behind_some_t(Candidate, Candidates, Truth) :-
    findall(Behind, (member(Other, Candidates), behind_t(Candidate, Other, Behind)), Truths),
    any_t(Truths, Truth).

behind_t(free_key(KeyName, KeyKind, _, Rests), free_key(OtherKey, OtherKind, _, OtherRests), Truth) :-
    equal_t(KeyName, OtherKey, SameKey),
    behind_pair_t(SameKey, KeyName, KeyKind, Rests, OtherKey, OtherKind, OtherRests, Truth).

behind_pair_t(true, _, _, _, _, _, _, false).
behind_pair_t(false, KeyName, KeyKind, Rests, OtherKey, OtherKind, OtherRests, Truth) :-
    witness_values(Rests, OtherKey, OtherValues),
    kind_domain(OtherKind, OtherDomain),
    length(OtherValues, OtherValueCount),
    length(OtherDomain, OtherDomainCount),
    less_t(OtherValueCount, OtherDomainCount, OnlySome),
    witness_values(OtherRests, KeyName, Values),
    kind_domain(KeyKind, Domain),
    length(Values, ValueCount),
    length(Domain, DomainCount),
    equal_t(ValueCount, DomainCount, Every),
    truth_and(OnlySome, Every, Truth).

witness_values(Rests, KeyName, Values) :-
    findall(Value, (member(Remainder, Rests), member(KeyName - Value, Remainder)), Found),
    sort(Found, Values).

less_t(Smaller, Larger, true) :-
    Smaller #< Larger.
less_t(Smaller, Larger, false) :-
    Smaller #>= Larger.

outside_status([KeyName|_], _, Entries, _, needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on(Pairs)])) :-
    outside_fact_row(KeyName, cite(Citation), cite(Target)),
    relied_pairs(Entries, KeyName, Pairs).
outside_status([], Query, Entries, FreeKeys, Result) :-
    findall(KeyName, member(free_key(KeyName, judgement, unsure, [_|_]), FreeKeys), UnsureJudgements),
    referral_status(UnsureJudgements, Query, Entries, Result).

referral_status([KeyName|_], Query, Entries, needs_legal_review(open_textured(KeyName, cite(Citation)), [inputs_relied_on(Pairs)])) :-
    referral_citation(Query, KeyName, Citation),
    relied_pairs(Entries, none, Pairs).

relied_pairs(Entries, Referred, Pairs) :-
    findall(Pair, (member(Entry, Entries), entry_pair(Entry, Referred, Pair)), Pairs).

entry_pair(entry(KeyName, judgement, present(Value), _), _, KeyName - Value).
entry_pair(entry(KeyName, outside, absent, _), KeyName, KeyName - absent).

ladder(Query, Valuation, Arguments, AssessmentDate, answer(Result, BasisKeys, Citations)) :-
    ladder_step(Query, Valuation, Arguments, AssessmentDate, StepName),
    step_answer(Query, StepName, Result, BasisKeys, Citations).

first_true([step(true, StepName)|_], StepName).
first_true([step(false, _)|Steps], StepName) :-
    first_true(Steps, StepName).

ladder_step(ai_office_competence, Valuation, none, AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_75_1),
    implements(eu_reg_2024_1689_art_3_47),
    implements(eu_reg_2024_1689_art_75_1a),
    not_yet_applicable_t(enforcement_chapter_ix, AssessmentDate, BeforeApplication),
    other_deployer_t(Valuation, OtherDeployer),
    point_a_t(Valuation, AssessmentDate, PointA),
    point_b_t(Valuation, PointB),
    first_true([step(BeforeApplication, before_application), step(OtherDeployer, other_deployer), step(PointA, point_a), step(PointB, point_b), step(true, otherwise)], StepName).
ladder_step(market_surveillance_authority, Valuation, none, AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_74_1),
    implements(eu_reg_2024_1689_art_3_26),
    implements(eu_reg_2024_1689_art_3_48),
    not_yet_applicable_t(enforcement_chapter_ix, AssessmentDate, BeforeApplication),
    court_of_justice_t(Valuation, CourtOfJustice),
    union_body_t(Valuation, UnionBody),
    data_protection_allocation_t(Valuation, AssessmentDate, DataProtection),
    financial_allocation_t(Valuation, AssessmentDate, Financial),
    member_state_identified_t(Valuation, Identified),
    truth_and(Financial, Identified, FinancialIdentified),
    section_a_allocation_t(Valuation, AssessmentDate, SectionA),
    member_state_designated_t(Valuation, Designated),
    truth_and(SectionA, Designated, SectionADesignated),
    first_true([step(BeforeApplication, before_application), step(CourtOfJustice, court_of_justice), step(UnionBody, union_body), step(DataProtection, data_protection), step(FinancialIdentified, financial_identified), step(Financial, financial), step(SectionADesignated, section_a_designated), step(SectionA, section_a), step(true, otherwise)], StepName).
ladder_step(provider_material_access, Valuation, item(ItemArgument), AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_74_12),
    not_yet_applicable_t(enforcement_chapter_ix, AssessmentDate, BeforeApplication),
    not_high_risk_t(Valuation, NotHighRisk),
    classification_not_yet_t(Valuation, high_risk_under_annex_iii, annex_iii_classification, AssessmentDate, AnnexThreeEarly),
    classification_not_yet_t(Valuation, high_risk_under_annex_i_only, annex_i_classification, AssessmentDate, AnnexOneEarly),
    equal_t(ItemArgument, documentation_and_data_sets, DocumentationItem),
    documentation_access_t(Valuation, DocumentationAccess),
    truth_and(DocumentationItem, DocumentationAccess, DocumentationGranted),
    source_code_access_t(Valuation, SourceCodeGranted),
    first_true([step(BeforeApplication, before_application), step(NotHighRisk, not_high_risk), step(AnnexThreeEarly, annex_iii_early), step(AnnexOneEarly, annex_i_early), step(DocumentationGranted, documentation_granted), step(DocumentationItem, documentation_refused), step(SourceCodeGranted, source_code_granted), step(true, otherwise)], StepName).
ladder_step(fundamental_rights_body_access, Valuation, request(RequestArgument), AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_77_1),
    not_yet_applicable_t(enforcement_chapter_ix, AssessmentDate, BeforeApplication),
    not_a_body_t(Valuation, NotABody),
    equal_t(RequestArgument, information_or_documentation, InformationRequest),
    information_access_t(Valuation, InformationAccess),
    truth_and(InformationRequest, InformationAccess, InformationGranted),
    not_high_risk_t(Valuation, NotHighRisk),
    classification_not_yet_t(Valuation, high_risk_under_annex_iii, annex_iii_classification, AssessmentDate, AnnexThreeEarly),
    classification_not_yet_t(Valuation, high_risk_under_annex_i_only, annex_i_classification, AssessmentDate, AnnexOneEarly),
    testing_duty_t(Valuation, TestingOrganised),
    first_true([step(BeforeApplication, before_application), step(NotABody, not_a_body), step(InformationGranted, information_granted), step(InformationRequest, information_refused), step(NotHighRisk, not_high_risk), step(AnnexThreeEarly, annex_iii_early), step(AnnexOneEarly, annex_i_early), step(TestingOrganised, testing_organised), step(true, otherwise)], StepName).
ladder_step(real_world_testing_measure, Valuation, none, AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_76_3),
    not_yet_applicable_t(enforcement_chapter_ix, AssessmentDate, BeforeApplication),
    measure_ground_t(Valuation, Measure),
    first_true([step(BeforeApplication, before_application), step(Measure, measure), step(true, otherwise)], StepName).
ladder_step(testing_decision_statement, Valuation, none, AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_76_4),
    not_yet_applicable_t(enforcement_chapter_ix, AssessmentDate, BeforeApplication),
    grounds_stated_t(Valuation, GroundsStated),
    challenge_stated_t(Valuation, ChallengeStated),
    truth_and(GroundsStated, ChallengeStated, BothStated),
    first_true([step(BeforeApplication, before_application), step(BothStated, both_stated), step(GroundsStated, grounds_only), step(ChallengeStated, challenge_only), step(true, otherwise)], StepName).
ladder_step(confidentiality_duty, Valuation, none, AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_78_1),
    not_yet_applicable_t(confidentiality_article_78, AssessmentDate, BeforeApplication),
    bound_t(Valuation, Bound),
    first_true([step(BeforeApplication, before_application), step(Bound, bound), step(true, otherwise)], StepName).
ladder_step(confidential_disclosure_consultation, Valuation, none, AssessmentDate, StepName) :-
    implements(eu_reg_2024_1689_art_78_3),
    not_yet_applicable_t(confidentiality_article_78, AssessmentDate, BeforeApplication),
    classification_not_yet_t(Valuation, high_risk_under_annex_iii, annex_iii_classification, AssessmentDate, AnnexThreeEarly),
    not_exchanged_t(Valuation, NotExchanged),
    listed_system_t(Valuation, ListedSystem),
    truth_not(ListedSystem, NotListedSystem),
    consultation_t(Valuation, Consultation),
    first_true([step(BeforeApplication, before_application), step(AnnexThreeEarly, annex_iii_early), step(NotExchanged, not_exchanged), step(NotListedSystem, not_listed_system), step(Consultation, consultation), step(true, otherwise)], StepName).

not_yet_applicable_t(Rule, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113),
    implements(eu_reg_2024_1689_art_113_a),
    implements(eu_reg_2024_1689_art_113_d),
    implements(eu_reg_2024_1689_chapter_ix_section_3),
    application_date(Rule, Start, _),
    before_t(AssessmentDate, Start, Truth).

high_risk_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113_c),
    valuation_value(Valuation, high_risk_classification, Classification),
    classification_in_force_t(Classification, AssessmentDate, Truth).

classification_in_force_t(high_risk_under_annex_iii, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    not_yet_applicable_t(annex_iii_classification, AssessmentDate, Early),
    truth_not(Early, Truth).
classification_in_force_t(high_risk_under_annex_i_only, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    not_yet_applicable_t(annex_i_classification, AssessmentDate, Early),
    truth_not(Early, Truth).
classification_in_force_t(not_high_risk, _, false) :-
    implements(eu_reg_2024_1689_chapter_iii_section_1).

classification_not_yet_t(Valuation, Classification, Rule, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_113_c),
    key_is_t(Valuation, high_risk_classification, Classification, Classified),
    not_yet_applicable_t(Rule, AssessmentDate, Early),
    truth_and(Classified, Early, Truth).

not_high_risk_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_chapter_iii_section_1),
    key_is_t(Valuation, high_risk_classification, not_high_risk, Truth).

other_deployer_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_75_1),
    implements(eu_reg_2024_1689_art_3_3),
    implements(eu_reg_2024_1689_art_3_4),
    implements(eu_reg_2024_1689_art_3_8),
    key_is_t(Valuation, supervised_operator_is_the_provider_or_in_the_providers_undertaking, false, Truth).

point_a_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a),
    implements(eu_reg_2024_1689_art_3_63),
    key_is_t(Valuation, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true, Based),
    point_a_exception_t(Valuation, AssessmentDate, Excepted),
    truth_not(Excepted, NotExcepted),
    truth_and(Based, NotExcepted, Truth).

point_a_exception_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a),
    annex_i_exception_t(Valuation, AnnexOne),
    point_two_exception_t(Valuation, PointTwo),
    provider_exception_t(Valuation, AssessmentDate, Provider),
    justice_exception_t(Valuation, Justice),
    any_t([AnnexOne, PointTwo, Provider, Justice], Truth).

annex_i_exception_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_i),
    key_in_t(Valuation, annex_i_product, [annex_i_section_a, annex_i_section_b], Truth).

point_two_exception_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_ii),
    key_is_t(Valuation, annex_iii_area, annex_iii_point_2, Truth).

provider_exception_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_iii),
    key_is_t(Valuation, provider_category, law_enforcement_or_border_management_authority, Authority),
    financial_institution_exception_t(Valuation, AssessmentDate, Institution),
    truth_or(Authority, Institution, Truth).

financial_institution_exception_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_74_6),
    key_is_t(Valuation, provider_category, regulated_financial_institution, Institution),
    high_risk_t(Valuation, AssessmentDate, HighRisk),
    key_is_t(Valuation, in_direct_connection_with_the_provision_of_financial_services, true, Direct),
    all_t([Institution, HighRisk, Direct], Truth).

justice_exception_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_a_iv),
    key_is_t(Valuation, annex_iii_area, annex_iii_point_8_administration_of_justice, Truth).

point_b_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_75_1_b),
    key_is_t(Valuation, part_of_a_designated_very_large_online_platform_or_search_engine, true, Truth).

court_of_justice_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_9),
    key_is_t(Valuation, union_institution_status, court_of_justice_acting_in_its_judicial_capacity, Truth).

union_body_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_9),
    key_is_t(Valuation, union_institution_status, union_institution_body_office_or_agency, Truth).

data_protection_allocation_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_74_8),
    key_is_t(Valuation, high_risk_classification, high_risk_under_annex_iii, AnnexThree),
    not_yet_applicable_t(annex_iii_classification, AssessmentDate, Early),
    truth_not(Early, InForce),
    key_in_t(Valuation, annex_iii_area, [annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_6, annex_iii_point_7, annex_iii_point_8_administration_of_justice, annex_iii_point_8_other_part], Area),
    all_t([AnnexThree, InForce, Area], Truth).

financial_allocation_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_74_6),
    implements(eu_reg_2024_1689_art_3_9),
    implements(eu_reg_2024_1689_art_3_11),
    high_risk_t(Valuation, AssessmentDate, HighRisk),
    key_is_t(Valuation, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, true, Institution),
    key_is_t(Valuation, in_direct_connection_with_the_provision_of_financial_services, true, Direct),
    all_t([HighRisk, Institution, Direct], Truth).

member_state_identified_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_7),
    key_is_t(Valuation, member_state_identified_another_authority_under_article_74_7, true, Truth).

section_a_allocation_t(Valuation, AssessmentDate, Truth) :-
    implements(eu_reg_2024_1689_art_74_3),
    high_risk_t(Valuation, AssessmentDate, HighRisk),
    key_is_t(Valuation, annex_i_product, annex_i_section_a, SectionA),
    truth_and(HighRisk, SectionA, Truth).

member_state_designated_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_3),
    key_is_t(Valuation, member_state_designated_another_authority_under_article_74_3, true, Truth).

documentation_access_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_12),
    key_is_t(Valuation, access_necessary_to_fulfil_the_tasks, true, Truth).

source_code_access_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_13),
    key_is_t(Valuation, reasoned_request_for_source_code_made, true, Reasoned),
    conformity_need_t(Valuation, Conformity),
    verification_exhausted_t(Valuation, Exhausted),
    all_t([Reasoned, Conformity, Exhausted], Truth).

conformity_need_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_13_a),
    key_is_t(Valuation, source_code_access_necessary_to_assess_conformity, true, Truth).

verification_exhausted_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_74_13_b),
    key_is_t(Valuation, verification_on_data_and_documentation_exhausted_or_insufficient, true, Truth).

not_a_body_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_77_1),
    key_is_t(Valuation, body_supervises_or_enforces_union_law_protecting_fundamental_rights, false, Truth).

information_access_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_77_1a),
    key_is_t(Valuation, information_created_or_maintained_under_this_regulation, true, Created),
    key_is_t(Valuation, access_necessary_for_the_mandate_within_the_jurisdiction, true, Necessary),
    truth_and(Created, Necessary, Truth).

testing_duty_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_77_3),
    key_is_t(Valuation, reasoned_request_for_testing_made, true, Reasoned),
    key_is_t(Valuation, documentation_insufficient_to_ascertain_an_infringement, true, Insufficient),
    truth_and(Reasoned, Insufficient, Truth).

measure_ground_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_76_3),
    implements(eu_reg_2024_1689_art_76_1),
    implements(eu_reg_2024_1689_art_3_49),
    implements(eu_reg_2024_1689_art_3_55),
    implements(eu_reg_2024_1689_art_3_57),
    key_is_t(Valuation, informed_of_a_serious_incident, true, Informed),
    key_is_t(Valuation, grounds_that_the_testing_conditions_are_not_met, true, Grounds),
    truth_or(Informed, Grounds, Truth).

grounds_stated_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_76_4),
    key_is_t(Valuation, decision_indicates_the_grounds, true, Truth).

challenge_stated_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_76_4),
    key_is_t(Valuation, decision_indicates_how_to_challenge_it, true, Truth).

bound_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_78_1),
    implements(eu_reg_2024_1689_art_74_14),
    implements(eu_reg_2024_1689_art_77_4),
    key_is_t(Valuation, involved_in_the_application_of_this_regulation, true, Involved),
    key_is_t(Valuation, obtained_in_carrying_out_its_tasks_and_activities, true, Obtained),
    truth_and(Involved, Obtained, Truth).

not_exchanged_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_78_3),
    key_is_t(Valuation, exchanged_on_a_confidential_basis_between_competent_authorities, false, Truth).

listed_system_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_78_3),
    key_is_t(Valuation, high_risk_classification, high_risk_under_annex_iii, AnnexThree),
    key_in_t(Valuation, annex_iii_area, [annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_1_other_use, annex_iii_point_6, annex_iii_point_7], Area),
    truth_and(AnnexThree, Area, Truth).

consultation_t(Valuation, Truth) :-
    implements(eu_reg_2024_1689_art_78_3),
    key_is_t(Valuation, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, true, Used),
    key_is_t(Valuation, disclosure_would_jeopardise_public_and_national_security_interests, true, Jeopardise),
    truth_and(Used, Jeopardise, Truth).

valuation_value(Valuation, KeyName, Value) :-
    member(KeyName - Value, Valuation).

key_is_t(Valuation, KeyName, Expected, Truth) :-
    valuation_value(Valuation, KeyName, Value),
    equal_t(Value, Expected, Truth).

key_in_t(Valuation, KeyName, Allowed, Truth) :-
    valuation_value(Valuation, KeyName, Value),
    memberd_t(Value, Allowed, Truth).

equal_t(Left, Left, true).
equal_t(Left, Right, false) :-
    dif(Left, Right).

before_t(Earlier, Later, Truth) :-
    date_number(Earlier, EarlierNumber),
    date_number(Later, LaterNumber),
    less_t(EarlierNumber, LaterNumber, Truth).

date_number(date(YearNumber, MonthNumber, DayNumber), Number) :-
    Number #= YearNumber * 10000 + MonthNumber * 100 + DayNumber.

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

truth_not(true, false).
truth_not(false, true).

all_t([], true).
all_t([Truth|Truths], Result) :-
    all_t(Truths, Later),
    truth_and(Truth, Later, Result).

any_t([], false).
any_t([Truth|Truths], Result) :-
    any_t(Truths, Later),
    truth_or(Truth, Later, Result).

powers_and_confidentiality_status_values([not_applicable_on_date, ai_office_not_competent_for_this_deployer, ai_office_exclusively_competent_under_article_75_1_a, ai_office_exclusively_competent_under_article_75_1_b, ai_office_not_exclusively_competent, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity, european_data_protection_supervisor, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680, authority_identified_by_the_member_state_under_article_74_7, national_financial_supervisory_authority, authority_designated_by_the_member_state_under_article_74_3, sectoral_market_surveillance_authority_under_annex_i_section_a, national_market_surveillance_authority, not_a_high_risk_ai_system, full_access_to_be_granted_by_the_provider, no_access_right_under_article_74_12, source_code_access_to_be_granted, no_source_code_access_under_article_74_13, not_a_body_under_article_77_1, access_to_be_granted_by_the_market_surveillance_authority, no_access_right_under_article_77_1, testing_to_be_organised_by_the_market_surveillance_authority, no_testing_duty_under_article_77_3, may_suspend_terminate_or_require_modification, no_measure_under_article_76_3, meets_article_76_4, does_not_indicate_how_to_challenge_it, does_not_indicate_the_grounds, indicates_neither_the_grounds_nor_how_to_challenge_it, bound_to_respect_confidentiality_under_article_78_1, not_bound_by_article_78_1, no_prior_consultation_required_under_article_78_3, prior_consultation_of_the_originating_authority_and_the_deployer_required]).

decide_powers_and_confidentiality(query(Query, Profile, Arguments, AssessmentDate), powers_and_confidentiality_verdict(Result, Citations)) :-
    query_argument(Query, Arguments),
    run_query(Query, Profile, Arguments, AssessmentDate, Result, _Basis, Citations).

powers_and_confidentiality_status(Request, Status) :-
    decide_powers_and_confidentiality(Request, powers_and_confidentiality_verdict(Status, _Citations)).

powers_and_confidentiality_checklist(query(Query, Profile, Arguments, AssessmentDate), [item(Query, Status, Citations)]) :-
    decide_powers_and_confidentiality(query(Query, Profile, Arguments, AssessmentDate), powers_and_confidentiality_verdict(Status, Citations)).

powers_and_confidentiality_decision_resolvable(Request) :-
    decide_powers_and_confidentiality(Request, _Verdict).

sample_attestation(attestation(host, at, reason, none)).

sample_ai_office_profile([attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, attested(false, attestation(host, at, reason, none))), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)]).

test(ai_office_point_a_on_the_day_of_application) :-
    sample_ai_office_profile(Profile),
    ai_office_competence(Profile, date(2026, 8, 2), ai_office_exclusively_competent_under_article_75_1_a, [], Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]).
test(ai_office_the_day_before_is_not_applicable) :-
    sample_ai_office_profile(Profile),
    ai_office_competence(Profile, date(2026, 8, 1), not_applicable_on_date, [], [cite(eu_reg_2024_1689_art_113)]).
test(market_identified_authority_carries_its_basis) :-
    sample_attestation(Attestation),
    Profile = [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_5), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, true), attribute(in_direct_connection_with_the_provision_of_financial_services, true), attribute(member_state_designated_another_authority_under_article_74_3, attested(false, Attestation)), attribute(member_state_identified_another_authority_under_article_74_7, attested(true, Attestation))],
    market_surveillance_authority(Profile, date(2028, 1, 1), authority_identified_by_the_member_state_under_article_74_7, Basis, Citations),
    Basis == [outside_fact(member_state_identified_another_authority_under_article_74_7, attested(true, Attestation))],
    sort(Citations, [cite(eu_reg_2024_1689_art_74_6), cite(eu_reg_2024_1689_art_74_7)]).
test(market_absent_designation_is_referred_on) :-
    sample_attestation(Attestation),
    Profile = [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_i_only), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, annex_i_section_a), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false), attribute(member_state_identified_another_authority_under_article_74_7, attested(false, Attestation))],
    market_surveillance_authority(Profile, date(2028, 9, 1), Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_74_3), cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3)), [resolution(cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3), not_attempted), inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - false, member_state_designated_another_authority_under_article_74_3 - absent])]).
test(provider_source_code_granted_without_the_unread_key) :-
    Profile = [attribute(high_risk_classification, high_risk_under_annex_iii), attribute(reasoned_request_for_source_code_made, true), attribute(source_code_access_necessary_to_assess_conformity, true), attribute(verification_on_data_and_documentation_exhausted_or_insufficient, true)],
    provider_material_access(Profile, source_code, date(2028, 1, 1), source_code_access_to_be_granted, _).
test(input_problems_in_their_order) :-
    provider_material_access(foo, bad_item, date(2026, 2, 30), Result, Citations),
    Result == input_problems([wrong_type(profile), wrong_type(item), wrong_type(assessment_date)]),
    Citations == [].
test(fundamental_rights_testing_of_a_system_not_high_risk) :-
    Profile = [attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(high_risk_classification, not_high_risk)],
    fundamental_rights_body_access(Profile, testing_of_the_high_risk_ai_system, date(2026, 9, 1), not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_77_3)]).
test(real_world_unsure_grounds_are_referred) :-
    Profile = [attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, unsure)],
    real_world_testing_measure(Profile, date(2026, 9, 1), Result, []),
    Result == needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])]).
test(real_world_serious_incident_settles_an_unsure_judgement) :-
    Profile = [attribute(informed_of_a_serious_incident, true), attribute(grounds_that_the_testing_conditions_are_not_met, unsure)],
    real_world_testing_measure(Profile, date(2026, 9, 1), may_suspend_terminate_or_require_modification, _).
test(decision_with_grounds_only) :-
    Profile = [attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_how_to_challenge_it, false)],
    testing_decision_statement(Profile, date(2026, 9, 1), does_not_indicate_how_to_challenge_it, [cite(eu_reg_2024_1689_art_76_4)]).
test(confidentiality_names_the_missing_key) :-
    Profile = [attribute(involved_in_the_application_of_this_regulation, true)],
    confidentiality_duty(Profile, date(2026, 1, 1), indeterminate([obtained_in_carrying_out_its_tasks_and_activities]), []).
test(disclosure_before_annex_iii_classification) :-
    Profile = [attribute(high_risk_classification, high_risk_under_annex_iii)],
    confidential_disclosure_consultation(Profile, date(2026, 1, 1), not_applicable_on_date, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(facade_checklist_carries_citations) :-
    Profile = [attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)],
    powers_and_confidentiality_checklist(query(confidentiality_duty, Profile, none, date(2026, 1, 1)), [item(confidentiality_duty, bound_to_respect_confidentiality_under_article_78_1, [cite(eu_reg_2024_1689_art_78_1)])]).

test(ai_office_the_day_before_is_not_point_a, fail) :-
    sample_ai_office_profile(Profile),
    ai_office_competence(Profile, date(2026, 8, 1), ai_office_exclusively_competent_under_article_75_1_a, _, _).
test(confidentiality_missing_key_is_not_final, fail) :-
    Profile = [attribute(involved_in_the_application_of_this_regulation, true)],
    confidentiality_duty(Profile, date(2026, 1, 1), bound_to_respect_confidentiality_under_article_78_1, _).
