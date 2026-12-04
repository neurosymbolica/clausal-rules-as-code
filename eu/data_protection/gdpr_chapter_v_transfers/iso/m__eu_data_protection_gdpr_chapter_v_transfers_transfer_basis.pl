% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [transfer_basis/2, decide_transfer_basis/2, transfer_basis_status/2, transfer_basis_checklist/2, transfer_basis_decision_resolvable/1, transfer_basis_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_outcome/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_citations, [implements/1]).

transfer_basis_status_values([art45_adequacy, art46_safeguards, art49_derogation, none]).

basis_row(art45_adequacy, cite(eu_reg_2016_679_art_45_1)).
basis_row(art46_safeguards, cite(eu_reg_2016_679_art_46_1)).
basis_row(art49_derogation, cite(eu_reg_2016_679_art_49_1)).

no_basis_row(none, cite(eu_reg_2016_679_art_44)).

transfer_basis(Profile, Basis) :-
    implements(eu_reg_2016_679_art_44),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, _, Basis)).

decide_transfer_basis(Profile, transfer_basis_verdict(art45_adequacy, [Citation])) :-
    implements(eu_reg_2016_679_art_45_1),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, _, art45_adequacy)),
    basis_row(art45_adequacy, Citation).
decide_transfer_basis(Profile, transfer_basis_verdict(art46_safeguards, [Citation])) :-
    implements(eu_reg_2016_679_art_46_1),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, _, art46_safeguards)),
    basis_row(art46_safeguards, Citation).
decide_transfer_basis(Profile, transfer_basis_verdict(art49_derogation, [Citation])) :-
    implements(eu_reg_2016_679_art_49_1),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, _, art49_derogation)),
    basis_row(art49_derogation, Citation).
decide_transfer_basis(Profile, transfer_basis_verdict(none, [Citation])) :-
    implements(eu_reg_2016_679_art_44),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, _, none)),
    no_basis_row(none, Citation).

transfer_basis_status(Profile, Status) :-
    decide_transfer_basis(Profile, transfer_basis_verdict(Status, _)).

transfer_basis_checklist(Profile, Items) :-
    implements(eu_reg_2016_679_art_44),
    transfer_basis(Profile, Basis),
    findall(BasisId - Citation, basis_row(BasisId, Citation), Rows),
    maplist(basis_item(Basis), Rows, Items).

basis_item(Basis, BasisId - Citation, item(BasisId, Status, Citation)) :-
    basis_item_status(Basis, BasisId, Status).

basis_item_status(BasisId, BasisId, met).
basis_item_status(Basis, BasisId, unmet(not_the_basis)) :-
    dif(Basis, BasisId).

transfer_basis_decision_resolvable(Profile) :-
    decide_transfer_basis(Profile, _).

test(adequacy_true_basis_is_article_45) :-
    findall(Basis, transfer_basis([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Basis), Bases),
    Bases == [art45_adequacy].
test(safeguard_true_basis_is_article_46) :-
    findall(Basis, transfer_basis([attribute(safeguard_in_place, true)], Basis), Bases),
    Bases == [art46_safeguards].
test(binding_corporate_rules_basis_is_article_46) :-
    findall(Basis, transfer_basis([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(binding_corporate_rules_approved, attested(true, attestation(host, time, reason, none)))], Basis), Bases),
    Bases == [art46_safeguards].
test(met_derogation_basis_is_article_49) :-
    findall(Basis, transfer_basis([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_d), attribute(important_public_interest, true)], Basis), Bases),
    Bases == [art49_derogation].
test(unmet_derogation_basis_is_none) :-
    findall(Basis, transfer_basis([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_d), attribute(important_public_interest, false)], Basis), Bases),
    Bases == [none].
test(referral_basis_is_none) :-
    findall(Basis, transfer_basis([attribute(safeguard_in_place, false)], Basis), Bases),
    Bases == [none].
test(input_problems_basis_is_none) :-
    findall(Basis, transfer_basis([foo], Basis), Bases),
    Bases == [none].
test(decision_carries_the_basis_citation) :-
    findall(Verdict, decide_transfer_basis([attribute(safeguard_in_place, true)], Verdict), Verdicts),
    Verdicts == [transfer_basis_verdict(art46_safeguards, [cite(eu_reg_2016_679_art_46_1)])].
test(status_projects_the_basis) :-
    findall(Status, transfer_basis_status([attribute(safeguard_in_place, true)], Status), Statuses),
    Statuses == [art46_safeguards].
test(checklist_marks_the_basis_met) :-
    findall(Items, transfer_basis_checklist([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Items), Answers),
    Answers == [[item(art45_adequacy, met, cite(eu_reg_2016_679_art_45_1)), item(art46_safeguards, unmet(not_the_basis), cite(eu_reg_2016_679_art_46_1)), item(art49_derogation, unmet(not_the_basis), cite(eu_reg_2016_679_art_49_1))]].
test(resolvable_for_any_profile) :-
    transfer_basis_decision_resolvable([foo]).

test(adequacy_true_basis_is_not_none, fail) :-
    transfer_basis([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], none).
test(unmet_derogation_basis_is_not_article_49, fail) :-
    transfer_basis([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_d), attribute(important_public_interest, false)], art49_derogation).
