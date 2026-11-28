% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2, key_state/3, referral_context/2, timing_context/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [implements/1]).

notification_period_source(breach_notification_period_hours, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).

breach_notification_verdict_status_values([eligible, ineligible]).

judgement_citation(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)).
judgement_citation(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)).
judgement_citation(proportionate_protection_measures_applied_to_affected_data, cite(je_dp_law_2018_art_20_p_7_a)).
judgement_citation(subsequent_measures_ensure_high_risk_no_longer_likely, cite(je_dp_law_2018_art_20_p_7_b)).
judgement_citation(communication_would_involve_disproportionate_effort, cite(je_dp_law_2018_art_20_p_7_c)).
judgement_citation(categories_and_approximate_numbers_possible, cite(je_dp_law_2018_art_20_p_3_a)).
judgement_citation(mitigation_measures_appropriate, cite(je_dp_law_2018_art_20_p_3_d)).
judgement_citation(information_not_possible_to_provide_at_the_same_time, cite(je_dp_law_2018_art_20_p_4)).
judgement_citation(communication_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_6_a)).
judgement_citation(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)).

authority_decision_term(required_communication, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_a_condition_met, no_communication_required(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_b_condition_met, no_communication_required(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_c_condition_met, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))).

notification_term(true, no_notification_required(cite(je_dp_law_2018_art_20_p_1))).
notification_term(false, notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1))).

verdict_input_problems(Profile, HoursElapsed, Problems) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, ProfileProblems),
    hours_elapsed_problems(HoursElapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems).

hours_elapsed_problems(HoursElapsed, Problems) :-
    hours_elapsed_type_t(HoursElapsed, InType),
    hours_elapsed_type_problems(InType, Problems).

hours_elapsed_type_problems(true, []).
hours_elapsed_type_problems(false, [wrong_type(hours_elapsed)]).

hours_elapsed_type_t(HoursElapsed, InType) :-
    catch(integer_sign_t(HoursElapsed, InType), _, InType = false).

integer_sign_t(HoursElapsed, InType) :-
    must_be(integer, HoursElapsed),
    sign_t(HoursElapsed, InType).

sign_t(HoursElapsed, true) :-
    HoursElapsed #>= 0.
sign_t(HoursElapsed, false) :-
    HoursElapsed #< 0.

period_side(HoursElapsed, within) :-
    implements(je_dp_law_2018_art_20_p_1),
    HoursElapsed #< 73.
period_side(HoursElapsed, after) :-
    implements(je_dp_law_2018_art_20_p_2),
    HoursElapsed #> 72.

first_unsure(Profile, Keys, Found) :-
    unsure_walk(Keys, Profile, [], Found).

unsure_walk([], _, _, none).
unsure_walk([Key|Keys], Profile, Seen, Found) :-
    key_state(Profile, Key, State),
    unsure_step(State, Key, Keys, Profile, Seen, Found).

unsure_step(absent, _, Keys, Profile, Seen, Found) :-
    unsure_walk(Keys, Profile, Seen, Found).
unsure_step(value(unsure), Key, _, _, Seen, unsure(Key, Pairs)) :-
    reverse([Key - unsure|Seen], Pairs).
unsure_step(value(true), Key, Keys, Profile, Seen, Found) :-
    unsure_walk(Keys, Profile, [Key - true|Seen], Found).
unsure_step(value(false), Key, Keys, Profile, Seen, Found) :-
    unsure_walk(Keys, Profile, [Key - false|Seen], Found).

referral(Key, Pairs, needs_legal_review(open_textured(Key, Citation), Context)) :-
    judgement_citation(Key, Citation),
    referral_context(Pairs, Context).

present_missing(absent, Key, [Key]).
present_missing(value(_), _, []).

gated_missing(absent, absent, CrispKey, _, [CrispKey], []).
gated_missing(absent, value(Judgement), CrispKey, _, CrispMissing, []) :-
    crisp_needed(Judgement, CrispKey, CrispMissing).
gated_missing(value(false), absent, _, JudgementKey, [], [JudgementKey]).
gated_missing(value(false), value(_), _, _, [], []).
gated_missing(value(true), _, _, _, [], []).

crisp_needed(false, _, []).
crisp_needed(true, CrispKey, [CrispKey]).
crisp_needed(unsure, CrispKey, [CrispKey]).

read_behind(value(false), Key, [Key]).
read_behind(value(true), _, []).
read_behind(absent, _, []).

included_items(Statuses, Items) :-
    findall(Item, member(Item - included, Statuses), Items).

could_items(Statuses, Items) :-
    findall(Item, (member(Item - Status, Statuses), could_status(Status)), Items).

could_status(included).
could_status(uncertain).

breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations) :-
    verdict_input_problems(Profile, HoursElapsed, Problems),
    verdict_from_problems(Problems, Profile, HoursElapsed, Verdict, Citations).

verdict_from_problems([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
verdict_from_problems([], Profile, HoursElapsed, Verdict, Citations) :-
    key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    verdict_by_risk(RiskState, Profile, HoursElapsed, Verdict, Citations).

verdict_by_risk(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_by_risk(value(true), _, _, ineligible, [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_by_risk(value(Risk), Profile, HoursElapsed, Verdict, Citations) :-
    implements(je_dp_law_2018_art_20_p_1),
    risk_not_excluded(Risk),
    key_state(Profile, notification_made_in_writing, WritingState),
    verdict_by_form(WritingState, Risk, Profile, HoursElapsed, Verdict, Citations).

risk_not_excluded(false) :-
    implements(je_dp_law_2018_art_20_p_1).
risk_not_excluded(unsure) :-
    implements(je_dp_law_2018_art_20_p_1).

verdict_by_form(absent, _, _, _, indeterminate([notification_made_in_writing]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_by_form(value(false), unsure, _, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), Context), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    referral_context([breach_unlikely_to_result_in_risk - unsure], Context).
verdict_by_form(value(false), false, _, _, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_by_form(value(true), Risk, Profile, HoursElapsed, Verdict, Citations) :-
    implements(je_dp_law_2018_art_20_p_1),
    period_side(HoursElapsed, Side),
    verdict_by_period(Side, Risk, Profile, HoursElapsed, Verdict, Citations).

verdict_by_period(within, Risk, Profile, HoursElapsed, Verdict, Citations) :-
    implements(je_dp_law_2018_art_20_p_1),
    key_state(Profile, notification_made_without_undue_delay, DelayState),
    verdict_within(DelayState, Risk, HoursElapsed, Verdict, Citations).
verdict_by_period(after, Risk, Profile, HoursElapsed, Verdict, Citations) :-
    implements(je_dp_law_2018_art_20_p_2),
    key_state(Profile, notification_accompanied_by_reasons_for_delay, ReasonsState),
    verdict_after(ReasonsState, Risk, Profile, HoursElapsed, Verdict, Citations).

verdict_within(absent, _, _, indeterminate([notification_made_without_undue_delay]), []) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_within(value(_), unsure, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), Context), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    referral_context([breach_unlikely_to_result_in_risk - unsure], Context).
verdict_within(value(unsure), false, HoursElapsed, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), Context), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    timing_context(HoursElapsed, [breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure], Context).
verdict_within(value(true), false, _, eligible, [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
verdict_within(value(false), false, _, notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).

verdict_after(absent, _, _, _, indeterminate([notification_accompanied_by_reasons_for_delay]), []) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_after(value(false), unsure, _, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), Context), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    referral_context([breach_unlikely_to_result_in_risk - unsure], Context).
verdict_after(value(false), false, _, _, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_after(value(true), Risk, Profile, HoursElapsed, Verdict, Citations) :-
    implements(je_dp_law_2018_art_20_p_2),
    key_state(Profile, delay_justified_by_reasons, JustifiedState),
    verdict_reasons(JustifiedState, Risk, HoursElapsed, Verdict, Citations).

verdict_reasons(absent, _, _, indeterminate([delay_justified_by_reasons]), []) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_reasons(value(_), unsure, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), Context), []) :-
    implements(je_dp_law_2018_art_20_p_1),
    referral_context([breach_unlikely_to_result_in_risk - unsure], Context).
verdict_reasons(value(true), false, _, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]) :-
    implements(je_dp_law_2018_art_20_p_2).
verdict_reasons(value(Justified), false, HoursElapsed, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), Context), []) :-
    implements(je_dp_law_2018_art_20_p_2),
    delay_not_justified(Justified),
    timing_context(HoursElapsed, [breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - Justified], Context).

delay_not_justified(false) :-
    implements(je_dp_law_2018_art_20_p_2).
delay_not_justified(unsure) :-
    implements(je_dp_law_2018_art_20_p_2).

notification_obligation(Profile, Obligation) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    obligation_from_problems(Problems, Profile, Obligation).

obligation_from_problems([Problem|Problems], _, input_problems([Problem|Problems])).
obligation_from_problems([], Profile, Obligation) :-
    key_state(Profile, party_role, RoleState),
    obligation_by_role(RoleState, Profile, Obligation).

obligation_by_role(absent, _, indeterminate([party_role])) :-
    implements(je_dp_law_2018_art_22_p_1).
obligation_by_role(value(processor), _, [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]) :-
    implements(je_dp_law_2018_art_22_p_1_g).
obligation_by_role(value(controller), Profile, Obligation) :-
    implements(je_dp_law_2018_art_20_p_1),
    implements(je_dp_law_2018_art_1_p_1_def_authority),
    implements(je_dp_law_2018_art_1_p_1_def_authoritylaw),
    implements(je_dp_law_2018_art_1_p_1_def_supervisoryauthority),
    key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    key_state(Profile, supervisory_authority_decision_on_communication, DecisionState),
    controller_obligation(RiskState, DecisionState, Profile, Obligation).

controller_obligation(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk])) :-
    implements(je_dp_law_2018_art_20_p_1).
controller_obligation(value(_), absent, _, indeterminate([supervisory_authority_decision_on_communication])) :-
    implements(je_dp_law_2018_art_20_p_8).
controller_obligation(value(Risk), value(Decision), Profile, Obligation) :-
    implements(je_dp_law_2018_art_20_p_1),
    communication_stage(Decision, Risk, Profile, Stage),
    obligation_from_stage(Stage, Risk, Profile, Obligation).

communication_stage(Decision, _, _, settled(Term, [breach_unlikely_to_result_in_risk])) :-
    implements(je_dp_law_2018_art_20_p_8),
    authority_decision_term(Decision, Term).
communication_stage(no_decision, true, _, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_6)), [breach_unlikely_to_result_in_risk])) :-
    implements(je_dp_law_2018_art_20_p_6).
communication_stage(no_decision, Risk, Profile, Stage) :-
    implements(je_dp_law_2018_art_20_p_6),
    risk_not_excluded(Risk),
    key_state(Profile, breach_likely_to_result_in_high_risk, HighRiskState),
    high_risk_stage(HighRiskState, Profile, Stage).

high_risk_stage(absent, _, missing(breach_likely_to_result_in_high_risk)) :-
    implements(je_dp_law_2018_art_20_p_6).
high_risk_stage(value(false), _, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_6)), [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])) :-
    implements(je_dp_law_2018_art_20_p_6).
high_risk_stage(value(HighRisk), Profile, Stage) :-
    implements(je_dp_law_2018_art_20_p_7),
    high_risk_open(HighRisk),
    key_state(Profile, proportionate_protection_measures_applied_to_affected_data, ProtectionState),
    protection_stage(ProtectionState, Profile, Stage).

high_risk_open(true) :-
    implements(je_dp_law_2018_art_20_p_6).
high_risk_open(unsure) :-
    implements(je_dp_law_2018_art_20_p_6).

protection_stage(value(true), _, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_7)), [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, proportionate_protection_measures_applied_to_affected_data])) :-
    implements(je_dp_law_2018_art_20_p_7_a).
protection_stage(ProtectionState, Profile, Stage) :-
    implements(je_dp_law_2018_art_20_p_7_b),
    condition_not_true(ProtectionState),
    key_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, SubsequentState),
    subsequent_stage(SubsequentState, ProtectionState, Profile, Stage).

condition_not_true(absent).
condition_not_true(value(false)).
condition_not_true(value(unsure)).

subsequent_stage(value(true), _, _, settled(no_communication_required(cite(je_dp_law_2018_art_20_p_7)), [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])) :-
    implements(je_dp_law_2018_art_20_p_7_b).
subsequent_stage(SubsequentState, ProtectionState, Profile, Stage) :-
    implements(je_dp_law_2018_art_20_p_7),
    condition_not_true(SubsequentState),
    open_conditions_stage(ProtectionState, SubsequentState, Profile, Stage).

open_conditions_stage(absent, _, _, missing(proportionate_protection_measures_applied_to_affected_data)) :-
    implements(je_dp_law_2018_art_20_p_7_a).
open_conditions_stage(value(_), absent, _, missing(subsequent_measures_ensure_high_risk_no_longer_likely)) :-
    implements(je_dp_law_2018_art_20_p_7_b).
open_conditions_stage(value(Protection), value(Subsequent), Profile, Stage) :-
    implements(je_dp_law_2018_art_20_p_7_c),
    key_state(Profile, communication_would_involve_disproportionate_effort, EffortState),
    effort_stage(EffortState, Protection, Subsequent, Stage).

effort_stage(absent, _, _, missing(communication_would_involve_disproportionate_effort)) :-
    implements(je_dp_law_2018_art_20_p_7_c).
effort_stage(value(Effort), Protection, Subsequent, Stage) :-
    implements(je_dp_law_2018_art_20_p_7_c),
    conditions_outcome(Protection, Subsequent, Effort, Stage).

conditions_outcome(false, false, true, settled(public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c)), Read)) :-
    implements(je_dp_law_2018_art_20_p_7_c),
    all_communication_judgements(Read).
conditions_outcome(false, false, false, settled(communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6)), Read)) :-
    implements(je_dp_law_2018_art_20_p_6),
    all_communication_judgements(Read).
conditions_outcome(unsure, _, _, pending(Read)) :-
    implements(je_dp_law_2018_art_20_p_7_a),
    all_communication_judgements(Read).
conditions_outcome(false, unsure, _, pending(Read)) :-
    implements(je_dp_law_2018_art_20_p_7_b),
    all_communication_judgements(Read).
conditions_outcome(false, false, unsure, pending(Read)) :-
    implements(je_dp_law_2018_art_20_p_7_c),
    all_communication_judgements(Read).

all_communication_judgements([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort]).

obligation_from_stage(missing(Key), _, _, indeterminate([Key])).
obligation_from_stage(settled(Term, Read), Risk, Profile, Obligation) :-
    first_unsure(Profile, Read, Found),
    settled_obligation(Found, Term, Risk, Obligation).
obligation_from_stage(pending(Read), _, Profile, Obligation) :-
    first_unsure(Profile, Read, unsure(Key, Pairs)),
    referral(Key, Pairs, Obligation).

settled_obligation(unsure(Key, Pairs), _, _, Obligation) :-
    referral(Key, Pairs, Obligation).
settled_obligation(none, Term, Risk, [NotificationTerm, document_breach(cite(je_dp_law_2018_art_20_p_5)), Term]) :-
    implements(je_dp_law_2018_art_20_p_5),
    notification_term(Risk, NotificationTerm).

authority_notification_content_check(Profile, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    authority_content_from_problems(Problems, Profile, Result).

authority_content_from_problems([Problem|Problems], _, input_problems([Problem|Problems])).
authority_content_from_problems([], Profile, Result) :-
    authority_content(Profile, Result).

authority_content(Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_3),
    key_state(Profile, notification_describes_nature_of_breach, NatureState),
    key_state(Profile, notification_gives_categories_and_approximate_numbers, CategoriesState),
    key_state(Profile, categories_and_approximate_numbers_possible, PossibleState),
    key_state(Profile, notification_gives_contact_point, ContactState),
    key_state(Profile, notification_describes_likely_consequences, ConsequencesState),
    key_state(Profile, notification_describes_measures_taken_or_proposed, MeasuresState),
    key_state(Profile, notification_describes_mitigation_measures, MitigationState),
    key_state(Profile, mitigation_measures_appropriate, AppropriateState),
    present_missing(NatureState, notification_describes_nature_of_breach, NatureMissing),
    gated_missing(CategoriesState, PossibleState, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, CategoriesMissing, PossibleMissing),
    present_missing(ContactState, notification_gives_contact_point, ContactMissing),
    present_missing(ConsequencesState, notification_describes_likely_consequences, ConsequencesMissing),
    present_missing(MeasuresState, notification_describes_measures_taken_or_proposed, MeasuresMissing),
    gated_missing(MitigationState, AppropriateState, notification_describes_mitigation_measures, mitigation_measures_appropriate, MitigationMissing, AppropriateMissing),
    append([NatureMissing, CategoriesMissing, PossibleMissing, ContactMissing, ConsequencesMissing, MeasuresMissing, MitigationMissing, AppropriateMissing], Missing),
    authority_after_missing(Missing, notification_states(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState), Profile, Result).

authority_after_missing([Key|_], _, _, indeterminate([Key])).
authority_after_missing([], States, Profile, Result) :-
    authority_item_statuses(States, Statuses),
    could_items(Statuses, Could),
    key_state(Profile, information_not_possible_to_provide_at_the_same_time, PhasesState),
    authority_phases_stage(Could, PhasesState, States, Statuses, Profile, Result).

authority_phases_stage([_|_], absent, _, _, _, indeterminate([information_not_possible_to_provide_at_the_same_time])) :-
    implements(je_dp_law_2018_art_20_p_4).
authority_phases_stage([], _, _, _, _, all_requirements_met) :-
    implements(je_dp_law_2018_art_20_p_3).
authority_phases_stage([_|_], value(_), States, Statuses, Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_4),
    authority_read_judgements(States, Read),
    append(Read, [information_not_possible_to_provide_at_the_same_time], Walk),
    first_unsure(Profile, Walk, Found),
    included_items(Statuses, Items),
    authority_final(Found, Items, Profile, Result).

authority_read_judgements(notification_states(_, CategoriesState, _, _, _, _, MitigationState, _), Read) :-
    read_behind(CategoriesState, categories_and_approximate_numbers_possible, PossibleRead),
    read_behind(MitigationState, mitigation_measures_appropriate, AppropriateRead),
    append(PossibleRead, AppropriateRead, Read).

authority_final(unsure(Key, Pairs), _, _, Result) :-
    referral(Key, Pairs, Result).
authority_final(none, Items, Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_4),
    key_state(Profile, information_not_possible_to_provide_at_the_same_time, value(Phases)),
    phases_outcome(Phases, Items, Result).

phases_outcome(true, Items, information_to_follow_in_phases(Items)) :-
    implements(je_dp_law_2018_art_20_p_4).
phases_outcome(false, Items, requirements_not_met(Items)) :-
    implements(je_dp_law_2018_art_20_p_3).

authority_item_statuses(notification_states(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState), [nature_of_breach - NatureStatus, categories_and_approximate_numbers - CategoriesStatus, contact_point - ContactStatus, likely_consequences - ConsequencesStatus, measures_taken_or_proposed - MeasuresStatus, mitigation_measures - MitigationStatus]) :-
    implements(je_dp_law_2018_art_20_p_3_b),
    implements(je_dp_law_2018_art_20_p_3_c),
    notification_item(NatureState, NatureStatus),
    gated_item(CategoriesState, PossibleState, CategoriesStatus),
    notification_item(ContactState, ContactStatus),
    notification_item(ConsequencesState, ConsequencesStatus),
    notification_item(MeasuresState, MeasuresStatus),
    gated_item(MitigationState, AppropriateState, MitigationStatus).

notification_item(value(false), included) :-
    implements(je_dp_law_2018_art_20_p_3).
notification_item(value(true), excluded) :-
    implements(je_dp_law_2018_art_20_p_3).

gated_item(absent, value(false), excluded) :-
    implements(je_dp_law_2018_art_20_p_3).
gated_item(value(true), _, excluded) :-
    implements(je_dp_law_2018_art_20_p_3).
gated_item(value(false), value(true), included) :-
    implements(je_dp_law_2018_art_20_p_3).
gated_item(value(false), value(false), excluded) :-
    implements(je_dp_law_2018_art_20_p_3).
gated_item(value(false), value(unsure), uncertain) :-
    implements(je_dp_law_2018_art_20_p_3).

data_subject_communication_check(Profile, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    communication_content_from_problems(Problems, Profile, Result).

communication_content_from_problems([Problem|Problems], _, input_problems([Problem|Problems])).
communication_content_from_problems([], Profile, Result) :-
    communication_content(Profile, Result).

communication_content(Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_6),
    key_state(Profile, mitigation_measures_appropriate, AppropriateState),
    key_state(Profile, communication_made_without_undue_delay, DelayState),
    key_state(Profile, communication_describes_nature_in_clear_and_plain_language, LanguageState),
    key_state(Profile, communication_gives_contact_point, ContactState),
    key_state(Profile, communication_describes_likely_consequences, ConsequencesState),
    key_state(Profile, communication_describes_measures_taken_or_proposed, MeasuresState),
    key_state(Profile, communication_describes_mitigation_measures, MitigationState),
    gated_missing(MitigationState, AppropriateState, communication_describes_mitigation_measures, mitigation_measures_appropriate, MitigationMissing, AppropriateMissing),
    present_missing(DelayState, communication_made_without_undue_delay, DelayMissing),
    present_missing(LanguageState, communication_describes_nature_in_clear_and_plain_language, LanguageMissing),
    present_missing(ContactState, communication_gives_contact_point, ContactMissing),
    present_missing(ConsequencesState, communication_describes_likely_consequences, ConsequencesMissing),
    present_missing(MeasuresState, communication_describes_measures_taken_or_proposed, MeasuresMissing),
    append([AppropriateMissing, DelayMissing, LanguageMissing, ContactMissing, ConsequencesMissing, MeasuresMissing, MitigationMissing], Missing),
    communication_after_missing(Missing, communication_states(AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState), Profile, Result).

communication_after_missing([Key|_], _, _, indeterminate([Key])).
communication_after_missing([], States, Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_6),
    States = communication_states(_, _, _, _, _, _, MitigationState),
    read_behind(MitigationState, mitigation_measures_appropriate, AppropriateRead),
    append(AppropriateRead, [communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language], Walk),
    first_unsure(Profile, Walk, Found),
    communication_final(Found, States, Result).

communication_final(unsure(Key, Pairs), _, Result) :-
    referral(Key, Pairs, Result).
communication_final(none, communication_states(AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState), Result) :-
    implements(je_dp_law_2018_art_20_p_6_c),
    communication_item(DelayState, DelayStatus),
    communication_item(LanguageState, LanguageStatus),
    communication_item(ContactState, ContactStatus),
    communication_item(ConsequencesState, ConsequencesStatus),
    communication_item(MeasuresState, MeasuresStatus),
    gated_item(MitigationState, AppropriateState, MitigationStatus),
    included_items([without_undue_delay - DelayStatus, nature_of_breach_in_clear_and_plain_language - LanguageStatus, contact_point - ContactStatus, likely_consequences - ConsequencesStatus, measures_taken_or_proposed - MeasuresStatus, mitigation_measures - MitigationStatus], Items),
    communication_outcome(Items, Result).

communication_item(value(false), included) :-
    implements(je_dp_law_2018_art_20_p_6).
communication_item(value(true), excluded) :-
    implements(je_dp_law_2018_art_20_p_6).

communication_outcome([], all_requirements_met) :-
    implements(je_dp_law_2018_art_20_p_6).
communication_outcome([Item|Items], requirements_not_met([Item|Items])) :-
    implements(je_dp_law_2018_art_20_p_6).

decide_breach_notification_verdict(request(Profile, HoursElapsed), breach_notification_verdict_verdict(Status, Citations)) :-
    breach_notification_verdict(Profile, HoursElapsed, Status, Citations).

breach_notification_verdict_status(Request, Status) :-
    decide_breach_notification_verdict(Request, breach_notification_verdict_verdict(Status, _Citations)).

breach_notification_verdict_decision_resolvable(Request) :-
    decide_breach_notification_verdict(Request, _Verdict).

breach_notification_verdict_checklist(request(Profile, HoursElapsed), Items) :-
    verdict_input_problems(Profile, HoursElapsed, Problems),
    checklist_from_problems(Problems, Profile, HoursElapsed, Items).

checklist_from_problems([Problem|Problems], _, _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(je_dp_law_2018_art_20_p_1))]).
checklist_from_problems([], Profile, HoursElapsed, [item(notification_duty_arises, DutyStatus, cite(je_dp_law_2018_art_20_p_1)), item(notification_in_writing, WritingStatus, cite(je_dp_law_2018_art_20_p_1)), item(notification_timing, TimingStatus, TimingCitation)]) :-
    key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    duty_row(RiskState, DutyStatus),
    key_state(Profile, notification_made_in_writing, WritingState),
    writing_row(WritingState, WritingStatus),
    period_side(HoursElapsed, Side),
    timing_row(Side, Profile, TimingStatus, TimingCitation).

duty_row(absent, unknown([breach_unlikely_to_result_in_risk])) :-
    implements(je_dp_law_2018_art_20_p_1).
duty_row(value(false), met) :-
    implements(je_dp_law_2018_art_20_p_1).
duty_row(value(true), unmet(breach_unlikely_to_result_in_risk)) :-
    implements(je_dp_law_2018_art_20_p_1).
duty_row(value(unsure), unknown([breach_unlikely_to_result_in_risk])) :-
    implements(je_dp_law_2018_art_20_p_1).

writing_row(absent, unknown([notification_made_in_writing])) :-
    implements(je_dp_law_2018_art_20_p_1).
writing_row(value(true), met) :-
    implements(je_dp_law_2018_art_20_p_1).
writing_row(value(false), unmet(not_in_writing)) :-
    implements(je_dp_law_2018_art_20_p_1).

timing_row(within, Profile, Status, cite(je_dp_law_2018_art_20_p_1)) :-
    implements(je_dp_law_2018_art_20_p_1),
    key_state(Profile, notification_made_without_undue_delay, DelayState),
    within_row(DelayState, Status).
timing_row(after, Profile, Status, cite(je_dp_law_2018_art_20_p_2)) :-
    implements(je_dp_law_2018_art_20_p_2),
    key_state(Profile, notification_accompanied_by_reasons_for_delay, ReasonsState),
    after_row(ReasonsState, Profile, Status).

within_row(absent, unknown([notification_made_without_undue_delay])) :-
    implements(je_dp_law_2018_art_20_p_1).
within_row(value(true), met) :-
    implements(je_dp_law_2018_art_20_p_1).
within_row(value(false), unmet(unduly_delayed)) :-
    implements(je_dp_law_2018_art_20_p_1).
within_row(value(unsure), unknown([notification_made_without_undue_delay])) :-
    implements(je_dp_law_2018_art_20_p_1).

after_row(absent, _, unknown([notification_accompanied_by_reasons_for_delay])) :-
    implements(je_dp_law_2018_art_20_p_2).
after_row(value(false), _, unmet(no_reasons_for_delay)) :-
    implements(je_dp_law_2018_art_20_p_2).
after_row(value(true), Profile, Status) :-
    implements(je_dp_law_2018_art_20_p_2),
    key_state(Profile, delay_justified_by_reasons, JustifiedState),
    reasons_row(JustifiedState, Status).

reasons_row(absent, unknown([delay_justified_by_reasons])) :-
    implements(je_dp_law_2018_art_20_p_2).
reasons_row(value(true), met) :-
    implements(je_dp_law_2018_art_20_p_2).
reasons_row(value(false), unknown([delay_justified_by_reasons])) :-
    implements(je_dp_law_2018_art_20_p_2).
reasons_row(value(unsure), unknown([delay_justified_by_reasons])) :-
    implements(je_dp_law_2018_art_20_p_2).

test(period_source_is_cited) :-
    notification_period_source(breach_notification_period_hours, [cite(je_dp_law_2018_art_20_p_1)|_]).
test(verdict_missing_risk_judgement) :-
    findall(Verdict - Citations, breach_notification_verdict([], 10, Verdict, Citations), Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_risk]) - []].
test(verdict_unlikely_risk_is_ineligible_however_late) :-
    findall(Verdict - Citations, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, Verdict, Citations), Answers),
    Answers == [ineligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(verdict_not_in_writing) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, false)], 200, Verdict, Citations),
    Verdict == notification_requirement_not_met(in_writing),
    Citations == [cite(je_dp_law_2018_art_20_p_1)].
test(verdict_writing_missing_although_risk_unsure) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, unsure)], 10, Verdict, Citations),
    Verdict == indeterminate([notification_made_in_writing]),
    Citations == [].
test(verdict_exactly_72_hours_is_in_time) :-
    findall(Verdict - Citations, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Citations), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(verdict_undue_delay_within_72_hours) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, false)], 30, Verdict, _),
    Verdict == notification_requirement_not_met(without_undue_delay).
test(verdict_73_hours_needs_reasons) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 73, Verdict, Citations),
    Verdict == indeterminate([notification_accompanied_by_reasons_for_delay]),
    Citations == [].
test(verdict_late_with_justified_reasons_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 73, Verdict, Citations),
    Verdict == eligible,
    Citations == [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)].
test(verdict_late_without_reasons) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 100, Verdict, Citations),
    Verdict == notification_requirement_not_met(reasons_for_delay),
    Citations == [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)].
test(verdict_late_unjustified_refers_with_timing_context) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 80, Verdict, Citations),
    Verdict == needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 80, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]),
    Citations == [].
test(verdict_negative_hours_is_wrong_type) :-
    breach_notification_verdict([], -1, Verdict, Citations),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Citations == [].
test(verdict_fraction_hours_is_wrong_type) :-
    breach_notification_verdict([], 145/2, Verdict, _),
    Verdict == input_problems([wrong_type(hours_elapsed)]).
test(verdict_unbound_hours_is_wrong_type) :-
    breach_notification_verdict([], _, Verdict, _),
    Verdict == input_problems([wrong_type(hours_elapsed)]).
test(obligation_party_role_first) :-
    findall(Obligation, notification_obligation([attribute(breach_unlikely_to_result_in_risk, false)], Obligation), Answers),
    Answers == [indeterminate([party_role])].
test(obligation_processor) :-
    notification_obligation([attribute(party_role, processor)], Obligation),
    Obligation == [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))].
test(obligation_authority_decision_missing) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure)], Obligation),
    Obligation == indeterminate([supervisory_authority_decision_on_communication]).
test(obligation_unlikely_risk_no_decision) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision)], Obligation),
    Obligation == [no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_6))].
test(obligation_high_risk_communicate) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation), Answers),
    Answers == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(obligation_subsequent_measures_decide_while_protection_absent) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), no_communication_required(cite(je_dp_law_2018_art_20_p_7))].
test(obligation_disproportionate_effort_public_communication) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))].
test(obligation_unsure_high_risk_refers) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, unsure), attribute(proportionate_protection_measures_applied_to_affected_data, true)], Obligation),
    Obligation == needs_legal_review(open_textured(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - unsure])]).
test(obligation_unsure_subsequent_measures_refers) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, unsure), attribute(communication_would_involve_disproportionate_effort, true)], Obligation),
    Obligation == needs_legal_review(open_textured(subsequent_measures_ensure_high_risk_no_longer_likely, cite(je_dp_law_2018_art_20_p_7_b)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, proportionate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - unsure])]).
test(obligation_authority_requirement_governs) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], Obligation),
    Obligation == [no_notification_required(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))].
test(obligation_unsure_risk_with_decision_refers) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure), attribute(supervisory_authority_decision_on_communication, decided_point_a_condition_met)], Obligation),
    Obligation == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]).
test(authority_content_all_given) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result), Answers),
    Answers == [all_requirements_met].
test(authority_content_missing_nature) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result),
    Result == requirements_not_met([nature_of_breach]).
test(authority_content_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], Result),
    Result == information_to_follow_in_phases([nature_of_breach]).
test(authority_content_names_phases_key) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result),
    Result == indeterminate([information_not_possible_to_provide_at_the_same_time]).
test(authority_content_phases_key_before_unsure_categories) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, unsure), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result),
    Result == indeterminate([information_not_possible_to_provide_at_the_same_time]).
test(authority_content_unsure_categories_refers) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, unsure), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result),
    Result == needs_legal_review(open_textured(categories_and_approximate_numbers_possible, cite(je_dp_law_2018_art_20_p_3_a)), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])]).
test(authority_content_first_absent_key) :-
    authority_notification_content_check([], Result),
    Result == indeterminate([notification_describes_nature_of_breach]).
test(communication_unduly_delayed) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Answers),
    Answers == [requirements_not_met([without_undue_delay])].
test(communication_mitigation_judgement_named_first) :-
    data_subject_communication_check([attribute(communication_describes_mitigation_measures, false)], Result),
    Result == indeterminate([mitigation_measures_appropriate]).
test(communication_unsure_language_refers) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, unsure), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, false), attribute(mitigation_measures_appropriate, false)], Result),
    Result == needs_legal_review(open_textured(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)), [inputs_relied_on([mitigation_measures_appropriate - false, communication_made_without_undue_delay - true, communication_describes_nature_in_clear_and_plain_language - unsure])]).
test(content_check_refuses_contradiction) :-
    data_subject_communication_check([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Result),
    Result == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).
test(facade_status_projects_verdict) :-
    breach_notification_verdict_status(request([attribute(breach_unlikely_to_result_in_risk, true)], 500), Status),
    Status == ineligible.
test(facade_checklist_rows) :-
    breach_notification_verdict_checklist(request([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 10), Items),
    Items == [item(notification_duty_arises, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_in_writing, met, cite(je_dp_law_2018_art_20_p_1)), item(notification_timing, met, cite(je_dp_law_2018_art_20_p_1))].
test(facade_resolvable) :-
    breach_notification_verdict_decision_resolvable(request([], 0)).

test(verdict_unlikely_risk_is_not_eligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, eligible, _).
test(verdict_late_is_never_ineligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 80, ineligible, _).
