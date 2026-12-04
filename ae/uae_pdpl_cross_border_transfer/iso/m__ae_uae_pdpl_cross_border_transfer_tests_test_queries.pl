% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_queries, [uae_pdpl_cross_border_transfer_profile_keys/1, uae_pdpl_cross_border_transfer_what_if/4, transfer_date/0, unsure/0]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_kernel, [uae_pdpl_cross_border_transfer_input_problems/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [pdpl_transfer_route_available/3, decide_uae_pdpl_cross_border_transfer/2, uae_pdpl_cross_border_transfer_checklist/2, none_open/0, explicit_consent/0]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_profile_for/2]).

cited_item(item(_, _, cite(_))).

test(profile_keys_are_the_contract_keys) :-
    uae_pdpl_cross_border_transfer_profile_keys(ProfileKeys),
    ProfileKeys == [transfer_date, free_zone_company_or_establishment_with_own_data_protection_legislation, destination_has_personal_data_protection_legislation, destination_has_authority_imposing_appropriate_measures, bureau_approved_destination_legislation_case, state_party_to_data_protection_agreement_with_destination, bureau_approved_agreement_case, destination_has_no_data_protection_laws, contract_obligates_recipient_to_adopt_decree_law_measures, contract_provides_for_authority_imposed_appropriate_measures, data_subject_gave_explicit_consent_to_transfer, transfer_does_not_contradict_public_or_security_interest, transfer_necessary_for_obligations_and_rights_before_judicial_entities, transfer_necessary_for_contract_with_or_for_data_subject, transfer_necessary_for_international_judicial_cooperation, transfer_necessary_to_protect_public_interest].
test(profile_keys_are_sixteen_distinct_keys) :-
    uae_pdpl_cross_border_transfer_profile_keys(ProfileKeys),
    sort(ProfileKeys, KeySet),
    length(KeySet, 16).
test(the_root_atoms_are_served) :-
    transfer_date,
    unsure,
    none_open,
    explicit_consent.
test(the_input_check_is_re_exported) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(eligibility_gives_one_cited_answer) :-
    uae_pdpl_cross_border_transfer_profile_for(agreement_route_open, Profile),
    findall(Result - Citations, pdpl_transfer_route_available(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == routes_open([data_protection_agreement]),
    clausal_msort(Citations, Ordered),
    Ordered == [cite(uae_pdpl_art_22), cite(uae_pdpl_art_22_2)].
test(justification_every_checklist_row_is_cited) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    length(Items, 10),
    maplist(cited_item, Items),
    member(item(entry_into_force, met, cite(uae_pdpl_art_31)), Items),
    member(item(free_zone_exclusion, met, cite(uae_pdpl_art_2_2_g)), Items),
    member(item(explicit_consent, met, cite(uae_pdpl_art_23_1_b)), Items),
    member(item(public_interest, unmet(closed), cite(uae_pdpl_art_23_1_f)), Items).
test(justification_names_the_free_zone_exclusion) :-
    uae_pdpl_cross_border_transfer_profile_for(free_zone_party_with_own_legislation, Profile),
    uae_pdpl_cross_border_transfer_checklist(Profile, Items),
    member(item(free_zone_exclusion, unmet(not_governed_here), cite(uae_pdpl_art_2_2_g)), Items).
test(what_if_a_necessity_holds_opens_its_route) :-
    uae_pdpl_cross_border_transfer_profile_for(every_route_closed, Profile),
    uae_pdpl_cross_border_transfer_what_if(Profile, transfer_necessary_to_protect_public_interest, true, Verdict),
    Verdict = uae_pdpl_cross_border_transfer_verdict(Result, Citations),
    Result == routes_open([public_interest]),
    clausal_msort(Citations, Ordered),
    Ordered == [cite(uae_pdpl_art_23_1), cite(uae_pdpl_art_23_1_f)].
test(what_if_the_date_moves_before_commencement) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    uae_pdpl_cross_border_transfer_what_if(Profile, transfer_date, date(2021, 12, 31), Verdict),
    Verdict == uae_pdpl_cross_border_transfer_verdict(not_in_force, [cite(uae_pdpl_art_31)]).
test(what_if_the_party_is_in_a_free_zone_with_its_own_law) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    uae_pdpl_cross_border_transfer_what_if(Profile, free_zone_company_or_establishment_with_own_data_protection_legislation, true, Verdict),
    Verdict = uae_pdpl_cross_border_transfer_verdict(needs_legal_review(not_governed_here(_), _), []).
test(what_if_a_judgement_is_unsure_refers_it) :-
    uae_pdpl_cross_border_transfer_profile_for(explicit_consent_route_open, Profile),
    uae_pdpl_cross_border_transfer_what_if(Profile, data_subject_gave_explicit_consent_to_transfer, unsure, Verdict),
    Verdict == uae_pdpl_cross_border_transfer_verdict(needs_legal_review(open_textured(data_subject_gave_explicit_consent_to_transfer, cite(uae_pdpl_art_23_1_b)), [inputs_relied_on([data_subject_gave_explicit_consent_to_transfer - unsure])]), []).
test(what_if_the_same_value_agrees_with_the_verdict) :-
    uae_pdpl_cross_border_transfer_profile_for(agreement_route_open, Profile),
    decide_uae_pdpl_cross_border_transfer(Profile, Verdict),
    uae_pdpl_cross_border_transfer_what_if(Profile, bureau_approved_agreement_case, true, WhatIfVerdict),
    WhatIfVerdict == Verdict.
test(what_if_gives_one_answer) :-
    uae_pdpl_cross_border_transfer_profile_for(agreement_route_open, Profile),
    findall(Verdict, uae_pdpl_cross_border_transfer_what_if(Profile, bureau_approved_agreement_case, false, Verdict), Verdicts),
    Verdicts = [uae_pdpl_cross_border_transfer_verdict(none_open, _)].

test(justification_is_not_given_for_a_badly_formed_profile, fail) :-
    uae_pdpl_cross_border_transfer_checklist([attribute(colour, blue)], _Items).

cp_test_names([profile_keys_are_the_contract_keys, profile_keys_are_sixteen_distinct_keys, the_root_atoms_are_served, the_input_check_is_re_exported, eligibility_gives_one_cited_answer, justification_every_checklist_row_is_cited, justification_names_the_free_zone_exclusion, what_if_a_necessity_holds_opens_its_route, what_if_the_date_moves_before_commencement, what_if_the_party_is_in_a_free_zone_with_its_own_law, what_if_a_judgement_is_unsure_refers_it, what_if_the_same_value_agrees_with_the_verdict, what_if_gives_one_answer]).
cp_test_fail_names([justification_is_not_given_for_a_badly_formed_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
