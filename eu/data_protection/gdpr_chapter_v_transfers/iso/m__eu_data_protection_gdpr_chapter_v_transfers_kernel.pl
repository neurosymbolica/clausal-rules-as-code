% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2, gdpr_chapter_v_transfers_outcome/2, gdpr_chapter_v_transfers_outside_fact_state/3, gdpr_chapter_v_transfers_point/3, gdpr_chapter_v_transfers_public_powers_defeater/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_citations, [implements/1]).

gdpr_chapter_v_transfers_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [adequacy_decision_in_force, safeguard_in_place, derogation_claimed, public_authority_public_powers, explicit_consent_obtained, contract_necessity, data_subject_interest_contract_necessity, important_public_interest, legal_claims_necessity, vital_interests_necessity, register_public_by_law, register_consultation_conditions_fulfilled, register_not_entire, register_requester_condition_met, legitimate_interests_derogation, transfer_is_onward_transfer, binding_corporate_rules_approved, third_country_judgment_or_decision_requires_transfer, international_agreement_basis_for_judgment_or_decision],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(adequacy_decision_in_force, outside_fact).
key_type(safeguard_in_place, judgement).
key_type(derogation_claimed, enum([art49_1_a, art49_1_b, art49_1_c, art49_1_d, art49_1_e, art49_1_f, art49_1_g, art49_1_second_subpara])).
key_type(public_authority_public_powers, boolean).
key_type(explicit_consent_obtained, boolean).
key_type(contract_necessity, judgement).
key_type(data_subject_interest_contract_necessity, judgement).
key_type(important_public_interest, judgement).
key_type(legal_claims_necessity, judgement).
key_type(vital_interests_necessity, judgement).
key_type(register_public_by_law, boolean).
key_type(register_consultation_conditions_fulfilled, boolean).
key_type(register_not_entire, boolean).
key_type(register_requester_condition_met, boolean).
key_type(legitimate_interests_derogation, judgement).
key_type(transfer_is_onward_transfer, outside_fact).
key_type(binding_corporate_rules_approved, outside_fact).
key_type(third_country_judgment_or_decision_requires_transfer, outside_fact).
key_type(international_agreement_basis_for_judgment_or_decision, outside_fact).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(outside_fact, Value, T) :-
    in_type_t(attested(boolean), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(attested(Type), Value, T) :-
    attested_t(Value, Type, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

attested_t(attested(AttestedValue, Attestation), Type, T) :-
    attestation_t(Attestation, IsAttestation),
    attested_value_t(IsAttestation, Type, AttestedValue, T).
attested_t(Value, _, false) :-
    Value \= attested(_, _).

attestation_t(attestation(_, _, _, _), true).
attestation_t(Value, false) :-
    Value \= attestation(_, _, _, _).

attested_value_t(false, _, _, false).
attested_value_t(true, Type, AttestedValue, T) :-
    in_type_t(Type, AttestedValue, T).

referral_row(safeguard_in_place, cite(eu_reg_2016_679_art_46)).
referral_row(contract_necessity, cite(eu_reg_2016_679_art_49_1_b)).
referral_row(data_subject_interest_contract_necessity, cite(eu_reg_2016_679_art_49_1_c)).
referral_row(important_public_interest, cite(eu_reg_2016_679_art_49_1_d)).
referral_row(legal_claims_necessity, cite(eu_reg_2016_679_art_49_1_e)).
referral_row(vital_interests_necessity, cite(eu_reg_2016_679_art_49_1_f)).
referral_row(legitimate_interests_derogation, cite(eu_reg_2016_679_art_49_1_second_subpara)).

first_subparagraph_points([art49_1_a, art49_1_b, art49_1_c, art49_1_d, art49_1_e, art49_1_f, art49_1_g]).

claim_judgement_keys(art49_1_a, []).
claim_judgement_keys(art49_1_b, [contract_necessity]).
claim_judgement_keys(art49_1_c, [data_subject_interest_contract_necessity]).
claim_judgement_keys(art49_1_d, [important_public_interest]).
claim_judgement_keys(art49_1_e, [legal_claims_necessity]).
claim_judgement_keys(art49_1_f, [vital_interests_necessity]).
claim_judgement_keys(art49_1_g, []).
claim_judgement_keys(art49_1_second_subpara, [contract_necessity, data_subject_interest_contract_necessity, important_public_interest, legal_claims_necessity, vital_interests_necessity, legitimate_interests_derogation]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, present(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

gdpr_chapter_v_transfers_outside_fact_state(Profile, Key, State) :-
    key_state(Profile, Key, KeyState),
    outside_fact_value(KeyState, State).

outside_fact_value(absent, absent).
outside_fact_value(present(attested(Value, _)), Value).

claim_pairs(Profile, Pairs) :-
    key_state(Profile, derogation_claimed, State),
    claim_pairs_for(State, Pairs).

claim_pairs_for(absent, []).
claim_pairs_for(present(Claim), [derogation_claimed - Claim]).

safeguard_pairs(absent, []).
safeguard_pairs(present(Value), [safeguard_in_place - Value]).

judgement_pairs(_, [], []).
judgement_pairs(Profile, [Key|Keys], Pairs) :-
    key_state(Profile, Key, State),
    judgement_pairs(Profile, Keys, RestPairs),
    judgement_pair(State, Key, RestPairs, Pairs).

judgement_pair(absent, _, RestPairs, RestPairs).
judgement_pair(present(Value), Key, RestPairs, [Key - Value|RestPairs]).

keys_in_root_order(Keys, Ordered) :-
    findall(ContractKey, key_type(ContractKey, _), ContractKeys),
    keep_wanted_keys(ContractKeys, Keys, Ordered).

keep_wanted_keys([], _, []).
keep_wanted_keys([Key|Keys], Wanted, Ordered) :-
    memberd_t(Key, Wanted, Truth),
    keep_wanted_keys(Keys, Wanted, RestOrdered),
    keep_key(Truth, Key, RestOrdered, Ordered).

keep_key(true, Key, RestOrdered, [Key|RestOrdered]).
keep_key(false, _, RestOrdered, RestOrdered).

result_conjunction([], met).
result_conjunction([Result|Results], Combined) :-
    result_conjunction(Results, RestCombined),
    result_and(Result, RestCombined, Combined).

result_and(unmet, _, unmet).
result_and(met, Other, Other).
result_and(open(_, _), unmet, unmet).
result_and(open(Missing, Unsure), met, open(Missing, Unsure)).
result_and(open(Missing, Unsure), open(OtherMissing, OtherUnsure), open(AllMissing, AllUnsure)) :-
    append(Missing, OtherMissing, MissingKeys),
    keys_in_root_order(MissingKeys, AllMissing),
    append(Unsure, OtherUnsure, UnsureKeys),
    keys_in_root_order(UnsureKeys, AllUnsure).

result_negation(met, unmet).
result_negation(unmet, met).
result_negation(open(Missing, Unsure), open(Missing, Unsure)).

limb_result(crisp(Key), Profile, Result) :-
    key_state(Profile, Key, State),
    crisp_result(State, Key, Result).
limb_result(judgement(Key), Profile, Result) :-
    key_state(Profile, Key, State),
    judgement_result(State, Key, Result).
limb_result(requester(Key), Profile, Result) :-
    key_state(Profile, Key, State),
    requester_result(State, Result).

crisp_result(absent, Key, open([Key], [])).
crisp_result(present(true), _, met).
crisp_result(present(false), _, unmet).

judgement_result(absent, Key, open([Key], [])).
judgement_result(present(true), _, met).
judgement_result(present(false), _, unmet).
judgement_result(present(unsure), Key, open([], [Key])).

requester_result(absent, met) :-
    implements(eu_reg_2016_679_art_49_2).
requester_result(present(true), met) :-
    implements(eu_reg_2016_679_art_49_2).
requester_result(present(false), unmet) :-
    implements(eu_reg_2016_679_art_49_2).

gdpr_chapter_v_transfers_public_powers_defeater(Profile, Defeated) :-
    key_state(Profile, public_authority_public_powers, State),
    defeater_value(State, Defeated).

defeater_value(absent, false).
defeater_value(present(false), false).
defeater_value(present(true), true) :-
    implements(eu_reg_2016_679_art_49_3).

carved_point(true, _, _, unmet) :-
    implements(eu_reg_2016_679_art_49_3).
carved_point(false, Profile, Limb, Result) :-
    limb_result(Limb, Profile, Result).

gdpr_chapter_v_transfers_point(Profile, art49_1_a, Result) :-
    implements(eu_reg_2016_679_art_49_1_a),
    gdpr_chapter_v_transfers_public_powers_defeater(Profile, Defeated),
    carved_point(Defeated, Profile, crisp(explicit_consent_obtained), Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_b, Result) :-
    implements(eu_reg_2016_679_art_49_1_b),
    gdpr_chapter_v_transfers_public_powers_defeater(Profile, Defeated),
    carved_point(Defeated, Profile, judgement(contract_necessity), Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_c, Result) :-
    implements(eu_reg_2016_679_art_49_1_c),
    gdpr_chapter_v_transfers_public_powers_defeater(Profile, Defeated),
    carved_point(Defeated, Profile, judgement(data_subject_interest_contract_necessity), Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_d, Result) :-
    implements(eu_reg_2016_679_art_49_1_d),
    implements(eu_reg_2016_679_art_49_4),
    limb_result(judgement(important_public_interest), Profile, Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_e, Result) :-
    implements(eu_reg_2016_679_art_49_1_e),
    limb_result(judgement(legal_claims_necessity), Profile, Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_f, Result) :-
    implements(eu_reg_2016_679_art_49_1_f),
    limb_result(judgement(vital_interests_necessity), Profile, Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_g, Result) :-
    implements(eu_reg_2016_679_art_49_1_g),
    limb_result(crisp(register_public_by_law), Profile, PublicByLaw),
    limb_result(crisp(register_consultation_conditions_fulfilled), Profile, ConsultationConditions),
    limb_result(crisp(register_not_entire), Profile, NotEntire),
    limb_result(requester(register_requester_condition_met), Profile, RequesterCondition),
    result_conjunction([PublicByLaw, ConsultationConditions, NotEntire, RequesterCondition], Result).
gdpr_chapter_v_transfers_point(Profile, art49_1_second_subpara, Result) :-
    implements(eu_reg_2016_679_art_49_1_second_subpara),
    gdpr_chapter_v_transfers_public_powers_defeater(Profile, Defeated),
    second_subparagraph(Defeated, Profile, Result).

second_subparagraph(true, _, unmet) :-
    implements(eu_reg_2016_679_art_49_3).
second_subparagraph(false, Profile, Result) :-
    implements(eu_reg_2016_679_art_49_1_second_subpara),
    limb_result(judgement(legitimate_interests_derogation), Profile, Interests),
    first_subparagraph_points(Points),
    maplist(gdpr_chapter_v_transfers_point(Profile), Points, PointResults),
    maplist(result_negation, PointResults, NoPointMade),
    result_conjunction([Interests|NoPointMade], Result).

gdpr_chapter_v_transfers_outcome(Profile, Outcome) :-
    gdpr_chapter_v_transfers_input_problems(Profile, Problems),
    outcome_for_problems(Problems, Profile, Outcome).

outcome_for_problems([Problem|Problems], _, outcome(none, input_problems([Problem|Problems]), none)).
outcome_for_problems([], Profile, Outcome) :-
    gdpr_chapter_v_transfers_outside_fact_state(Profile, adequacy_decision_in_force, Adequacy),
    stage_one(Adequacy, Profile, Outcome).

stage_one(true, _, outcome(art45_adequacy, eligible, art45_adequacy)) :-
    implements(eu_reg_2016_679_art_45_1).
stage_one(false, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_46_1),
    gdpr_chapter_v_transfers_outside_fact_state(Profile, binding_corporate_rules_approved, Rules),
    stage_two(Rules, false, Profile, Outcome).
stage_one(absent, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_46_1),
    gdpr_chapter_v_transfers_outside_fact_state(Profile, binding_corporate_rules_approved, Rules),
    stage_two(Rules, absent, Profile, Outcome).

stage_two(true, _, _, outcome(art46_safeguards, eligible, art46_safeguards)) :-
    implements(eu_reg_2016_679_art_46_2_b).
stage_two(false, Adequacy, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_46_1),
    key_state(Profile, safeguard_in_place, Safeguard),
    safeguard_route(Safeguard, Adequacy, Profile, Outcome).
stage_two(absent, Adequacy, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_46_1),
    key_state(Profile, safeguard_in_place, Safeguard),
    safeguard_route(Safeguard, Adequacy, Profile, Outcome).

safeguard_route(present(true), _, _, outcome(art46_safeguards, eligible, art46_safeguards)) :-
    implements(eu_reg_2016_679_art_46_1).
safeguard_route(absent, absent, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_45_3),
    adequacy_cross_reference(Profile, absent, Outcome).
safeguard_route(present(false), absent, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_45_3),
    adequacy_cross_reference(Profile, present(false), Outcome).
safeguard_route(present(unsure), absent, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_45_3),
    adequacy_cross_reference(Profile, present(unsure), Outcome).
safeguard_route(absent, false, _, outcome(art46_safeguards, indeterminate([safeguard_in_place]), none)) :-
    implements(eu_reg_2016_679_art_46_1).
safeguard_route(present(unsure), false, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_46_1),
    key_state(Profile, derogation_claimed, Claim),
    stage_three_result(Claim, Profile, HypotheticalResult),
    safeguard_unsure_route(HypotheticalResult, Profile, Outcome).
safeguard_route(present(false), false, Profile, Outcome) :-
    implements(eu_reg_2016_679_art_49_1),
    stage_three(Profile, Outcome).

adequacy_cross_reference(Profile, Safeguard, outcome(art46_safeguards, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on(Pairs)]), none)) :-
    implements(eu_reg_2016_679_art_45_3),
    claim_pairs(Profile, ClaimPairs),
    safeguard_pairs(Safeguard, SafeguardPairs),
    append(ClaimPairs, [adequacy_decision_in_force - absent|SafeguardPairs], Pairs).

safeguard_unsure_route(open([Missing|Missings], _), _, outcome(art46_safeguards, indeterminate([Missing|Missings]), none)) :-
    implements(eu_reg_2016_679_art_46_1).
safeguard_unsure_route(open([], [_|_]), Profile, Outcome) :-
    safeguard_referral(Profile, Outcome).
safeguard_unsure_route(met, Profile, Outcome) :-
    safeguard_referral(Profile, Outcome).
safeguard_unsure_route(unmet, Profile, Outcome) :-
    safeguard_referral(Profile, Outcome).
safeguard_unsure_route(no_claim, Profile, Outcome) :-
    safeguard_referral(Profile, Outcome).

safeguard_referral(Profile, outcome(art46_safeguards, needs_legal_review(open_textured(safeguard_in_place, Citation), [inputs_relied_on(Pairs)]), none)) :-
    implements(eu_reg_2016_679_art_46),
    referral_row(safeguard_in_place, Citation),
    claim_pairs(Profile, ClaimPairs),
    append(ClaimPairs, [safeguard_in_place - unsure], Pairs).

stage_three(Profile, Outcome) :-
    key_state(Profile, derogation_claimed, Claim),
    stage_three_result(Claim, Profile, Result),
    stage_three_route(Result, Claim, Profile, Outcome).

stage_three_result(absent, _, no_claim).
stage_three_result(present(Claim), Profile, Result) :-
    gdpr_chapter_v_transfers_point(Profile, Claim, Result).

stage_three_route(no_claim, _, _, outcome(art49_derogation, ineligible, none)) :-
    implements(eu_reg_2016_679_art_49_1).
stage_three_route(met, _, _, outcome(art49_derogation, eligible, art49_derogation)) :-
    implements(eu_reg_2016_679_art_49_1).
stage_three_route(unmet, _, _, outcome(art49_derogation, ineligible, none)) :-
    implements(eu_reg_2016_679_art_49_1).
stage_three_route(open([Missing|Missings], _), _, _, outcome(art49_derogation, indeterminate([Missing|Missings]), none)) :-
    implements(eu_reg_2016_679_art_49_1).
stage_three_route(open([], [FirstUnsure|_]), present(Claim), Profile, outcome(art49_derogation, needs_legal_review(open_textured(FirstUnsure, Citation), [inputs_relied_on([derogation_claimed - Claim|JudgementPairs])]), none)) :-
    implements(eu_reg_2016_679_art_49_1),
    referral_row(FirstUnsure, Citation),
    claim_judgement_keys(Claim, JudgementKeys),
    judgement_pairs(Profile, JudgementKeys, JudgementPairs).

test(adequacy_attested_true_is_eligible_on_article_45) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], Outcome), Outcomes),
    Outcomes == [outcome(art45_adequacy, eligible, art45_adequacy)].
test(safeguard_true_decides_with_adequacy_absent) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(safeguard_in_place, true)], Outcome), Outcomes),
    Outcomes == [outcome(art46_safeguards, eligible, art46_safeguards)].
test(adequacy_absent_safeguard_false_refers_to_article_45_3) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(derogation_claimed, art49_1_a), attribute(safeguard_in_place, false)], Outcome), Outcomes),
    Outcomes == [outcome(art46_safeguards, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([derogation_claimed - art49_1_a, adequacy_decision_in_force - absent, safeguard_in_place - false])]), none)].
test(binding_corporate_rules_win_over_a_false_safeguard) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(binding_corporate_rules_approved, attested(true, attestation(host, time, reason, none)))], Outcome), Outcomes),
    Outcomes == [outcome(art46_safeguards, eligible, art46_safeguards)].
test(unsure_safeguard_names_the_missing_derogation_key_first) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, unsure), attribute(derogation_claimed, art49_1_b)], Outcome), Outcomes),
    Outcomes == [outcome(art46_safeguards, indeterminate([contract_necessity]), none)].
test(public_powers_defeat_consent) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_a), attribute(explicit_consent_obtained, true), attribute(public_authority_public_powers, true)], Outcome), Outcomes),
    Outcomes == [outcome(art49_derogation, ineligible, none)].
test(second_subparagraph_refers_the_first_unsure_point_judgement) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_second_subpara), attribute(explicit_consent_obtained, false), attribute(contract_necessity, unsure), attribute(data_subject_interest_contract_necessity, false), attribute(important_public_interest, false), attribute(legal_claims_necessity, false), attribute(vital_interests_necessity, false), attribute(register_public_by_law, false), attribute(legitimate_interests_derogation, true)], Outcome), Outcomes),
    Outcomes == [outcome(art49_derogation, needs_legal_review(open_textured(contract_necessity, cite(eu_reg_2016_679_art_49_1_b)), [inputs_relied_on([derogation_claimed - art49_1_second_subpara, contract_necessity - unsure, data_subject_interest_contract_necessity - false, important_public_interest - false, legal_claims_necessity - false, vital_interests_necessity - false, legitimate_interests_derogation - true])]), none)].
test(register_flags_absent_are_named_in_root_order) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(false, attestation(host, time, reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_g), attribute(register_consultation_conditions_fulfilled, true)], Outcome), Outcomes),
    Outcomes == [outcome(art49_derogation, indeterminate([register_public_by_law, register_not_entire]), none)].
test(a_list_of_non_attributes_is_an_input_problem) :-
    findall(Outcome, gdpr_chapter_v_transfers_outcome([foo], Outcome), Outcomes),
    Outcomes == [outcome(none, input_problems([wrong_type(profile)]), none)].

test(adequacy_attested_true_is_not_ineligible, fail) :-
    gdpr_chapter_v_transfers_outcome([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, none)))], outcome(_, ineligible, _)).
