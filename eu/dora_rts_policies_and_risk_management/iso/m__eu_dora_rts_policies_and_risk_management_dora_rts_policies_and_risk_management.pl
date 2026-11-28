% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [decide_dora_rts_policies_and_risk_management/2, dora_rts_policies_and_risk_management_status/2, dora_rts_policies_and_risk_management_checklist/2, dora_rts_policies_and_risk_management_decision_resolvable/1, dora_rts_policies_and_risk_management_status_values/1, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3, rts_policies_and_risk_management_duties_outstanding/3, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_kernel, [dora_rts_policies_and_risk_management_input_problems/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [if_/3, memberd_t/3]).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

dora_rts_policies_and_risk_management_status_values([complete, incomplete, simplified_framework_entity]).

gate_key(financial_entity_is_article_16_1_entity).

fixed_citations([cite(eu_reg_2024_1774_art_1), cite(eu_reg_2024_1774_art_2_1), cite(eu_reg_2024_1774_art_2_2), cite(eu_reg_2024_1774_art_3)]).

duty(risk_profile_and_complexity_consideration, size_risk_profile_and_complexity_taken_into_account, cite(eu_reg_2024_1774_art_1)).
duty(embedding_of_security_policies, ict_security_policies_embedded_in_ict_risk_management_framework, cite(eu_reg_2024_1774_art_2_1)).
duty(network_security, security_policies_ensure_security_of_networks, cite(eu_reg_2024_1774_art_2_1_a)).
duty(intrusion_and_data_misuse_safeguards, security_policies_contain_safeguards_against_intrusions_and_data_misuse, cite(eu_reg_2024_1774_art_2_1_b)).
duty(data_availability_authenticity_integrity_and_confidentiality, security_policies_preserve_availability_authenticity_integrity_and_confidentiality_of_data, cite(eu_reg_2024_1774_art_2_1_c)).
duty(accurate_and_prompt_data_transmission, security_policies_guarantee_accurate_and_prompt_data_transmission, cite(eu_reg_2024_1774_art_2_1_d)).
duty(alignment_to_information_security_objectives, security_policies_aligned_to_information_security_objectives, cite(eu_reg_2024_1774_art_2_2_a)).
duty(indication_of_approval_date, security_policies_indicate_date_of_management_body_approval, cite(eu_reg_2024_1774_art_2_2_b)).
duty(implementation_and_exception_indicators, security_policies_contain_indicators_and_measures_for_implementation_and_exceptions, cite(eu_reg_2024_1774_art_2_2_c)).
duty(staff_security_responsibilities, security_policies_specify_staff_responsibilities_for_ict_security, cite(eu_reg_2024_1774_art_2_2_d)).
duty(consequences_of_non_compliance, security_policies_specify_consequences_of_staff_non_compliance, cite(eu_reg_2024_1774_art_2_2_e)).
duty(documentation_list, security_policies_list_documentation_to_be_maintained, cite(eu_reg_2024_1774_art_2_2_f)).
duty(segregation_of_duties, security_policies_specify_segregation_of_duties_arrangements, cite(eu_reg_2024_1774_art_2_2_g)).
duty(leading_practices_and_standards, security_policies_consider_leading_practices_and_standards, cite(eu_reg_2024_1774_art_2_2_h)).
duty(roles_for_security_policies, security_policies_identify_roles_for_development_implementation_and_maintenance, cite(eu_reg_2024_1774_art_2_2_i)).
duty(review_of_security_policies, security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)).
duty(material_changes, security_policies_take_material_changes_into_account, cite(eu_reg_2024_1774_art_2_2_k)).
duty(ict_risk_management_policies_and_procedures, ict_risk_management_policies_and_procedures_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_3)).
duty(risk_tolerance_approval, risk_management_policies_indicate_approval_of_risk_tolerance_level, cite(eu_reg_2024_1774_art_3_a)).
duty(risk_assessment_procedure_and_methodology, risk_management_policies_contain_risk_assessment_procedure_and_methodology, cite(eu_reg_2024_1774_art_3_b)).
duty(risk_treatment_procedure, risk_management_policies_contain_risk_treatment_procedure, cite(eu_reg_2024_1774_art_3_c)).
duty(residual_risk_provisions, risk_management_policies_contain_residual_risk_provisions, cite(eu_reg_2024_1774_art_3_d)).
duty(risk_monitoring_provisions, risk_management_policies_contain_risk_monitoring_provisions, cite(eu_reg_2024_1774_art_3_e)).
duty(strategy_change_process, risk_management_policies_contain_process_for_strategy_changes, cite(eu_reg_2024_1774_art_3_f)).
duty(monitoring_of_treatment_effectiveness, risk_treatment_procedure_ensures_monitoring_of_treatment_effectiveness, cite(eu_reg_2024_1774_art_3_a_run2)).
duty(assessment_of_risk_tolerance_attainment, risk_treatment_procedure_ensures_assessment_of_risk_tolerance_attainment, cite(eu_reg_2024_1774_art_3_b_run2)).
duty(assessment_of_corrective_actions, risk_treatment_procedure_ensures_assessment_of_corrective_actions, cite(eu_reg_2024_1774_art_3_c_run2)).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

gate_state(Profile, GateState) :-
    gate_key(GateKey),
    key_state(Profile, GateKey, GateState).

key_in_order(GateKey) :-
    gate_key(GateKey).
key_in_order(ProfileKey) :-
    duty(_, ProfileKey, _).

relied_pairs(Profile, Pairs) :-
    findall(ProfileKey - Value, (key_in_order(ProfileKey), profile_has(Profile, ProfileKey), profile_get(Profile, ProfileKey, Value)), Pairs).

row_state(row(_, _, State), State).

first_row_in_state([row(RowDuty, RowKey, RowState)|DutyRows], WantedState, DutyAtom, ProfileKey) :-
    if_(RowState = WantedState, (DutyAtom = RowDuty, ProfileKey = RowKey), first_row_in_state(DutyRows, WantedState, DutyAtom, ProfileKey)).

duty_atoms(Duties) :-
    implements(eu_reg_2024_1774_art_1),
    implements(eu_reg_2024_1774_art_2_1),
    implements(eu_reg_2024_1774_art_2_2),
    implements(eu_reg_2024_1774_art_3),
    findall(DutyAtom, duty(DutyAtom, _, _), Duties).

duty_rows(Profile, DutyRows) :-
    implements(eu_reg_2022_2554_art_4_1),
    findall(row(DutyAtom, ProfileKey, State), (duty(DutyAtom, ProfileKey, _), key_state(Profile, ProfileKey, State)), DutyRows).

referral(Profile, DutyRows, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)])) :-
    first_row_in_state(DutyRows, unsure, DutyAtom, ProfileKey),
    duty(DutyAtom, ProfileKey, Citation),
    relied_pairs(Profile, Pairs).

rts_policies_and_risk_management_duties_required(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, [Problem|Problems]).
rts_policies_and_risk_management_duties_required(Profile, Result, Citations) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, []),
    gate_state(Profile, GateState),
    required_answer(GateState, Result, Citations).

required_answer(true, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
required_answer(absent, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
required_answer(false, required(Duties), Citations) :-
    implements(eu_reg_2022_2554_art_15),
    implements(eu_reg_2024_1774_art_28_1),
    duty_atoms(Duties),
    fixed_citations(Citations).

rts_policies_and_risk_management_duties_complete(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, [Problem|Problems]).
rts_policies_and_risk_management_duties_complete(Profile, Result, Citations) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, []),
    gate_state(Profile, GateState),
    complete_answer(GateState, Profile, Result, Citations).

complete_answer(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_answer(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_answer(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_15),
    implements(eu_reg_2024_1774_art_28_1),
    duty_rows(Profile, DutyRows),
    maplist(row_state, DutyRows, States),
    memberd_t(false, States, HasFalse),
    memberd_t(absent, States, HasAbsent),
    memberd_t(unsure, States, HasUnsure),
    complete_step(HasFalse, HasAbsent, HasUnsure, DutyRows, Profile, Result, Citations).

complete_step(true, _, _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_3),
    fixed_citations(Citations).
complete_step(false, true, _, DutyRows, _, indeterminate([ProfileKey]), []) :-
    first_row_in_state(DutyRows, absent, _, ProfileKey).
complete_step(false, false, true, DutyRows, Profile, Referral, []) :-
    referral(Profile, DutyRows, Referral).
complete_step(false, false, false, _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_3),
    fixed_citations(Citations).

rts_policies_and_risk_management_duties_outstanding(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, [Problem|Problems]).
rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, []),
    gate_state(Profile, GateState),
    outstanding_answer(GateState, Profile, Result, Citations).

outstanding_answer(true, _, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_answer(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_answer(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_15),
    implements(eu_reg_2024_1774_art_28_1),
    duty_rows(Profile, DutyRows),
    maplist(row_state, DutyRows, States),
    memberd_t(absent, States, HasAbsent),
    memberd_t(unsure, States, HasUnsure),
    outstanding_step(HasAbsent, HasUnsure, DutyRows, Profile, Result, Citations).

outstanding_step(true, _, DutyRows, _, indeterminate([ProfileKey]), []) :-
    first_row_in_state(DutyRows, absent, _, ProfileKey).
outstanding_step(false, true, DutyRows, Profile, Referral, []) :-
    referral(Profile, DutyRows, Referral).
outstanding_step(false, false, DutyRows, _, Result, Citations) :-
    implements(eu_reg_2024_1774_art_3),
    findall(DutyAtom, member(row(DutyAtom, _, false), DutyRows), Failing),
    failing_answer(Failing, Result, Citations).

failing_answer([], none_outstanding, Citations) :-
    fixed_citations(Citations).
failing_answer([FirstDuty|OtherDuties], outstanding([FirstDuty|OtherDuties]), Citations) :-
    findall(Citation, (member(DutyAtom, [FirstDuty|OtherDuties]), duty(DutyAtom, _, Citation)), Citations).

decide_dora_rts_policies_and_risk_management(Profile, dora_rts_policies_and_risk_management_verdict(Status, Citations)) :-
    rts_policies_and_risk_management_duties_complete(Profile, Status, Citations).

dora_rts_policies_and_risk_management_status(Profile, Status) :-
    decide_dora_rts_policies_and_risk_management(Profile, dora_rts_policies_and_risk_management_verdict(Status, _Citations)).

dora_rts_policies_and_risk_management_decision_resolvable(Profile) :-
    decide_dora_rts_policies_and_risk_management(Profile, _Verdict).

dora_rts_policies_and_risk_management_checklist(Profile, [item(input_check, input_problems([Problem|Problems]), cite(eu_reg_2024_1774_art_3))]) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, [Problem|Problems]).
dora_rts_policies_and_risk_management_checklist(Profile, Items) :-
    dora_rts_policies_and_risk_management_input_problems(Profile, []),
    gate_state(Profile, GateState),
    gate_checklist(GateState, Profile, Items).

gate_checklist(true, _, [item(article_16_1_gate, simplified_framework_entity, cite(eu_reg_2022_2554_art_16_1))]) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_checklist(absent, _, [item(article_16_1_gate, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))]) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_checklist(false, Profile, [item(article_16_1_gate, met, cite(eu_reg_2022_2554_art_16_1))|DutyItems]) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_rows(Profile, DutyRows),
    maplist(row_item, DutyRows, DutyItems).

row_item(row(DutyAtom, ProfileKey, State), item(DutyAtom, Status, Citation)) :-
    duty(DutyAtom, ProfileKey, Citation),
    state_status(State, ProfileKey, Status).

state_status(true, _, met).
state_status(false, _, unmet(not_performed)).
state_status(absent, ProfileKey, unknown([ProfileKey])).
state_status(unsure, ProfileKey, needs_legal_review(ProfileKey)).

all_true_profile([attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    findall(attribute(ProfileKey, true), duty(_, ProfileKey, _), Attributes).

set_value([], _, _, []).
set_value([attribute(AttributeKey, Value)|Attributes], ProfileKey, NewValue, [attribute(AttributeKey, Written)|Rewritten]) :-
    if_(AttributeKey = ProfileKey, Written = NewValue, Written = Value),
    set_value(Attributes, ProfileKey, NewValue, Rewritten).

drop_key([], _, []).
drop_key([attribute(AttributeKey, Value)|Attributes], ProfileKey, Remaining) :-
    if_(AttributeKey = ProfileKey, Remaining = Rewritten, Remaining = [attribute(AttributeKey, Value)|Rewritten]),
    drop_key(Attributes, ProfileKey, Rewritten).

test(gate_true_is_simplified_framework_entity) :-
    all_true_profile(Base),
    set_value(Base, financial_entity_is_article_16_1_entity, true, Profile),
    rts_policies_and_risk_management_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_policies_and_risk_management_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_policies_and_risk_management_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_asked_first) :-
    all_true_profile(Base),
    drop_key(Base, financial_entity_is_article_16_1_entity, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_true_wins_over_a_false_duty) :-
    rts_policies_and_risk_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(security_policies_ensure_security_of_networks, false)], simplified_framework_entity, _).
test(required_lists_all_twenty_seven_duties) :-
    rts_policies_and_risk_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(Duties), Citations),
    length(Duties, 27),
    Duties = [risk_profile_and_complexity_consideration|_],
    last(Duties, assessment_of_corrective_actions),
    fixed_citations(Citations).
test(all_true_is_complete_and_none_outstanding) :-
    all_true_profile(Profile),
    rts_policies_and_risk_management_duties_complete(Profile, complete, _),
    rts_policies_and_risk_management_duties_outstanding(Profile, none_outstanding, _).
test(a_false_duty_decides_before_an_absent_key) :-
    all_true_profile(Base),
    set_value(Base, security_policies_ensure_security_of_networks, false, Failed),
    drop_key(Failed, size_risk_profile_and_complexity_taken_into_account, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, incomplete, Citations),
    fixed_citations(Citations),
    rts_policies_and_risk_management_duties_outstanding(Profile, indeterminate([size_risk_profile_and_complexity_taken_into_account]), []).
test(absent_is_named_before_unsure) :-
    all_true_profile(Base),
    set_value(Base, size_risk_profile_and_complexity_taken_into_account, unsure, Unsure),
    drop_key(Unsure, risk_treatment_procedure_ensures_assessment_of_corrective_actions, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions]), []).
test(unsure_is_referred_with_its_citation_and_pairs) :-
    all_true_profile(Base),
    set_value(Base, security_policies_specify_consequences_of_staff_non_compliance, unsure, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, needs_legal_review(open_textured(security_policies_specify_consequences_of_staff_non_compliance, cite(eu_reg_2024_1774_art_2_2_e)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 28),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(outstanding_lists_failing_duties_in_order) :-
    all_true_profile(Base),
    set_value(Base, risk_treatment_procedure_ensures_assessment_of_corrective_actions, false, First),
    set_value(First, security_policies_ensure_security_of_networks, false, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, outstanding([network_security, assessment_of_corrective_actions]), Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_2_1_a), cite(eu_reg_2024_1774_art_3_c_run2)]).
test(unknown_key_is_an_input_problem) :-
    rts_policies_and_risk_management_duties_required([attribute(foo, 1)], input_problems([unknown_key(foo)]), []).
test(unsure_gate_is_wrong_type) :-
    rts_policies_and_risk_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, unsure)], input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(each_query_answers_once) :-
    all_true_profile(Base),
    set_value(Base, security_policies_ensure_security_of_networks, false, Profile),
    findall(Result - Citations, rts_policies_and_risk_management_duties_complete(Profile, Result, Citations), CompleteAnswers),
    length(CompleteAnswers, 1),
    findall(Result - Citations, rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations), OutstandingAnswers),
    length(OutstandingAnswers, 1),
    findall(Result - Citations, rts_policies_and_risk_management_duties_required(Profile, Result, Citations), RequiredAnswers),
    length(RequiredAnswers, 1).
test(checklist_has_gate_and_duty_rows) :-
    all_true_profile(Profile),
    dora_rts_policies_and_risk_management_checklist(Profile, Items),
    length(Items, 28),
    Items = [item(article_16_1_gate, met, cite(eu_reg_2022_2554_art_16_1))|_].
test(verdict_projects_status) :-
    all_true_profile(Profile),
    dora_rts_policies_and_risk_management_status(Profile, complete).

test(all_true_is_not_incomplete, fail) :-
    all_true_profile(Profile),
    rts_policies_and_risk_management_duties_complete(Profile, incomplete, _).
test(outstanding_is_not_none_with_a_failure, fail) :-
    all_true_profile(Base),
    set_value(Base, security_policies_ensure_security_of_networks, false, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, none_outstanding, _).
