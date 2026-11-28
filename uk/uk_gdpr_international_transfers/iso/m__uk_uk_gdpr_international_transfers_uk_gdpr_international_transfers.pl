% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_appropriate_safeguards/3, uk_transfer_condition/3, uk_transfer_permitted/3, uk_approval_regulations_power/3, decide_uk_gdpr_international_transfers/2, uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_checklist/2, uk_gdpr_international_transfers_decision_resolvable/1, uk_gdpr_international_transfers_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [max_list/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

uk_gdpr_international_transfers_status_values([transfer_permitted, transfer_not_permitted]).

safeguard_point(public_body_instrument, provided, cite(uk_gdpr_art_46_2_a)).
safeguard_point(binding_corporate_rules, provided, cite(uk_gdpr_art_46_2_b)).
safeguard_point(secretary_of_state_standard_clauses, provided, cite(uk_gdpr_art_46_2_c)).
safeguard_point(commission_standard_clauses, document_status, cite(uk_gdpr_art_46_2_d)).
safeguard_point(code_of_conduct_with_commitments, provided, cite(uk_gdpr_art_46_2_e)).
safeguard_point(certification_with_commitments, provided, cite(uk_gdpr_art_46_2_f)).
safeguard_point(authorised_contractual_clauses, provided, cite(uk_gdpr_art_46_3_a)).
safeguard_point(authorised_administrative_arrangement, provided, cite(uk_gdpr_art_46_3_b)).
safeguard_point(article_47a_4_regulations, provided, cite(uk_gdpr_art_46_1a_a_i)).
safeguard_point(no_safeguards, not_provided, cite(uk_gdpr_art_46_1a_a_i)).

document_status_effect(in_force_at_transfer, provided, cite(uk_dpa_2018_s_119a_3_a)).
document_status_effect(not_in_force_at_transfer, not_provided, cite(uk_dpa_2018_s_119a_2)).
document_status_effect(treated_as_not_issued, not_provided, cite(uk_dpa_2018_s_119a_6)).

referral_citation(controller_or_processor_considers_test_met, cite(uk_gdpr_art_46_1a_a_ii)).
referral_citation(public_body_parties_consider_test_met, cite(uk_gdpr_art_46_1a_b_ii)).
referral_citation(transfer_complies_with_other_provisions, cite(uk_gdpr_art_44a_1_b)).
referral_citation(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)).

deferred_provision(cite(uk_gdpr_art_45a_3), secretary_of_state_discretion_and_procedure).
deferred_provision(cite(uk_gdpr_art_45a_4_d), secretary_of_state_discretion_and_procedure).
deferred_provision(cite(uk_gdpr_art_45a_5), secretary_of_state_discretion_and_procedure).
deferred_provision(cite(uk_gdpr_art_45c_1), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_45c_2), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_45c_3), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_45c_4), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_45c_4_a), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_45c_4_b), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_45c_5), secretary_of_state_monitoring_and_lists).
deferred_provision(cite(uk_gdpr_art_46_1), omitted_paragraph).
deferred_provision(cite(uk_dpa_2018_s_17a), omitted_sections).
deferred_provision(cite(uk_dpa_2018_s_17b), omitted_sections).
deferred_provision(cite(uk_dpa_2018_s_17c), omitted_sections).
deferred_provision(cite(uk_data_use_and_access_act_2025_s_85_1), amending_provisions).
deferred_provision(cite(uk_data_use_and_access_act_2025_schedule_7_paragraph_1), amending_provisions).
deferred_provision(cite(uk_data_use_and_access_act_2025_schedule_7_paragraph_2_1), amending_provisions).
deferred_provision(cite(uk_data_use_and_access_act_2025_schedule_7_paragraph_3), amending_provisions).
deferred_provision(cite(uk_data_use_and_access_act_2025_schedule_7_paragraph_6_1), amending_provisions).
deferred_provision(cite(uk_data_use_and_access_act_2025_schedule_7_paragraph_6_2), amending_provisions).
deferred_provision(cite(uk_statutory_instrument_2026_82_regulation_2), commencement).
deferred_provision(cite(uk_statutory_instrument_2026_82_regulation_2_m), commencement).
deferred_provision(cite(uk_statutory_instrument_2026_82_regulation_2_z9), commencement).
deferred_provision(cite(uk_statutory_instrument_2026_82_regulation_2_z11), commencement).

query_own_keys(appropriate_safeguards, [safeguard_mechanism, commission_clauses_document_status, controller_or_processor_considers_test_met, public_body_parties_consider_test_met]).
query_own_keys(transfer_condition, [transfer_approved_by_regulations_in_force, safeguard_mechanism, commission_clauses_document_status, controller_or_processor_considers_test_met, public_body_parties_consider_test_met, derogation_for_specific_situation_relied_on, transfer_breaches_article_49a_restriction]).
query_own_keys(transfer_permitted, [transfer_approved_by_regulations_in_force, safeguard_mechanism, commission_clauses_document_status, controller_or_processor_considers_test_met, public_body_parties_consider_test_met, derogation_for_specific_situation_relied_on, transfer_breaches_article_49a_restriction, transfer_complies_with_other_provisions]).
query_own_keys(approval_regulations_power, [secretary_of_state_considers_test_met]).

key_domain(transfer_approved_by_regulations_in_force, [true, false]).
key_domain(safeguard_mechanism, Values) :-
    findall(Mechanism, safeguard_point(Mechanism, _, _), Values).
key_domain(commission_clauses_document_status, Values) :-
    findall(DocumentStatus, document_status_effect(DocumentStatus, _, _), Values).
key_domain(controller_or_processor_considers_test_met, [true, false]).
key_domain(public_body_parties_consider_test_met, [true, false]).
key_domain(derogation_for_specific_situation_relied_on, [true, false]).
key_domain(transfer_breaches_article_49a_restriction, [true, false]).
key_domain(transfer_complies_with_other_provisions, [true, false]).
key_domain(secretary_of_state_considers_test_met, [true, false]).

result_citations(appropriate_safeguards, subject_to_appropriate_safeguards, Citations) :-
    safeguards_citations(Citations).
result_citations(appropriate_safeguards, not_subject_to_appropriate_safeguards, Citations) :-
    safeguards_citations(Citations).
result_citations(transfer_condition, condition_met_by_approval_regulations, [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_a), cite(uk_gdpr_art_45a_1), cite(uk_gdpr_art_45a_1_a), cite(uk_gdpr_art_45a_1_b), cite(uk_gdpr_art_45a_4), cite(uk_gdpr_art_45a_4_a), cite(uk_gdpr_art_45a_4_b), cite(uk_gdpr_art_45a_4_c), cite(uk_gdpr_art_45a_4_c_i), cite(uk_gdpr_art_45a_4_c_ii), cite(uk_gdpr_art_45a_4_c_iii), cite(uk_gdpr_art_45a_4_c_iv), cite(uk_gdpr_art_45a_4_c_v), cite(uk_gdpr_art_45a_4_c_vi)]).
result_citations(transfer_condition, condition_met_by_appropriate_safeguards, [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_b), cite(uk_gdpr_art_44a_3)]).
result_citations(transfer_condition, condition_met_by_derogation, [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_c), cite(uk_gdpr_art_44a_3)]).
result_citations(transfer_condition, condition_not_met, [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_a), cite(uk_gdpr_art_44a_2_b), cite(uk_gdpr_art_44a_2_c), cite(uk_gdpr_art_44a_3)]).
result_citations(transfer_permitted, transfer_permitted, Citations) :-
    permission_citations(Citations).
result_citations(transfer_permitted, transfer_not_permitted, Citations) :-
    permission_citations(Citations).
result_citations(approval_regulations_power, approval_regulations_may_be_made, [cite(uk_gdpr_art_45a_1), cite(uk_gdpr_art_45a_1_a), cite(uk_gdpr_art_45a_1_b)|TestCitations]) :-
    approval_test_citations(TestCitations).
result_citations(approval_regulations_power, approval_regulations_may_not_be_made, Citations) :-
    approval_test_citations(Citations).

safeguards_citations([cite(uk_gdpr_art_46_1a), cite(uk_gdpr_art_46_1a_a), cite(uk_gdpr_art_46_1a_a_i), cite(uk_gdpr_art_46_1a_a_ii), cite(uk_gdpr_art_46_1a_b), cite(uk_gdpr_art_46_1a_b_i), cite(uk_gdpr_art_46_1a_b_ii), cite(uk_gdpr_art_46_2), cite(uk_gdpr_art_46_2_a), cite(uk_gdpr_art_46_2_b), cite(uk_gdpr_art_46_2_c), cite(uk_gdpr_art_46_2_d), cite(uk_gdpr_art_46_2_e), cite(uk_gdpr_art_46_2_f), cite(uk_gdpr_art_46_3), cite(uk_gdpr_art_46_3_a), cite(uk_gdpr_art_46_3_b), cite(uk_gdpr_art_46_6), cite(uk_gdpr_art_46_6_a), cite(uk_gdpr_art_46_6_b), cite(uk_gdpr_art_46_6_c), cite(uk_gdpr_art_46_7), cite(uk_gdpr_art_46_8), cite(uk_gdpr_art_46_8_a), cite(uk_gdpr_art_46_8_b), cite(uk_dpa_2018_s_119a_1), cite(uk_dpa_2018_s_119a_2), cite(uk_dpa_2018_s_119a_3), cite(uk_dpa_2018_s_119a_3_a), cite(uk_dpa_2018_s_119a_6), cite(uk_dpa_2018_s_119a_7), cite(uk_dpa_2018_s_119a_7_a)]).

permission_citations([cite(uk_gdpr_art_44a_1), cite(uk_gdpr_art_44a_1_a), cite(uk_gdpr_art_44a_1_b)]).

approval_test_citations([cite(uk_gdpr_art_45a_2), cite(uk_gdpr_art_45b_1), cite(uk_gdpr_art_45b_1_a), cite(uk_gdpr_art_45b_1_b), cite(uk_gdpr_art_45b_1_c), cite(uk_gdpr_art_45b_2), cite(uk_gdpr_art_45b_2_a), cite(uk_gdpr_art_45b_2_b), cite(uk_gdpr_art_45b_2_c), cite(uk_gdpr_art_45b_2_d), cite(uk_gdpr_art_45b_2_e), cite(uk_gdpr_art_45b_2_f), cite(uk_gdpr_art_45b_3), cite(uk_gdpr_art_45b_3_a), cite(uk_gdpr_art_45b_3_b), cite(uk_gdpr_art_45b_3_c), cite(uk_gdpr_art_45b_4), cite(uk_gdpr_art_45b_4_a), cite(uk_gdpr_art_45b_4_b)]).

uk_appropriate_safeguards(Profile, Result, Citations) :-
    implements(uk_gdpr_art_46_1a),
    query_answer(appropriate_safeguards, Profile, Result, Citations).

uk_transfer_condition(Profile, Result, Citations) :-
    implements(uk_gdpr_art_44a_2),
    query_answer(transfer_condition, Profile, Result, Citations).

uk_transfer_permitted(Profile, Result, Citations) :-
    implements(uk_gdpr_art_44a_1),
    query_answer(transfer_permitted, Profile, Result, Citations).

uk_approval_regulations_power(Profile, Result, Citations) :-
    implements(uk_gdpr_art_45a_2),
    query_answer(approval_regulations_power, Profile, Result, Citations).

query_decision(appropriate_safeguards, Assignment, Atom) :-
    safeguards_atom(Assignment, Atom).
query_decision(transfer_condition, Assignment, Atom) :-
    condition_atom(Assignment, Atom).
query_decision(transfer_permitted, Assignment, Atom) :-
    permitted_atom(Assignment, Atom).
query_decision(approval_regulations_power, Assignment, Atom) :-
    power_atom(Assignment, Atom).

assigned(Key, Assignment, Value) :-
    member(Key - Value, Assignment).

safeguards_provided(Assignment, Provided) :-
    implements(uk_gdpr_art_46_1a_a_i),
    assigned(safeguard_mechanism, Assignment, Mechanism),
    safeguard_point(Mechanism, Kind, _Citation),
    provision_by_kind(Kind, Assignment, Provided).

provision_by_kind(provided, _, provided) :-
    implements(uk_gdpr_art_46_2).
provision_by_kind(not_provided, _, not_provided) :-
    implements(uk_gdpr_art_46_1a_a_i).
provision_by_kind(document_status, Assignment, Provided) :-
    implements(uk_gdpr_art_46_2_d),
    assigned(commission_clauses_document_status, Assignment, DocumentStatus),
    document_status_effect(DocumentStatus, Provided, _Citation).

case_a(Assignment, holds) :-
    implements(uk_gdpr_art_46_1a_a),
    safeguards_provided(Assignment, provided),
    assigned(controller_or_processor_considers_test_met, Assignment, true).
case_a(Assignment, fails) :-
    implements(uk_gdpr_art_46_1a_a),
    safeguards_provided(Assignment, provided),
    assigned(controller_or_processor_considers_test_met, Assignment, false).
case_a(Assignment, fails) :-
    implements(uk_gdpr_art_46_1a_a_i),
    safeguards_provided(Assignment, not_provided).

case_b(Assignment, holds) :-
    implements(uk_gdpr_art_46_1a_b),
    assigned(safeguard_mechanism, Assignment, public_body_instrument),
    assigned(public_body_parties_consider_test_met, Assignment, true).
case_b(Assignment, fails) :-
    implements(uk_gdpr_art_46_1a_b),
    assigned(safeguard_mechanism, Assignment, public_body_instrument),
    assigned(public_body_parties_consider_test_met, Assignment, false).
case_b(Assignment, fails) :-
    implements(uk_gdpr_art_46_1a_b_i),
    assigned(safeguard_mechanism, Assignment, Mechanism),
    dif(Mechanism, public_body_instrument).

safeguards_atom(Assignment, Atom) :-
    implements(uk_gdpr_art_46_1a),
    case_a(Assignment, CaseA),
    case_b(Assignment, CaseB),
    either_case(CaseA, CaseB, Atom).

either_case(holds, _, subject_to_appropriate_safeguards) :-
    implements(uk_gdpr_art_46_1a_a).
either_case(fails, holds, subject_to_appropriate_safeguards) :-
    implements(uk_gdpr_art_46_1a_b).
either_case(fails, fails, not_subject_to_appropriate_safeguards) :-
    implements(uk_gdpr_art_46_1a).

condition_atom(Assignment, Atom) :-
    implements(uk_gdpr_art_44a_2),
    assigned(transfer_approved_by_regulations_in_force, Assignment, Approved),
    condition_by_approval(Approved, Assignment, Atom).

condition_by_approval(true, _, condition_met_by_approval_regulations) :-
    implements(uk_gdpr_art_44a_2_a).
condition_by_approval(false, Assignment, Atom) :-
    implements(uk_gdpr_art_44a_2),
    assigned(transfer_breaches_article_49a_restriction, Assignment, Breach),
    condition_by_restriction(Breach, Assignment, Atom).

condition_by_restriction(true, _, condition_not_met) :-
    implements(uk_gdpr_art_44a_3).
condition_by_restriction(false, Assignment, Atom) :-
    implements(uk_gdpr_art_44a_2_b),
    safeguards_atom(Assignment, Safeguards),
    condition_by_safeguards(Safeguards, Assignment, Atom).

condition_by_safeguards(subject_to_appropriate_safeguards, _, condition_met_by_appropriate_safeguards) :-
    implements(uk_gdpr_art_44a_2_b).
condition_by_safeguards(not_subject_to_appropriate_safeguards, Assignment, Atom) :-
    implements(uk_gdpr_art_44a_2_c),
    assigned(derogation_for_specific_situation_relied_on, Assignment, Derogation),
    condition_by_derogation(Derogation, Atom).

condition_by_derogation(true, condition_met_by_derogation) :-
    implements(uk_gdpr_art_44a_2_c).
condition_by_derogation(false, condition_not_met) :-
    implements(uk_gdpr_art_44a_2).

permitted_atom(Assignment, Atom) :-
    implements(uk_gdpr_art_44a_1),
    condition_atom(Assignment, Condition),
    condition_outcome(Condition, Outcome),
    assigned(transfer_complies_with_other_provisions, Assignment, Complies),
    permission(Outcome, Complies, Atom).

condition_outcome(condition_met_by_approval_regulations, met).
condition_outcome(condition_met_by_appropriate_safeguards, met).
condition_outcome(condition_met_by_derogation, met).
condition_outcome(condition_not_met, not_met).

permission(met, true, transfer_permitted) :-
    implements(uk_gdpr_art_44a_1_b).
permission(met, false, transfer_not_permitted) :-
    implements(uk_gdpr_art_44a_1_b).
permission(not_met, _, transfer_not_permitted) :-
    implements(uk_gdpr_art_44a_1_a).

power_atom(Assignment, approval_regulations_may_be_made) :-
    implements(uk_gdpr_art_45a_2),
    assigned(secretary_of_state_considers_test_met, Assignment, true).
power_atom(Assignment, approval_regulations_may_not_be_made) :-
    implements(uk_gdpr_art_45a_2),
    assigned(secretary_of_state_considers_test_met, Assignment, false).

query_answer(Query, Profile, Result, Citations) :-
    uk_gdpr_international_transfers_input_problems(Profile, Problems),
    answer_for_problems(Problems, Query, Profile, Result, Citations).

answer_for_problems([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
answer_for_problems([], Query, Profile, Result, Citations) :-
    query_own_keys(Query, Keys),
    key_states(Keys, Profile, States),
    state_space(States, Space),
    findall(Atom, completion_atom(Query, Space, Atom), Atoms),
    sort(Atoms, Distinct),
    settled_answer(Distinct, Query, States, Space, Result, Citations).

completion_atom(Query, Space, Atom) :-
    completion(Space, Assignment),
    query_decision(Query, Assignment, Atom).

settled_answer([Atom], Query, _, _, Atom, Citations) :-
    result_citations(Query, Atom, Citations).
settled_answer([_, _|_], Query, States, Space, Result, []) :-
    findall(Key, absent_key_matters(Query, States, Space, Key), Mattering),
    missing_or_referral(Mattering, Query, States, Space, Result).

absent_key_matters(Query, States, Space, Key) :-
    member(key_state(Key, absent), States),
    key_matters_t(Query, Space, Key, true).

missing_or_referral([Key|Keys], Query, _, Space, indeterminate([First])) :-
    first_unblocked([Key|Keys], [Key|Keys], Query, Space, First).
missing_or_referral([], Query, States, Space, needs_legal_review(open_textured(Judgement, Citation), [inputs_relied_on(Pairs)])) :-
    first_mattering_unsure(States, Query, Space, Judgement),
    referral_citation(Judgement, Citation),
    state_pairs(States, Pairs).

first_unblocked([Key|Keys], Mattering, Query, Space, First) :-
    blocked_t(Query, Space, Key, Mattering, Blocked),
    take_unblocked(Blocked, Key, Keys, Mattering, Query, Space, First).
first_unblocked([], [First|_], _, _, First).

take_unblocked(false, Key, _, _, _, _, Key).
take_unblocked(true, _, Keys, Mattering, Query, Space, First) :-
    first_unblocked(Keys, Mattering, Query, Space, First).

blocked_t(Query, Space, Key, Mattering, Truth) :-
    findall(BehindTruth, behind_other_t(Query, Space, Key, Mattering, BehindTruth), BehindTruths),
    memberd_t(true, BehindTruths, Truth).

behind_other_t(Query, Space, Key, Mattering, Truth) :-
    member(Other, Mattering),
    dif(Other, Key),
    behind_t(Query, Space, Key, Other, Truth).

behind_t(Query, Space, Key, Other, Truth) :-
    member(Other - OtherValues, Space),
    member(Key - KeyValues, Space),
    findall(KeyTruth, matters_with_fixed_t(Query, Space, Other, OtherValues, Key, KeyTruth), KeyTruths),
    some_but_not_all_t(KeyTruths, SomeButNotAll),
    behind_second(SomeButNotAll, Query, Space, Key, Other, KeyValues, Truth).

behind_second(false, _, _, _, _, _, false).
behind_second(true, Query, Space, Key, Other, KeyValues, Truth) :-
    findall(OtherTruth, matters_with_fixed_t(Query, Space, Key, KeyValues, Other, OtherTruth), OtherTruths),
    memberd_t(false, OtherTruths, AnyFalse),
    negation(AnyFalse, Truth).

matters_with_fixed_t(Query, Space, FixedKey, FixedValues, Key, Truth) :-
    member(FixedValue, FixedValues),
    fix_space(Space, FixedKey, FixedValue, FixedSpace),
    key_matters_t(Query, FixedSpace, Key, Truth).

first_mattering_unsure([key_state(Key, State)|States], Query, Space, First) :-
    unsure_mattering_t(State, Query, Space, Key, Matters),
    take_unsure(Matters, Key, States, Query, Space, First).

unsure_mattering_t(unsure, Query, Space, Key, Truth) :-
    key_matters_t(Query, Space, Key, Truth).
unsure_mattering_t(absent, _, _, _, false).
unsure_mattering_t(given(_), _, _, _, false).

take_unsure(true, Key, _, _, _, Key).
take_unsure(false, _, States, Query, Space, First) :-
    first_mattering_unsure(States, Query, Space, First).

key_matters_t(Query, Space, Key, Truth) :-
    select(Key - KeyValues, Space, OtherSpace),
    findall(Count, variation_count(Query, Key, KeyValues, OtherSpace, Count), Counts),
    max_list(Counts, Largest),
    count_truth(Largest, Truth).

variation_count(Query, Key, KeyValues, OtherSpace, Count) :-
    completion(OtherSpace, Others),
    findall(Atom, keyed_atom(Query, Key, KeyValues, Others, Atom), Atoms),
    sort(Atoms, Distinct),
    length(Distinct, Count).

keyed_atom(Query, Key, KeyValues, Others, Atom) :-
    member(Value, KeyValues),
    query_decision(Query, [Key - Value|Others], Atom).

count_truth(Largest, true) :-
    Largest > 1.
count_truth(Largest, false) :-
    Largest =< 1.

key_states([], _, []).
key_states([Key|Keys], Profile, [key_state(Key, State)|States]) :-
    key_state(Profile, Key, State),
    key_states(Keys, Profile, States).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    value_state(Value, State).

value_state(unsure, unsure).
value_state(Value, given(Value)) :-
    dif(Value, unsure).

state_space([], []).
state_space([key_state(Key, State)|States], [Key - Values|Space]) :-
    state_values(State, Key, Values),
    state_space(States, Space).

state_values(absent, Key, Values) :-
    key_domain(Key, Values).
state_values(unsure, _, [true, false]).
state_values(given(Value), _, [Value]).

completion([], []).
completion([Key - Values|Space], [Key - Value|Assignment]) :-
    member(Value, Values),
    completion(Space, Assignment).

fix_space([], _, _, []).
fix_space([SpaceKey - Values|Space], Key, Value, [SpaceKey - Fixed|FixedSpace]) :-
    key_fix(SpaceKey, Key, Value, Values, Fixed),
    fix_space(Space, Key, Value, FixedSpace).

key_fix(SpaceKey, Key, Value, _, [Value]) :-
    SpaceKey == Key.
key_fix(SpaceKey, Key, _, Values, Values) :-
    dif(SpaceKey, Key).

state_pairs([], []).
state_pairs([key_state(_, absent)|States], Pairs) :-
    state_pairs(States, Pairs).
state_pairs([key_state(Key, unsure)|States], [Key - unsure|Pairs]) :-
    state_pairs(States, Pairs).
state_pairs([key_state(Key, given(Value))|States], [Key - Value|Pairs]) :-
    state_pairs(States, Pairs).

some_but_not_all_t(Truths, Truth) :-
    memberd_t(true, Truths, HasTrue),
    memberd_t(false, Truths, HasFalse),
    both_true(HasTrue, HasFalse, Truth).

both_true(true, Truth, Truth).
both_true(false, _, false).

negation(true, false).
negation(false, true).

decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(Status, Citations)) :-
    uk_transfer_permitted(Profile, Status, Citations).

uk_gdpr_international_transfers_status(Profile, Status) :-
    decide_uk_gdpr_international_transfers(Profile, uk_gdpr_international_transfers_verdict(Status, _Citations)).

uk_gdpr_international_transfers_checklist(Profile, [item(appropriate_safeguards, SafeguardsResult, SafeguardsCitations), item(transfer_condition, ConditionResult, ConditionCitations), item(transfer_permitted, PermittedResult, PermittedCitations), item(approval_regulations_power, PowerResult, PowerCitations)]) :-
    uk_appropriate_safeguards(Profile, SafeguardsResult, SafeguardsCitations),
    uk_transfer_condition(Profile, ConditionResult, ConditionCitations),
    uk_transfer_permitted(Profile, PermittedResult, PermittedCitations),
    uk_approval_regulations_power(Profile, PowerResult, PowerCitations).

uk_gdpr_international_transfers_decision_resolvable(Profile) :-
    decide_uk_gdpr_international_transfers(Profile, _Verdict).

test(no_safeguards_is_not_subject) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, no_safeguards)], not_subject_to_appropriate_safeguards, Citations),
    member(cite(uk_gdpr_art_46_1a), Citations).
test(binding_corporate_rules_with_view_is_subject) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, true)], subject_to_appropriate_safeguards, _).
test(empty_profile_names_safeguard_mechanism) :-
    uk_appropriate_safeguards([], indeterminate([safeguard_mechanism]), []).
test(unsure_view_goes_to_a_lawyer) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, unsure)], needs_legal_review(open_textured(controller_or_processor_considers_test_met, cite(uk_gdpr_art_46_1a_a_ii)), [inputs_relied_on([safeguard_mechanism - binding_corporate_rules, controller_or_processor_considers_test_met - unsure])]), []).
test(document_treated_as_not_issued_gives_no_safeguards) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, commission_standard_clauses), attribute(commission_clauses_document_status, treated_as_not_issued)], not_subject_to_appropriate_safeguards, _).
test(public_body_parties_open_case_b) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, public_body_instrument), attribute(controller_or_processor_considers_test_met, false), attribute(public_body_parties_consider_test_met, true)], subject_to_appropriate_safeguards, _).
test(approval_meets_the_condition) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, true)], condition_met_by_approval_regulations, _).
test(restriction_defeats_safeguards_and_derogation) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, false), attribute(transfer_breaches_article_49a_restriction, true)], condition_not_met, _).
test(safeguards_meet_the_condition) :-
    uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, false), attribute(safeguard_mechanism, binding_corporate_rules), attribute(controller_or_processor_considers_test_met, true), attribute(transfer_breaches_article_49a_restriction, false)], condition_met_by_appropriate_safeguards, _).
test(condition_names_approval_first) :-
    uk_transfer_condition([], indeterminate([transfer_approved_by_regulations_in_force]), []).
test(non_compliance_settles_not_permitted) :-
    uk_transfer_permitted([attribute(transfer_complies_with_other_provisions, false)], transfer_not_permitted, _).
test(approved_and_compliant_is_permitted) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, true)], transfer_permitted, _).
test(power_when_test_considered_met) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, true)], approval_regulations_may_be_made, _).
test(power_absent_is_indeterminate) :-
    uk_approval_regulations_power([], indeterminate([secretary_of_state_considers_test_met]), []).
test(power_unsure_is_referred) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, unsure)], needs_legal_review(open_textured(secretary_of_state_considers_test_met, cite(uk_gdpr_art_45a_2)), [inputs_relied_on([secretary_of_state_considers_test_met - unsure])]), []).
test(unknown_key_is_an_input_problem) :-
    uk_transfer_permitted([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(exactly_one_solution) :-
    findall(Result - Citations, uk_transfer_condition([attribute(transfer_approved_by_regulations_in_force, true)], Result, Citations), Answers),
    length(Answers, 1).
test(every_deferred_provision_is_recorded_once) :-
    findall(Citation, deferred_provision(Citation, _), Citations),
    length(Citations, 24),
    sort(Citations, Distinct),
    length(Distinct, 24).

test(no_safeguards_is_not_subject_to_safeguards, fail) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, no_safeguards)], subject_to_appropriate_safeguards, _).
test(approved_and_compliant_is_not_refused, fail) :-
    uk_transfer_permitted([attribute(transfer_approved_by_regulations_in_force, true), attribute(transfer_complies_with_other_provisions, true)], transfer_not_permitted, _).
test(a_deferred_provision_is_never_an_answer_citation, fail) :-
    deferred_provision(Citation, _),
    result_citations(_, _, Citations),
    member(Citation, Citations).
