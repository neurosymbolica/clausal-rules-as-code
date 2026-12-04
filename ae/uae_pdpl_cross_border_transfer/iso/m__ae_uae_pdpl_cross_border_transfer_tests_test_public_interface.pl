% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [decide_uae_pdpl_cross_border_transfer/2, uae_pdpl_cross_border_transfer_status/2, uae_pdpl_cross_border_transfer_checklist/2, uae_pdpl_cross_border_transfer_decision_resolvable/1, uae_pdpl_cross_border_transfer_status_values/1]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_subject/1, uae_pdpl_cross_border_transfer_profile_for/2, uae_pdpl_cross_border_transfer_assess/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [pdpl_transfer_route_available/3]).

expected_verdict(in_force_on_commencement_day, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(day_before_commencement, not_in_force, [cite(uae_pdpl_art_31)]).
expected_verdict(transfer_date_not_stated, indeterminate([transfer_date]), []).
expected_verdict(free_zone_party_with_own_legislation, needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]), []).
expected_verdict(free_zone_status_not_stated, indeterminate([free_zone_company_or_establishment_with_own_data_protection_legislation]), []).
expected_verdict(free_zone_status_unsure, needs_legal_review(open_textured(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - unsure])]), []).
expected_verdict(every_route_closed, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(destination_legislation_route_open, routes_open([destination_protection_legislation]), [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1)]).
expected_verdict(destination_legislation_route_without_bureau_approval, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(destination_legislation_route_bureau_approval_not_stated, indeterminate([bureau_approved_destination_legislation_case]), []).
expected_verdict(closed_route_bureau_approval_not_stated, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(agreement_route_open, routes_open([data_protection_agreement]), [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_2)]).
expected_verdict(agreement_route_without_bureau_approval, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(contract_route_open, routes_open([contract_with_decree_law_measures]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a)]).
expected_verdict(contract_route_destination_with_some_data_protection_law, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(explicit_consent_route_open, routes_open([explicit_consent]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)]).
expected_verdict(explicit_consent_route_contradicting_public_interest, none_open, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(judicial_route_open, routes_open([judicial_obligations_and_rights]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_c)]).
expected_verdict(judicial_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_obligations_and_rights_before_judicial_entities, cite(uae_pdpl_art_23_1_c)), [inputs_relied_on([transfer_necessary_for_obligations_and_rights_before_judicial_entities - unsure])]), []).
expected_verdict(data_subject_contract_route_open, routes_open([contract_with_or_for_data_subject]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_d)]).
expected_verdict(data_subject_contract_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_contract_with_or_for_data_subject, cite(uae_pdpl_art_23_1_d)), [inputs_relied_on([transfer_necessary_for_contract_with_or_for_data_subject - unsure])]), []).
expected_verdict(judicial_cooperation_route_open, routes_open([international_judicial_cooperation]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_e)]).
expected_verdict(judicial_cooperation_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_international_judicial_cooperation, cite(uae_pdpl_art_23_1_e)), [inputs_relied_on([transfer_necessary_for_international_judicial_cooperation - unsure])]), []).
expected_verdict(public_interest_route_open, routes_open([public_interest]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(public_interest_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_to_protect_public_interest, cite(uae_pdpl_art_23_1_f)), [inputs_relied_on([transfer_necessary_to_protect_public_interest - unsure])]), []).
expected_verdict(destination_legislation_and_public_interest_routes_open, routes_open([destination_protection_legislation, public_interest]), [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)]).
expected_verdict(bureau_approval_given_as_unsure, input_problems([wrong_type(bureau_approved_destination_legislation_case)]), []).

verdict_of(Subject, Result, SortedCitations) :-
    uae_pdpl_cross_border_transfer_assess(Subject, uae_pdpl_cross_border_transfer_verdict(Result, Citations)),
    sort(Citations, SortedCitations).

subject_meets_expectation(Subject) :-
    expected_verdict(Subject, ExpectedResult, ExpectedCitations),
    sort(ExpectedCitations, SortedExpected),
    findall(Result - Citations, verdict_of(Subject, Result, Citations), Answers),
    Answers == [ExpectedResult - SortedExpected].

result_name_is_a_status_value(Subject) :-
    verdict_of(Subject, Result, _),
    functor(Result, Name, _),
    uae_pdpl_cross_border_transfer_status_values(StatusValues),
    member(Name, StatusValues).

item_is_cited(item(_, _, cite(Key))) :-
    atom(Key).

checklist_is_cited(Subject) :-
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    length(Items, 10),
    maplist(item_is_cited, Items).

route_answers(Subject, Answers) :-
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_transfer_route_available(Profile, Result, Citations), Answers).

query_meets_expectation(Subject) :-
    expected_verdict(Subject, ExpectedResult, ExpectedCitations),
    sort(ExpectedCitations, SortedExpected),
    route_answers(Subject, [Result - Citations]),
    Result == ExpectedResult,
    sort(Citations, SortedCitations),
    SortedCitations == SortedExpected.

well_formed_subjects([in_force_on_commencement_day, day_before_commencement, transfer_date_not_stated, free_zone_party_with_own_legislation, free_zone_status_not_stated, free_zone_status_unsure, every_route_closed, destination_legislation_route_open, destination_legislation_route_without_bureau_approval, agreement_route_open, contract_route_open, explicit_consent_route_open, judicial_route_open, data_subject_contract_route_open, judicial_cooperation_route_open, public_interest_route_open, public_interest_route_necessity_unsure]).

test(every_subject_has_an_expected_verdict) :-
    findall(Subject, uae_pdpl_cross_border_transfer_subject(Subject), Subjects),
    findall(Subject, expected_verdict(Subject, _, _), ExpectedSubjects),
    Subjects == ExpectedSubjects.
test(every_subject_resolves_to_its_expected_verdict_once) :-
    findall(Subject, uae_pdpl_cross_border_transfer_subject(Subject), Subjects),
    maplist(subject_meets_expectation, Subjects).
test(every_result_is_named_by_the_status_values) :-
    findall(Subject, uae_pdpl_cross_border_transfer_subject(Subject), Subjects),
    maplist(result_name_is_a_status_value, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, uae_pdpl_cross_border_transfer_subject(Subject), Subjects),
    maplist(uae_pdpl_cross_border_transfer_profile_for, Subjects, Profiles),
    maplist(uae_pdpl_cross_border_transfer_decision_resolvable, Profiles).
test(the_contract_query_gives_every_subject_its_expected_answer_once) :-
    findall(Subject, uae_pdpl_cross_border_transfer_subject(Subject), Subjects),
    maplist(query_meets_expectation, Subjects).
test(the_contract_query_routes_open) :-
    route_answers(explicit_consent_route_open, [routes_open([explicit_consent]) - Citations]),
    sort(Citations, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)]).
test(the_contract_query_none_open) :-
    route_answers(every_route_closed, [none_open - Citations]),
    length(Citations, 10).
test(the_contract_query_not_in_force) :-
    route_answers(day_before_commencement, [not_in_force - [cite(uae_pdpl_art_31)]]).
test(the_contract_query_indeterminate) :-
    route_answers(transfer_date_not_stated, [indeterminate([transfer_date]) - []]).
test(the_contract_query_open_textured_referral) :-
    route_answers(public_interest_route_necessity_unsure, [needs_legal_review(open_textured(transfer_necessary_to_protect_public_interest, cite(uae_pdpl_art_23_1_f)), [inputs_relied_on([transfer_necessary_to_protect_public_interest - unsure])]) - []]).
test(the_contract_query_not_governed_here) :-
    route_answers(free_zone_party_with_own_legislation, [needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]) - []]).
test(the_contract_query_input_problems) :-
    route_answers(bureau_approval_given_as_unsure, [input_problems([wrong_type(bureau_approved_destination_legislation_case)]) - []]).
test(the_contract_query_on_a_term_that_is_not_a_profile) :-
    findall(Result - Citations, pdpl_transfer_route_available(profile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(the_provenance_item_destructures) :-
    Context = [inputs_relied_on([transfer_necessary_to_protect_public_interest - unsure]), provenance(pdpl_transfer_route_available, [cite(uae_pdpl_art_23_1_f)])],
    Context = [inputs_relied_on(Pairs), provenance(Clause, Citations)],
    Pairs == [transfer_necessary_to_protect_public_interest - unsure],
    Clause == pdpl_transfer_route_available,
    Citations == [cite(uae_pdpl_art_23_1_f)].
test(commencement_day_is_in_force_and_none_open) :-
    verdict_of(in_force_on_commencement_day, none_open, Citations),
    length(Citations, 10).
test(day_before_commencement_is_not_in_force) :-
    verdict_of(day_before_commencement, not_in_force, [cite(uae_pdpl_art_31)]).
test(an_absent_date_is_asked_for) :-
    verdict_of(transfer_date_not_stated, indeterminate([transfer_date]), []).
test(a_free_zone_party_is_not_governed_here) :-
    verdict_of(free_zone_party_with_own_legislation, needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]), []).
test(an_unstated_free_zone_is_asked_for) :-
    verdict_of(free_zone_status_not_stated, indeterminate([free_zone_company_or_establishment_with_own_data_protection_legislation]), []).
test(an_unsure_free_zone_is_referred) :-
    verdict_of(free_zone_status_unsure, needs_legal_review(open_textured(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)), _), []).
test(destination_legislation_route_opens) :-
    verdict_of(destination_legislation_route_open, routes_open([destination_protection_legislation]), [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1)]).
test(destination_legislation_without_approval_is_none_open) :-
    verdict_of(destination_legislation_route_without_bureau_approval, none_open, _).
test(agreement_route_opens) :-
    verdict_of(agreement_route_open, routes_open([data_protection_agreement]), [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_2)]).
test(agreement_without_approval_is_none_open) :-
    verdict_of(agreement_route_without_bureau_approval, none_open, _).
test(contract_route_opens) :-
    verdict_of(contract_route_open, routes_open([contract_with_decree_law_measures]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a)]).
test(contract_route_with_some_destination_law_is_none_open) :-
    verdict_of(contract_route_destination_with_some_data_protection_law, none_open, _).
test(explicit_consent_route_opens) :-
    verdict_of(explicit_consent_route_open, routes_open([explicit_consent]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)]).
test(consent_contradicting_public_interest_is_none_open) :-
    verdict_of(explicit_consent_route_contradicting_public_interest, none_open, _).
test(judicial_route_opens) :-
    verdict_of(judicial_route_open, routes_open([judicial_obligations_and_rights]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_c)]).
test(judicial_necessity_unsure_is_referred) :-
    verdict_of(judicial_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_obligations_and_rights_before_judicial_entities, cite(uae_pdpl_art_23_1_c)), _), []).
test(data_subject_contract_route_opens) :-
    verdict_of(data_subject_contract_route_open, routes_open([contract_with_or_for_data_subject]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_d)]).
test(data_subject_contract_necessity_unsure_is_referred) :-
    verdict_of(data_subject_contract_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_contract_with_or_for_data_subject, cite(uae_pdpl_art_23_1_d)), _), []).
test(judicial_cooperation_route_opens) :-
    verdict_of(judicial_cooperation_route_open, routes_open([international_judicial_cooperation]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_e)]).
test(judicial_cooperation_necessity_unsure_is_referred) :-
    verdict_of(judicial_cooperation_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_for_international_judicial_cooperation, cite(uae_pdpl_art_23_1_e)), _), []).
test(public_interest_route_opens) :-
    verdict_of(public_interest_route_open, routes_open([public_interest]), [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)]).
test(public_interest_necessity_unsure_is_referred) :-
    verdict_of(public_interest_route_necessity_unsure, needs_legal_review(open_textured(transfer_necessary_to_protect_public_interest, cite(uae_pdpl_art_23_1_f)), [inputs_relied_on([transfer_necessary_to_protect_public_interest - unsure])]), []).
test(two_open_routes_are_listed_in_text_order) :-
    verdict_of(destination_legislation_and_public_interest_routes_open, routes_open([destination_protection_legislation, public_interest]), Citations),
    length(Citations, 4).
test(an_absent_key_of_a_pending_route_is_named) :-
    verdict_of(destination_legislation_route_bureau_approval_not_stated, indeterminate([bureau_approved_destination_legislation_case]), []).
test(an_absent_key_of_a_closed_route_is_not_named) :-
    verdict_of(closed_route_bureau_approval_not_stated, none_open, _).
test(an_unsure_crisp_key_is_an_input_problem) :-
    verdict_of(bureau_approval_given_as_unsure, input_problems([wrong_type(bureau_approved_destination_legislation_case)]), []).
test(the_status_of_an_open_route) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    uae_pdpl_cross_border_transfer_status(Profile, routes_open([explicit_consent])).
test(the_status_of_every_route_closed) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    uae_pdpl_cross_border_transfer_status(Profile, none_open).
test(decide_gives_the_verdict_term) :-
    uae_pdpl_cross_border_transfer_profile_for(day_before_commencement, Profile),
    decide_uae_pdpl_cross_border_transfer(Profile, uae_pdpl_cross_border_transfer_verdict(not_in_force, [cite(uae_pdpl_art_31)])).
test(every_well_formed_subject_has_a_cited_checklist) :-
    well_formed_subjects(Subjects),
    maplist(checklist_is_cited, Subjects).
test(an_open_route_is_a_met_cited_row) :-
    uae_pdpl_cross_border_transfer_profile_for(destination_legislation_route_open, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    member(item(destination_protection_legislation, met, cite(uae_pdpl_art_22_1)), Items),
    member(item(entry_into_force, met, cite(uae_pdpl_art_31)), Items),
    member(item(free_zone_exclusion, met, cite(uae_pdpl_art_2_2_g)), Items).
test(a_near_miss_route_is_an_unmet_cited_row) :-
    uae_pdpl_cross_border_transfer_profile_for(destination_legislation_route_without_bureau_approval, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    member(item(destination_protection_legislation, unmet(closed), cite(uae_pdpl_art_22_1)), Items).
test(an_unsure_route_is_an_unknown_cited_row) :-
    uae_pdpl_cross_border_transfer_profile_for(public_interest_route_necessity_unsure, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    member(item(public_interest, unknown([transfer_necessary_to_protect_public_interest]), cite(uae_pdpl_art_23_1_f)), Items).
test(the_day_before_commencement_is_an_unmet_row) :-
    uae_pdpl_cross_border_transfer_profile_for(day_before_commencement, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    member(item(entry_into_force, unmet(not_in_force), cite(uae_pdpl_art_31)), Items).

test(the_contract_query_day_before_is_not_none_open, fail) :-
    route_answers(day_before_commencement, [none_open - _]).
test(commencement_day_is_not_not_in_force, fail) :-
    verdict_of(in_force_on_commencement_day, not_in_force, _).
test(day_before_commencement_is_not_none_open, fail) :-
    verdict_of(day_before_commencement, none_open, _).
test(a_free_zone_party_gets_no_route_answer, fail) :-
    verdict_of(free_zone_party_with_own_legislation, none_open, _).
test(destination_legislation_without_approval_is_not_open, fail) :-
    verdict_of(destination_legislation_route_without_bureau_approval, routes_open(_), _).
test(agreement_without_approval_is_not_open, fail) :-
    verdict_of(agreement_route_without_bureau_approval, routes_open(_), _).
test(contract_route_with_some_destination_law_is_not_open, fail) :-
    verdict_of(contract_route_destination_with_some_data_protection_law, routes_open(_), _).
test(consent_contradicting_public_interest_is_not_open, fail) :-
    verdict_of(explicit_consent_route_contradicting_public_interest, routes_open(_), _).
test(judicial_necessity_unsure_is_not_open, fail) :-
    verdict_of(judicial_route_necessity_unsure, routes_open(_), _).
test(data_subject_contract_necessity_unsure_is_not_open, fail) :-
    verdict_of(data_subject_contract_route_necessity_unsure, routes_open(_), _).
test(judicial_cooperation_necessity_unsure_is_not_open, fail) :-
    verdict_of(judicial_cooperation_route_necessity_unsure, routes_open(_), _).
test(public_interest_necessity_unsure_is_not_open, fail) :-
    verdict_of(public_interest_route_necessity_unsure, routes_open(_), _).
test(an_absent_key_of_a_closed_route_gives_no_indeterminate, fail) :-
    verdict_of(closed_route_bureau_approval_not_stated, indeterminate(_), _).
test(a_malformed_profile_has_no_checklist, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(bureau_approval_given_as_unsure, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, _).
test(the_status_of_every_route_closed_is_not_open, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    uae_pdpl_cross_border_transfer_status(Profile, routes_open(_)).
test(a_near_miss_route_is_not_a_met_row, fail) :-
    uae_pdpl_cross_border_transfer_profile_for(destination_legislation_route_without_bureau_approval, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    member(item(destination_protection_legislation, met, _), Items).

cp_test_names([every_subject_has_an_expected_verdict, every_subject_resolves_to_its_expected_verdict_once, every_result_is_named_by_the_status_values, every_subject_is_resolvable, the_contract_query_gives_every_subject_its_expected_answer_once, the_contract_query_routes_open, the_contract_query_none_open, the_contract_query_not_in_force, the_contract_query_indeterminate, the_contract_query_open_textured_referral, the_contract_query_not_governed_here, the_contract_query_input_problems, the_contract_query_on_a_term_that_is_not_a_profile, the_provenance_item_destructures, commencement_day_is_in_force_and_none_open, day_before_commencement_is_not_in_force, an_absent_date_is_asked_for, a_free_zone_party_is_not_governed_here, an_unstated_free_zone_is_asked_for, an_unsure_free_zone_is_referred, destination_legislation_route_opens, destination_legislation_without_approval_is_none_open, agreement_route_opens, agreement_without_approval_is_none_open, contract_route_opens, contract_route_with_some_destination_law_is_none_open, explicit_consent_route_opens, consent_contradicting_public_interest_is_none_open, judicial_route_opens, judicial_necessity_unsure_is_referred, data_subject_contract_route_opens, data_subject_contract_necessity_unsure_is_referred, judicial_cooperation_route_opens, judicial_cooperation_necessity_unsure_is_referred, public_interest_route_opens, public_interest_necessity_unsure_is_referred, two_open_routes_are_listed_in_text_order, an_absent_key_of_a_pending_route_is_named, an_absent_key_of_a_closed_route_is_not_named, an_unsure_crisp_key_is_an_input_problem, the_status_of_an_open_route, the_status_of_every_route_closed, decide_gives_the_verdict_term, every_well_formed_subject_has_a_cited_checklist, an_open_route_is_a_met_cited_row, a_near_miss_route_is_an_unmet_cited_row, an_unsure_route_is_an_unknown_cited_row, the_day_before_commencement_is_an_unmet_row]).
cp_test_fail_names([the_contract_query_day_before_is_not_none_open, commencement_day_is_not_not_in_force, day_before_commencement_is_not_none_open, a_free_zone_party_gets_no_route_answer, destination_legislation_without_approval_is_not_open, agreement_without_approval_is_not_open, contract_route_with_some_destination_law_is_not_open, consent_contradicting_public_interest_is_not_open, judicial_necessity_unsure_is_not_open, data_subject_contract_necessity_unsure_is_not_open, judicial_cooperation_necessity_unsure_is_not_open, public_interest_necessity_unsure_is_not_open, an_absent_key_of_a_closed_route_gives_no_indeterminate, a_malformed_profile_has_no_checklist, the_status_of_every_route_closed_is_not_open, a_near_miss_route_is_not_a_met_row]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
