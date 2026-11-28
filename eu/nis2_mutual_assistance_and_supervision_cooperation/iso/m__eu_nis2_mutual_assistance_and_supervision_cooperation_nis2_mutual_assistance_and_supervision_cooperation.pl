% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_nis2_mutual_assistance_and_supervision_cooperation, [supervision_cooperation_duties/3, mutual_assistance_request_outcome/3, joint_supervisory_action_status/3, decide_nis2_mutual_assistance_and_supervision_cooperation/2, nis2_mutual_assistance_and_supervision_cooperation_status/2, nis2_mutual_assistance_and_supervision_cooperation_checklist/2, nis2_mutual_assistance_and_supervision_cooperation_decision_resolvable/1, nis2_mutual_assistance_and_supervision_cooperation_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [if_/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2, eval_requirements/4]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_kernel, [nis2_mutual_assistance_and_supervision_cooperation_input_problems/2]).
:- use_module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_citations, [implements/1]).

nis2_mutual_assistance_and_supervision_cooperation_status_values([required, no_cooperation_duty, indeterminate, input_problems]).

duty_citation(cooperate_with_data_protection_supervisory_authorities, cite(eu_dir_2022_2555_art_31_3)).
duty_citation(cooperate_with_and_assist_competent_authorities_concerned, cite(eu_dir_2022_2555_art_37_1)).
duty_citation(inform_and_consult_competent_authorities_concerned_via_single_point_of_contact, cite(eu_dir_2022_2555_art_37_1_a)).

referral(request_substantiation_unclear, open_textured, assistance_request_substantiated, cite(eu_dir_2022_2555_art_37_1_c), [entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, assistance_request_substantiated, requested_authority_lacks_competence, requested_assistance_not_proportionate_to_supervisory_tasks, request_contrary_to_essential_security_interests, member_state_concerned_requested_commission_and_enisa_consultation]).
referral(proportionality_ground_unclear, open_textured, requested_assistance_not_proportionate_to_supervisory_tasks, cite(eu_dir_2022_2555_art_37_1), [entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, assistance_request_substantiated, requested_authority_lacks_competence, requested_assistance_not_proportionate_to_supervisory_tasks, request_contrary_to_essential_security_interests, member_state_concerned_requested_commission_and_enisa_consultation]).
referral(security_ground_unclear, open_textured, request_contrary_to_essential_security_interests, cite(eu_dir_2022_2555_art_37_1), [entity_provides_services_in_more_than_one_member_state, entity_network_and_information_systems_located_in_other_member_state, assistance_request_substantiated, requested_authority_lacks_competence, requested_assistance_not_proportionate_to_supervisory_tasks, request_contrary_to_essential_security_interests, member_state_concerned_requested_commission_and_enisa_consultation]).
referral(joint_action_appropriateness_unclear, open_textured, joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2), [joint_supervisory_action_commonly_agreed, joint_supervisory_action_appropriate]).

key_state(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
key_state(Profile, KeyName, Value) :-
    profile_has(Profile, KeyName),
    profile_get(Profile, KeyName, Value).

crisp_value(true).
crisp_value(false).

assessed_substantiation(true).
assessed_substantiation(unsure).

open_appropriateness(true).
open_appropriateness(absent).
open_appropriateness(unsure).

present_pairs(_, [], []).
present_pairs(Profile, [KeyName|KeyNames], Pairs) :-
    key_state(Profile, KeyName, State),
    present_pairs(Profile, KeyNames, LaterPairs),
    add_pair(State, KeyName, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(Value, KeyName, Pairs, [KeyName - Value|Pairs]) :-
    dif(Value, absent).

legal_review(Profile, InputKey, needs_legal_review(open_textured(InputKey, Citation), [inputs_relied_on(Pairs)])) :-
    referral(_, open_textured, InputKey, Citation, Inputs),
    present_pairs(Profile, Inputs, Pairs).

first_with_value([], _, none).
first_with_value([KeyName - State|Pairs], Wanted, Result) :-
    if_(State = Wanted, Result = found(KeyName), first_with_value(Pairs, Wanted, Result)).

cross_border_condition(Profile, Condition) :-
    key_state(Profile, entity_provides_services_in_more_than_one_member_state, ServicesState),
    key_state(Profile, entity_network_and_information_systems_located_in_other_member_state, SystemsState),
    cross_border_states(ServicesState, SystemsState, Condition).

cross_border_states(true, _, true) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_states(false, true, true) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_states(absent, true, true) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_states(false, false, false) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_states(absent, false, unknown(entity_provides_services_in_more_than_one_member_state)) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_states(absent, absent, unknown(entity_provides_services_in_more_than_one_member_state)) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_states(false, absent, unknown(entity_network_and_information_systems_located_in_other_member_state)) :-
    implements(eu_dir_2022_2555_art_37_1).

supervision_cooperation_duties(Profile, input_problems([Problem|Problems]), []) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [Problem|Problems]).
supervision_cooperation_duties(Profile, Result, Citations) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, []),
    key_state(Profile, authority_addressing_incident_resulting_in_personal_data_breach, BreachState),
    cross_border_condition(Profile, Condition),
    key_state(Profile, authority_applying_supervisory_or_enforcement_measures, MeasuresState),
    duties_outcome(BreachState, Condition, MeasuresState, Result, Citations).

duties_outcome(absent, _, _, indeterminate([authority_addressing_incident_resulting_in_personal_data_breach]), []).
duties_outcome(BreachState, unknown(MissingKey), _, indeterminate([MissingKey]), []) :-
    crisp_value(BreachState).
duties_outcome(BreachState, true, absent, indeterminate([authority_applying_supervisory_or_enforcement_measures]), []) :-
    crisp_value(BreachState).
duties_outcome(BreachState, true, MeasuresState, Result, Citations) :-
    crisp_value(BreachState),
    crisp_value(MeasuresState),
    applicable_duties(BreachState, true, MeasuresState, Duties),
    duties_answer(Duties, Result, Citations).
duties_outcome(BreachState, false, MeasuresState, Result, Citations) :-
    crisp_value(BreachState),
    applicable_duties(BreachState, false, MeasuresState, Duties),
    duties_answer(Duties, Result, Citations).

applicable_duties(BreachState, Condition, MeasuresState, Duties) :-
    data_protection_duties(BreachState, DataProtectionDuties),
    cross_border_duties(Condition, MeasuresState, CrossBorderDuties),
    append(DataProtectionDuties, CrossBorderDuties, Duties).

data_protection_duties(true, [cooperate_with_data_protection_supervisory_authorities]) :-
    implements(eu_dir_2022_2555_art_31_3).
data_protection_duties(false, []) :-
    implements(eu_dir_2022_2555_art_31_3).

cross_border_duties(false, _, []) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_duties(true, false, [cooperate_with_and_assist_competent_authorities_concerned]) :-
    implements(eu_dir_2022_2555_art_37_1).
cross_border_duties(true, true, [cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]) :-
    implements(eu_dir_2022_2555_art_37_1_a).

duties_answer([], no_cooperation_duty, [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1)]) :-
    implements(eu_dir_2022_2555_art_31_3).
duties_answer([Duty|Duties], required([Duty|Duties]), Citations) :-
    maplist(duty_citation, [Duty|Duties], Citations).

refusal_grounds_summary(Profile, Summary) :-
    key_state(Profile, requested_authority_lacks_competence, CompetenceState),
    key_state(Profile, requested_assistance_not_proportionate_to_supervisory_tasks, ProportionalityState),
    key_state(Profile, request_contrary_to_essential_security_interests, SecurityState),
    ground_summary([requested_authority_lacks_competence - CompetenceState, requested_assistance_not_proportionate_to_supervisory_tasks - ProportionalityState, request_contrary_to_essential_security_interests - SecurityState], Summary).

ground_summary(Pairs, some_true) :-
    implements(eu_dir_2022_2555_art_37_1),
    ground_true_t(Pairs, true).
ground_summary(Pairs, Summary) :-
    implements(eu_dir_2022_2555_art_37_1),
    ground_true_t(Pairs, false),
    first_with_value(Pairs, absent, AbsentResult),
    open_after_absent(AbsentResult, Pairs, Summary).

ground_true_t([], false).
ground_true_t([_ - State|Pairs], Truth) :-
    state_true_t(State, Here),
    ground_true_or(Here, Pairs, Truth).

state_true_t(true, true).
state_true_t(false, false).
state_true_t(unsure, false).
state_true_t(absent, false).

ground_true_or(true, _, true).
ground_true_or(false, Pairs, Truth) :-
    ground_true_t(Pairs, Truth).

open_after_absent(found(MissingKey), _, first_absent(MissingKey)).
open_after_absent(none, Pairs, Summary) :-
    first_with_value(Pairs, unsure, UnsureResult),
    open_after_unsure(UnsureResult, Summary).

open_after_unsure(found(UnsureKey), first_unsure(UnsureKey)).
open_after_unsure(none, all_false).

consultees(false, [other_competent_authorities_concerned]) :-
    implements(eu_dir_2022_2555_art_37_1).
consultees(true, [other_competent_authorities_concerned, commission, enisa]) :-
    implements(eu_dir_2022_2555_art_37_1).

mutual_assistance_request_outcome(Profile, input_problems([Problem|Problems]), []) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [Problem|Problems]).
mutual_assistance_request_outcome(Profile, Result, Citations) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, []),
    cross_border_condition(Profile, Condition),
    key_state(Profile, assistance_request_substantiated, SubstantiationState),
    refusal_grounds_summary(Profile, GroundsSummary),
    key_state(Profile, member_state_concerned_requested_commission_and_enisa_consultation, ConsultationState),
    assistance_outcome(Condition, SubstantiationState, GroundsSummary, ConsultationState, Profile, Result, Citations).

assistance_outcome(false, _, _, _, _, no_cross_border_situation, [cite(eu_dir_2022_2555_art_37_1)]) :-
    implements(eu_dir_2022_2555_art_37_1).
assistance_outcome(unknown(MissingKey), _, _, _, _, indeterminate([MissingKey]), []).
assistance_outcome(true, false, _, _, _, no_assistance_duty, [cite(eu_dir_2022_2555_art_37_1_c)]) :-
    implements(eu_dir_2022_2555_art_37_1_c).
assistance_outcome(true, absent, _, _, _, indeterminate([assistance_request_substantiated]), []).
assistance_outcome(true, SubstantiationState, some_true, absent, _, indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]), []) :-
    assessed_substantiation(SubstantiationState).
assistance_outcome(true, unsure, some_true, ConsultationState, Profile, Review, []) :-
    implements(eu_dir_2022_2555_art_37_1_c),
    crisp_value(ConsultationState),
    legal_review(Profile, assistance_request_substantiated, Review).
assistance_outcome(true, true, some_true, ConsultationState, _, refusal_permitted(Consultees), [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]) :-
    implements(eu_dir_2022_2555_art_37_1),
    consultees(ConsultationState, Consultees).
assistance_outcome(true, SubstantiationState, first_absent(MissingKey), _, _, indeterminate([MissingKey]), []) :-
    assessed_substantiation(SubstantiationState).
assistance_outcome(true, SubstantiationState, first_unsure(_), absent, _, indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]), []) :-
    assessed_substantiation(SubstantiationState).
assistance_outcome(true, unsure, first_unsure(_), ConsultationState, Profile, Review, []) :-
    implements(eu_dir_2022_2555_art_37_1_c),
    crisp_value(ConsultationState),
    legal_review(Profile, assistance_request_substantiated, Review).
assistance_outcome(true, unsure, all_false, _, Profile, Review, []) :-
    implements(eu_dir_2022_2555_art_37_1_c),
    legal_review(Profile, assistance_request_substantiated, Review).
assistance_outcome(true, true, first_unsure(UnsureKey), ConsultationState, Profile, Review, []) :-
    implements(eu_dir_2022_2555_art_37_1),
    crisp_value(ConsultationState),
    legal_review(Profile, UnsureKey, Review).
assistance_outcome(true, true, all_false, _, _, assistance_required, [cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]) :-
    implements(eu_dir_2022_2555_art_37_1_c).

joint_supervisory_action_status(Profile, input_problems([Problem|Problems]), []) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, [Problem|Problems]).
joint_supervisory_action_status(Profile, Result, Citations) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, []),
    key_state(Profile, joint_supervisory_action_commonly_agreed, AgreementState),
    key_state(Profile, joint_supervisory_action_appropriate, AppropriatenessState),
    joint_outcome(AgreementState, AppropriatenessState, Profile, Result, Citations).

joint_outcome(false, _, _, joint_supervisory_action_not_permitted, [cite(eu_dir_2022_2555_art_37_2)]) :-
    implements(eu_dir_2022_2555_art_37_2).
joint_outcome(true, false, _, joint_supervisory_action_not_permitted, [cite(eu_dir_2022_2555_art_37_2)]) :-
    implements(eu_dir_2022_2555_art_37_2).
joint_outcome(absent, false, _, joint_supervisory_action_not_permitted, [cite(eu_dir_2022_2555_art_37_2)]) :-
    implements(eu_dir_2022_2555_art_37_2).
joint_outcome(absent, AppropriatenessState, _, indeterminate([joint_supervisory_action_commonly_agreed]), []) :-
    open_appropriateness(AppropriatenessState).
joint_outcome(true, absent, _, indeterminate([joint_supervisory_action_appropriate]), []).
joint_outcome(true, unsure, Profile, Review, []) :-
    implements(eu_dir_2022_2555_art_37_2),
    legal_review(Profile, joint_supervisory_action_appropriate, Review).
joint_outcome(true, true, _, joint_supervisory_action_permitted, [cite(eu_dir_2022_2555_art_37_2)]) :-
    implements(eu_dir_2022_2555_art_37_2).

decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, nis2_mutual_assistance_and_supervision_cooperation_verdict(Result, Citations)) :-
    supervision_cooperation_duties(Profile, Result, Citations).

nis2_mutual_assistance_and_supervision_cooperation_status(Profile, Status) :-
    decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, nis2_mutual_assistance_and_supervision_cooperation_verdict(Result, _Citations)),
    functor(Result, Status, _).

requirement_identifiers([personal_data_breach_incident, cross_border_condition, supervisory_measures_applied, substantiated_request, refusal_ground, joint_action_agreed, joint_action_appropriate]).

nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, Items) :-
    nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, []),
    requirement_identifiers(Identifiers),
    eval_requirements(Identifiers, Profile, requirement, Items).

requirement(personal_data_breach_incident, Profile, Status, cite(eu_dir_2022_2555_art_31_3)) :-
    implements(eu_dir_2022_2555_art_31_3),
    key_state(Profile, authority_addressing_incident_resulting_in_personal_data_breach, State),
    state_status(State, authority_addressing_incident_resulting_in_personal_data_breach, no_personal_data_breach_incident, Status).
requirement(cross_border_condition, Profile, Status, cite(eu_dir_2022_2555_art_37_1)) :-
    implements(eu_dir_2022_2555_art_37_1),
    cross_border_condition(Profile, Condition),
    condition_status(Condition, Status).
requirement(supervisory_measures_applied, Profile, Status, cite(eu_dir_2022_2555_art_37_1_a)) :-
    implements(eu_dir_2022_2555_art_37_1_a),
    key_state(Profile, authority_applying_supervisory_or_enforcement_measures, State),
    state_status(State, authority_applying_supervisory_or_enforcement_measures, no_supervisory_measures_applied, Status).
requirement(substantiated_request, Profile, Status, cite(eu_dir_2022_2555_art_37_1_c)) :-
    implements(eu_dir_2022_2555_art_37_1_c),
    key_state(Profile, assistance_request_substantiated, State),
    state_status(State, assistance_request_substantiated, request_not_substantiated, Status).
requirement(refusal_ground, Profile, Status, cite(eu_dir_2022_2555_art_37_1)) :-
    implements(eu_dir_2022_2555_art_37_1),
    refusal_grounds_summary(Profile, Summary),
    summary_status(Summary, Status).
requirement(joint_action_agreed, Profile, Status, cite(eu_dir_2022_2555_art_37_2)) :-
    implements(eu_dir_2022_2555_art_37_2),
    key_state(Profile, joint_supervisory_action_commonly_agreed, State),
    state_status(State, joint_supervisory_action_commonly_agreed, no_common_agreement, Status).
requirement(joint_action_appropriate, Profile, Status, cite(eu_dir_2022_2555_art_37_2)) :-
    implements(eu_dir_2022_2555_art_37_2),
    key_state(Profile, joint_supervisory_action_appropriate, State),
    state_status(State, joint_supervisory_action_appropriate, joint_action_not_appropriate, Status).

state_status(true, _, _, met).
state_status(false, _, Reason, unmet(Reason)).
state_status(absent, KeyName, _, unknown([KeyName])).
state_status(unsure, KeyName, _, unknown([KeyName])).

condition_status(true, met).
condition_status(false, unmet(no_cross_border_situation)).
condition_status(unknown(MissingKey), unknown([MissingKey])).

summary_status(some_true, met).
summary_status(all_false, unmet(no_refusal_ground)).
summary_status(first_absent(MissingKey), unknown([MissingKey])).
summary_status(first_unsure(UnsureKey), unknown([UnsureKey])).

nis2_mutual_assistance_and_supervision_cooperation_decision_resolvable(Profile) :-
    decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, _Verdict).

sample_profile(cross_border_with_breach_and_measures, [attribute(authority_addressing_incident_resulting_in_personal_data_breach, true), attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(authority_applying_supervisory_or_enforcement_measures, true)]).
sample_profile(domestic_without_breach, [attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_provides_services_in_more_than_one_member_state, false), attribute(entity_network_and_information_systems_located_in_other_member_state, false)]).
sample_profile(ground_true_with_commission_consultation, [attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, true), attribute(member_state_concerned_requested_commission_and_enisa_consultation, true)]).
sample_profile(every_ground_false, [attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, false), attribute(request_contrary_to_essential_security_interests, false)]).
sample_profile(proportionality_unsure, [attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, unsure), attribute(request_contrary_to_essential_security_interests, false), attribute(member_state_concerned_requested_commission_and_enisa_consultation, false)]).
sample_profile(joint_action_agreed_and_appropriate, [attribute(joint_supervisory_action_commonly_agreed, true), attribute(joint_supervisory_action_appropriate, true)]).

test(all_three_duties_in_duty_order) :-
    sample_profile(cross_border_with_breach_and_measures, Profile),
    supervision_cooperation_duties(Profile, Result, Citations),
    Result == required([cooperate_with_data_protection_supervisory_authorities, cooperate_with_and_assist_competent_authorities_concerned, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact]),
    Citations == [cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_a)].
test(duties_query_has_exactly_one_solution) :-
    sample_profile(cross_border_with_breach_and_measures, Profile),
    findall(Result - Citations, supervision_cooperation_duties(Profile, Result, Citations), Answers),
    length(Answers, 1).
test(no_duty_when_domestic_without_breach) :-
    sample_profile(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, no_cooperation_duty, _).
test(breach_key_absent_is_named_first) :-
    supervision_cooperation_duties([], indeterminate([authority_addressing_incident_resulting_in_personal_data_breach]), []).
test(measures_key_absent_is_named_when_cross_border) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, false), attribute(entity_network_and_information_systems_located_in_other_member_state, true)], indeterminate([authority_applying_supervisory_or_enforcement_measures]), []).
test(second_cross_border_key_named_when_first_false) :-
    supervision_cooperation_duties([attribute(authority_addressing_incident_resulting_in_personal_data_breach, true), attribute(entity_provides_services_in_more_than_one_member_state, false)], indeterminate([entity_network_and_information_systems_located_in_other_member_state]), []).
test(no_cross_border_situation_for_mutual_assistance) :-
    sample_profile(domestic_without_breach, Profile),
    mutual_assistance_request_outcome(Profile, no_cross_border_situation, [cite(eu_dir_2022_2555_art_37_1)]).
test(refusal_permitted_with_commission_and_enisa) :-
    sample_profile(ground_true_with_commission_consultation, Profile),
    mutual_assistance_request_outcome(Profile, refusal_permitted([other_competent_authorities_concerned, commission, enisa]), _).
test(every_ground_false_requires_assistance) :-
    sample_profile(every_ground_false, Profile),
    findall(Result, mutual_assistance_request_outcome(Profile, Result, _), Results),
    Results == [assistance_required].
test(unsubstantiated_request_gives_no_assistance_duty) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, false), attribute(requested_authority_lacks_competence, true)], no_assistance_duty, [cite(eu_dir_2022_2555_art_37_1_c)]).
test(substantiation_absent_named_before_true_ground) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(requested_authority_lacks_competence, true)], indeterminate([assistance_request_substantiated]), []).
test(unsure_proportionality_is_referred) :-
    sample_profile(proportionality_unsure, Profile),
    mutual_assistance_request_outcome(Profile, Result, Citations),
    Citations == [],
    Result == needs_legal_review(open_textured(requested_assistance_not_proportionate_to_supervisory_tasks, cite(eu_dir_2022_2555_art_37_1)), [inputs_relied_on([entity_provides_services_in_more_than_one_member_state - true, assistance_request_substantiated - true, requested_authority_lacks_competence - false, requested_assistance_not_proportionate_to_supervisory_tasks - unsure, request_contrary_to_essential_security_interests - false, member_state_concerned_requested_commission_and_enisa_consultation - false])]).
test(consultation_key_named_before_unsure_ground_referred) :-
    mutual_assistance_request_outcome([attribute(entity_provides_services_in_more_than_one_member_state, true), attribute(assistance_request_substantiated, true), attribute(requested_authority_lacks_competence, false), attribute(requested_assistance_not_proportionate_to_supervisory_tasks, unsure), attribute(request_contrary_to_essential_security_interests, false)], indeterminate([member_state_concerned_requested_commission_and_enisa_consultation]), []).
test(joint_action_permitted) :-
    sample_profile(joint_action_agreed_and_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_permitted, [cite(eu_dir_2022_2555_art_37_2)]).
test(joint_action_false_appropriateness_decides_alone) :-
    joint_supervisory_action_status([attribute(joint_supervisory_action_appropriate, false)], joint_supervisory_action_not_permitted, _).
test(joint_action_unsure_appropriateness_is_referred) :-
    joint_supervisory_action_status([attribute(joint_supervisory_action_commonly_agreed, true), attribute(joint_supervisory_action_appropriate, unsure)], needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on([joint_supervisory_action_commonly_agreed - true, joint_supervisory_action_appropriate - unsure])]), []).
test(unknown_key_is_an_input_problem) :-
    joint_supervisory_action_status([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(checklist_carries_a_citation_per_item) :-
    sample_profile(cross_border_with_breach_and_measures, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, Items),
    length(Items, 7),
    member(item(personal_data_breach_incident, met, cite(eu_dir_2022_2555_art_31_3)), Items).
test(status_projection_is_the_result_functor) :-
    sample_profile(cross_border_with_breach_and_measures, Profile),
    nis2_mutual_assistance_and_supervision_cooperation_status(Profile, required).

test(domestic_without_breach_is_not_required, fail) :-
    sample_profile(domestic_without_breach, Profile),
    supervision_cooperation_duties(Profile, required(_), _).
test(ground_true_is_not_assistance_required, fail) :-
    sample_profile(ground_true_with_commission_consultation, Profile),
    mutual_assistance_request_outcome(Profile, assistance_required, _).
test(joint_action_permitted_is_not_refused, fail) :-
    sample_profile(joint_action_agreed_and_appropriate, Profile),
    joint_supervisory_action_status(Profile, joint_supervisory_action_not_permitted, _).
