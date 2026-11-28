% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_queries, [dora_rts_policies_and_risk_management_profile_keys/1, dora_rts_policies_and_risk_management_what_if/4, dora_rts_policies_and_risk_management_compliance_check/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_policies_and_risk_management_kernel, [dora_rts_policies_and_risk_management_input_problems/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_citations, [implements/1]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [dora_rts_policies_and_risk_management_status/2, dora_rts_policies_and_risk_management_checklist/2, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3]).
:- use_module(formalize_lib, [profile_has/2, profile_get/3]).

dora_rts_policies_and_risk_management_profile_keys([financial_entity_is_article_16_1_entity, size_risk_profile_and_complexity_taken_into_account, ict_security_policies_embedded_in_ict_risk_management_framework, security_policies_ensure_security_of_networks, security_policies_contain_safeguards_against_intrusions_and_data_misuse, security_policies_preserve_availability_authenticity_integrity_and_confidentiality_of_data, security_policies_guarantee_accurate_and_prompt_data_transmission, security_policies_aligned_to_information_security_objectives, security_policies_indicate_date_of_management_body_approval, security_policies_contain_indicators_and_measures_for_implementation_and_exceptions, security_policies_specify_staff_responsibilities_for_ict_security, security_policies_specify_consequences_of_staff_non_compliance, security_policies_list_documentation_to_be_maintained, security_policies_specify_segregation_of_duties_arrangements, security_policies_consider_leading_practices_and_standards, security_policies_identify_roles_for_development_implementation_and_maintenance, security_policies_reviewed_in_accordance_with_article_6_5, security_policies_take_material_changes_into_account, ict_risk_management_policies_and_procedures_developed_documented_and_implemented, risk_management_policies_indicate_approval_of_risk_tolerance_level, risk_management_policies_contain_risk_assessment_procedure_and_methodology, risk_management_policies_contain_risk_treatment_procedure, risk_management_policies_contain_residual_risk_provisions, risk_management_policies_contain_risk_monitoring_provisions, risk_management_policies_contain_process_for_strategy_changes, risk_treatment_procedure_ensures_monitoring_of_treatment_effectiveness, risk_treatment_procedure_ensures_assessment_of_risk_tolerance_attainment, risk_treatment_procedure_ensures_assessment_of_corrective_actions]).

dora_rts_policies_and_risk_management_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_policies_and_risk_management_status(Hypothesis, NewStatus).

override_attribute(Profile, OverriddenKey, NewValue, Hypothesis) :-
    proper_list_t(Profile, IsList),
    hypothesis_profile(IsList, Profile, OverriddenKey, NewValue, Hypothesis).

hypothesis_profile(false, Profile, _, _, Profile).
hypothesis_profile(true, Profile, OverriddenKey, NewValue, Hypothesis) :-
    remove_attributes(Profile, OverriddenKey, KeptElements),
    append(KeptElements, [attribute(OverriddenKey, NewValue)], Hypothesis).

proper_list_t(Term, false) :-
    var(Term).
proper_list_t(Term, true) :-
    Term == [].
proper_list_t(Term, Truth) :-
    nonvar(Term),
    Term = [_|RemainingElements],
    proper_list_t(RemainingElements, Truth).
proper_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

remove_attributes([], _, []).
remove_attributes([Element|Elements], OverriddenKey, KeptElements) :-
    element_has_key_t(Element, OverriddenKey, HasKey),
    keep_element(HasKey, Element, Elements, OverriddenKey, KeptElements).

keep_element(true, _, Elements, OverriddenKey, KeptElements) :-
    remove_attributes(Elements, OverriddenKey, KeptElements).
keep_element(false, Element, Elements, OverriddenKey, [Element|KeptElements]) :-
    remove_attributes(Elements, OverriddenKey, KeptElements).

element_has_key_t(Element, _, false) :-
    var(Element).
element_has_key_t(Element, OverriddenKey, true) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == OverriddenKey.
element_has_key_t(Element, OverriddenKey, false) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== OverriddenKey.
element_has_key_t(Element, _, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

dora_rts_policies_and_risk_management_compliance_check(Profile, _, input_problems([Problem|Problems])) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, [Problem|Problems]).
dora_rts_policies_and_risk_management_compliance_check(Profile, Action, Verdict) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, []),
    known_actions(Actions),
    identical_member_t(Action, Actions, IsKnown),
    action_verdict(IsKnown, Profile, Action, Verdict).

known_actions([declare_duties_complete|DutyActions]) :-
    duty_roster(DutyAtoms),
    maplist(duty_action, DutyAtoms, DutyActions).

duty_action(DutyAtom, declare_duty_performed(DutyAtom)).

duty_roster(DutyAtoms) :-
    rts_policies_and_risk_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(DutyAtoms), _Citations).

identical_member_t(_, [], false).
identical_member_t(Candidate, [Known|_], true) :-
    Candidate == Known.
identical_member_t(Candidate, [Known|Knowns], Truth) :-
    Candidate \== Known,
    identical_member_t(Candidate, Knowns, Truth).

action_verdict(false, _, Action, input_problems([unknown_key(Action)])).
action_verdict(true, Profile, declare_duties_complete, Verdict) :-
    rts_policies_and_risk_management_duties_complete(Profile, Result, _Citations),
    whole_verdict(Result, Profile, Verdict).
action_verdict(true, Profile, declare_duty_performed(DutyAtom), Verdict) :-
    dora_rts_policies_and_risk_management_checklist(Profile, Items),
    duty_verdict(Items, DutyAtom, Profile, Verdict).

whole_verdict(complete, _, permitted) :-
    implements(eu_reg_2024_1774_art_3).
whole_verdict(incomplete, Profile, not_permitted(Failing)) :-
    implements(eu_reg_2024_1774_art_3),
    dora_rts_policies_and_risk_management_checklist(Profile, Items),
    findall(DutyAtom, member(item(DutyAtom, unmet(not_performed), _), Items), Failing).
whole_verdict(simplified_framework_entity, _, simplified_framework_entity) :-
    implements(eu_reg_2022_2554_art_16_1).
whole_verdict(indeterminate(MissingKeys), _, indeterminate(MissingKeys)).
whole_verdict(needs_legal_review(Reason, Context), _, needs_legal_review(Reason, Context)).

duty_verdict([item(article_16_1_gate, simplified_framework_entity, _)], _, _, simplified_framework_entity) :-
    implements(eu_reg_2022_2554_art_16_1).
duty_verdict([item(article_16_1_gate, unknown(MissingKeys), _)], _, _, indeterminate(MissingKeys)) :-
    implements(eu_reg_2022_2554_art_16_1).
duty_verdict([item(article_16_1_gate, met, _)|DutyItems], DutyAtom, Profile, Verdict) :-
    implements(eu_reg_2022_2554_art_16_1),
    member(item(DutyAtom, ItemStatus, Citation), DutyItems),
    item_verdict(ItemStatus, DutyAtom, Citation, Profile, Verdict).

item_verdict(met, _, cite(_), _, permitted).
item_verdict(unmet(not_performed), DutyAtom, cite(_), _, not_permitted([DutyAtom])).
item_verdict(unknown(MissingKeys), _, _, _, indeterminate(MissingKeys)).
item_verdict(needs_legal_review(ProfileKey), _, Citation, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)])) :-
    relied_pairs(Profile, Pairs).

relied_pairs(Profile, Pairs) :-
    dora_rts_policies_and_risk_management_profile_keys(ProfileKeys),
    findall(ProfileKey - Value, (member(ProfileKey, ProfileKeys), profile_has(Profile, ProfileKey), profile_get(Profile, ProfileKey, Value)), Pairs).
