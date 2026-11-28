% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, no_notification_required/1, notify_supervisory_authority/1, notify_controller/1, document_breach/1, communicate_to_data_subject/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, requirements_not_met/1, information_to_follow_in_phases/1, indeterminate/1, needs_legal_review/2, open_textured/2, input_problems/1, contradictory_inputs/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_kernel, [uk_gdpr_arts_33_34_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_citations, [implements/1]).

breach_notification_verdict_status_values([eligible, ineligible]).

no_notification_required(cite(_Key)).

notify_supervisory_authority(cite(_Key)).

notify_controller(cite(_Key)).

document_breach(cite(_Key)).

communicate_to_data_subject(cite(_Key)).

no_communication_required(cite(_Key)).

public_communication_or_similar_measure(cite(_Key)).

notification_requirement_not_met(without_undue_delay).
notification_requirement_not_met(reasons_for_delay).

requirements_not_met([_Item|_Items]).

information_to_follow_in_phases([_Item|_Items]).

indeterminate([_Key]).

needs_legal_review(open_textured(_Key, cite(_CitationKey)), _Context).

open_textured(_Key, cite(_CitationKey)).

input_problems([_Problem|_Problems]).

contradictory_inputs([_FirstKey, _SecondKey]).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, value(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

absent_scan([], complete).
absent_scan([Key - absent|_], missing(Key)).
absent_scan([_ - value(_)|Remaining], Scan) :-
    absent_scan(Remaining, Scan).

unsure_split([], none, []).
unsure_split([Key - unsure|_], found(Key), [Key - unsure]).
unsure_split([Key - Value|Remaining], Found, [Key - Value|Prefix]) :-
    settled_value(Value),
    unsure_split(Remaining, Found, Prefix).

settled_value(true).
settled_value(false).

referral_citation(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)).
referral_citation(breach_likely_to_result_in_high_risk, cite(uk_gdpr_art_34_1)).
referral_citation(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)).
referral_citation(notification_made_without_undue_delay, cite(uk_gdpr_art_33_1)).
referral_citation(appropriate_protection_measures_applied_to_affected_data, cite(uk_gdpr_art_34_3_a)).
referral_citation(subsequent_measures_ensure_high_risk_no_longer_likely, cite(uk_gdpr_art_34_3_b)).
referral_citation(communication_would_involve_disproportionate_effort, cite(uk_gdpr_art_34_3_c)).
referral_citation(categories_and_approximate_numbers_possible, cite(uk_gdpr_art_33_3_a)).
referral_citation(mitigation_measures_appropriate, cite(uk_gdpr_art_33_3_d)).
referral_citation(information_not_possible_to_provide_at_the_same_time, cite(uk_gdpr_art_33_4)).
referral_citation(communication_made_without_undue_delay, cite(uk_gdpr_art_34_1)).
referral_citation(communication_describes_nature_in_clear_and_plain_language, cite(uk_gdpr_art_34_2)).

risk_not_excluded(false).
risk_not_excluded(unsure).

hours_valid_t(Hours, false) :-
    var(Hours).
hours_valid_t(Hours, Truth) :-
    nonvar(Hours),
    catch((must_be(integer, Hours), Kind = integer_value), error(_, _), Kind = other_value),
    hours_kind_t(Kind, Hours, Truth).

hours_kind_t(integer_value, Hours, true) :-
    Hours >= 0.
hours_kind_t(integer_value, Hours, false) :-
    Hours < 0.
hours_kind_t(other_value, _, false).

hours_problems(Hours, Problems) :-
    hours_valid_t(Hours, Valid),
    hours_problem(Valid, Problems).

hours_problem(true, []).
hours_problem(false, [wrong_type(hours_elapsed)]).

period_window(Hours, within_period) :-
    implements(uk_gdpr_art_33_1),
    Hours #< 73.
period_window(Hours, after_period) :-
    implements(uk_gdpr_art_33_1),
    Hours #> 72.

breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, ProfileProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems),
    verdict_for_problems(Problems, Profile, HoursElapsed, Verdict, Citations).

verdict_for_problems([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
verdict_for_problems([], Profile, HoursElapsed, Verdict, Citations) :-
    key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    verdict_route(RiskState, HoursElapsed, Profile, Verdict, Citations).

verdict_route(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk]), []) :-
    implements(uk_gdpr_art_33_1).
verdict_route(value(true), _, _, ineligible, [cite(uk_gdpr_art_33_1)]) :-
    implements(uk_gdpr_art_33_1).
verdict_route(value(RiskValue), HoursElapsed, Profile, Verdict, Citations) :-
    implements(uk_gdpr_art_33_1),
    risk_not_excluded(RiskValue),
    period_window(HoursElapsed, Window),
    window_route(Window, RiskValue, HoursElapsed, Profile, Verdict, Citations).

window_route(within_period, RiskValue, HoursElapsed, Profile, Verdict, Citations) :-
    key_state(Profile, notification_made_without_undue_delay, DelayState),
    within_route(DelayState, RiskValue, HoursElapsed, Verdict, Citations).
window_route(after_period, RiskValue, HoursElapsed, Profile, Verdict, Citations) :-
    key_state(Profile, notification_accompanied_by_reasons_for_delay, ReasonsState),
    after_route(ReasonsState, RiskValue, HoursElapsed, Profile, Verdict, Citations).

within_route(absent, _, _, indeterminate([notification_made_without_undue_delay]), []) :-
    implements(uk_gdpr_art_33_1).
within_route(value(_), unsure, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(uk_gdpr_art_33_1).
within_route(value(unsure), false, HoursElapsed, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(uk_gdpr_art_33_1)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]), []) :-
    implements(uk_gdpr_art_33_1).
within_route(value(true), false, _, eligible, [cite(uk_gdpr_art_33_1)]) :-
    implements(uk_gdpr_art_33_1).
within_route(value(false), false, _, notification_requirement_not_met(without_undue_delay), [cite(uk_gdpr_art_33_1)]) :-
    implements(uk_gdpr_art_33_1).

after_route(absent, _, _, _, indeterminate([notification_accompanied_by_reasons_for_delay]), []) :-
    implements(uk_gdpr_art_33_1).
after_route(value(false), unsure, _, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(uk_gdpr_art_33_1).
after_route(value(false), false, _, _, notification_requirement_not_met(reasons_for_delay), [cite(uk_gdpr_art_33_1)]) :-
    implements(uk_gdpr_art_33_1).
after_route(value(true), RiskValue, HoursElapsed, Profile, Verdict, Citations) :-
    implements(uk_gdpr_art_33_1),
    key_state(Profile, delay_justified_by_reasons, JustifiedState),
    justified_route(JustifiedState, RiskValue, HoursElapsed, Verdict, Citations).

justified_route(absent, _, _, indeterminate([delay_justified_by_reasons]), []) :-
    implements(uk_gdpr_art_33_1).
justified_route(value(_), unsure, _, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []) :-
    implements(uk_gdpr_art_33_1).
justified_route(value(true), false, _, eligible, [cite(uk_gdpr_art_33_1)]) :-
    implements(uk_gdpr_art_33_1).
justified_route(value(JustifiedValue), false, HoursElapsed, needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - JustifiedValue])]), []) :-
    implements(uk_gdpr_art_33_1),
    delay_not_justified(JustifiedValue).

delay_not_justified(false).
delay_not_justified(unsure).

notification_obligation(Profile, Obligation) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems),
    obligation_for_problems(Problems, Profile, Obligation).

obligation_for_problems([Problem|Problems], _, input_problems([Problem|Problems])).
obligation_for_problems([], Profile, Obligation) :-
    key_state(Profile, party_role, RoleState),
    role_obligation(RoleState, Profile, Obligation).

role_obligation(absent, _, indeterminate([party_role])) :-
    implements(uk_gdpr_art_33_2).
role_obligation(value(processor), _, [notify_controller(cite(uk_gdpr_art_33_2))]) :-
    implements(uk_gdpr_art_33_2).
role_obligation(value(controller), Profile, Obligation) :-
    implements(uk_gdpr_art_33_1),
    key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    controller_obligation(RiskState, Profile, Obligation).

controller_obligation(absent, _, indeterminate([breach_unlikely_to_result_in_risk])) :-
    implements(uk_gdpr_art_33_1).
controller_obligation(value(RiskValue), Profile, Obligation) :-
    implements(uk_gdpr_art_34_4),
    key_state(Profile, supervisory_authority_decision_on_communication, DecisionState),
    decision_reading(DecisionState, Decision, Reading),
    communication_outcome(Decision, RiskValue, Profile, Outcome),
    obligation_answer(Outcome, RiskValue, Reading, Obligation).

decision_reading(absent, no_decision, defaulted) :-
    implements(uk_gdpr_art_34_4).
decision_reading(value(Decision), Decision, stated).

decision_term(required_communication, communicate_to_data_subject(cite(uk_gdpr_art_34_4))).
decision_term(decided_point_a_condition_met, no_communication_required(cite(uk_gdpr_art_34_4))).
decision_term(decided_point_b_condition_met, no_communication_required(cite(uk_gdpr_art_34_4))).
decision_term(decided_point_c_condition_met, public_communication_or_similar_measure(cite(uk_gdpr_art_34_4))).

communication_outcome(Decision, _, _, duty(DutyTerm, [])) :-
    implements(uk_gdpr_art_34_4),
    decision_term(Decision, DutyTerm).
communication_outcome(no_decision, true, _, duty(no_communication_required(cite(uk_gdpr_art_34_1)), [])) :-
    implements(uk_gdpr_art_34_1).
communication_outcome(no_decision, RiskValue, Profile, Outcome) :-
    implements(uk_gdpr_art_34_1),
    risk_not_excluded(RiskValue),
    key_state(Profile, breach_likely_to_result_in_high_risk, HighRiskState),
    high_risk_outcome(HighRiskState, Profile, Outcome).

high_risk_outcome(absent, _, missing(breach_likely_to_result_in_high_risk)) :-
    implements(uk_gdpr_art_34_1).
high_risk_outcome(value(false), _, duty(no_communication_required(cite(uk_gdpr_art_34_1)), [breach_likely_to_result_in_high_risk - false])) :-
    implements(uk_gdpr_art_34_1).
high_risk_outcome(value(HighRiskValue), Profile, Outcome) :-
    implements(uk_gdpr_art_34_3),
    high_risk_open(HighRiskValue),
    key_state(Profile, appropriate_protection_measures_applied_to_affected_data, ProtectionState),
    key_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, SubsequentState),
    key_state(Profile, communication_would_involve_disproportionate_effort, EffortState),
    condition_outcome(ProtectionState, SubsequentState, EffortState, ConditionOutcome),
    with_earlier_reads(ConditionOutcome, [breach_likely_to_result_in_high_risk - HighRiskValue], Outcome).

high_risk_open(true).
high_risk_open(unsure).

with_earlier_reads(missing(Key), _, missing(Key)).
with_earlier_reads(duty(DutyTerm, ReadPairs), EarlierPairs, duty(DutyTerm, AllPairs)) :-
    append(EarlierPairs, ReadPairs, AllPairs).
with_earlier_reads(pending(ReadPairs), EarlierPairs, pending(AllPairs)) :-
    append(EarlierPairs, ReadPairs, AllPairs).

condition_outcome(value(true), _, _, duty(no_communication_required(cite(uk_gdpr_art_34_3)), [])) :-
    implements(uk_gdpr_art_34_3_a).
condition_outcome(ProtectionState, value(true), _, duty(no_communication_required(cite(uk_gdpr_art_34_3)), [])) :-
    implements(uk_gdpr_art_34_3_b),
    not_true_state(ProtectionState).
condition_outcome(ProtectionState, SubsequentState, EffortState, Outcome) :-
    implements(uk_gdpr_art_34_3),
    not_true_state(ProtectionState),
    not_true_state(SubsequentState),
    absent_scan([appropriate_protection_measures_applied_to_affected_data - ProtectionState, subsequent_measures_ensure_high_risk_no_longer_likely - SubsequentState, communication_would_involve_disproportionate_effort - EffortState], Scan),
    scanned_conditions(Scan, ProtectionState, SubsequentState, EffortState, Outcome).

not_true_state(absent).
not_true_state(value(false)).
not_true_state(value(unsure)).

scanned_conditions(missing(Key), _, _, _, missing(Key)).
scanned_conditions(complete, value(ProtectionValue), value(SubsequentValue), value(EffortValue), Outcome) :-
    condition_values(ProtectionValue, SubsequentValue, EffortValue, Outcome).

condition_values(false, false, true, duty(public_communication_or_similar_measure(cite(uk_gdpr_art_34_3_c)), [appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - false, communication_would_involve_disproportionate_effort - true])) :-
    implements(uk_gdpr_art_34_3_c).
condition_values(false, false, false, duty(communicate_to_data_subject(cite(uk_gdpr_art_34_1)), [appropriate_protection_measures_applied_to_affected_data - false, subsequent_measures_ensure_high_risk_no_longer_likely - false, communication_would_involve_disproportionate_effort - false])) :-
    implements(uk_gdpr_art_34_1).
condition_values(ProtectionValue, SubsequentValue, EffortValue, pending([appropriate_protection_measures_applied_to_affected_data - ProtectionValue, subsequent_measures_ensure_high_risk_no_longer_likely - SubsequentValue, communication_would_involve_disproportionate_effort - EffortValue])) :-
    implements(uk_gdpr_art_34_3),
    memberd_t(unsure, [ProtectionValue, SubsequentValue, EffortValue], true).

obligation_answer(missing(Key), _, _, indeterminate([Key])).
obligation_answer(duty(DutyTerm, ReadPairs), RiskValue, Reading, Obligation) :-
    unsure_split([breach_unlikely_to_result_in_risk - RiskValue|ReadPairs], Found, Prefix),
    duty_answer(Found, DutyTerm, RiskValue, Prefix, Reading, Obligation).
obligation_answer(pending(ReadPairs), RiskValue, Reading, Obligation) :-
    unsure_split([breach_unlikely_to_result_in_risk - RiskValue|ReadPairs], found(Key), Prefix),
    obligation_referral(Key, Prefix, Reading, Obligation).

duty_answer(found(Key), _, _, Prefix, Reading, Obligation) :-
    obligation_referral(Key, Prefix, Reading, Obligation).
duty_answer(none, DutyTerm, RiskValue, _, Reading, [NotificationTerm, document_breach(cite(uk_gdpr_art_33_5)), DutyTerm|Tail]) :-
    implements(uk_gdpr_art_33_5),
    notification_term(RiskValue, NotificationTerm),
    default_tail(Reading, Tail).

notification_term(true, no_notification_required(cite(uk_gdpr_art_33_1))) :-
    implements(uk_gdpr_art_33_1).
notification_term(false, NotificationTerm) :-
    implements(uk_gdpr_art_33_1),
    commission_notification(NotificationTerm).

commission_notification(notify_supervisory_authority(cite(uk_gdpr_art_33_1))) :-
    implements(uk_gdpr_art_4_1_a2a).

default_tail(defaulted, [inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]) :-
    implements(uk_gdpr_art_34_4).
default_tail(stated, []).

obligation_referral(Key, Prefix, Reading, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    referral_citation(Key, Citation),
    with_default(Reading, Prefix, Pairs).

with_default(stated, Pairs, Pairs).
with_default(defaulted, Prefix, Pairs) :-
    risk_split(Prefix, RiskPairs, OtherPairs),
    append(RiskPairs, [supervisory_authority_decision_on_communication - no_decision|OtherPairs], Pairs).

risk_split([], [], []).
risk_split([Key - Value|Remaining], [Key - Value|RiskPairs], OtherPairs) :-
    risk_key(Key),
    risk_split(Remaining, RiskPairs, OtherPairs).
risk_split([Key - Value|Remaining], [], [Key - Value|Remaining]) :-
    measure_key(Key).

risk_key(breach_unlikely_to_result_in_risk).
risk_key(breach_likely_to_result_in_high_risk).

measure_key(appropriate_protection_measures_applied_to_affected_data).
measure_key(subsequent_measures_ensure_high_risk_no_longer_likely).
measure_key(communication_would_involve_disproportionate_effort).

rules_out_t(value(false), true).
rules_out_t(value(true), false).
rules_out_t(value(unsure), false).
rules_out_t(absent, false).

excluded_entries(true, _, []).
excluded_entries(false, Entry, [Entry]).

false_crisp_entries(value(false), Entry, [Entry]).
false_crisp_entries(value(true), _, []).
false_crisp_entries(absent, _, []).

judgement_read(value(false), Key, value(Value), [Key - Value]).
judgement_read(value(true), _, _, []).
judgement_read(absent, _, _, []).

crisp_item(value(false), Item, [Item]).
crisp_item(value(true), _, []).

contact_point_item(State, Items) :-
    implements(uk_gdpr_art_33_3_b),
    crisp_item(State, contact_point, Items).

likely_consequences_item(State, Items) :-
    implements(uk_gdpr_art_33_3_c),
    crisp_item(State, likely_consequences, Items).

judged_item(value(false), value(true), Item, [Item]).
judged_item(value(false), value(false), _, []).
judged_item(value(true), _, _, []).
judged_item(absent, _, _, []).

content_referral(Key, Pairs, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    referral_citation(Key, Citation).

authority_notification_content_check(Profile, Result) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems),
    notification_check_for_problems(Problems, Profile, Result).

notification_check_for_problems([Problem|Problems], _, input_problems([Problem|Problems])).
notification_check_for_problems([], Profile, Result) :-
    notification_content(Profile, Result).

notification_content(Profile, Result) :-
    implements(uk_gdpr_art_33_3),
    key_state(Profile, notification_describes_nature_of_breach, NatureState),
    key_state(Profile, notification_gives_categories_and_approximate_numbers, CategoriesState),
    key_state(Profile, categories_and_approximate_numbers_possible, PossibleState),
    key_state(Profile, notification_gives_contact_point, ContactState),
    key_state(Profile, notification_describes_likely_consequences, ConsequencesState),
    key_state(Profile, notification_describes_measures_taken_or_proposed, MeasuresState),
    key_state(Profile, notification_describes_mitigation_measures, MitigationState),
    key_state(Profile, mitigation_measures_appropriate, AppropriateState),
    key_state(Profile, information_not_possible_to_provide_at_the_same_time, PhasesState),
    States = notification_states(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, PhasesState),
    notification_needed_keys(States, NeededKeys),
    absent_scan(NeededKeys, Scan),
    notification_scanned(Scan, States, Result).

notification_needed_keys(notification_states(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, PhasesState), NeededKeys) :-
    implements(uk_gdpr_art_33_4),
    rules_out_t(PossibleState, CategoriesRuledOut),
    excluded_entries(CategoriesRuledOut, notification_gives_categories_and_approximate_numbers - CategoriesState, CategoriesEntries),
    false_crisp_entries(CategoriesState, categories_and_approximate_numbers_possible - PossibleState, PossibleEntries),
    rules_out_t(AppropriateState, MitigationRuledOut),
    excluded_entries(MitigationRuledOut, notification_describes_mitigation_measures - MitigationState, MitigationEntries),
    false_crisp_entries(MitigationState, mitigation_measures_appropriate - AppropriateState, AppropriateEntries),
    crisp_open_count(NatureState, NatureCount),
    judged_open_count(CategoriesState, PossibleState, CategoriesCount),
    crisp_open_count(ContactState, ContactCount),
    crisp_open_count(ConsequencesState, ConsequencesCount),
    crisp_open_count(MeasuresState, MeasuresCount),
    judged_open_count(MitigationState, AppropriateState, MitigationCount),
    sum_list([NatureCount, CategoriesCount, ContactCount, ConsequencesCount, MeasuresCount, MitigationCount], OpenCount),
    phases_entries(OpenCount, information_not_possible_to_provide_at_the_same_time - PhasesState, PhasesEntries),
    append([[notification_describes_nature_of_breach - NatureState], CategoriesEntries, PossibleEntries, [notification_gives_contact_point - ContactState, notification_describes_likely_consequences - ConsequencesState, notification_describes_measures_taken_or_proposed - MeasuresState], MitigationEntries, AppropriateEntries, PhasesEntries], NeededKeys).

crisp_open_count(absent, 1).
crisp_open_count(value(false), 1).
crisp_open_count(value(true), 0).

judged_open_count(CrispState, JudgementState, Count) :-
    rules_out_t(JudgementState, RuledOut),
    judged_open(RuledOut, CrispState, Count).

judged_open(true, _, 0).
judged_open(false, CrispState, Count) :-
    crisp_open_count(CrispState, Count).

phases_entries(Count, _, []) :-
    Count #= 0.
phases_entries(Count, Entry, [Entry]) :-
    Count #>= 1.

notification_scanned(missing(Key), _, indeterminate([Key])).
notification_scanned(complete, States, Result) :-
    States = notification_states(_, CategoriesState, PossibleState, _, _, _, MitigationState, AppropriateState, _),
    judgement_read(CategoriesState, categories_and_approximate_numbers_possible, PossibleState, PossiblePairs),
    judgement_read(MitigationState, mitigation_measures_appropriate, AppropriateState, AppropriatePairs),
    append(PossiblePairs, AppropriatePairs, ReadPairs),
    unsure_split(ReadPairs, Found, Prefix),
    notification_judged(Found, Prefix, ReadPairs, States, Result).

notification_judged(found(Key), Prefix, _, _, Result) :-
    content_referral(Key, Prefix, Result).
notification_judged(none, _, ReadPairs, States, Result) :-
    notification_items(States, Items),
    notification_items_result(Items, ReadPairs, States, Result).

notification_items(notification_states(NatureState, CategoriesState, PossibleState, ContactState, ConsequencesState, MeasuresState, MitigationState, AppropriateState, _), Items) :-
    implements(uk_gdpr_art_33_3),
    crisp_item(NatureState, nature_of_breach, NatureItems),
    judged_item(CategoriesState, PossibleState, categories_and_approximate_numbers, CategoriesItems),
    contact_point_item(ContactState, ContactItems),
    likely_consequences_item(ConsequencesState, ConsequencesItems),
    crisp_item(MeasuresState, measures_taken_or_proposed, MeasuresItems),
    judged_item(MitigationState, AppropriateState, mitigation_measures, MitigationItems),
    append([NatureItems, CategoriesItems, ContactItems, ConsequencesItems, MeasuresItems, MitigationItems], Items).

notification_items_result([], _, _, all_requirements_met) :-
    implements(uk_gdpr_art_33_3).
notification_items_result([Item|Items], ReadPairs, notification_states(_, _, _, _, _, _, _, _, value(PhasesValue)), Result) :-
    implements(uk_gdpr_art_33_4),
    phases_result(PhasesValue, [Item|Items], ReadPairs, Result).

phases_result(unsure, _, ReadPairs, Result) :-
    append(ReadPairs, [information_not_possible_to_provide_at_the_same_time - unsure], Pairs),
    content_referral(information_not_possible_to_provide_at_the_same_time, Pairs, Result).
phases_result(true, Items, _, information_to_follow_in_phases(Items)) :-
    implements(uk_gdpr_art_33_4).
phases_result(false, Items, _, requirements_not_met(Items)) :-
    implements(uk_gdpr_art_33_4).

data_subject_communication_check(Profile, Result) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems),
    communication_check_for_problems(Problems, Profile, Result).

communication_check_for_problems([Problem|Problems], _, input_problems([Problem|Problems])).
communication_check_for_problems([], Profile, Result) :-
    communication_content(Profile, Result).

communication_content(Profile, Result) :-
    implements(uk_gdpr_art_34_2),
    key_state(Profile, mitigation_measures_appropriate, AppropriateState),
    key_state(Profile, communication_made_without_undue_delay, DelayState),
    key_state(Profile, communication_describes_nature_in_clear_and_plain_language, LanguageState),
    key_state(Profile, communication_gives_contact_point, ContactState),
    key_state(Profile, communication_describes_likely_consequences, ConsequencesState),
    key_state(Profile, communication_describes_measures_taken_or_proposed, MeasuresState),
    key_state(Profile, communication_describes_mitigation_measures, MitigationState),
    false_crisp_entries(MitigationState, mitigation_measures_appropriate - AppropriateState, AppropriateEntries),
    rules_out_t(AppropriateState, MitigationRuledOut),
    excluded_entries(MitigationRuledOut, communication_describes_mitigation_measures - MitigationState, MitigationEntries),
    append([AppropriateEntries, [communication_made_without_undue_delay - DelayState, communication_describes_nature_in_clear_and_plain_language - LanguageState, communication_gives_contact_point - ContactState, communication_describes_likely_consequences - ConsequencesState, communication_describes_measures_taken_or_proposed - MeasuresState], MitigationEntries], NeededKeys),
    absent_scan(NeededKeys, Scan),
    communication_scanned(Scan, communication_states(AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState), Result).

communication_scanned(missing(Key), _, indeterminate([Key])).
communication_scanned(complete, States, Result) :-
    States = communication_states(AppropriateState, value(DelayValue), value(LanguageValue), _, _, _, MitigationState),
    judgement_read(MitigationState, mitigation_measures_appropriate, AppropriateState, AppropriatePairs),
    append(AppropriatePairs, [communication_made_without_undue_delay - DelayValue, communication_describes_nature_in_clear_and_plain_language - LanguageValue], ReadPairs),
    unsure_split(ReadPairs, Found, Prefix),
    communication_judged(Found, Prefix, States, Result).

communication_judged(found(Key), Prefix, _, Result) :-
    content_referral(Key, Prefix, Result).
communication_judged(none, _, States, Result) :-
    communication_items(States, Items),
    communication_items_result(Items, Result).

communication_items(communication_states(AppropriateState, DelayState, LanguageState, ContactState, ConsequencesState, MeasuresState, MitigationState), Items) :-
    implements(uk_gdpr_art_34_1),
    crisp_item(DelayState, without_undue_delay, DelayItems),
    crisp_item(LanguageState, nature_of_breach_in_clear_and_plain_language, LanguageItems),
    contact_point_item(ContactState, ContactItems),
    likely_consequences_item(ConsequencesState, ConsequencesItems),
    crisp_item(MeasuresState, measures_taken_or_proposed, MeasuresItems),
    judged_item(MitigationState, AppropriateState, mitigation_measures, MitigationItems),
    append([DelayItems, LanguageItems, ContactItems, ConsequencesItems, MeasuresItems, MitigationItems], Items).

communication_items_result([], all_requirements_met) :-
    implements(uk_gdpr_art_34_2).
communication_items_result([Item|Items], requirements_not_met([Item|Items])) :-
    implements(uk_gdpr_art_34_2).

decide_breach_notification_verdict(Profile - HoursElapsed, breach_notification_verdict_verdict(Status, Citations)) :-
    breach_notification_verdict(Profile, HoursElapsed, Status, Citations).

breach_notification_verdict_status(Request, Status) :-
    decide_breach_notification_verdict(Request, breach_notification_verdict_verdict(Status, _Citations)).

breach_notification_verdict_checklist(Profile - HoursElapsed, [item(notification_period, Window, [cite(uk_gdpr_art_33_1)]), item(notification_to_the_commission, Status, Citations)]) :-
    hours_window(HoursElapsed, Window),
    decide_breach_notification_verdict(Profile - HoursElapsed, breach_notification_verdict_verdict(Status, Citations)).

hours_window(HoursElapsed, Window) :-
    hours_valid_t(HoursElapsed, Valid),
    valid_window(Valid, HoursElapsed, Window).

valid_window(true, HoursElapsed, Window) :-
    period_window(HoursElapsed, Window).
valid_window(false, _, not_assessed).

breach_notification_verdict_decision_resolvable(Request) :-
    decide_breach_notification_verdict(Request, _Verdict).

test(verdict_unlikely_risk_is_ineligible_however_late) :-
    findall(Verdict - Citations, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, Verdict, Citations), Answers),
    Answers == [ineligible - [cite(uk_gdpr_art_33_1)]].
test(verdict_missing_risk_judgement_is_named) :-
    breach_notification_verdict([], 10, Verdict, Citations),
    Verdict == indeterminate([breach_unlikely_to_result_in_risk]),
    Citations == [].
test(verdict_exactly_seventy_two_hours_is_in_time) :-
    findall(Verdict, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72, Verdict, _), Verdicts),
    Verdicts == [eligible].
test(verdict_inside_the_period_unduly_delayed) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, false)], 10, Verdict, Citations),
    Verdict == notification_requirement_not_met(without_undue_delay),
    Citations == [cite(uk_gdpr_art_33_1)].
test(verdict_seventy_three_hours_without_reasons) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, Verdict, _),
    Verdict == notification_requirement_not_met(reasons_for_delay).
test(verdict_late_with_justifying_reasons_is_eligible) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, true)], 100, Verdict, _),
    Verdict == eligible.
test(verdict_late_with_unjustifying_reasons_refers_with_timing_context) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 80, Verdict, Citations),
    Verdict == needs_legal_review(open_textured(delay_justified_by_reasons, cite(uk_gdpr_art_33_1)), [inputs_relied_on([hours_elapsed - 80, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]),
    Citations == [].
test(verdict_unsure_risk_names_the_absent_delay_key) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, unsure)], 5, Verdict, _),
    Verdict == indeterminate([notification_made_without_undue_delay]).
test(verdict_unsure_risk_refers_on_the_risk) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, unsure), attribute(notification_made_without_undue_delay, true)], 5, Verdict, _),
    Verdict == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]).
test(verdict_negative_hours_is_wrong_type) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false)], -1, Verdict, Citations),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Citations == [].
test(verdict_non_integer_hours_is_wrong_type) :-
    breach_notification_verdict([], hours, Verdict, _),
    Verdict == input_problems([wrong_type(hours_elapsed)]).
test(obligation_processor_notifies_the_controller) :-
    findall(Obligation, notification_obligation([attribute(party_role, processor)], Obligation), Answers),
    Answers == [[notify_controller(cite(uk_gdpr_art_33_2))]].
test(obligation_missing_role_is_named) :-
    notification_obligation([], Obligation),
    Obligation == indeterminate([party_role]).
test(obligation_unlikely_risk_defaulted_decision) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], Obligation), Answers),
    Answers == [[no_notification_required(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])]].
test(obligation_high_risk_without_conditions_communicates) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation),
    Obligation == [notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_1))].
test(obligation_protection_measures_decide_with_other_keys_absent) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(appropriate_protection_measures_applied_to_affected_data, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), no_communication_required(cite(uk_gdpr_art_34_3)), inputs_relied_on([supervisory_authority_decision_on_communication - no_decision])].
test(obligation_disproportionate_effort_gives_public_communication) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(appropriate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, true)], Obligation),
    Obligation == [notify_supervisory_authority(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), public_communication_or_similar_measure(cite(uk_gdpr_art_34_3_c))].
test(obligation_first_absent_condition_is_named) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, unsure), attribute(appropriate_protection_measures_applied_to_affected_data, unsure), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false)], Obligation),
    Obligation == indeterminate([communication_would_involve_disproportionate_effort]).
test(obligation_unsure_condition_refers_with_default_pair) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_likely_to_result_in_high_risk, true), attribute(appropriate_protection_measures_applied_to_affected_data, unsure), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation),
    Obligation == needs_legal_review(open_textured(appropriate_protection_measures_applied_to_affected_data, cite(uk_gdpr_art_34_3_a)), [inputs_relied_on([breach_unlikely_to_result_in_risk - false, breach_likely_to_result_in_high_risk - true, supervisory_authority_decision_on_communication - no_decision, appropriate_protection_measures_applied_to_affected_data - unsure])]).
test(obligation_unsure_risk_refers_on_the_risk) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure), attribute(breach_likely_to_result_in_high_risk, false)], Obligation),
    Obligation == needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure, supervisory_authority_decision_on_communication - no_decision])]).
test(obligation_missing_high_risk_is_named) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], Obligation),
    Obligation == indeterminate([breach_likely_to_result_in_high_risk]).
test(obligation_decision_of_the_commission_governs) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true), attribute(supervisory_authority_decision_on_communication, required_communication)], Obligation),
    Obligation == [no_notification_required(cite(uk_gdpr_art_33_1)), document_breach(cite(uk_gdpr_art_33_5)), communicate_to_data_subject(cite(uk_gdpr_art_34_4))].
test(obligation_unsure_decision_is_wrong_type) :-
    notification_obligation([attribute(party_role, controller), attribute(supervisory_authority_decision_on_communication, unsure)], Obligation),
    Obligation == input_problems([wrong_type(supervisory_authority_decision_on_communication)]).
test(notification_content_complete) :-
    findall(Result, authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(notification_content_missing_item_needs_the_phases_key) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true)], Result),
    Result == indeterminate([information_not_possible_to_provide_at_the_same_time]).
test(notification_content_missing_item_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], Result),
    Result == information_to_follow_in_phases([nature_of_breach]).
test(notification_content_missing_contact_and_consequences) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, false), attribute(notification_describes_likely_consequences, false), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result),
    Result == requirements_not_met([contact_point, likely_consequences]).
test(notification_content_unsure_possibility_refers) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_gives_categories_and_approximate_numbers, false), attribute(categories_and_approximate_numbers_possible, unsure), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, false)], Result),
    Result == needs_legal_review(open_textured(categories_and_approximate_numbers_possible, cite(uk_gdpr_art_33_3_a)), [inputs_relied_on([categories_and_approximate_numbers_possible - unsure])]).
test(notification_content_empty_profile_names_the_first_key) :-
    authority_notification_content_check([], Result),
    Result == indeterminate([notification_describes_nature_of_breach]).
test(communication_content_complete) :-
    findall(Result, data_subject_communication_check([attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result), Results),
    Results == [all_requirements_met].
test(communication_content_late) :-
    data_subject_communication_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, true)], Result),
    Result == requirements_not_met([without_undue_delay]).
test(communication_content_names_mitigation_judgement_first) :-
    data_subject_communication_check([attribute(communication_describes_mitigation_measures, false)], Result),
    Result == indeterminate([mitigation_measures_appropriate]).
test(communication_content_unsure_delay_refers) :-
    data_subject_communication_check([attribute(mitigation_measures_appropriate, true), attribute(communication_made_without_undue_delay, unsure), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true), attribute(communication_describes_mitigation_measures, false)], Result),
    Result == needs_legal_review(open_textured(communication_made_without_undue_delay, cite(uk_gdpr_art_34_1)), [inputs_relied_on([mitigation_measures_appropriate - true, communication_made_without_undue_delay - unsure])]).
test(communication_content_inappropriate_mitigation_not_needed) :-
    data_subject_communication_check([attribute(mitigation_measures_appropriate, false), attribute(communication_made_without_undue_delay, true), attribute(communication_describes_nature_in_clear_and_plain_language, true), attribute(communication_gives_contact_point, true), attribute(communication_describes_likely_consequences, true), attribute(communication_describes_measures_taken_or_proposed, true)], Result),
    Result == all_requirements_met.
test(facade_decides_the_request) :-
    decide_breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)] - 3, Verdict),
    Verdict == breach_notification_verdict_verdict(ineligible, [cite(uk_gdpr_art_33_1)]).
test(facade_checklist_rows) :-
    breach_notification_verdict_checklist([attribute(breach_unlikely_to_result_in_risk, true)] - 90, Items),
    Items == [item(notification_period, after_period, [cite(uk_gdpr_art_33_1)]), item(notification_to_the_commission, ineligible, [cite(uk_gdpr_art_33_1)])].

test(verdict_seventy_two_hours_is_not_the_reasons_route, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72, notification_requirement_not_met(_), _).
