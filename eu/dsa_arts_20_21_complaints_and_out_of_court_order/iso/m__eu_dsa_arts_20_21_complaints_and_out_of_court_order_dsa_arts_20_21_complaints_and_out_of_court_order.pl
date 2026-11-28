% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [decide_dsa_arts_20_21_complaints_and_out_of_court_order/2, dsa_arts_20_21_complaints_and_out_of_court_order_status/2, dsa_arts_20_21_complaints_and_out_of_court_order_checklist/2, dsa_arts_20_21_complaints_and_out_of_court_order_decision_resolvable/1, dsa_arts_20_21_complaints_and_out_of_court_order_status_values/1, section_3_application_status/4, art_20_1_complaint_access_status/4, art_20_4_complaint_handling_status/4, art_20_5_6_complaint_decision_status/4, art_21_1_out_of_court_information_status/4, art_21_2_out_of_court_engagement_status/4, art_21_5_out_of_court_fees_status/4, section_3_applies/0, section_3_not_applicable/0, art_20_1_complaint_access_compliant/0, art_20_1_complaint_access_not_compliant/0, art_20_1_complaint_access_not_required/0, art_20_4_complaint_handling_compliant/0, art_20_4_complaint_handling_not_compliant/0, art_20_4_complaint_handling_not_required/0, art_20_5_6_complaint_decision_compliant/0, art_20_5_6_complaint_decision_not_compliant/0, art_20_5_6_complaint_decision_not_required/0, art_21_1_out_of_court_information_compliant/0, art_21_1_out_of_court_information_not_compliant/0, art_21_1_out_of_court_information_not_required/0, art_21_2_engagement_compliant/0, art_21_2_engagement_not_compliant/0, art_21_2_engagement_not_required/0, art_21_5_provider_bears_fees_and_reimburses_expenses/0, art_21_5_recipient_not_required_to_reimburse/0, art_21_5_reimbursement_exemption_not_available/0, art_21_5_fee_rule_not_applicable/0, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, outside_fact/2, attested/2, attestation/4, url/2, document/2, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_kernel, [dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_citations, [implements/1]).

section_3_applies.

section_3_not_applicable.

art_20_1_complaint_access_compliant.

art_20_1_complaint_access_not_compliant.

art_20_1_complaint_access_not_required.

art_20_4_complaint_handling_compliant.

art_20_4_complaint_handling_not_compliant.

art_20_4_complaint_handling_not_required.

art_20_5_6_complaint_decision_compliant.

art_20_5_6_complaint_decision_not_compliant.

art_20_5_6_complaint_decision_not_required.

art_21_1_out_of_court_information_compliant.

art_21_1_out_of_court_information_not_compliant.

art_21_1_out_of_court_information_not_required.

art_21_2_engagement_compliant.

art_21_2_engagement_not_compliant.

art_21_2_engagement_not_required.

art_21_5_provider_bears_fees_and_reimburses_expenses.

art_21_5_recipient_not_required_to_reimburse.

art_21_5_reimbursement_exemption_not_available.

art_21_5_fee_rule_not_applicable.

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    compound(Reason),
    clausal_is_list(Context).

open_textured(JudgementKey, Citation) :-
    atom(JudgementKey),
    compound(Citation).

cross_reference_unresolved(Citation, Target) :-
    compound(Citation),
    compound(Target).

resolution(Target, Outcome) :-
    compound(Target),
    atom(Outcome).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

outside_fact(FactKey, Attested) :-
    atom(FactKey),
    compound(Attested).

attested(Truth, Attestation) :-
    atom(Truth),
    compound(Attestation).

attestation(Author, Moment, Reason, Evidence) :-
    ground(Author),
    ground(Moment),
    ground(Reason),
    ground(Evidence).

url(Address, RetrievedMoment) :-
    ground(Address),
    ground(RetrievedMoment).

document(UploadIdentifier, ContentHash) :-
    ground(UploadIdentifier),
    ground(ContentHash).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(KeyName) :-
    atom(KeyName).

duplicate_key(KeyName) :-
    atom(KeyName).

question_citations(section_3_application, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
question_citations(complaint_access, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_20_2), cite(eu_reg_2022_2065_art_20_3)]).
question_citations(complaint_handling, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_4)]).
question_citations(complaint_decision, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_5), cite(eu_reg_2022_2065_art_20_6)]).
question_citations(out_of_court_information, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_21_1)]).
question_citations(out_of_court_engagement, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_21_1), cite(eu_reg_2022_2065_art_21_2)]).
question_citations(out_of_court_fees, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_21_1), cite(eu_reg_2022_2065_art_21_5)]).

question_rows([section_3_application, complaint_access, complaint_handling, complaint_decision, out_of_court_information, out_of_court_engagement, out_of_court_fees]).

result_question(section_3_applies, section_3_application).
result_question(section_3_not_applicable, section_3_application).
result_question(art_20_1_complaint_access_compliant, complaint_access).
result_question(art_20_1_complaint_access_not_compliant, complaint_access).
result_question(art_20_1_complaint_access_not_required, complaint_access).
result_question(art_20_4_complaint_handling_compliant, complaint_handling).
result_question(art_20_4_complaint_handling_not_compliant, complaint_handling).
result_question(art_20_4_complaint_handling_not_required, complaint_handling).
result_question(art_20_5_6_complaint_decision_compliant, complaint_decision).
result_question(art_20_5_6_complaint_decision_not_compliant, complaint_decision).
result_question(art_20_5_6_complaint_decision_not_required, complaint_decision).
result_question(art_21_1_out_of_court_information_compliant, out_of_court_information).
result_question(art_21_1_out_of_court_information_not_compliant, out_of_court_information).
result_question(art_21_1_out_of_court_information_not_required, out_of_court_information).
result_question(art_21_2_engagement_compliant, out_of_court_engagement).
result_question(art_21_2_engagement_not_compliant, out_of_court_engagement).
result_question(art_21_2_engagement_not_required, out_of_court_engagement).
result_question(art_21_5_provider_bears_fees_and_reimburses_expenses, out_of_court_fees).
result_question(art_21_5_recipient_not_required_to_reimburse, out_of_court_fees).
result_question(art_21_5_reimbursement_exemption_not_available, out_of_court_fees).
result_question(art_21_5_fee_rule_not_applicable, out_of_court_fees).

result_citations(Result, Citations) :-
    result_question(Result, Question),
    question_citations(Question, Citations).

judgement_citation(complaint_system_effective, cite(eu_reg_2022_2065_art_20_1)).
judgement_citation(complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, cite(eu_reg_2022_2065_art_20_3)).
judgement_citation(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, cite(eu_reg_2022_2065_art_20_4)).
judgement_citation(complaint_contains_sufficient_grounds_for_reversal, cite(eu_reg_2022_2065_art_20_4)).
judgement_citation(decision_reversed_without_undue_delay, cite(eu_reg_2022_2065_art_20_4)).
judgement_citation(complainant_informed_of_reasoned_decision_without_undue_delay, cite(eu_reg_2022_2065_art_20_5)).
judgement_citation(complaint_decision_supervised_by_appropriately_qualified_staff, cite(eu_reg_2022_2065_art_20_6)).
judgement_citation(out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, cite(eu_reg_2022_2065_art_21_1)).
judgement_citation(provider_engaged_in_good_faith_with_out_of_court_body, cite(eu_reg_2022_2065_art_21_2)).

outside_fact_row(selected_out_of_court_body_certified, cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)).
outside_fact_row(designated_as_very_large_online_platform, cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)).

key_value(Profile, KeyName, Value) :-
    profile_has(Profile, KeyName),
    profile_get(Profile, KeyName, Value).
key_value(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).

outside_fact_state(Profile, FactKey, State) :-
    key_value(Profile, FactKey, Value),
    attested_truth(Value, State).

attested_truth(absent, absent).
attested_truth(attested(Truth, _Attestation), Truth).

first_absent([], none).
first_absent([KeyName - absent|_], key(KeyName)).
first_absent([_ - Value|Remaining], Result) :-
    dif(Value, absent),
    first_absent(Remaining, Result).

first_unsure([], none).
first_unsure([KeyName - unsure|_], key(KeyName)).
first_unsure([_ - Value|Remaining], Result) :-
    dif(Value, unsure),
    first_unsure(Remaining, Result).

present_pairs([], []).
present_pairs([_ - absent|Remaining], Pairs) :-
    present_pairs(Remaining, Pairs).
present_pairs([KeyName - Value|Remaining], [KeyName - Value|Pairs]) :-
    dif(Value, absent),
    present_pairs(Remaining, Pairs).

conjunction_state(KeyValues, State) :-
    pairs_values(KeyValues, Values),
    memberd_t(false, Values, HasFalse),
    conjunction_after_false(HasFalse, KeyValues, State).

conjunction_after_false(true, _, fail).
conjunction_after_false(false, KeyValues, State) :-
    first_absent(KeyValues, Absent),
    conjunction_after_absent(Absent, KeyValues, State).

conjunction_after_absent(key(MissingKey), _, missing(MissingKey)).
conjunction_after_absent(none, KeyValues, State) :-
    first_unsure(KeyValues, Unsure),
    conjunction_after_unsure(Unsure, State).

conjunction_after_unsure(key(UnsureKey), unsure(UnsureKey)).
conjunction_after_unsure(none, met).

disjunction_state(KeyValues, State) :-
    pairs_values(KeyValues, Values),
    memberd_t(true, Values, HasTrue),
    disjunction_after_true(HasTrue, KeyValues, State).

disjunction_after_true(true, _, holds).
disjunction_after_true(false, KeyValues, State) :-
    first_absent(KeyValues, Absent),
    disjunction_after_absent(Absent, State).

disjunction_after_absent(key(MissingKey), missing(MissingKey)).
disjunction_after_absent(none, lacks).

cross_reference_review(FactKey, JudgementPairs, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)])) :-
    outside_fact_row(FactKey, Citation, Target),
    append(JudgementPairs, [FactKey - absent], Pairs).

open_textured_review(JudgementKey, Pairs, needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)])) :-
    judgement_citation(JudgementKey, Citation).

section_state(Profile, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    implements(eu_reg_2022_2065_art_3_i),
    key_value(Profile, provider_qualifies_as_micro_or_small_enterprise, MicroValue),
    key_value(Profile, provider_within_12_months_after_losing_micro_or_small_status, FormerValue),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    disjunction_state([provider_qualifies_as_micro_or_small_enterprise - MicroValue, provider_within_12_months_after_losing_micro_or_small_status - FormerValue], Exemption),
    section_outcome(Exemption, Designation, Section).

section_outcome(lacks, _, applies) :-
    implements(eu_reg_2022_2065_art_19_1).
section_outcome(holds, true, applies) :-
    implements(eu_reg_2022_2065_art_19_2).
section_outcome(holds, false, not_applicable) :-
    implements(eu_reg_2022_2065_art_19_1).
section_outcome(holds, absent, referral) :-
    implements(eu_reg_2022_2065_art_19_2).
section_outcome(missing(_), true, applies) :-
    implements(eu_reg_2022_2065_art_19_2).
section_outcome(missing(MissingKey), false, indeterminate([MissingKey])) :-
    implements(eu_reg_2022_2065_art_19_1).
section_outcome(missing(MissingKey), absent, indeterminate([MissingKey])) :-
    implements(eu_reg_2022_2065_art_19_1).

section_3_answer(applies, _, final(section_3_applies, [])) :-
    implements(eu_reg_2022_2065_art_19_2).
section_3_answer(not_applicable, DesignationValue, final(section_3_not_applicable, [outside_fact(designated_as_very_large_online_platform, DesignationValue)])) :-
    implements(eu_reg_2022_2065_art_19_1).
section_3_answer(indeterminate(MissingKeys), _, open(indeterminate(MissingKeys))).
section_3_answer(referral, _, open(Review)) :-
    implements(eu_reg_2022_2065_art_19_2),
    cross_reference_review(designated_as_very_large_online_platform, [], Review).

gated_duty_answer(fail, _, _, _, _, results(_, _, NotRequired), final(NotRequired, [])) :-
    implements(eu_reg_2022_2065_art_19_1).
gated_duty_answer(missing(MissingKey), Section, _, _, _, results(_, _, NotRequired), Answer) :-
    missing_gate_answer(Section, NotRequired, MissingKey, Answer).
gated_duty_answer(met, Section, Designation, Items, Pairs, Results, Answer) :-
    open_gate_duty_answer(Section, Designation, Items, Pairs, Results, Answer).

missing_gate_answer(not_applicable, NotRequired, _, final(NotRequired, [])) :-
    implements(eu_reg_2022_2065_art_19_1).
missing_gate_answer(applies, _, MissingKey, open(indeterminate([MissingKey]))).
missing_gate_answer(indeterminate(_), _, MissingKey, open(indeterminate([MissingKey]))).
missing_gate_answer(referral, _, MissingKey, open(indeterminate([MissingKey]))).

open_gate_duty_answer(not_applicable, _, _, _, results(_, _, NotRequired), final(NotRequired, [])) :-
    implements(eu_reg_2022_2065_art_19_1).
open_gate_duty_answer(applies, _, Items, Pairs, Results, Answer) :-
    implements(eu_reg_2022_2065_art_19_1),
    applicable_items_answer(Items, Pairs, Results, Answer).
open_gate_duty_answer(indeterminate(MissingKeys), Designation, Items, _, _, Answer) :-
    pending_of(Items, Pending),
    indeterminate_section_answer(Designation, Pending, MissingKeys, Answer).
open_gate_duty_answer(referral, _, Items, Pairs, _, Answer) :-
    pending_of(Items, Pending),
    designation_referral_answer(Pending, Pairs, Answer).

applicable_items_answer(fail, _, results(_, NotCompliant, _), final(NotCompliant, [])).
applicable_items_answer(met, _, results(Compliant, _, _), final(Compliant, [])).
applicable_items_answer(missing(MissingKey), _, _, open(indeterminate([MissingKey]))).
applicable_items_answer(unsure(UnsureKey), Pairs, _, open(Review)) :-
    open_textured_review(UnsureKey, Pairs, Review).

pending_of(missing(MissingKey), missing(MissingKey)).
pending_of(fail, none).
pending_of(met, none).
pending_of(unsure(_), none).

indeterminate_section_answer(false, _, MissingKeys, open(indeterminate(MissingKeys))).
indeterminate_section_answer(true, _, MissingKeys, open(indeterminate(MissingKeys))).
indeterminate_section_answer(absent, missing(MissingKey), _, open(indeterminate([MissingKey]))).
indeterminate_section_answer(absent, none, MissingKeys, open(indeterminate(MissingKeys))).

designation_referral_answer(missing(MissingKey), _, open(indeterminate([MissingKey]))).
designation_referral_answer(none, Pairs, open(Review)) :-
    cross_reference_review(designated_as_very_large_online_platform, Pairs, Review).

referral_with_certification_answer(missing(MissingKey), _, _, open(indeterminate([MissingKey]))).
referral_with_certification_answer(none, absent, Pairs, open(Review)) :-
    cross_reference_review(selected_out_of_court_body_certified, Pairs, Review).
referral_with_certification_answer(none, true, Pairs, open(Review)) :-
    cross_reference_review(designated_as_very_large_online_platform, Pairs, Review).

certified_gate(_, false, fail) :-
    implements(eu_reg_2022_2065_art_21_1).
certified_gate(GateState, true, GateState) :-
    implements(eu_reg_2022_2065_art_21_1).
certified_gate(GateState, absent, GateState) :-
    implements(eu_reg_2022_2065_art_21_1).

settled_state(fail).
settled_state(met).
settled_state(unsure(_)).

access_question_answer(Profile, Answer) :-
    implements(eu_reg_2022_2065_art_20_1),
    implements(eu_reg_2022_2065_art_3_b),
    implements(eu_reg_2022_2065_art_3_h),
    implements(eu_reg_2022_2065_art_3_u),
    key_value(Profile, person_concerned_is_recipient_or_notice_submitter, PersonValue),
    key_value(Profile, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, DecisionValue),
    key_value(Profile, complaint_lodged_within_six_months_after_person_informed, PeriodValue),
    key_value(Profile, complaint_can_be_lodged_electronically_and_free_of_charge, ElectronicValue),
    key_value(Profile, complaint_system_effective, EffectiveValue),
    key_value(Profile, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, EaseValue),
    conjunction_state([person_concerned_is_recipient_or_notice_submitter - PersonValue, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds - DecisionValue, complaint_lodged_within_six_months_after_person_informed - PeriodValue], GateState),
    access_items_state(ElectronicValue, EffectiveValue, EaseValue, ItemsState),
    section_state(Profile, Section),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    present_pairs([complaint_system_effective - EffectiveValue, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints - EaseValue], Pairs),
    gated_duty_answer(GateState, Section, Designation, ItemsState, Pairs, results(art_20_1_complaint_access_compliant, art_20_1_complaint_access_not_compliant, art_20_1_complaint_access_not_required), Answer).

access_items_state(ElectronicValue, EffectiveValue, EaseValue, ItemsState) :-
    implements(eu_reg_2022_2065_art_20_3),
    conjunction_state([complaint_can_be_lodged_electronically_and_free_of_charge - ElectronicValue, complaint_system_effective - EffectiveValue, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints - EaseValue], ItemsState).

handling_question_answer(Profile, Answer) :-
    implements(eu_reg_2022_2065_art_20_4),
    key_value(Profile, complaint_submitted_through_system, SubmittedValue),
    key_value(Profile, complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, MannerValue),
    key_value(Profile, complaint_contains_sufficient_grounds_for_reversal, GroundsValue),
    key_value(Profile, decision_reversed_without_undue_delay, ReversedValue),
    conjunction_state([complaint_submitted_through_system - SubmittedValue], GateState),
    handling_items_state(MannerValue, GroundsValue, ReversedValue, ItemsState),
    section_state(Profile, Section),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    reversal_pair_entries(GroundsValue, ReversedValue, ReversalPairEntries),
    present_pairs([complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary - MannerValue, complaint_contains_sufficient_grounds_for_reversal - GroundsValue|ReversalPairEntries], Pairs),
    gated_duty_answer(GateState, Section, Designation, ItemsState, Pairs, results(art_20_4_complaint_handling_compliant, art_20_4_complaint_handling_not_compliant, art_20_4_complaint_handling_not_required), Answer).

handling_items_state(MannerValue, GroundsValue, ReversedValue, ItemsState) :-
    implements(eu_reg_2022_2065_art_20_4),
    reversal_item(GroundsValue, ReversedValue, ReversalState),
    handling_items(MannerValue, ReversalState, CombinedState),
    grounds_needed(ReversedValue, GroundsValue, GroundsEntries),
    reversal_needed(GroundsValue, ReversedValue, ReversalEntries),
    append(GroundsEntries, ReversalEntries, LaterEntries),
    handling_resolved_state(CombinedState, [complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary - MannerValue|LaterEntries], ItemsState).

reversal_item(false, true, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(false, false, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(false, unsure, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(false, absent, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(true, true, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(true, false, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(true, unsure, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(true, absent, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(unsure, true, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(unsure, false, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(unsure, unsure, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(unsure, absent, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(absent, true, met) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(absent, false, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(absent, unsure, open) :-
    implements(eu_reg_2022_2065_art_20_4).
reversal_item(absent, absent, open) :-
    implements(eu_reg_2022_2065_art_20_4).

handling_items(false, met, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(false, fail, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(false, open, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(true, fail, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(unsure, fail, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(absent, fail, fail) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(true, met, met) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(true, open, open) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(unsure, met, open) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(unsure, open, open) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(absent, met, open) :-
    implements(eu_reg_2022_2065_art_20_4).
handling_items(absent, open, open) :-
    implements(eu_reg_2022_2065_art_20_4).

grounds_needed(true, _, []).
grounds_needed(ReversedValue, GroundsValue, [complaint_contains_sufficient_grounds_for_reversal - GroundsValue]) :-
    dif(ReversedValue, true).

reversal_needed(GroundsValue, ReversedValue, Entries) :-
    memberd_t(GroundsValue, [true, unsure], Needed),
    reversal_entries(Needed, ReversedValue, Entries).

reversal_entries(true, ReversedValue, [decision_reversed_without_undue_delay - ReversedValue]).
reversal_entries(false, _, []).

reversal_pair_entries(false, _, []).
reversal_pair_entries(GroundsValue, ReversedValue, [decision_reversed_without_undue_delay - ReversedValue]) :-
    dif(GroundsValue, false).

handling_resolved_state(fail, _, fail).
handling_resolved_state(met, _, met).
handling_resolved_state(open, Needed, State) :-
    first_absent(Needed, Absent),
    open_after_absent(Absent, Needed, State).

open_after_absent(key(MissingKey), _, missing(MissingKey)).
open_after_absent(none, Needed, unsure(UnsureKey)) :-
    first_unsure(Needed, key(UnsureKey)).

decision_question_answer(Profile, Answer) :-
    implements(eu_reg_2022_2065_art_20_5),
    key_value(Profile, complaint_submitted_through_system, SubmittedValue),
    key_value(Profile, complainant_informed_of_reasoned_decision_without_undue_delay, ReasonedValue),
    key_value(Profile, complainant_informed_of_out_of_court_settlement_and_other_redress, RedressValue),
    key_value(Profile, complaint_decision_supervised_by_appropriately_qualified_staff, StaffValue),
    key_value(Profile, complaint_decision_not_solely_automated, AutomationValue),
    conjunction_state([complaint_submitted_through_system - SubmittedValue], GateState),
    decision_items_state(ReasonedValue, RedressValue, StaffValue, AutomationValue, ItemsState),
    section_state(Profile, Section),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    present_pairs([complainant_informed_of_reasoned_decision_without_undue_delay - ReasonedValue, complaint_decision_supervised_by_appropriately_qualified_staff - StaffValue], Pairs),
    gated_duty_answer(GateState, Section, Designation, ItemsState, Pairs, results(art_20_5_6_complaint_decision_compliant, art_20_5_6_complaint_decision_not_compliant, art_20_5_6_complaint_decision_not_required), Answer).

decision_items_state(ReasonedValue, RedressValue, StaffValue, AutomationValue, ItemsState) :-
    implements(eu_reg_2022_2065_art_20_6),
    conjunction_state([complainant_informed_of_reasoned_decision_without_undue_delay - ReasonedValue, complainant_informed_of_out_of_court_settlement_and_other_redress - RedressValue, complaint_decision_supervised_by_appropriately_qualified_staff - StaffValue, complaint_decision_not_solely_automated - AutomationValue], ItemsState).

information_question_answer(Profile, Answer) :-
    implements(eu_reg_2022_2065_art_21_1),
    implements(eu_reg_2022_2065_art_3_m),
    key_value(Profile, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, InformationValue),
    conjunction_state([out_of_court_settlement_information_easily_accessible_clear_and_user_friendly - InformationValue], ItemsState),
    section_state(Profile, Section),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    present_pairs([out_of_court_settlement_information_easily_accessible_clear_and_user_friendly - InformationValue], Pairs),
    gated_duty_answer(met, Section, Designation, ItemsState, Pairs, results(art_21_1_out_of_court_information_compliant, art_21_1_out_of_court_information_not_compliant, art_21_1_out_of_court_information_not_required), Answer).

engagement_question_answer(Profile, Answer) :-
    implements(eu_reg_2022_2065_art_21_2),
    key_value(Profile, person_concerned_is_recipient_or_notice_submitter, PersonValue),
    key_value(Profile, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, DecisionValue),
    key_value(Profile, out_of_court_body_selected_by_person_concerned, SelectedValue),
    key_value(Profile, same_dispute_already_resolved, ResolvedValue),
    key_value(Profile, provider_engaged_in_good_faith_with_out_of_court_body, EngagedValue),
    key_value(Profile, selected_out_of_court_body_certified, CertificationValue),
    attested_truth(CertificationValue, Certification),
    dispute_still_open(ResolvedValue, OpenValue),
    conjunction_state([person_concerned_is_recipient_or_notice_submitter - PersonValue, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds - DecisionValue, out_of_court_body_selected_by_person_concerned - SelectedValue, same_dispute_already_resolved - OpenValue], ListGate),
    certified_gate(ListGate, Certification, GateState),
    conjunction_state([provider_engaged_in_good_faith_with_out_of_court_body - EngagedValue], EngagementState),
    section_state(Profile, Section),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    present_pairs([provider_engaged_in_good_faith_with_out_of_court_body - EngagedValue], Pairs),
    engagement_answer(GateState, Section, Designation, Certification, CertificationValue, EngagementState, Pairs, Answer).

dispute_still_open(true, false) :-
    implements(eu_reg_2022_2065_art_21_2).
dispute_still_open(false, true) :-
    implements(eu_reg_2022_2065_art_21_2).
dispute_still_open(absent, absent) :-
    implements(eu_reg_2022_2065_art_21_2).

engagement_answer(fail, _, _, _, _, _, _, final(art_21_2_engagement_not_required, [])) :-
    implements(eu_reg_2022_2065_art_21_2).
engagement_answer(missing(MissingKey), Section, _, _, _, _, _, Answer) :-
    missing_gate_answer(Section, art_21_2_engagement_not_required, MissingKey, Answer).
engagement_answer(met, not_applicable, _, _, _, _, _, final(art_21_2_engagement_not_required, [])) :-
    implements(eu_reg_2022_2065_art_19_1).
engagement_answer(met, applies, _, Certification, CertificationValue, EngagementState, Pairs, Answer) :-
    engagement_applies_answer(EngagementState, Certification, CertificationValue, Pairs, Answer).
engagement_answer(met, indeterminate(MissingKeys), Designation, _, _, EngagementState, _, Answer) :-
    pending_of(EngagementState, Pending),
    indeterminate_section_answer(Designation, Pending, MissingKeys, Answer).
engagement_answer(met, referral, _, Certification, _, EngagementState, Pairs, Answer) :-
    pending_of(EngagementState, Pending),
    referral_with_certification_answer(Pending, Certification, Pairs, Answer).

engagement_applies_answer(missing(MissingKey), _, _, _, open(indeterminate([MissingKey]))).
engagement_applies_answer(fail, true, CertificationValue, _, final(art_21_2_engagement_not_compliant, [outside_fact(selected_out_of_court_body_certified, CertificationValue)])) :-
    implements(eu_reg_2022_2065_art_21_2).
engagement_applies_answer(met, true, CertificationValue, _, final(art_21_2_engagement_compliant, [outside_fact(selected_out_of_court_body_certified, CertificationValue)])) :-
    implements(eu_reg_2022_2065_art_21_2).
engagement_applies_answer(unsure(UnsureKey), true, _, Pairs, open(Review)) :-
    open_textured_review(UnsureKey, Pairs, Review).
engagement_applies_answer(EngagementState, absent, _, Pairs, open(Review)) :-
    settled_state(EngagementState),
    cross_reference_review(selected_out_of_court_body_certified, Pairs, Review).

fees_question_answer(Profile, Answer) :-
    implements(eu_reg_2022_2065_art_21_5),
    key_value(Profile, person_concerned_is_recipient_or_notice_submitter, PersonValue),
    key_value(Profile, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, DecisionValue),
    key_value(Profile, out_of_court_body_selected_by_person_concerned, SelectedValue),
    key_value(Profile, out_of_court_decision_outcome, OutcomeValue),
    key_value(Profile, out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, BadFaithValue),
    key_value(Profile, selected_out_of_court_body_certified, CertificationValue),
    attested_truth(CertificationValue, Certification),
    outcome_truth(OutcomeValue, OutcomeTruth),
    conjunction_state([person_concerned_is_recipient_or_notice_submitter - PersonValue, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds - DecisionValue, out_of_court_body_selected_by_person_concerned - SelectedValue, out_of_court_decision_outcome - OutcomeTruth], ListGate),
    certified_gate(ListGate, Certification, GateState),
    fee_outcome(OutcomeValue, BadFaithValue, FeeOutcome),
    section_state(Profile, Section),
    outside_fact_state(Profile, designated_as_very_large_online_platform, Designation),
    fees_answer(GateState, Section, Designation, Certification, CertificationValue, FeeOutcome, Answer).

outcome_truth(decided_in_favour_of_recipient, true) :-
    implements(eu_reg_2022_2065_art_21_5).
outcome_truth(decided_in_favour_of_provider, true) :-
    implements(eu_reg_2022_2065_art_21_5).
outcome_truth(not_decided_in_favour_of_either, false) :-
    implements(eu_reg_2022_2065_art_21_5).
outcome_truth(absent, absent) :-
    implements(eu_reg_2022_2065_art_21_5).

fee_outcome(decided_in_favour_of_recipient, _, recipient_prevails) :-
    implements(eu_reg_2022_2065_art_21_5).
fee_outcome(decided_in_favour_of_provider, false, provider_prevails_without_bad_faith) :-
    implements(eu_reg_2022_2065_art_21_5).
fee_outcome(decided_in_favour_of_provider, true, provider_prevails_with_bad_faith) :-
    implements(eu_reg_2022_2065_art_21_5).
fee_outcome(decided_in_favour_of_provider, absent, missing(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith)) :-
    implements(eu_reg_2022_2065_art_21_5).
fee_outcome(not_decided_in_favour_of_either, _, no_allocation) :-
    implements(eu_reg_2022_2065_art_21_5).
fee_outcome(absent, _, no_allocation) :-
    implements(eu_reg_2022_2065_art_21_5).

fee_pending(missing(MissingKey), missing(MissingKey)).
fee_pending(recipient_prevails, none).
fee_pending(provider_prevails_without_bad_faith, none).
fee_pending(provider_prevails_with_bad_faith, none).
fee_pending(no_allocation, none).

decided_fee_outcome(recipient_prevails).
decided_fee_outcome(provider_prevails_without_bad_faith).
decided_fee_outcome(provider_prevails_with_bad_faith).

fees_answer(fail, _, _, _, _, _, final(art_21_5_fee_rule_not_applicable, [])) :-
    implements(eu_reg_2022_2065_art_21_5).
fees_answer(missing(MissingKey), Section, _, _, _, _, Answer) :-
    missing_gate_answer(Section, art_21_5_fee_rule_not_applicable, MissingKey, Answer).
fees_answer(met, not_applicable, _, _, _, _, final(art_21_5_fee_rule_not_applicable, [])) :-
    implements(eu_reg_2022_2065_art_19_1).
fees_answer(met, applies, _, Certification, CertificationValue, FeeOutcome, Answer) :-
    fees_applies_answer(FeeOutcome, Certification, CertificationValue, Answer).
fees_answer(met, indeterminate(MissingKeys), Designation, _, _, FeeOutcome, Answer) :-
    fee_pending(FeeOutcome, Pending),
    indeterminate_section_answer(Designation, Pending, MissingKeys, Answer).
fees_answer(met, referral, _, Certification, _, FeeOutcome, Answer) :-
    fee_pending(FeeOutcome, Pending),
    referral_with_certification_answer(Pending, Certification, [], Answer).

fees_applies_answer(missing(MissingKey), _, _, open(indeterminate([MissingKey]))).
fees_applies_answer(recipient_prevails, true, CertificationValue, final(art_21_5_provider_bears_fees_and_reimburses_expenses, [outside_fact(selected_out_of_court_body_certified, CertificationValue)])) :-
    implements(eu_reg_2022_2065_art_21_5).
fees_applies_answer(provider_prevails_without_bad_faith, true, CertificationValue, final(art_21_5_recipient_not_required_to_reimburse, [outside_fact(selected_out_of_court_body_certified, CertificationValue)])) :-
    implements(eu_reg_2022_2065_art_21_5).
fees_applies_answer(provider_prevails_with_bad_faith, true, CertificationValue, final(art_21_5_reimbursement_exemption_not_available, [outside_fact(selected_out_of_court_body_certified, CertificationValue)])) :-
    implements(eu_reg_2022_2065_art_21_5).
fees_applies_answer(FeeOutcome, absent, _, open(Review)) :-
    decided_fee_outcome(FeeOutcome),
    cross_reference_review(selected_out_of_court_body_certified, [], Review).

section_3_application_status(Profile, Result, Basis, Citations) :-
    query_status(section_3_application, Profile, Result, Basis, Citations).

art_20_1_complaint_access_status(Profile, Result, Basis, Citations) :-
    query_status(complaint_access, Profile, Result, Basis, Citations).

art_20_4_complaint_handling_status(Profile, Result, Basis, Citations) :-
    query_status(complaint_handling, Profile, Result, Basis, Citations).

art_20_5_6_complaint_decision_status(Profile, Result, Basis, Citations) :-
    query_status(complaint_decision, Profile, Result, Basis, Citations).

art_21_1_out_of_court_information_status(Profile, Result, Basis, Citations) :-
    query_status(out_of_court_information, Profile, Result, Basis, Citations).

art_21_2_out_of_court_engagement_status(Profile, Result, Basis, Citations) :-
    query_status(out_of_court_engagement, Profile, Result, Basis, Citations).

art_21_5_out_of_court_fees_status(Profile, Result, Basis, Citations) :-
    query_status(out_of_court_fees, Profile, Result, Basis, Citations).

query_status(Question, Profile, Result, Basis, Citations) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems),
    guarded_answer(Problems, Question, Profile, Answer),
    answer_parts(Answer, Result, Basis, Citations).

guarded_answer([Problem|Problems], _, _, open(input_problems([Problem|Problems]))).
guarded_answer([], Question, Profile, Answer) :-
    question_answer(Question, Profile, Answer).

question_answer(section_3_application, Profile, Answer) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_state(Profile, Section),
    key_value(Profile, designated_as_very_large_online_platform, DesignationValue),
    section_3_answer(Section, DesignationValue, Answer).
question_answer(complaint_access, Profile, Answer) :-
    access_question_answer(Profile, Answer).
question_answer(complaint_handling, Profile, Answer) :-
    handling_question_answer(Profile, Answer).
question_answer(complaint_decision, Profile, Answer) :-
    decision_question_answer(Profile, Answer).
question_answer(out_of_court_information, Profile, Answer) :-
    information_question_answer(Profile, Answer).
question_answer(out_of_court_engagement, Profile, Answer) :-
    engagement_question_answer(Profile, Answer).
question_answer(out_of_court_fees, Profile, Answer) :-
    fees_question_answer(Profile, Answer).

answer_parts(open(Status), Status, [], []).
answer_parts(final(Result, Basis), Result, Basis, Citations) :-
    result_citations(Result, Citations).

dsa_arts_20_21_complaints_and_out_of_court_order_status_values([provider_compliant, provider_not_compliant, no_provider_duty_applies, compliance_undetermined, profile_rejected]).

dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items) :-
    question_rows(Questions),
    checklist_items(Questions, Profile, Items).

checklist_items([], _, []).
checklist_items([Question|Questions], Profile, [item(Question, Result, Citations)|Items]) :-
    query_status(Question, Profile, Result, _Basis, _ResultCitations),
    question_citations(Question, Citations),
    checklist_items(Questions, Profile, Items).

row_class(section_3_applies, neutral).
row_class(section_3_not_applicable, neutral).
row_class(art_20_1_complaint_access_compliant, compliant).
row_class(art_20_1_complaint_access_not_compliant, not_compliant).
row_class(art_20_1_complaint_access_not_required, not_required).
row_class(art_20_4_complaint_handling_compliant, compliant).
row_class(art_20_4_complaint_handling_not_compliant, not_compliant).
row_class(art_20_4_complaint_handling_not_required, not_required).
row_class(art_20_5_6_complaint_decision_compliant, compliant).
row_class(art_20_5_6_complaint_decision_not_compliant, not_compliant).
row_class(art_20_5_6_complaint_decision_not_required, not_required).
row_class(art_21_1_out_of_court_information_compliant, compliant).
row_class(art_21_1_out_of_court_information_not_compliant, not_compliant).
row_class(art_21_1_out_of_court_information_not_required, not_required).
row_class(art_21_2_engagement_compliant, compliant).
row_class(art_21_2_engagement_not_compliant, not_compliant).
row_class(art_21_2_engagement_not_required, not_required).
row_class(art_21_5_provider_bears_fees_and_reimburses_expenses, neutral).
row_class(art_21_5_recipient_not_required_to_reimburse, neutral).
row_class(art_21_5_reimbursement_exemption_not_available, neutral).
row_class(art_21_5_fee_rule_not_applicable, neutral).
row_class(indeterminate(_), open).
row_class(needs_legal_review(_, _), open).
row_class(input_problems(_), open).

row_classes([], []).
row_classes([item(_, Result, _)|Remaining], [Class|Classes]) :-
    row_class(Result, Class),
    row_classes(Remaining, Classes).

overall_status(true, _, _, provider_not_compliant).
overall_status(false, true, _, compliance_undetermined).
overall_status(false, false, true, provider_compliant).
overall_status(false, false, false, no_provider_duty_applies).

items_citations(Items, Citations) :-
    findall(Citation, (member(item(_, _, RowCitations), Items), member(Citation, RowCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(Status, Citations)) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems),
    facade_verdict(Problems, Profile, Status, Citations).

facade_verdict([_|_], _, profile_rejected, []).
facade_verdict([], Profile, Status, Citations) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist(Profile, Items),
    row_classes(Items, Classes),
    memberd_t(not_compliant, Classes, HasNotCompliant),
    memberd_t(open, Classes, HasOpen),
    memberd_t(compliant, Classes, HasCompliant),
    overall_status(HasNotCompliant, HasOpen, HasCompliant, Status),
    items_citations(Items, Citations).

dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, Status) :-
    decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, dsa_arts_20_21_complaints_and_out_of_court_order_verdict(Status, _Citations)).

dsa_arts_20_21_complaints_and_out_of_court_order_decision_resolvable(Profile) :-
    decide_dsa_arts_20_21_complaints_and_out_of_court_order(Profile, _Verdict).

sample_attested(Truth, attested(Truth, attestation(host_service, recorded_moment, stated_reason, none))).

test(section_3_applies_to_a_provider_outside_the_exemption) :-
    findall(Result - Basis - Citations, section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Result, Basis, Citations), Answers),
    Answers == [section_3_applies - [] - [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]].
test(section_3_not_applicable_names_the_designation_statement) :-
    sample_attested(false, Designation),
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Designation)], section_3_not_applicable, Basis, _),
    Basis == [outside_fact(designated_as_very_large_online_platform, Designation)].
test(section_3_applies_to_a_designated_small_provider) :-
    sample_attested(true, Designation),
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Designation)], section_3_applies, [], _).
test(section_3_refers_on_an_absent_designation) :-
    section_3_application_status([attribute(provider_within_12_months_after_losing_micro_or_small_status, true)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]).
test(an_empty_profile_names_the_first_enterprise_key) :-
    findall(Result, section_3_application_status([], Result, [], []), Results),
    Results == [indeterminate([provider_qualifies_as_micro_or_small_enterprise])].
test(complaint_access_compliant_once) :-
    findall(Result - Basis, art_20_1_complaint_access_status([attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(complaint_lodged_within_six_months_after_person_informed, true), attribute(complaint_can_be_lodged_electronically_and_free_of_charge, true), attribute(complaint_system_effective, true), attribute(complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Result, Basis, _), Answers),
    Answers == [art_20_1_complaint_access_compliant - []].
test(complaint_access_not_required_after_the_period) :-
    art_20_1_complaint_access_status([attribute(complaint_lodged_within_six_months_after_person_informed, false)], art_20_1_complaint_access_not_required, [], Citations),
    length(Citations, 9).
test(complaint_access_effectiveness_unsure_goes_to_a_lawyer) :-
    art_20_1_complaint_access_status([attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(complaint_lodged_within_six_months_after_person_informed, true), attribute(complaint_can_be_lodged_electronically_and_free_of_charge, true), attribute(complaint_system_effective, unsure), attribute(complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Result, [], []),
    Result == needs_legal_review(open_textured(complaint_system_effective, cite(eu_reg_2022_2065_art_20_1)), [inputs_relied_on([complaint_system_effective - unsure, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints - true])]).
test(complaint_handling_fails_without_reversal) :-
    art_20_4_complaint_handling_status([attribute(complaint_submitted_through_system, true), attribute(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, true), attribute(complaint_contains_sufficient_grounds_for_reversal, true), attribute(decision_reversed_without_undue_delay, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_20_4_complaint_handling_not_compliant, [], _).
test(complaint_handling_grounds_unsure_goes_before_reversal) :-
    art_20_4_complaint_handling_status([attribute(complaint_submitted_through_system, true), attribute(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, true), attribute(complaint_contains_sufficient_grounds_for_reversal, unsure), attribute(decision_reversed_without_undue_delay, unsure), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Result, [], []),
    Result == needs_legal_review(open_textured(complaint_contains_sufficient_grounds_for_reversal, cite(eu_reg_2022_2065_art_20_4)), [inputs_relied_on([complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary - true, complaint_contains_sufficient_grounds_for_reversal - unsure, decision_reversed_without_undue_delay - unsure])]).
test(complaint_handling_names_a_missing_submission) :-
    art_20_4_complaint_handling_status([], indeterminate([complaint_submitted_through_system]), [], []).
test(complaint_decision_compliant) :-
    art_20_5_6_complaint_decision_status([attribute(complaint_submitted_through_system, true), attribute(complainant_informed_of_reasoned_decision_without_undue_delay, true), attribute(complainant_informed_of_out_of_court_settlement_and_other_redress, true), attribute(complaint_decision_supervised_by_appropriately_qualified_staff, true), attribute(complaint_decision_not_solely_automated, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_20_5_6_complaint_decision_compliant, [], Citations),
    length(Citations, 4).
test(out_of_court_information_refers_on_the_designation) :-
    art_21_1_out_of_court_information_status([attribute(out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, true), attribute(provider_qualifies_as_micro_or_small_enterprise, true)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([out_of_court_settlement_information_easily_accessible_clear_and_user_friendly - true, designated_as_very_large_online_platform - absent])]).
test(engagement_compliant_names_the_certification) :-
    sample_attested(true, Certified),
    art_21_2_out_of_court_engagement_status([attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(out_of_court_body_selected_by_person_concerned, true), attribute(same_dispute_already_resolved, false), attribute(provider_engaged_in_good_faith_with_out_of_court_body, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false), attribute(selected_out_of_court_body_certified, Certified)], art_21_2_engagement_compliant, Basis, _),
    Basis == [outside_fact(selected_out_of_court_body_certified, Certified)].
test(engagement_refers_on_an_absent_certification) :-
    art_21_2_out_of_court_engagement_status([attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(out_of_court_body_selected_by_person_concerned, true), attribute(same_dispute_already_resolved, false), attribute(provider_engaged_in_good_faith_with_out_of_court_body, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), [resolution(cite(dsc_out_of_court_body_certification), not_attempted), inputs_relied_on([provider_engaged_in_good_faith_with_out_of_court_body - false, selected_out_of_court_body_certified - absent])]).
test(engagement_not_required_after_an_earlier_resolution) :-
    art_21_2_out_of_court_engagement_status([attribute(same_dispute_already_resolved, true)], art_21_2_engagement_not_required, [], _).
test(fees_exemption_not_available_after_bad_faith) :-
    sample_attested(true, Certified),
    art_21_5_out_of_court_fees_status([attribute(person_concerned_is_recipient_or_notice_submitter, true), attribute(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, true), attribute(out_of_court_body_selected_by_person_concerned, true), attribute(out_of_court_decision_outcome, decided_in_favour_of_provider), attribute(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false), attribute(selected_out_of_court_body_certified, Certified)], art_21_5_reimbursement_exemption_not_available, Basis, _),
    Basis == [outside_fact(selected_out_of_court_body_certified, Certified)].
test(fees_no_rule_without_a_decision_for_either_party) :-
    art_21_5_out_of_court_fees_status([attribute(out_of_court_decision_outcome, not_decided_in_favour_of_either)], art_21_5_fee_rule_not_applicable, [], _).
test(an_unknown_key_is_an_input_problem) :-
    art_21_1_out_of_court_information_status([attribute(colour, red)], input_problems([unknown_key(colour)]), [], []).
test(the_verdict_rejects_a_bad_profile) :-
    decide_dsa_arts_20_21_complaints_and_out_of_court_order([attribute(colour, red)], dsa_arts_20_21_complaints_and_out_of_court_order_verdict(profile_rejected, [])).
test(the_verdict_is_not_compliant_when_a_duty_fails) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_status([attribute(complaint_submitted_through_system, true), attribute(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], provider_not_compliant).
test(the_checklist_has_one_cited_row_per_question) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_checklist([], Items),
    length(Items, 7),
    member(item(complaint_access, indeterminate([person_concerned_is_recipient_or_notice_submitter]), [cite(eu_reg_2022_2065_art_19_1)|_]), Items).

test(section_3_does_not_apply_to_an_undesignated_small_provider, fail) :-
    sample_attested(false, Designation),
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Designation)], section_3_applies, _, _).
test(complaint_access_after_the_period_is_not_compliant, fail) :-
    art_20_1_complaint_access_status([attribute(complaint_lodged_within_six_months_after_person_informed, false)], art_20_1_complaint_access_not_compliant, _, _).
test(complaint_handling_without_reversal_is_not_compliant_only, fail) :-
    art_20_4_complaint_handling_status([attribute(complaint_submitted_through_system, true), attribute(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, true), attribute(complaint_contains_sufficient_grounds_for_reversal, true), attribute(decision_reversed_without_undue_delay, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_20_4_complaint_handling_compliant, _, _).
