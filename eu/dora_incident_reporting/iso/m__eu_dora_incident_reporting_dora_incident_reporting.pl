% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_dora_incident_reporting, [decide_dora_incident_reporting/2, dora_incident_reporting_status/2, dora_incident_reporting_checklist/2, dora_incident_reporting_decision_resolvable/1, dora_incident_reporting_status_values/1, major_ict_incident_status/3, dora_reporting_steps/2, client_information_status/3, initial_notification_timeliness/5, intermediate_report_timeliness/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [date_diff/3, timedelta/3, datetime/7]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).
:- use_module(m__eu_dora_incident_reporting_citations, [implements/1]).

dora_incident_reporting_status_values([major, not_major]).

other_threshold_keys([clients_financial_counterparts_and_transactions_threshold_met, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, geographical_spread_threshold_met, data_losses_impact_threshold_met, economic_impact_threshold_met]).

referral_row(critical_services_affected, cite(eu_reg_2024_1772_art_6)).
referral_row(data_losses_malicious_access_threshold_met, cite(eu_reg_2024_1772_art_9_5_b)).
referral_row(clients_financial_counterparts_and_transactions_threshold_met, cite(eu_reg_2024_1772_art_9_1)).
referral_row(reputational_impact_threshold_met, cite(eu_reg_2024_1772_art_9_2)).
referral_row(duration_and_service_downtime_threshold_met, cite(eu_reg_2024_1772_art_9_3)).
referral_row(geographical_spread_threshold_met, cite(eu_reg_2024_1772_art_9_4)).
referral_row(data_losses_impact_threshold_met, cite(eu_reg_2024_1772_art_9_5_a)).
referral_row(economic_impact_threshold_met, cite(eu_reg_2024_1772_art_9_6)).
referral_row(impact_on_financial_interests_of_clients, cite(eu_reg_2022_2554_art_19_3)).

major_referral_inputs([critical_services_affected, data_losses_malicious_access_threshold_met, clients_financial_counterparts_and_transactions_threshold_met, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, geographical_spread_threshold_met, data_losses_impact_threshold_met, economic_impact_threshold_met]).

client_referral_inputs([critical_services_affected, data_losses_malicious_access_threshold_met, clients_financial_counterparts_and_transactions_threshold_met, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, geographical_spread_threshold_met, data_losses_impact_threshold_met, economic_impact_threshold_met, impact_on_financial_interests_of_clients]).

report_time_limit_row(initial_notification, cite(eu_reg_2025_301_art_5_1_a)).
report_time_limit_row(intermediate_report, cite(eu_reg_2025_301_art_5_1_b)).
report_time_limit_row(updated_intermediate_report, cite(eu_reg_2025_301_art_5_1_b)).
report_time_limit_row(final_report, cite(eu_reg_2025_301_art_5_1_c)).

key_state(Profile, InputKey, absent) :-
    profile_lacks(Profile, InputKey).
key_state(Profile, InputKey, Value) :-
    profile_has(Profile, InputKey),
    profile_get(Profile, InputKey, Value).

not_false_state(true).
not_false_state(unsure).
not_false_state(absent).

undecided_state(unsure).
undecided_state(absent).

criteria_read_state(false).
criteria_read_state(absent).

relied_on_pairs(Profile, Inputs, Pairs) :-
    findall(InputKey - Value, (member(InputKey, Inputs), profile_has(Profile, InputKey), profile_get(Profile, InputKey, Value)), Pairs).

other_threshold_counts(Profile, OtherPairs, TrueCount, NotFalseCount) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    other_threshold_keys(OtherKeys),
    findall(OtherKey - OtherState, (member(OtherKey, OtherKeys), key_state(Profile, OtherKey, OtherState)), OtherPairs),
    findall(TrueKey, member(TrueKey - true, OtherPairs), TrueKeys),
    length(TrueKeys, TrueCount),
    findall(OpenKey, (member(OpenKey - OpenState, OtherPairs), not_false_state(OpenState)), NotFalseKeys),
    length(NotFalseKeys, NotFalseCount).

threshold_part(Profile, ThresholdPart, MaliciousState, NotFalseCount, OtherPairs) :-
    implements(eu_reg_2024_1772_art_8_1),
    key_state(Profile, data_losses_malicious_access_threshold_met, MaliciousState),
    other_threshold_counts(Profile, OtherPairs, TrueCount, NotFalseCount),
    threshold_part_value(MaliciousState, TrueCount, NotFalseCount, ThresholdPart).

threshold_part_value(true, _, _, met) :-
    implements(eu_reg_2024_1772_art_8_1_a).
threshold_part_value(false, TrueCount, _, met) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    TrueCount #>= 2.
threshold_part_value(false, TrueCount, NotFalseCount, open) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    TrueCount #< 2,
    NotFalseCount #>= 2.
threshold_part_value(false, _, NotFalseCount, fails) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    NotFalseCount #< 2.
threshold_part_value(MaliciousState, TrueCount, _, met) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    undecided_state(MaliciousState),
    TrueCount #>= 2.
threshold_part_value(MaliciousState, TrueCount, _, open) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    undecided_state(MaliciousState),
    TrueCount #< 2.

major_outcome(Profile, major_by_classification) :-
    implements(eu_reg_2022_2554_art_18_1),
    key_state(Profile, incident_classified_as_major, true).
major_outcome(Profile, Outcome) :-
    implements(eu_reg_2024_1772_art_8_1),
    key_state(Profile, incident_classified_as_major, ClassificationState),
    criteria_read_state(ClassificationState),
    key_state(Profile, critical_services_affected, CriticalState),
    threshold_part(Profile, ThresholdPart, MaliciousState, NotFalseCount, OtherPairs),
    criteria_outcome(CriticalState, ThresholdPart, MaliciousState, NotFalseCount, OtherPairs, Outcome).

criteria_outcome(false, _, _, _, _, not_major) :-
    implements(eu_reg_2024_1772_art_8_1).
criteria_outcome(CriticalState, fails, _, _, _, not_major) :-
    implements(eu_reg_2024_1772_art_8_1),
    not_false_state(CriticalState).
criteria_outcome(true, met, _, _, _, major) :-
    implements(eu_reg_2024_1772_art_8_1).
criteria_outcome(CriticalState, ThresholdPart, MaliciousState, NotFalseCount, OtherPairs, Outcome) :-
    implements(eu_reg_2024_1772_art_8_1),
    unresolved_combination(CriticalState, ThresholdPart),
    critical_services_open(CriticalState, CriticalOpen),
    threshold_open(ThresholdPart, MaliciousState, NotFalseCount, OtherPairs, ThresholdOpen),
    append(CriticalOpen, ThresholdOpen, OpenPairs),
    first_absent(OpenPairs, FirstAbsent),
    open_outcome(FirstAbsent, OpenPairs, Outcome).

unresolved_combination(true, open).
unresolved_combination(unsure, met).
unresolved_combination(unsure, open).
unresolved_combination(absent, met).
unresolved_combination(absent, open).

critical_services_open(true, []).
critical_services_open(unsure, [critical_services_affected - unsure]).
critical_services_open(absent, [critical_services_affected - absent]).

threshold_open(met, _, _, _, []).
threshold_open(open, MaliciousState, NotFalseCount, OtherPairs, ThresholdOpen) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    malicious_access_open(MaliciousState, MaliciousOpen),
    others_open(NotFalseCount, OtherPairs, OthersOpen),
    append(MaliciousOpen, OthersOpen, ThresholdOpen).

malicious_access_open(true, []).
malicious_access_open(false, []).
malicious_access_open(unsure, [data_losses_malicious_access_threshold_met - unsure]).
malicious_access_open(absent, [data_losses_malicious_access_threshold_met - absent]).

others_open(NotFalseCount, OtherPairs, OthersOpen) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    NotFalseCount #>= 2,
    findall(OpenKey - OpenState, (member(OpenKey - OpenState, OtherPairs), undecided_state(OpenState)), OthersOpen).
others_open(NotFalseCount, _, []) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    NotFalseCount #< 2.

first_absent([], none).
first_absent([InputKey - absent|_], found(InputKey)).
first_absent([_ - unsure|RemainingPairs], FirstAbsent) :-
    first_absent(RemainingPairs, FirstAbsent).

open_outcome(found(InputKey), _, missing(InputKey)).
open_outcome(none, [InputKey - _|_], refer(InputKey)).

major_ict_incident_status(Profile, Status, Citations) :-
    dora_incident_reporting_input_problems(Profile, Problems),
    major_status_answer(Problems, Profile, Status, Citations).

major_status_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
major_status_answer([], Profile, Status, Citations) :-
    major_outcome(Profile, Outcome),
    major_referral_inputs(Inputs),
    outcome_status(Outcome, Profile, Inputs, Status, Citations).

outcome_status(major_by_classification, _, _, major, [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]) :-
    implements(eu_reg_2022_2554_art_18_1).
outcome_status(major, _, _, major, [cite(eu_reg_2024_1772_art_8_1)]) :-
    implements(eu_reg_2024_1772_art_8_1).
outcome_status(not_major, _, _, not_major, [cite(eu_reg_2024_1772_art_8_1)]) :-
    implements(eu_reg_2024_1772_art_8_1).
outcome_status(missing(InputKey), _, _, indeterminate([InputKey]), []).
outcome_status(refer(InputKey), Profile, Inputs, needs_legal_review(open_textured(InputKey, Citation), [inputs_relied_on(Pairs)]), []) :-
    referral_row(InputKey, Citation),
    relied_on_pairs(Profile, Inputs, Pairs).

dora_reporting_steps(Profile, Steps) :-
    dora_incident_reporting_input_problems(Profile, Problems),
    reporting_steps_answer(Problems, Profile, Steps).

reporting_steps_answer([Problem|Problems], _, input_problems([Problem|Problems])).
reporting_steps_answer([], Profile, Steps) :-
    major_outcome(Profile, Outcome),
    outcome_steps(Outcome, Profile, Steps).

outcome_steps(major_by_classification, _, Steps) :-
    implements(eu_reg_2022_2554_art_19_1),
    major_reporting_steps(Steps).
outcome_steps(major, _, Steps) :-
    implements(eu_reg_2022_2554_art_19_1),
    major_reporting_steps(Steps).
outcome_steps(not_major, _, []) :-
    implements(eu_reg_2022_2554_art_19_1).
outcome_steps(missing(InputKey), _, indeterminate([InputKey])).
outcome_steps(refer(InputKey), Profile, Status) :-
    major_referral_inputs(Inputs),
    outcome_status(refer(InputKey), Profile, Inputs, Status, _).

major_reporting_steps([InitialStep, IntermediateStep, UpdatedStep, FinalStep]) :-
    implements(eu_reg_2022_2554_art_19_1),
    step_due_for(initial_notification, InitialStep),
    step_due_for(intermediate_report, IntermediateStep),
    step_due_for(updated_intermediate_report, UpdatedStep),
    step_due_for(final_report, FinalStep).

step_due_for(initial_notification, step_due(initial_notification, hours_after_classification_and_awareness(ClassificationHours, AwarenessHours), Citation)) :-
    implements(eu_reg_2022_2554_art_19_4_a),
    report_time_limit_row(initial_notification, Citation),
    ClassificationHours #= 4,
    AwarenessHours #= 24.
step_due_for(intermediate_report, step_due(intermediate_report, hours_after_initial_notification(IntermediateHours), Citation)) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    report_time_limit_row(intermediate_report, Citation),
    IntermediateHours #= 72.
step_due_for(updated_intermediate_report, step_due(updated_intermediate_report, when_regular_activities_recovered, Citation)) :-
    implements(eu_reg_2022_2554_art_19_4_b),
    report_time_limit_row(updated_intermediate_report, Citation).
step_due_for(final_report, step_due(final_report, months_after_latest_intermediate_report(FinalMonths), Citation)) :-
    implements(eu_reg_2022_2554_art_19_4_c),
    report_time_limit_row(final_report, Citation),
    FinalMonths #= 1.

client_information_status(Profile, Status, Citations) :-
    dora_incident_reporting_input_problems(Profile, Problems),
    client_answer(Problems, Profile, Status, Citations).

client_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
client_answer([], Profile, Status, Citations) :-
    key_state(Profile, impact_on_financial_interests_of_clients, ClientState),
    client_state_answer(ClientState, Profile, Status, Citations).

client_state_answer(false, _, no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]) :-
    implements(eu_reg_2022_2554_art_19_3).
client_state_answer(ClientState, Profile, Status, Citations) :-
    implements(eu_reg_2022_2554_art_19_3),
    not_false_state(ClientState),
    major_outcome(Profile, Outcome),
    client_outcome_answer(ClientState, Outcome, Profile, Status, Citations).

client_outcome_answer(_, not_major, _, no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]) :-
    implements(eu_reg_2022_2554_art_19_3).
client_outcome_answer(absent, Outcome, _, indeterminate([impact_on_financial_interests_of_clients]), []) :-
    unsettled_or_major(Outcome).
client_outcome_answer(ClientState, missing(InputKey), _, indeterminate([InputKey]), []) :-
    present_judgement(ClientState).
client_outcome_answer(ClientState, refer(InputKey), Profile, Status, []) :-
    present_judgement(ClientState),
    client_referral_inputs(Inputs),
    outcome_status(refer(InputKey), Profile, Inputs, Status, _).
client_outcome_answer(unsure, Outcome, Profile, needs_legal_review(open_textured(impact_on_financial_interests_of_clients, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2022_2554_art_19_3),
    major_kind(Outcome),
    referral_row(impact_on_financial_interests_of_clients, Citation),
    client_referral_inputs(Inputs),
    relied_on_pairs(Profile, Inputs, Pairs).
client_outcome_answer(true, Outcome, _, inform_clients, [cite(eu_reg_2022_2554_art_19_3)]) :-
    implements(eu_reg_2022_2554_art_19_3),
    major_kind(Outcome).

major_kind(major).
major_kind(major_by_classification).

unsettled_or_major(major).
unsettled_or_major(major_by_classification).
unsettled_or_major(missing(_)).
unsettled_or_major(refer(_)).

present_judgement(true).
present_judgement(unsure).

count_problems([], []).
count_problems([CountName - Count|RemainingCounts], Problems) :-
    non_negative_integer_t(Count, InType),
    count_problems(RemainingCounts, LaterProblems),
    add_count_problem(InType, CountName, LaterProblems, Problems).

add_count_problem(true, _, Problems, Problems).
add_count_problem(false, CountName, Problems, [wrong_type(CountName)|Problems]).

non_negative_integer_t(Count, InType) :-
    findall(Count, integer(Count), Integers),
    integer_sign_t(Integers, InType).

integer_sign_t([], false).
integer_sign_t([Integer], InType) :-
    sign_t(Integer, InType).

sign_t(Integer, true) :-
    Integer #>= 0.
sign_t(Integer, false) :-
    Integer #< 0.

elapsed_hours_rounded_up(StartMoment, EndMoment, Hours) :-
    implements(eu_reg_2025_301_art_5_1_a),
    date_diff(EndMoment, StartMoment, Elapsed),
    timedelta(Days, Seconds, Elapsed),
    ElapsedSeconds #= Days * 86400 + Seconds,
    Hours #= (ElapsedSeconds + 3600 - 1) // 3600.

weekend_result(absent, ExtensionKey, indeterminate([ExtensionKey])) :-
    implements(eu_reg_2025_301_art_5_4).
weekend_result(true, _, on_time) :-
    implements(eu_reg_2025_301_art_5_4).
weekend_result(false, _, late(hour_limit)) :-
    implements(eu_reg_2025_301_art_5_5),
    implements(eu_reg_2025_301_art_5_6).

initial_notification_timeliness(Profile, HoursToClassification, HoursToSubmission, HoursSinceAwareness, Result) :-
    dora_incident_reporting_input_problems(Profile, ProfileProblems),
    count_problems([hours_to_classification - HoursToClassification, hours_to_submission - HoursToSubmission, hours_since_awareness - HoursSinceAwareness], CountProblems),
    append(ProfileProblems, CountProblems, Problems),
    initial_timeliness_answer(Problems, Profile, HoursToClassification, HoursToSubmission, HoursSinceAwareness, Result).

initial_timeliness_answer([Problem|Problems], _, _, _, _, input_problems([Problem|Problems])).
initial_timeliness_answer([], Profile, HoursToClassification, HoursToSubmission, HoursSinceAwareness, Result) :-
    initial_within_limits(HoursToClassification, HoursToSubmission, HoursSinceAwareness, Within),
    initial_result(Within, Profile, Result).

initial_within_limits(_, HoursToSubmission, _, false) :-
    implements(eu_reg_2025_301_art_5_1_a),
    HoursToSubmission #> 4.
initial_within_limits(HoursToClassification, HoursToSubmission, _, true) :-
    implements(eu_reg_2025_301_art_5_2),
    HoursToSubmission #< 5,
    HoursToClassification #> 24.
initial_within_limits(HoursToClassification, HoursToSubmission, HoursSinceAwareness, true) :-
    implements(eu_reg_2025_301_art_5_1_a),
    HoursToSubmission #< 5,
    HoursToClassification #< 25,
    HoursSinceAwareness #< 25.
initial_within_limits(HoursToClassification, HoursToSubmission, HoursSinceAwareness, false) :-
    implements(eu_reg_2025_301_art_5_1_a),
    HoursToSubmission #< 5,
    HoursToClassification #< 25,
    HoursSinceAwareness #> 24.

initial_result(true, _, on_time).
initial_result(false, Profile, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    key_state(Profile, initial_notification_weekend_extension, ExtensionState),
    weekend_result(ExtensionState, initial_notification_weekend_extension, Result).

intermediate_report_timeliness(Profile, HoursAfterInitialNotification, Result) :-
    dora_incident_reporting_input_problems(Profile, ProfileProblems),
    count_problems([hours_after_initial_notification - HoursAfterInitialNotification], CountProblems),
    append(ProfileProblems, CountProblems, Problems),
    intermediate_timeliness_answer(Problems, Profile, HoursAfterInitialNotification, Result).

intermediate_timeliness_answer([Problem|Problems], _, _, input_problems([Problem|Problems])).
intermediate_timeliness_answer([], Profile, HoursAfterInitialNotification, Result) :-
    intermediate_within_limit(HoursAfterInitialNotification, Within),
    intermediate_result(Within, Profile, Result).

intermediate_within_limit(HoursAfterInitialNotification, true) :-
    implements(eu_reg_2025_301_art_5_1_b),
    HoursAfterInitialNotification #< 73.
intermediate_within_limit(HoursAfterInitialNotification, false) :-
    implements(eu_reg_2025_301_art_5_1_b),
    HoursAfterInitialNotification #> 72.

intermediate_result(true, _, on_time).
intermediate_result(false, Profile, Result) :-
    implements(eu_reg_2025_301_art_5_4),
    key_state(Profile, intermediate_report_weekend_extension, ExtensionState),
    weekend_result(ExtensionState, intermediate_report_weekend_extension, Result).

decide_dora_incident_reporting(Profile, dora_incident_reporting_verdict(Status, Citations)) :-
    major_ict_incident_status(Profile, Status, Citations).

dora_incident_reporting_status(Profile, Status) :-
    decide_dora_incident_reporting(Profile, dora_incident_reporting_verdict(Status, _)).

dora_incident_reporting_decision_resolvable(Profile) :-
    decide_dora_incident_reporting(Profile, _).

dora_incident_reporting_checklist(Profile, Items) :-
    dora_incident_reporting_input_problems(Profile, Problems),
    checklist_rows(Problems, Profile, Items).

checklist_rows([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2024_1772_art_8_1))]).
checklist_rows([], Profile, [ClassificationItem, CriticalItem, MaliciousItem, OtherItem]) :-
    implements(eu_reg_2024_1772_art_8_1),
    key_state(Profile, incident_classified_as_major, ClassificationState),
    classification_row(ClassificationState, ClassificationItem),
    key_state(Profile, critical_services_affected, CriticalState),
    judgement_row(critical_services, critical_services_affected, CriticalState, cite(eu_reg_2024_1772_art_6), CriticalItem),
    key_state(Profile, data_losses_malicious_access_threshold_met, MaliciousState),
    judgement_row(malicious_access_threshold, data_losses_malicious_access_threshold_met, MaliciousState, cite(eu_reg_2024_1772_art_9_5_b), MaliciousItem),
    other_thresholds_row(Profile, OtherItem).

classification_row(true, item(recorded_classification, met, cite(eu_reg_2022_2554_art_18_1))).
classification_row(false, item(recorded_classification, unmet(recorded_not_major), cite(eu_reg_2022_2554_art_18_1))).
classification_row(absent, item(recorded_classification, unmet(not_recorded), cite(eu_reg_2022_2554_art_18_1))).

judgement_row(RowName, _, true, Citation, item(RowName, met, Citation)).
judgement_row(RowName, _, false, Citation, item(RowName, unmet(not_met), Citation)).
judgement_row(RowName, InputKey, unsure, Citation, item(RowName, unknown([InputKey]), Citation)).
judgement_row(RowName, InputKey, absent, Citation, item(RowName, unknown([InputKey]), Citation)).

other_thresholds_row(Profile, Item) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    other_threshold_counts(Profile, OtherPairs, TrueCount, NotFalseCount),
    findall(OpenKey, (member(OpenKey - OpenState, OtherPairs), undecided_state(OpenState)), UndecidedKeys),
    other_count_row(TrueCount, NotFalseCount, UndecidedKeys, Item).

other_count_row(TrueCount, _, _, item(other_thresholds, met, cite(eu_reg_2024_1772_art_8_1))) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    TrueCount #>= 2.
other_count_row(TrueCount, NotFalseCount, _, item(other_thresholds, unmet(fewer_than_two_can_be_met), cite(eu_reg_2024_1772_art_8_1))) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    TrueCount #< 2,
    NotFalseCount #< 2.
other_count_row(TrueCount, NotFalseCount, UndecidedKeys, item(other_thresholds, unknown(UndecidedKeys), cite(eu_reg_2024_1772_art_8_1))) :-
    implements(eu_reg_2024_1772_art_8_1_b),
    TrueCount #< 2,
    NotFalseCount #>= 2.

test(malicious_access_and_critical_services_is_major) :-
    findall(Status - Citations, major_ict_incident_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true)], Status, Citations), Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1)]].
test(two_other_thresholds_is_major) :-
    major_ict_incident_status([attribute(critical_services_affected, true), attribute(reputational_impact_threshold_met, true), attribute(economic_impact_threshold_met, true)], major, [cite(eu_reg_2024_1772_art_8_1)]).
test(critical_services_not_affected_is_not_major) :-
    findall(Status - Citations, major_ict_incident_status([attribute(critical_services_affected, false)], Status, Citations), Answers),
    Answers == [not_major - [cite(eu_reg_2024_1772_art_8_1)]].
test(threshold_part_fails_before_absent_critical_services) :-
    major_ict_incident_status([attribute(data_losses_malicious_access_threshold_met, false), attribute(clients_financial_counterparts_and_transactions_threshold_met, false), attribute(reputational_impact_threshold_met, false), attribute(duration_and_service_downtime_threshold_met, false), attribute(geographical_spread_threshold_met, false), attribute(data_losses_impact_threshold_met, false)], not_major, [cite(eu_reg_2024_1772_art_8_1)]).
test(recorded_classification_true_is_major_with_both_citations) :-
    findall(Status - Citations, major_ict_incident_status([attribute(critical_services_affected, false), attribute(incident_classified_as_major, true)], Status, Citations), Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]].
test(recorded_classification_false_changes_nothing) :-
    major_ict_incident_status([attribute(incident_classified_as_major, false)], indeterminate([critical_services_affected]), []).
test(empty_profile_names_critical_services) :-
    findall(Status - Citations, major_ict_incident_status([], Status, Citations), Answers),
    Answers == [indeterminate([critical_services_affected]) - []].
test(critical_services_unsure_names_absent_malicious_access) :-
    major_ict_incident_status([attribute(critical_services_affected, unsure)], indeterminate([data_losses_malicious_access_threshold_met]), []).
test(threshold_part_met_names_absent_critical_services) :-
    major_ict_incident_status([attribute(data_losses_malicious_access_threshold_met, true)], indeterminate([critical_services_affected]), []).
test(first_absent_other_threshold_is_named) :-
    major_ict_incident_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, false), attribute(clients_financial_counterparts_and_transactions_threshold_met, true), attribute(reputational_impact_threshold_met, unsure)], indeterminate([duration_and_service_downtime_threshold_met]), []).
test(unsure_malicious_access_refers_with_pairs) :-
    major_ict_incident_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, unsure), attribute(reputational_impact_threshold_met, false), attribute(duration_and_service_downtime_threshold_met, false), attribute(geographical_spread_threshold_met, false), attribute(data_losses_impact_threshold_met, false), attribute(economic_impact_threshold_met, false)], Status, []),
    Status == needs_legal_review(open_textured(data_losses_malicious_access_threshold_met, cite(eu_reg_2024_1772_art_9_5_b)), [inputs_relied_on([critical_services_affected - true, data_losses_malicious_access_threshold_met - unsure, reputational_impact_threshold_met - false, duration_and_service_downtime_threshold_met - false, geographical_spread_threshold_met - false, data_losses_impact_threshold_met - false, economic_impact_threshold_met - false])]).
test(unknown_key_is_an_input_problem) :-
    major_ict_incident_status([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(unsure_fact_key_is_wrong_type) :-
    major_ict_incident_status([attribute(initial_notification_weekend_extension, unsure)], input_problems([wrong_type(initial_notification_weekend_extension)]), []).
test(major_incident_has_four_steps) :-
    findall(Steps, dora_reporting_steps([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true)], Steps), Answers),
    Answers == [[step_due(initial_notification, hours_after_classification_and_awareness(4, 24), cite(eu_reg_2025_301_art_5_1_a)), step_due(intermediate_report, hours_after_initial_notification(72), cite(eu_reg_2025_301_art_5_1_b)), step_due(updated_intermediate_report, when_regular_activities_recovered, cite(eu_reg_2025_301_art_5_1_b)), step_due(final_report, months_after_latest_intermediate_report(1), cite(eu_reg_2025_301_art_5_1_c))]].
test(recorded_major_has_four_steps) :-
    dora_reporting_steps([attribute(incident_classified_as_major, true)], Steps),
    length(Steps, 4).
test(not_major_has_no_steps) :-
    findall(Steps, dora_reporting_steps([attribute(critical_services_affected, false)], Steps), Answers),
    Answers == [[]].
test(open_major_status_passes_through_steps) :-
    dora_reporting_steps([], indeterminate([critical_services_affected])).
test(no_impact_on_clients_is_no_duty) :-
    findall(Status - Citations, client_information_status([attribute(impact_on_financial_interests_of_clients, false)], Status, Citations), Answers),
    Answers == [no_client_information_duty - [cite(eu_reg_2022_2554_art_19_3)]].
test(absent_client_impact_is_named_first) :-
    client_information_status([], indeterminate([impact_on_financial_interests_of_clients]), []).
test(not_major_is_no_client_duty) :-
    client_information_status([attribute(critical_services_affected, false)], no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]).
test(major_with_client_impact_informs_clients) :-
    client_information_status([attribute(incident_classified_as_major, true), attribute(impact_on_financial_interests_of_clients, true)], inform_clients, [cite(eu_reg_2022_2554_art_19_3)]).
test(unsure_client_impact_refers) :-
    client_information_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true), attribute(impact_on_financial_interests_of_clients, unsure)], Status, []),
    Status == needs_legal_review(open_textured(impact_on_financial_interests_of_clients, cite(eu_reg_2022_2554_art_19_3)), [inputs_relied_on([critical_services_affected - true, data_losses_malicious_access_threshold_met - true, impact_on_financial_interests_of_clients - unsure])]).
test(unsure_critical_services_refers_for_clients) :-
    client_information_status([attribute(critical_services_affected, unsure), attribute(data_losses_malicious_access_threshold_met, true), attribute(impact_on_financial_interests_of_clients, true)], needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on(Pairs)]), []),
    Pairs == [critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true, impact_on_financial_interests_of_clients - true].
test(initial_notification_within_both_limits) :-
    findall(Result, initial_notification_timeliness([], 2, 3, 5, Result), Answers),
    Answers == [on_time].
test(initial_notification_late_classification_drops_the_awareness_limit) :-
    initial_notification_timeliness([], 30, 3, 33, on_time).
test(initial_notification_past_awareness_limit_asks_weekend_rule) :-
    initial_notification_timeliness([], 22, 3, 25, indeterminate([initial_notification_weekend_extension])).
test(initial_notification_saved_by_weekend_rule) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, true)], 2, 5, 7, on_time).
test(initial_notification_late) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, false)], 2, 5, 7, late(hour_limit)).
test(initial_notification_bad_counts) :-
    initial_notification_timeliness([], -1, four, _, input_problems([wrong_type(hours_to_classification), wrong_type(hours_to_submission), wrong_type(hours_since_awareness)])).
test(initial_notification_bad_profile_then_count) :-
    initial_notification_timeliness(not_a_profile, -1, 1, 1, input_problems([wrong_type(profile), wrong_type(hours_to_classification)])).
test(intermediate_report_at_exactly_seventy_two_hours) :-
    findall(Result, intermediate_report_timeliness([], 72, Result), Answers),
    Answers == [on_time].
test(intermediate_report_past_limit_asks_weekend_rule) :-
    intermediate_report_timeliness([], 73, indeterminate([intermediate_report_weekend_extension])).
test(intermediate_report_late) :-
    intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, false)], 73, late(hour_limit)).
test(intermediate_report_saved_by_weekend_rule) :-
    intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, true)], 73, on_time).
test(intermediate_report_bad_count) :-
    intermediate_report_timeliness([], _, input_problems([wrong_type(hours_after_initial_notification)])).
test(partial_hour_rounds_up) :-
    datetime(2026, 3, 2, 9, 0, 0, StartMoment),
    datetime(2026, 3, 2, 13, 10, 0, EndMoment),
    elapsed_hours_rounded_up(StartMoment, EndMoment, Hours),
    Hours =:= 5.
test(whole_hours_do_not_round) :-
    datetime(2026, 3, 2, 9, 0, 0, StartMoment),
    datetime(2026, 3, 3, 9, 0, 0, EndMoment),
    elapsed_hours_rounded_up(StartMoment, EndMoment, Hours),
    Hours =:= 24.
test(facade_verdict) :-
    decide_dora_incident_reporting([attribute(critical_services_affected, false)], dora_incident_reporting_verdict(not_major, [cite(eu_reg_2024_1772_art_8_1)])).
test(checklist_has_one_row_per_ground) :-
    findall(Items, dora_incident_reporting_checklist([attribute(critical_services_affected, true), attribute(reputational_impact_threshold_met, true), attribute(economic_impact_threshold_met, true)], Items), Answers),
    Answers == [[item(recorded_classification, unmet(not_recorded), cite(eu_reg_2022_2554_art_18_1)), item(critical_services, met, cite(eu_reg_2024_1772_art_6)), item(malicious_access_threshold, unknown([data_losses_malicious_access_threshold_met]), cite(eu_reg_2024_1772_art_9_5_b)), item(other_thresholds, met, cite(eu_reg_2024_1772_art_8_1))]].

test(critical_services_not_affected_is_not_major_twin, fail) :-
    major_ict_incident_status([attribute(critical_services_affected, false)], major, _).
test(major_with_client_impact_informs_clients_twin, fail) :-
    client_information_status([attribute(incident_classified_as_major, true), attribute(impact_on_financial_interests_of_clients, true)], no_client_information_duty, _).
test(initial_notification_late_twin, fail) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, false)], 2, 5, 7, on_time).
