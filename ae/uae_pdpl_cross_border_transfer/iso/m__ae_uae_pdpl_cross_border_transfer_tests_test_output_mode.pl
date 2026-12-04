% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [pdpl_transfer_route_available/3, decide_uae_pdpl_cross_border_transfer/2, uae_pdpl_cross_border_transfer_status/2, uae_pdpl_cross_border_transfer_checklist/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_profile_for/2]).

subject_answers(Subject, Answers) :-
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_transfer_route_available(Profile, Result, Citations), Answers).

profile_answers(Profile, Answers) :-
    findall(Result - Citations, pdpl_transfer_route_available(Profile, Result, Citations), Answers).

set_key(Key, Value, Profile, [attribute(Key, Value)|Rest]) :-
    select(attribute(Key, _), Profile, Rest).

every_citation([cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_22_2), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a), cite(uae_pdpl_art_23_1_b), cite(uae_pdpl_art_23_1_c), cite(uae_pdpl_art_23_1_d), cite(uae_pdpl_art_23_1_e), cite(uae_pdpl_art_23_1_f)]).

route_subject(destination_legislation_route_open, destination_protection_legislation, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1)]).
route_subject(agreement_route_open, data_protection_agreement, [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_2)]).
route_subject(contract_route_open, contract_with_decree_law_measures, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_a)]).
route_subject(explicit_consent_route_open, explicit_consent, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_b)]).
route_subject(judicial_route_open, judicial_obligations_and_rights, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_c)]).
route_subject(data_subject_contract_route_open, contract_with_or_for_data_subject, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_d)]).
route_subject(judicial_cooperation_route_open, international_judicial_cooperation, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_e)]).
route_subject(public_interest_route_open, public_interest, [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)]).

reads_out_route(Subject) :-
    route_subject(Subject, Route, Expected),
    subject_answers(Subject, [Result - Citations]),
    Result == routes_open([Route]),
    clausal_msort(Citations, Ordered),
    Ordered == Expected.

referral_subject(judicial_route_necessity_unsure, transfer_necessary_for_obligations_and_rights_before_judicial_entities, uae_pdpl_art_23_1_c).
referral_subject(data_subject_contract_route_necessity_unsure, transfer_necessary_for_contract_with_or_for_data_subject, uae_pdpl_art_23_1_d).
referral_subject(judicial_cooperation_route_necessity_unsure, transfer_necessary_for_international_judicial_cooperation, uae_pdpl_art_23_1_e).
referral_subject(public_interest_route_necessity_unsure, transfer_necessary_to_protect_public_interest, uae_pdpl_art_23_1_f).

reads_out_referral(Subject) :-
    referral_subject(Subject, Key, CitationKey),
    subject_answers(Subject, [Result - Citations]),
    Result == needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on([Key - unsure])]),
    Citations == [].

test(the_baseline_profile_yields_exactly_one_status) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    findall(Status, uae_pdpl_cross_border_transfer_status(Profile, Status), Statuses),
    Statuses == [none_open].
test(the_verdict_carries_a_citation) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    decide_uae_pdpl_cross_border_transfer(Profile, uae_pdpl_cross_border_transfer_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(every_route_closed_reads_out_none_open_with_every_route_citation) :-
    subject_answers(every_route_closed, [Result - Citations]),
    Result == none_open,
    clausal_msort(Citations, Ordered),
    every_citation(Expected),
    Ordered == Expected.
test(the_commencement_day_is_in_force) :-
    subject_answers(in_force_on_commencement_day, [Result - Citations]),
    Result == none_open,
    length(Citations, 10).
test(the_day_before_commencement_reads_out_not_in_force) :-
    subject_answers(day_before_commencement, [Result - Citations]),
    Result == not_in_force,
    Citations == [cite(uae_pdpl_art_31)].
test(a_date_before_commencement_wins_over_a_free_zone) :-
    profile_answers([attribute(transfer_date, date(2021, 6, 30)), attribute(free_zone_company_or_establishment_with_own_data_protection_legislation, true)], [Result - Citations]),
    Result == not_in_force,
    Citations == [cite(uae_pdpl_art_31)].
test(an_absent_date_reads_out_the_date_key) :-
    subject_answers(transfer_date_not_stated, [Result - Citations]),
    Result == indeterminate([transfer_date]),
    Citations == [].
test(an_absent_free_zone_reads_out_the_free_zone_key) :-
    subject_answers(free_zone_status_not_stated, [Result - Citations]),
    Result == indeterminate([free_zone_company_or_establishment_with_own_data_protection_legislation]),
    Citations == [].
test(a_free_zone_party_reads_out_not_governed_here) :-
    subject_answers(free_zone_party_with_own_legislation, [Result - Citations]),
    Result == needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]),
    Citations == [].
test(an_unsure_free_zone_reads_out_its_referral) :-
    subject_answers(free_zone_status_unsure, [Result - Citations]),
    Result == needs_legal_review(open_textured(free_zone_company_or_establishment_with_own_data_protection_legislation, cite(uae_pdpl_art_2_2_g)), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - unsure])]),
    Citations == [].
test(each_single_route_subject_reads_out_its_route_and_citations) :-
    findall(Subject, route_subject(Subject, _, _), Subjects),
    length(Subjects, 8),
    maplist(reads_out_route, Subjects).
test(each_unsure_necessity_reads_out_its_referral) :-
    findall(Subject, referral_subject(Subject, _, _), Subjects),
    length(Subjects, 4),
    maplist(reads_out_referral, Subjects).
test(two_open_routes_read_out_in_text_order) :-
    subject_answers(destination_legislation_and_public_interest_routes_open, [Result - Citations]),
    Result == routes_open([destination_protection_legislation, public_interest]),
    clausal_msort(Citations, Ordered),
    Ordered == [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_1), cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)].
test(the_missing_bureau_approval_of_a_pending_route_is_read_out) :-
    subject_answers(destination_legislation_route_bureau_approval_not_stated, [Result - Citations]),
    Result == indeterminate([bureau_approved_destination_legislation_case]),
    Citations == [].
test(the_missing_key_of_a_closed_route_is_not_read_out) :-
    subject_answers(closed_route_bureau_approval_not_stated, [Result - _Citations]),
    Result == none_open.
test(no_route_key_reads_out_the_first_condition_key) :-
    profile_answers([attribute(transfer_date, date(2024, 5, 1)), attribute(free_zone_company_or_establishment_with_own_data_protection_legislation, false)], [Result - Citations]),
    Result == indeterminate([destination_has_personal_data_protection_legislation]),
    Citations == [].
test(an_unsure_key_of_a_closed_route_is_not_referred) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Baseline),
    set_key(destination_has_authority_imposing_appropriate_measures, unsure, Baseline, Profile),
    profile_answers(Profile, [Result - _Citations]),
    Result == none_open.
test(a_missing_key_is_named_before_an_unsure_key_is_referred) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Baseline),
    set_key(destination_has_personal_data_protection_legislation, unsure, Baseline, First),
    set_key(destination_has_authority_imposing_appropriate_measures, true, First, Second),
    set_key(bureau_approved_destination_legislation_case, true, Second, Third),
    select(attribute(transfer_necessary_to_protect_public_interest, _), Third, Profile),
    profile_answers(Profile, [Result - Citations]),
    Result == indeterminate([transfer_necessary_to_protect_public_interest]),
    Citations == [].
test(a_crisp_key_given_unsure_reads_out_an_input_problem) :-
    subject_answers(bureau_approval_given_as_unsure, [Result - Citations]),
    Result == input_problems([wrong_type(bureau_approved_destination_legislation_case)]),
    Citations == [].
test(the_checklist_reads_out_the_pending_key) :-
    uae_pdpl_cross_border_transfer_profile_for(destination_legislation_route_bureau_approval_not_stated, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    length(Items, 10),
    member(item(destination_protection_legislation, unknown([bureau_approved_destination_legislation_case]), cite(uae_pdpl_art_22_1)), Items).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, every_route_closed_reads_out_none_open_with_every_route_citation, the_commencement_day_is_in_force, the_day_before_commencement_reads_out_not_in_force, a_date_before_commencement_wins_over_a_free_zone, an_absent_date_reads_out_the_date_key, an_absent_free_zone_reads_out_the_free_zone_key, a_free_zone_party_reads_out_not_governed_here, an_unsure_free_zone_reads_out_its_referral, each_single_route_subject_reads_out_its_route_and_citations, each_unsure_necessity_reads_out_its_referral, two_open_routes_read_out_in_text_order, the_missing_bureau_approval_of_a_pending_route_is_read_out, the_missing_key_of_a_closed_route_is_not_read_out, no_route_key_reads_out_the_first_condition_key, an_unsure_key_of_a_closed_route_is_not_referred, a_missing_key_is_named_before_an_unsure_key_is_referred, a_crisp_key_given_unsure_reads_out_an_input_problem, the_checklist_reads_out_the_pending_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
