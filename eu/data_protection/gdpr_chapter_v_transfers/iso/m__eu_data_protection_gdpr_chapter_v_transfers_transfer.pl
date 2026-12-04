% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_permitted/2, transfer_verdict/3, transfer_requirement/4, transfer_requirement_ids/1, transfer_outside_facts/2, transfer_status/2, transfer_checklist/2, transfer_decision_resolvable/1, transfer_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2, gdpr_chapter_v_transfers_outcome/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).

transfer_status_values([eligible, ineligible]).

requirement_row(art45_adequacy, cite(eu_reg_2016_679_art_45_1)).
requirement_row(art46_safeguards, cite(eu_reg_2016_679_art_46_1)).
requirement_row(art49_derogation, cite(eu_reg_2016_679_art_49_1)).

enabling_outside_fact(adequacy_decision_in_force, cite(eu_reg_2016_679_art_45)).

further_outside_fact(transfer_is_onward_transfer, cite(eu_reg_2016_679_art_44)).
further_outside_fact(binding_corporate_rules_approved, cite(eu_reg_2016_679_art_47_1)).
further_outside_fact(third_country_judgment_or_decision_requires_transfer, cite(eu_reg_2016_679_art_48)).
further_outside_fact(international_agreement_basis_for_judgment_or_decision, cite(eu_reg_2016_679_art_48)).

decide_transfer(Profile, Verdict) :-
    implements(eu_reg_2016_679_art_44),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, Verdict, _)).

transfer_verdict(Profile, Verdict, Basis) :-
    implements(eu_reg_2016_679_art_44),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, Verdict, Basis)).

transfer_requirement(Profile, Requirement, Verdict, Basis) :-
    implements(eu_reg_2016_679_art_44),
    gdpr_chapter_v_transfers_outcome(Profile, outcome(Requirement, Verdict, Basis)).

transfer_permitted(Profile, Permitted) :-
    decide_transfer(Profile, Verdict),
    permitted_for(Verdict, Permitted).

permitted_for(eligible, true).
permitted_for(ineligible, false).
permitted_for(indeterminate(MissingKeys), indeterminate(MissingKeys)).
permitted_for(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
permitted_for(input_problems(Problems), input_problems(Problems)).

transfer_status(Profile, Status) :-
    decide_transfer(Profile, Status).

transfer_decision_resolvable(Profile) :-
    decide_transfer(Profile, _).

transfer_checklist(Profile, Items) :-
    gdpr_chapter_v_transfers_outcome(Profile, outcome(_, Verdict, Basis)),
    checklist_for(Verdict, Basis, Items).

checkList_placeholder_never_called :-
    fail.

checklist_for(eligible, Basis, [Basis]).
checklist_for(ineligible, _, []).
checklist_for(indeterminate(_), _, []).
checklist_for(needs_legal_review(_, _), _, []).
checklist_for(input_problems(_), _, []).

transfer_requirement_ids(RequirementIds) :-
    findall(RequirementId, requirement_row(RequirementId, _), RequirementIds).

transfer_outside_facts(Profile, OutsideFacts) :-
    gdpr_chapter_v_transfers_input_problems(Profile, Problems),
    outside_facts_for(Problems, Profile, OutsideFacts).

outside_facts_for([Problem|Problems], _, input_problems([Problem|Problems])).
outside_facts_for([], Profile, [EnablingEntry|FurtherEntries]) :-
    implements(eu_reg_2016_679_art_45),
    enabling_outside_fact(EnablingKey, _),
    enabling_entry(Profile, EnablingKey, EnablingEntry),
    findall(FurtherKey, further_outside_fact(FurtherKey, _), FurtherKeys),
    further_entries(FurtherKeys, Profile, FurtherEntries).

enabling_entry(Profile, Key, outside_fact(Key, absent)) :-
    profile_lacks(Profile, Key).
enabling_entry(Profile, Key, outside_fact(Key, Attested)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Attested).

further_entries([], _, []).
further_entries([Key|Keys], Profile, Entries) :-
    further_entries(Keys, Profile, RestEntries),
    further_entry(Profile, Key, RestEntries, Entries).

further_entry(Profile, Key, RestEntries, RestEntries) :-
    profile_lacks(Profile, Key).
further_entry(Profile, Key, RestEntries, [outside_fact(Key, Attested)|RestEntries]) :-
    implements(eu_reg_2016_679_art_44),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Attested).

test(adequacy_true_is_eligible_once) :-
    findall(Verdict, decide_transfer([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Verdict), Verdicts),
    Verdicts == [eligible].
test(adequacy_true_verdict_and_basis) :-
    findall(Verdict - Basis, transfer_verdict([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Verdict, Basis), Answers),
    Answers == [eligible - art45_adequacy].
test(adequacy_true_is_permitted) :-
    findall(Permitted, transfer_permitted([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Permitted), Answers),
    Answers == [true].
test(safeguard_true_checklist_names_the_basis) :-
    findall(Items, transfer_checklist([attribute(safeguard_in_place, true)], Items), Answers),
    Answers == [[art46_safeguards]].
test(no_claim_is_ineligible_with_empty_checklist) :-
    Profile = [attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false)],
    findall(Requirement - Verdict - Basis, transfer_requirement(Profile, Requirement, Verdict, Basis), Answers),
    Answers == [art49_derogation - ineligible - none],
    transfer_checklist(Profile, []),
    transfer_permitted(Profile, false).
test(absent_adequacy_refers_and_permitted_carries_the_referral) :-
    findall(Permitted, transfer_permitted([attribute(safeguard_in_place, false)], Permitted), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([adequacy_decision_in_force - absent, safeguard_in_place - false])])].
test(requirement_ids_in_cascade_order) :-
    findall(RequirementIds, transfer_requirement_ids(RequirementIds), Answers),
    Answers == [[art45_adequacy, art46_safeguards, art49_derogation]].
test(outside_facts_record_an_absent_adequacy_and_present_further_facts) :-
    findall(OutsideFacts, transfer_outside_facts([attribute(safeguard_in_place, true), attribute(binding_corporate_rules_approved, attested(false, attestation(host, time, reason, none)))], OutsideFacts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, absent), outside_fact(binding_corporate_rules_approved, attested(false, attestation(host, time, reason, none)))]].
test(outside_facts_copy_the_attested_adequacy) :-
    findall(OutsideFacts, transfer_outside_facts([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], OutsideFacts), Answers),
    Answers == [[outside_fact(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))]].
test(input_problems_come_first) :-
    findall(Verdict - Basis, transfer_verdict([foo], Verdict, Basis), Answers),
    Answers == [input_problems([wrong_type(profile)]) - none],
    transfer_outside_facts([foo], input_problems([wrong_type(profile)])),
    transfer_checklist([foo], []),
    transfer_requirement([foo], none, input_problems([wrong_type(profile)]), none).

test(adequacy_true_is_not_ineligible, fail) :-
    decide_transfer([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], ineligible).
test(no_claim_is_not_eligible, fail) :-
    decide_transfer([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false)], eligible).
test(input_problems_are_not_eligible, fail) :-
    decide_transfer([foo], eligible).
