% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [decide_gdpr_common_definitions_roles_and_establishments/2, gdpr_common_definitions_roles_and_establishments_status/2, gdpr_common_definitions_roles_and_establishments_checklist/2, gdpr_common_definitions_roles_and_establishments_decision_resolvable/1, gdpr_common_definitions_roles_and_establishments_status_values/1, party_is_controller/2, party_is_processor/2, genetic_data/2, biometric_data/2, data_concerning_health/2, main_establishment/2, enterprise/2, group_of_undertakings/2, supervisory_authority_concerned/2, cross_border_processing/2, relevant_and_reasoned_objection/2, roles_and_establishments_outside_facts/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_citations, [implements/1]).

gdpr_common_definitions_roles_and_establishments_status_values([classified, rejected]).

key_rank(data_are_personal_data, 1).
key_rank(party_determines_purposes_and_means, 2).
key_rank(purposes_and_means_determined_by_law, 3).
key_rank(party_provided_for_as_controller_by_law, 4).
key_rank(party_processes_on_behalf_of_controller, 5).
key_rank(data_relate_to_genetic_characteristics_giving_unique_information, 6).
key_rank(data_result_from_technical_processing_allowing_unique_identification, 7).
key_rank(data_relate_to_health_and_reveal_health_status, 8).
key_rank(party_role, 9).
key_rank(established_in_more_than_one_member_state, 10).
key_rank(central_administration_in_union, 11).
key_rank(decisions_taken_in_other_union_establishment, 12).
key_rank(other_establishment_can_have_decisions_implemented, 13).
key_rank(processor_subject_to_specific_obligations, 14).
key_rank(entity_is_person_partnership_or_association, 15).
key_rank(entity_engaged_in_economic_activity, 16).
key_rank(controlling_undertaking_and_controlled_undertakings, 17).
key_rank(party_established_in_authority_member_state, 18).
key_rank(data_subjects_in_authority_member_state_substantially_affected, 19).
key_rank(complaint_lodged_with_authority, 20).
key_rank(processing_in_context_of_establishments_in_more_than_one_member_state, 21).
key_rank(processing_in_context_of_single_union_establishment, 22).
key_rank(substantially_affects_data_subjects_in_more_than_one_member_state, 23).
key_rank(objection_to_draft_decision, 24).
key_rank(objection_concerns_infringement_or_envisaged_action, 25).
key_rank(objection_demonstrates_significance_of_risks, 26).

relation_formula(party_is_controller, any_of([profile_key(party_determines_purposes_and_means), all_of([profile_key(purposes_and_means_determined_by_law), outside_key(party_provided_for_as_controller_by_law)])]), cite(eu_reg_2016_679_art_4_7)).
relation_formula(party_is_processor, profile_key(party_processes_on_behalf_of_controller), cite(eu_reg_2016_679_art_4_8)).
relation_formula(genetic_data, all_of([profile_key(data_are_personal_data), profile_key(data_relate_to_genetic_characteristics_giving_unique_information)]), cite(eu_reg_2016_679_art_4_13)).
relation_formula(biometric_data, all_of([profile_key(data_are_personal_data), profile_key(data_result_from_technical_processing_allowing_unique_identification)]), cite(eu_reg_2016_679_art_4_14)).
relation_formula(data_concerning_health, all_of([profile_key(data_are_personal_data), profile_key(data_relate_to_health_and_reveal_health_status)]), cite(eu_reg_2016_679_art_4_15)).
relation_formula(enterprise, all_of([profile_key(entity_is_person_partnership_or_association), profile_key(entity_engaged_in_economic_activity)]), cite(eu_reg_2016_679_art_4_18)).
relation_formula(group_of_undertakings, profile_key(controlling_undertaking_and_controlled_undertakings), cite(eu_reg_2016_679_art_4_19)).
relation_formula(supervisory_authority_concerned, any_of([profile_key(party_established_in_authority_member_state), profile_key(data_subjects_in_authority_member_state_substantially_affected), profile_key(complaint_lodged_with_authority)]), cite(eu_reg_2016_679_art_4_22)).
relation_formula(cross_border_processing, any_of([PointA, PointB]), cite(eu_reg_2016_679_art_4_23)) :-
    implements(eu_reg_2016_679_art_4_23),
    cross_border_way(point_a, PointA),
    cross_border_way(point_b, PointB).
relation_formula(relevant_and_reasoned_objection, all_of([profile_key(objection_to_draft_decision), profile_key(objection_concerns_infringement_or_envisaged_action), profile_key(objection_demonstrates_significance_of_risks)]), cite(eu_reg_2016_679_art_4_24)).

cross_border_way(point_a, all_of([profile_key(established_in_more_than_one_member_state), profile_key(processing_in_context_of_establishments_in_more_than_one_member_state)])) :-
    implements(eu_reg_2016_679_art_4_23_a).
cross_border_way(point_b, all_of([profile_key(processing_in_context_of_single_union_establishment), profile_key(substantially_affects_data_subjects_in_more_than_one_member_state)])) :-
    implements(eu_reg_2016_679_art_4_23_b).

deciding_establishment_formula(all_of([profile_key(decisions_taken_in_other_union_establishment), profile_key(other_establishment_can_have_decisions_implemented)])) :-
    implements(eu_reg_2016_679_art_4_16_a).

lettered_ground(supervisory_authority_concerned, point_a, eu_reg_2016_679_art_4_22_a).
lettered_ground(supervisory_authority_concerned, point_b, eu_reg_2016_679_art_4_22_b).
lettered_ground(supervisory_authority_concerned, point_c, eu_reg_2016_679_art_4_22_c).
lettered_ground(cross_border_processing, point_a, eu_reg_2016_679_art_4_23_a).
lettered_ground(cross_border_processing, point_b, eu_reg_2016_679_art_4_23_b).

plain_ground_relation(party_is_processor).
plain_ground_relation(genetic_data).
plain_ground_relation(biometric_data).
plain_ground_relation(data_concerning_health).
plain_ground_relation(enterprise).
plain_ground_relation(group_of_undertakings).
plain_ground_relation(relevant_and_reasoned_objection).

referral(data_are_personal_data, cite(eu_reg_2016_679_art_4_1), [data_are_personal_data]).
referral(party_determines_purposes_and_means, cite(eu_reg_2016_679_art_4_7), [party_determines_purposes_and_means, purposes_and_means_determined_by_law]).
referral(party_processes_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8), [party_processes_on_behalf_of_controller]).
referral(data_relate_to_genetic_characteristics_giving_unique_information, cite(eu_reg_2016_679_art_4_13), [data_relate_to_genetic_characteristics_giving_unique_information]).
referral(data_result_from_technical_processing_allowing_unique_identification, cite(eu_reg_2016_679_art_4_14), [data_result_from_technical_processing_allowing_unique_identification]).
referral(data_relate_to_health_and_reveal_health_status, cite(eu_reg_2016_679_art_4_15), [data_relate_to_health_and_reveal_health_status]).
referral(other_establishment_can_have_decisions_implemented, cite(eu_reg_2016_679_art_4_16_a), [decisions_taken_in_other_union_establishment, other_establishment_can_have_decisions_implemented]).
referral(entity_engaged_in_economic_activity, cite(eu_reg_2016_679_art_4_18), [entity_is_person_partnership_or_association, entity_engaged_in_economic_activity]).
referral(controlling_undertaking_and_controlled_undertakings, cite(eu_reg_2016_679_art_4_19), [controlling_undertaking_and_controlled_undertakings]).
referral(data_subjects_in_authority_member_state_substantially_affected, cite(eu_reg_2016_679_art_4_22_b), [party_established_in_authority_member_state, data_subjects_in_authority_member_state_substantially_affected, complaint_lodged_with_authority]).
referral(processing_in_context_of_establishments_in_more_than_one_member_state, cite(eu_reg_2016_679_art_4_23_a), [processing_in_context_of_establishments_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state]).
referral(processing_in_context_of_single_union_establishment, cite(eu_reg_2016_679_art_4_23_b), [processing_in_context_of_establishments_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state]).
referral(substantially_affects_data_subjects_in_more_than_one_member_state, cite(eu_reg_2016_679_art_4_23_b), [processing_in_context_of_establishments_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state]).
referral(objection_demonstrates_significance_of_risks, cite(eu_reg_2016_679_art_4_24), [objection_to_draft_decision, objection_concerns_infringement_or_envisaged_action, objection_demonstrates_significance_of_risks]).

outside_referral(party_provided_for_as_controller_by_law, cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller), [party_determines_purposes_and_means, purposes_and_means_determined_by_law]).

outside_fact_keys([party_provided_for_as_controller_by_law]).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, value(Value)) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

evaluate(Profile, profile_key(ProfileKey), Truth, Reached) :-
    key_state(Profile, ProfileKey, State),
    profile_leaf(State, ProfileKey, Truth, Reached).
evaluate(Profile, outside_key(ProfileKey), Truth, Reached) :-
    key_state(Profile, ProfileKey, State),
    outside_leaf(State, ProfileKey, Truth, Reached).
evaluate(Profile, all_of(Formulas), Truth, Reached) :-
    evaluate_all(Formulas, Profile, Truths, ReachedLists),
    all_of_fold(Truths, met, Truth),
    open_reached(Truth, ReachedLists, Reached).
evaluate(Profile, any_of(Formulas), Truth, Reached) :-
    evaluate_all(Formulas, Profile, Truths, ReachedLists),
    any_of_fold(Truths, unmet, Truth),
    open_reached(Truth, ReachedLists, Reached).

profile_leaf(absent, ProfileKey, open, [missing(ProfileKey)]).
profile_leaf(value(true), _, met, []).
profile_leaf(value(false), _, unmet, []).
profile_leaf(value(unsure), ProfileKey, open, [unsure(ProfileKey)]).

outside_leaf(absent, ProfileKey, open, [outside(ProfileKey)]).
outside_leaf(value(attested(true, _)), _, met, []).
outside_leaf(value(attested(false, _)), _, unmet, []).

evaluate_all([], _, [], []).
evaluate_all([Formula|Formulas], Profile, [Truth|Truths], [Reached|ReachedLists]) :-
    evaluate(Profile, Formula, Truth, Reached),
    evaluate_all(Formulas, Profile, Truths, ReachedLists).

all_of_fold([], Truth, Truth).
all_of_fold([Child|Children], Accumulated, Truth) :-
    all_of_combine(Accumulated, Child, Next),
    all_of_fold(Children, Next, Truth).

any_of_fold([], Truth, Truth).
any_of_fold([Child|Children], Accumulated, Truth) :-
    any_of_combine(Accumulated, Child, Next),
    any_of_fold(Children, Next, Truth).

all_of_combine(met, Child, Child).
all_of_combine(unmet, _, unmet).
all_of_combine(open, met, open).
all_of_combine(open, open, open).
all_of_combine(open, unmet, unmet).

any_of_combine(unmet, Child, Child).
any_of_combine(met, _, met).
any_of_combine(open, unmet, open).
any_of_combine(open, open, open).
any_of_combine(open, met, met).

open_reached(open, ReachedLists, Reached) :-
    append(ReachedLists, Reached).
open_reached(met, _, []).
open_reached(unmet, _, []).

leaf_kind(missing(ProfileKey), missing, ProfileKey).
leaf_kind(outside(ProfileKey), outside, ProfileKey).
leaf_kind(unsure(ProfileKey), unsure, ProfileKey).

ranked_keys(Kind, Reached, Keys) :-
    findall(KeyRank - ProfileKey, (member(Leaf, Reached), leaf_kind(Leaf, Kind, ProfileKey), key_rank(ProfileKey, KeyRank)), RankedPairs),
    sort(RankedPairs, SortedPairs),
    pairs_values(SortedPairs, Keys).

open_answer(Reached, Profile, BaseCitations, Answer) :-
    ranked_keys(missing, Reached, MissingKeys),
    open_answer_by_missing(MissingKeys, Reached, Profile, BaseCitations, Answer).

open_answer_by_missing([MissingKey|MissingKeys], _, _, BaseCitations, definition_answer(indeterminate([MissingKey|MissingKeys]), none, BaseCitations)).
open_answer_by_missing([], Reached, Profile, _, Answer) :-
    ranked_keys(outside, Reached, OutsideKeys),
    open_answer_by_outside(OutsideKeys, Reached, Profile, Answer).

open_answer_by_outside([OutsideKey|_], _, Profile, definition_answer(needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)]), none, [Citation, Target])) :-
    outside_referral(OutsideKey, Citation, Target, InputKeys),
    present_pairs(InputKeys, Profile, Pairs).
open_answer_by_outside([], Reached, Profile, definition_answer(needs_legal_review(open_textured(InputKey, Citation), [inputs_relied_on(Pairs)]), none, [Citation])) :-
    ranked_keys(unsure, Reached, [InputKey|_]),
    referral(InputKey, Citation, InputKeys),
    present_pairs(InputKeys, Profile, Pairs).

present_pairs([], _, []).
present_pairs([InputKey|InputKeys], Profile, Pairs) :-
    key_state(Profile, InputKey, State),
    present_pairs(InputKeys, Profile, LaterPairs),
    add_present_pair(State, InputKey, LaterPairs, Pairs).

add_present_pair(absent, _, Pairs, Pairs).
add_present_pair(value(Value), InputKey, Pairs, [InputKey - Value|Pairs]).

formula_answer(Relation, Profile, Answer) :-
    relation_formula(Relation, Formula, cite(PointKey)),
    evaluate(Profile, Formula, Truth, Reached),
    truth_answer(Truth, Relation, Profile, PointKey, Reached, Answer).

truth_answer(met, Relation, Profile, PointKey, _, definition_answer(met, Ground, Citations)) :-
    met_ground(Relation, Profile, Ground),
    ground_citations(Relation, PointKey, Ground, Citations).
truth_answer(unmet, _, _, PointKey, _, definition_answer(not_met, none, [cite(PointKey)])).
truth_answer(open, _, Profile, PointKey, Reached, Answer) :-
    open_answer(Reached, Profile, [cite(PointKey)], Answer).

ground_citations(Relation, PointKey, Ground, Citations) :-
    findall(cite(LetterKey), lettered_ground(Relation, Ground, LetterKey), LetterCitations),
    append([cite(PointKey)], LetterCitations, Citations).

met_ground(party_is_controller, Profile, Ground) :-
    implements(eu_reg_2016_679_art_4_7),
    evaluate(Profile, profile_key(party_determines_purposes_and_means), Truth, _),
    controller_ground(Truth, Ground).
met_ground(supervisory_authority_concerned, Profile, Ground) :-
    implements(eu_reg_2016_679_art_4_22),
    evaluate(Profile, profile_key(party_established_in_authority_member_state), PointATruth, _),
    evaluate(Profile, profile_key(data_subjects_in_authority_member_state_substantially_affected), PointBTruth, _),
    authority_ground(PointATruth, PointBTruth, Ground).
met_ground(cross_border_processing, Profile, Ground) :-
    implements(eu_reg_2016_679_art_4_23),
    cross_border_way(point_a, PointA),
    evaluate(Profile, PointA, PointATruth, _),
    cross_border_ground(PointATruth, Ground).
met_ground(Relation, _, none) :-
    plain_ground_relation(Relation).

controller_ground(met, determines_purposes_and_means) :-
    implements(eu_reg_2016_679_art_4_7).
controller_ground(unmet, provided_for_by_law) :-
    implements(eu_reg_2016_679_art_4_7).
controller_ground(open, provided_for_by_law) :-
    implements(eu_reg_2016_679_art_4_7).

authority_ground(met, _, point_a) :-
    implements(eu_reg_2016_679_art_4_22_a).
authority_ground(PointATruth, met, point_b) :-
    implements(eu_reg_2016_679_art_4_22_b),
    dif(PointATruth, met).
authority_ground(PointATruth, PointBTruth, point_c) :-
    implements(eu_reg_2016_679_art_4_22_c),
    dif(PointATruth, met),
    dif(PointBTruth, met).

cross_border_ground(met, point_a) :-
    implements(eu_reg_2016_679_art_4_23_a).
cross_border_ground(unmet, point_b) :-
    implements(eu_reg_2016_679_art_4_23_b).
cross_border_ground(open, point_b) :-
    implements(eu_reg_2016_679_art_4_23_b).

main_establishment_answer(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_16),
    key_state(Profile, established_in_more_than_one_member_state, SeveralState),
    key_state(Profile, party_role, RoleState),
    role_citations(RoleState, RoleCitations),
    append([cite(eu_reg_2016_679_art_4_16)], RoleCitations, Citations),
    main_establishment_step(SeveralState, RoleState, Profile, Citations, Answer).

role_citations(absent, []).
role_citations(value(controller), [cite(eu_reg_2016_679_art_4_16_a)]).
role_citations(value(processor), [cite(eu_reg_2016_679_art_4_16_b)]).

main_establishment_step(value(false), _, _, Citations, definition_answer(not_met, not_established_in_more_than_one_member_state, Citations)) :-
    implements(eu_reg_2016_679_art_4_16).
main_establishment_step(absent, absent, _, Citations, definition_answer(indeterminate([party_role, established_in_more_than_one_member_state]), none, Citations)) :-
    implements(eu_reg_2016_679_art_4_16).
main_establishment_step(absent, value(_), _, Citations, definition_answer(indeterminate([established_in_more_than_one_member_state]), none, Citations)) :-
    implements(eu_reg_2016_679_art_4_16).
main_establishment_step(value(true), absent, _, Citations, definition_answer(indeterminate([party_role]), none, Citations)) :-
    implements(eu_reg_2016_679_art_4_16).
main_establishment_step(value(true), value(controller), Profile, Citations, Answer) :-
    implements(eu_reg_2016_679_art_4_16_a),
    deciding_establishment_formula(Formula),
    evaluate(Profile, Formula, Truth, Reached),
    controller_decision_step(Truth, Reached, Profile, Citations, Answer).
main_establishment_step(value(true), value(processor), Profile, Citations, Answer) :-
    implements(eu_reg_2016_679_art_4_16_b),
    key_state(Profile, central_administration_in_union, AdministrationState),
    processor_central_administration(AdministrationState, Profile, Citations, Answer).

controller_decision_step(met, _, _, Citations, definition_answer(met, establishment_taking_decisions, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_a).
controller_decision_step(unmet, _, Profile, Citations, Answer) :-
    implements(eu_reg_2016_679_art_4_16_a),
    key_state(Profile, central_administration_in_union, AdministrationState),
    controller_central_administration(AdministrationState, Citations, Answer).
controller_decision_step(open, Reached, Profile, Citations, Answer) :-
    implements(eu_reg_2016_679_art_4_16_a),
    key_state(Profile, decisions_taken_in_other_union_establishment, DecisionsState),
    key_state(Profile, other_establishment_can_have_decisions_implemented, PowerState),
    key_state(Profile, central_administration_in_union, AdministrationState),
    controller_open_case(DecisionsState, PowerState, AdministrationState, Case),
    controller_open_answer(Case, Reached, Profile, Citations, Answer).

controller_central_administration(value(true), Citations, definition_answer(met, central_administration, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_a).
controller_central_administration(value(false), Citations, definition_answer(not_met, no_main_establishment_identified, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_a).
controller_central_administration(absent, Citations, definition_answer(indeterminate([central_administration_in_union]), none, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_a).

controller_open_case(absent, _, _, ordinary).
controller_open_case(value(true), absent, _, ordinary).
controller_open_case(value(true), value(unsure), absent, central_administration_first) :-
    implements(eu_reg_2016_679_art_4_16_a).
controller_open_case(value(true), value(unsure), value(_), ordinary).

controller_open_answer(central_administration_first, _, _, Citations, definition_answer(indeterminate([central_administration_in_union]), none, Citations)).
controller_open_answer(ordinary, Reached, Profile, Citations, Answer) :-
    open_answer(Reached, Profile, Citations, Answer).

processor_central_administration(value(true), _, Citations, definition_answer(met, central_administration, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_b).
processor_central_administration(absent, _, Citations, definition_answer(indeterminate([central_administration_in_union]), none, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_b).
processor_central_administration(value(false), Profile, Citations, Answer) :-
    implements(eu_reg_2016_679_art_4_16_b),
    key_state(Profile, processor_subject_to_specific_obligations, ObligationsState),
    processor_obligations(ObligationsState, Citations, Answer).

processor_obligations(value(true), Citations, definition_answer(met, establishment_of_main_processing_activities, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_b).
processor_obligations(value(false), Citations, definition_answer(not_met, no_main_establishment_identified, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_b).
processor_obligations(absent, Citations, definition_answer(indeterminate([processor_subject_to_specific_obligations]), none, Citations)) :-
    implements(eu_reg_2016_679_art_4_16_b).

checked_answer([Problem|Problems], _, _, definition_answer(input_problems([Problem|Problems]), none, [])).
checked_answer([], Relation, Profile, Answer) :-
    relation_answer(Relation, Profile, Answer).

relation_answer(main_establishment, Profile, Answer) :-
    main_establishment_answer(Profile, Answer).
relation_answer(Relation, Profile, Answer) :-
    formula_relation(Relation),
    formula_answer(Relation, Profile, Answer).

formula_relation(party_is_controller).
formula_relation(party_is_processor).
formula_relation(genetic_data).
formula_relation(biometric_data).
formula_relation(data_concerning_health).
formula_relation(enterprise).
formula_relation(group_of_undertakings).
formula_relation(supervisory_authority_concerned).
formula_relation(cross_border_processing).
formula_relation(relevant_and_reasoned_objection).

party_is_controller(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_7),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, party_is_controller, Profile, Answer).

party_is_processor(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_8),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, party_is_processor, Profile, Answer).

genetic_data(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_13),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, genetic_data, Profile, Answer).

biometric_data(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_14),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, biometric_data, Profile, Answer).

data_concerning_health(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_15),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, data_concerning_health, Profile, Answer).

main_establishment(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_16),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, main_establishment, Profile, Answer).

enterprise(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_18),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, enterprise, Profile, Answer).

group_of_undertakings(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_19),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, group_of_undertakings, Profile, Answer).

supervisory_authority_concerned(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_22),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, supervisory_authority_concerned, Profile, Answer).

cross_border_processing(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_23),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, cross_border_processing, Profile, Answer).

relevant_and_reasoned_objection(Profile, Answer) :-
    implements(eu_reg_2016_679_art_4_24),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    checked_answer(Problems, relevant_and_reasoned_objection, Profile, Answer).

roles_and_establishments_outside_facts(Profile, OutsideFacts) :-
    implements(eu_reg_2016_679_art_4_7),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    outside_facts_result(Problems, Profile, OutsideFacts).

outside_facts_result([Problem|Problems], _, input_problems([Problem|Problems])).
outside_facts_result([], Profile, OutsideFacts) :-
    outside_fact_keys(OutsideKeys),
    maplist(outside_fact_entry(Profile), OutsideKeys, OutsideFacts).

outside_fact_entry(Profile, OutsideKey, outside_fact(OutsideKey, Attested)) :-
    key_state(Profile, OutsideKey, State),
    attested_as_given(State, Attested).

attested_as_given(absent, absent).
attested_as_given(value(Attested), Attested).

relation_names([party_is_controller, party_is_processor, genetic_data, biometric_data, data_concerning_health, main_establishment, enterprise, group_of_undertakings, supervisory_authority_concerned, cross_border_processing, relevant_and_reasoned_objection]).

public_answer(party_is_controller, Profile, Answer) :-
    party_is_controller(Profile, Answer).
public_answer(party_is_processor, Profile, Answer) :-
    party_is_processor(Profile, Answer).
public_answer(genetic_data, Profile, Answer) :-
    genetic_data(Profile, Answer).
public_answer(biometric_data, Profile, Answer) :-
    biometric_data(Profile, Answer).
public_answer(data_concerning_health, Profile, Answer) :-
    data_concerning_health(Profile, Answer).
public_answer(main_establishment, Profile, Answer) :-
    main_establishment(Profile, Answer).
public_answer(enterprise, Profile, Answer) :-
    enterprise(Profile, Answer).
public_answer(group_of_undertakings, Profile, Answer) :-
    group_of_undertakings(Profile, Answer).
public_answer(supervisory_authority_concerned, Profile, Answer) :-
    supervisory_authority_concerned(Profile, Answer).
public_answer(cross_border_processing, Profile, Answer) :-
    cross_border_processing(Profile, Answer).
public_answer(relevant_and_reasoned_objection, Profile, Answer) :-
    relevant_and_reasoned_objection(Profile, Answer).

relation_item(Profile, Relation, item(Relation, Status, Citations)) :-
    public_answer(Relation, Profile, definition_answer(Status, _Ground, Citations)).

gdpr_common_definitions_roles_and_establishments_checklist(Profile, Items) :-
    relation_names(Relations),
    maplist(relation_item(Profile), Relations, Items).

decide_gdpr_common_definitions_roles_and_establishments(Profile, Verdict) :-
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems),
    facade_verdict(Problems, Profile, Verdict).

facade_verdict([_|_], _, gdpr_common_definitions_roles_and_establishments_verdict(rejected, [])).
facade_verdict([], Profile, gdpr_common_definitions_roles_and_establishments_verdict(classified, Citations)) :-
    gdpr_common_definitions_roles_and_establishments_checklist(Profile, Items),
    findall(Citation, (member(item(_, _, ItemCitations), Items), member(Citation, ItemCitations)), AllCitations),
    sort(AllCitations, Citations).

gdpr_common_definitions_roles_and_establishments_status(Profile, Status) :-
    decide_gdpr_common_definitions_roles_and_establishments(Profile, gdpr_common_definitions_roles_and_establishments_verdict(Status, _Citations)).

gdpr_common_definitions_roles_and_establishments_decision_resolvable(Profile) :-
    decide_gdpr_common_definitions_roles_and_establishments(Profile, _Verdict).

test(controller_by_judgement_is_met) :-
    party_is_controller([attribute(party_determines_purposes_and_means, true)], definition_answer(met, determines_purposes_and_means, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_true_is_met) :-
    party_is_controller([attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true), attribute(party_provided_for_as_controller_by_law, attested(true, attestation(by, at, reason, none)))], definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_false_is_not_met) :-
    party_is_controller([attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true), attribute(party_provided_for_as_controller_by_law, attested(false, attestation(by, at, reason, none)))], definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(absent_outside_fact_refers) :-
    party_is_controller([attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true)], definition_answer(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)), [resolution(cite(union_or_member_state_law_providing_for_controller), not_attempted), inputs_relied_on([party_determines_purposes_and_means - false, purposes_and_means_determined_by_law - true])]), none, [cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)])).
test(empty_profile_names_every_missing_controller_key) :-
    party_is_controller([], definition_answer(indeterminate([party_determines_purposes_and_means, purposes_and_means_determined_by_law]), none, [cite(eu_reg_2016_679_art_4_7)])).
test(unsure_personal_data_refers_with_the_point_one_citation) :-
    genetic_data([attribute(data_are_personal_data, unsure), attribute(data_relate_to_genetic_characteristics_giving_unique_information, true)], definition_answer(needs_legal_review(open_textured(data_are_personal_data, cite(eu_reg_2016_679_art_4_1)), [inputs_relied_on([data_are_personal_data - unsure])]), none, [cite(eu_reg_2016_679_art_4_1)])).
test(main_establishment_single_member_state_is_not_met) :-
    main_establishment([attribute(party_role, controller), attribute(established_in_more_than_one_member_state, false)], definition_answer(not_met, not_established_in_more_than_one_member_state, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_names_central_administration_before_the_judgement) :-
    main_establishment([attribute(party_role, controller), attribute(established_in_more_than_one_member_state, true), attribute(decisions_taken_in_other_union_establishment, true), attribute(other_establishment_can_have_decisions_implemented, unsure)], definition_answer(indeterminate([central_administration_in_union]), none, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_refers_the_power_to_implement) :-
    main_establishment([attribute(party_role, controller), attribute(established_in_more_than_one_member_state, true), attribute(central_administration_in_union, true), attribute(decisions_taken_in_other_union_establishment, true), attribute(other_establishment_can_have_decisions_implemented, unsure)], definition_answer(needs_legal_review(open_textured(other_establishment_can_have_decisions_implemented, cite(eu_reg_2016_679_art_4_16_a)), [inputs_relied_on([decisions_taken_in_other_union_establishment - true, other_establishment_can_have_decisions_implemented - unsure])]), none, [cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_processor_main_processing_activities) :-
    main_establishment([attribute(party_role, processor), attribute(established_in_more_than_one_member_state, true), attribute(central_administration_in_union, false), attribute(processor_subject_to_specific_obligations, true)], definition_answer(met, establishment_of_main_processing_activities, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(authority_concerned_by_substantial_effect_names_point_b) :-
    supervisory_authority_concerned([attribute(party_established_in_authority_member_state, false), attribute(data_subjects_in_authority_member_state_substantially_affected, true)], definition_answer(met, point_b, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_b)])).
test(authority_ground_from_the_profile_as_given_names_point_c) :-
    supervisory_authority_concerned([attribute(complaint_lodged_with_authority, true)], definition_answer(met, point_c, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_c)])).
test(cross_border_point_a_is_named_when_both_hold) :-
    cross_border_processing([attribute(established_in_more_than_one_member_state, true), attribute(processing_in_context_of_establishments_in_more_than_one_member_state, true), attribute(processing_in_context_of_single_union_establishment, true), attribute(substantially_affects_data_subjects_in_more_than_one_member_state, true)], definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_23), cite(eu_reg_2016_679_art_4_23_a)])).
test(unknown_key_gives_input_problems) :-
    enterprise([attribute(colour, blue)], definition_answer(input_problems([unknown_key(colour)]), none, [])).
test(unbound_profile_is_wrong_type) :-
    group_of_undertakings(_, definition_answer(input_problems([wrong_type(profile)]), none, [])).
test(outside_fact_absent_is_marked_absent) :-
    roles_and_establishments_outside_facts([], [outside_fact(party_provided_for_as_controller_by_law, absent)]).
test(each_relation_gives_exactly_one_answer) :-
    findall(Answer, party_is_controller([attribute(party_determines_purposes_and_means, unsure), attribute(purposes_and_means_determined_by_law, true)], Answer), Answers),
    length(Answers, 1).
test(checklist_has_one_row_per_definition) :-
    gdpr_common_definitions_roles_and_establishments_checklist([], Items),
    length(Items, 11).

test(controller_by_law_attested_false_is_not_met_as_met, fail) :-
    party_is_controller([attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true), attribute(party_provided_for_as_controller_by_law, attested(false, attestation(by, at, reason, none)))], definition_answer(met, _, _)).
