% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [decide_nis2_incident_reporting/2, nis2_incident_reporting_status/2, nis2_incident_reporting_checklist/2, nis2_incident_reporting_decision_resolvable/1, nis2_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, incident_reporting_steps_settled/3, reporting_step_timeliness/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_datetime, [datetime/7, date_diff/3, timedelta/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_nis2_incident_reporting_kernel, [nis2_incident_reporting_input_problems/2]).
:- use_module(m__eu_nis2_incident_reporting_citations, [implements/1]).

nis2_incident_reporting_status_values([significant, not_significant]).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_get(Profile, ProfileKey, Value).

limb_not_given_true(absent).
limb_not_given_true(false).
limb_not_given_true(unsure).

limb_given_not_true(false).
limb_given_not_true(unsure).

classification_not_true(absent).
classification_not_true(false).

crisp_value(true).
crisp_value(false).

present_judgement(true).
present_judgement(false).
present_judgement(unsure).

present_pairs(_, [], []).
present_pairs(Profile, [ProfileKey|ProfileKeys], InputPairs) :-
    key_state(Profile, ProfileKey, State),
    present_pairs(Profile, ProfileKeys, LaterPairs),
    add_pair(State, ProfileKey, LaterPairs, InputPairs).

add_pair(absent, _, InputPairs, InputPairs).
add_pair(State, ProfileKey, LaterPairs, [ProfileKey - State|LaterPairs]) :-
    present_judgement(State).

significance_pairs(Profile, InputPairs) :-
    present_pairs(Profile, [severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons], InputPairs).

significance_citations(operational_or_financial_limb, [cite(eu_dir_2022_2555_art_23_3_a)]).
significance_citations(damage_limb, [cite(eu_dir_2022_2555_art_23_3_b)]).
significance_citations(recorded_classification, [cite(eu_dir_2022_2555_art_23_3), cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).

limb_referral_citation(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)).
limb_referral_citation(considerable_damage_to_other_persons, cite(eu_dir_2022_2555_art_23_3_b)).

significance_route(true, _, _, significant_by(operational_or_financial_limb)) :-
    implements(eu_dir_2022_2555_art_23_3_a).
significance_route(SevereState, true, _, significant_by(damage_limb)) :-
    implements(eu_dir_2022_2555_art_23_3_b),
    limb_not_given_true(SevereState).
significance_route(SevereState, DamageState, true, significant_by(recorded_classification)) :-
    implements(eu_dir_2022_2555_art_23_3),
    limb_not_given_true(SevereState),
    limb_not_given_true(DamageState).
significance_route(absent, DamageState, ClassificationState, missing(severe_operational_disruption_or_financial_loss)) :-
    implements(eu_dir_2022_2555_art_23_3_a),
    limb_not_given_true(DamageState),
    classification_not_true(ClassificationState).
significance_route(SevereState, absent, ClassificationState, missing(considerable_damage_to_other_persons)) :-
    implements(eu_dir_2022_2555_art_23_3_b),
    limb_given_not_true(SevereState),
    classification_not_true(ClassificationState).
significance_route(unsure, DamageState, ClassificationState, unsure(severe_operational_disruption_or_financial_loss)) :-
    implements(eu_dir_2022_2555_art_23_3_a),
    limb_given_not_true(DamageState),
    classification_not_true(ClassificationState).
significance_route(false, unsure, ClassificationState, unsure(considerable_damage_to_other_persons)) :-
    implements(eu_dir_2022_2555_art_23_3_b),
    classification_not_true(ClassificationState).
significance_route(false, false, ClassificationState, not_significant) :-
    implements(eu_dir_2022_2555_art_23_3),
    classification_not_true(ClassificationState).

significance_outcome(Profile, Outcome) :-
    key_state(Profile, severe_operational_disruption_or_financial_loss, SevereState),
    key_state(Profile, considerable_damage_to_other_persons, DamageState),
    key_state(Profile, incident_classified_as_significant, ClassificationState),
    significance_route(SevereState, DamageState, ClassificationState, Outcome).

incident_significance(Profile, Status, Citations) :-
    nis2_incident_reporting_input_problems(Profile, Problems),
    significance_answer(Problems, Profile, Status, Citations).

significance_answer([Problem|OtherProblems], _, input_problems([Problem|OtherProblems]), []).
significance_answer([], Profile, Status, Citations) :-
    significance_outcome(Profile, Outcome),
    significance_status(Outcome, Profile, Status, Citations).

significance_status(significant_by(SignificanceGround), _, significant, Citations) :-
    implements(eu_dir_2022_2555_art_23_3),
    significance_citations(SignificanceGround, Citations).
significance_status(missing(ProfileKey), _, indeterminate([ProfileKey]), []) :-
    implements(eu_dir_2022_2555_art_23_3).
significance_status(unsure(ProfileKey), Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(InputPairs)]), []) :-
    implements(eu_dir_2022_2555_art_23_3),
    limb_referral_citation(ProfileKey, Citation),
    significance_pairs(Profile, InputPairs).
significance_status(not_significant, _, not_significant, [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]) :-
    implements(eu_dir_2022_2555_art_23_3).

early_warning_step(step_due(early_warning, hours_after_awareness(LimitHours), cite(eu_dir_2022_2555_art_23_4_a))) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    LimitHours #= 24.

notification_steps(absent, []) :-
    implements(eu_dir_2022_2555_art_23_4).
notification_steps(true, [step_due(incident_notification, hours_after_awareness(LimitHours), cite(eu_dir_2022_2555_art_23_4))]) :-
    implements(eu_dir_2022_2555_art_23_4),
    LimitHours #= 24.
notification_steps(false, [step_due(incident_notification, hours_after_awareness(LimitHours), cite(eu_dir_2022_2555_art_23_4_b))]) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    LimitHours #= 72.

intermediate_report_step(step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c))) :-
    implements(eu_dir_2022_2555_art_23_4_c).

final_report_step(step_due(final_report, months_after_notification(LimitMonths), cite(eu_dir_2022_2555_art_23_4_d))) :-
    implements(eu_dir_2022_2555_art_23_4_d),
    LimitMonths #= 1.

ongoing_incident_steps(true, [step_due(progress_report, at_final_report_due, cite(eu_dir_2022_2555_art_23_4_e)), step_due(final_report_after_handling, months_after_handling(LimitMonths), cite(eu_dir_2022_2555_art_23_4_e))]) :-
    implements(eu_dir_2022_2555_art_23_4_e),
    LimitMonths #= 1.
ongoing_incident_steps(false, []) :-
    implements(eu_dir_2022_2555_art_23_4_e).
ongoing_incident_steps(absent, []) :-
    implements(eu_dir_2022_2555_art_23_4_e).

step_list(TrustState, OngoingState, Steps) :-
    implements(eu_dir_2022_2555_art_23_4),
    early_warning_step(EarlyWarning),
    notification_steps(TrustState, NotificationSteps),
    intermediate_report_step(IntermediateReport),
    final_report_step(FinalReport),
    ongoing_incident_steps(OngoingState, OngoingSteps),
    append([[EarlyWarning], NotificationSteps, [IntermediateReport, FinalReport], OngoingSteps], Steps).

steps_answer(significant_by(_), absent, _, _, indeterminate([trust_service_provider_incident_affects_trust_services])) :-
    implements(eu_dir_2022_2555_art_23_4).
steps_answer(significant_by(_), TrustState, absent, _, indeterminate([incident_ongoing_at_final_report_due])) :-
    implements(eu_dir_2022_2555_art_23_4_e),
    crisp_value(TrustState).
steps_answer(significant_by(_), TrustState, OngoingState, _, Steps) :-
    implements(eu_dir_2022_2555_art_23_4),
    crisp_value(TrustState),
    crisp_value(OngoingState),
    step_list(TrustState, OngoingState, Steps).
steps_answer(missing(ProfileKey), _, _, _, indeterminate([ProfileKey])) :-
    implements(eu_dir_2022_2555_art_23_3).
steps_answer(not_significant, _, _, _, []) :-
    implements(eu_dir_2022_2555_art_23_3).
steps_answer(unsure(_), absent, _, _, indeterminate([trust_service_provider_incident_affects_trust_services])) :-
    implements(eu_dir_2022_2555_art_23_4).
steps_answer(unsure(_), TrustState, absent, _, indeterminate([incident_ongoing_at_final_report_due])) :-
    implements(eu_dir_2022_2555_art_23_4_e),
    crisp_value(TrustState).
steps_answer(unsure(ProfileKey), TrustState, OngoingState, Profile, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(InputPairs)])) :-
    implements(eu_dir_2022_2555_art_23_3),
    crisp_value(TrustState),
    crisp_value(OngoingState),
    limb_referral_citation(ProfileKey, Citation),
    significance_pairs(Profile, InputPairs).

incident_reporting_steps(Profile, Steps) :-
    implements(eu_dir_2022_2555_art_23_1),
    nis2_incident_reporting_input_problems(Profile, Problems),
    steps_for_problems(Problems, Profile, Steps).

steps_for_problems([Problem|OtherProblems], _, input_problems([Problem|OtherProblems])).
steps_for_problems([], Profile, Steps) :-
    significance_outcome(Profile, Outcome),
    key_state(Profile, trust_service_provider_incident_affects_trust_services, TrustState),
    key_state(Profile, incident_ongoing_at_final_report_due, OngoingState),
    steps_answer(Outcome, TrustState, OngoingState, Profile, Steps).

waiting_keys(absent, _, [trust_service_provider_incident_affects_trust_services]) :-
    implements(eu_dir_2022_2555_art_23_4).
waiting_keys(TrustState, absent, [incident_ongoing_at_final_report_due]) :-
    implements(eu_dir_2022_2555_art_23_4_e),
    crisp_value(TrustState).
waiting_keys(TrustState, OngoingState, []) :-
    implements(eu_dir_2022_2555_art_23_4),
    crisp_value(TrustState),
    crisp_value(OngoingState).

unsettled_outcome(missing(_)).
unsettled_outcome(unsure(_)).
unsettled_outcome(not_significant).

settled_answer(significant_by(_), TrustState, OngoingState, _, Steps, WaitingKeys) :-
    implements(eu_dir_2022_2555_art_23_4),
    step_list(TrustState, OngoingState, Steps),
    waiting_keys(TrustState, OngoingState, WaitingKeys).
settled_answer(Outcome, TrustState, OngoingState, Profile, Steps, []) :-
    implements(eu_dir_2022_2555_art_23_3),
    unsettled_outcome(Outcome),
    steps_answer(Outcome, TrustState, OngoingState, Profile, Steps).

incident_reporting_steps_settled(Profile, Steps, WaitingKeys) :-
    implements(eu_dir_2022_2555_art_23_1),
    nis2_incident_reporting_input_problems(Profile, Problems),
    settled_for_problems(Problems, Profile, Steps, WaitingKeys).

settled_for_problems([Problem|OtherProblems], _, input_problems([Problem|OtherProblems]), []).
settled_for_problems([], Profile, Steps, WaitingKeys) :-
    significance_outcome(Profile, Outcome),
    key_state(Profile, trust_service_provider_incident_affects_trust_services, TrustState),
    key_state(Profile, incident_ongoing_at_final_report_due, OngoingState),
    settled_answer(Outcome, TrustState, OngoingState, Profile, Steps, WaitingKeys).

hours_elapsed_since_awareness(AwareAt, SubmittedAt, HoursElapsed) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    date_diff(SubmittedAt, AwareAt, Elapsed),
    timedelta(WholeDays, DaySeconds, Elapsed),
    ElapsedSeconds #= WholeDays * 86400 + DaySeconds,
    HoursElapsed #= (ElapsedSeconds + 3600 - 1) // 3600.

step_problems(ReportingStep, Problems) :-
    term_variables(ReportingStep, Variables),
    step_problems_by_variables(Variables, ReportingStep, Problems).

step_problems_by_variables([_|_], _, [wrong_type(step)]).
step_problems_by_variables([], ReportingStep, Problems) :-
    memberd_t(ReportingStep, [early_warning, incident_notification], Valid),
    step_problem_list(Valid, Problems).

step_problem_list(true, []).
step_problem_list(false, [wrong_type(step)]).

hours_problems(HoursElapsed, Problems) :-
    term_variables(HoursElapsed, Variables),
    hours_problems_by_variables(Variables, HoursElapsed, Problems).

hours_problems_by_variables([_|_], _, [wrong_type(hours_elapsed)]).
hours_problems_by_variables([], HoursElapsed, Problems) :-
    ground_integer_t(HoursElapsed, IsInteger),
    hours_problem_list(IsInteger, HoursElapsed, Problems).

ground_integer_t(Value, true) :-
    integer(Value).
ground_integer_t(Value, false) :-
    float(Value).
ground_integer_t(Value, false) :-
    atom(Value).
ground_integer_t(Value, false) :-
    compound(Value).

hours_problem_list(false, _, [wrong_type(hours_elapsed)]).
hours_problem_list(true, HoursElapsed, []) :-
    HoursElapsed >= 0.
hours_problem_list(true, HoursElapsed, [wrong_type(hours_elapsed)]) :-
    HoursElapsed < 0.

reporting_step_timeliness(Profile, ReportingStep, HoursElapsed, Result) :-
    nis2_incident_reporting_input_problems(Profile, ProfileProblems),
    step_problems(ReportingStep, StepProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append([ProfileProblems, StepProblems, HoursProblems], Problems),
    timeliness_for_problems(Problems, Profile, ReportingStep, HoursElapsed, Result).

timeliness_for_problems([Problem|OtherProblems], _, _, _, input_problems([Problem|OtherProblems])).
timeliness_for_problems([], Profile, ReportingStep, HoursElapsed, Result) :-
    step_timeliness(ReportingStep, HoursElapsed, Profile, Result).

step_timeliness(early_warning, HoursElapsed, _, late(hour_limit)) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    HoursElapsed #> 24.
step_timeliness(early_warning, HoursElapsed, Profile, Result) :-
    implements(eu_dir_2022_2555_art_23_4_a),
    HoursElapsed #< 25,
    key_state(Profile, early_warning_without_undue_delay, DelayState),
    undue_delay_result(early_warning_without_undue_delay, DelayState, Result).
step_timeliness(incident_notification, HoursElapsed, _, late(hour_limit)) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    HoursElapsed #> 72.
step_timeliness(incident_notification, HoursElapsed, Profile, Result) :-
    implements(eu_dir_2022_2555_art_23_4),
    HoursElapsed #> 24,
    HoursElapsed #< 73,
    key_state(Profile, trust_service_provider_incident_affects_trust_services, TrustState),
    trust_service_limit_answer(TrustState, Profile, Result).
step_timeliness(incident_notification, HoursElapsed, Profile, Result) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    HoursElapsed #< 25,
    key_state(Profile, incident_notification_without_undue_delay, DelayState),
    undue_delay_result(incident_notification_without_undue_delay, DelayState, Result).

trust_service_limit_answer(absent, _, indeterminate([trust_service_provider_incident_affects_trust_services])) :-
    implements(eu_dir_2022_2555_art_23_4).
trust_service_limit_answer(true, _, late(hour_limit)) :-
    implements(eu_dir_2022_2555_art_23_4).
trust_service_limit_answer(false, Profile, Result) :-
    implements(eu_dir_2022_2555_art_23_4_b),
    key_state(Profile, incident_notification_without_undue_delay, DelayState),
    undue_delay_result(incident_notification_without_undue_delay, DelayState, Result).

undue_delay_result(early_warning_without_undue_delay, absent, indeterminate([early_warning_without_undue_delay])) :-
    implements(eu_dir_2022_2555_art_23_4_a).
undue_delay_result(early_warning_without_undue_delay, true, on_time) :-
    implements(eu_dir_2022_2555_art_23_4_a).
undue_delay_result(early_warning_without_undue_delay, false, late(without_undue_delay)) :-
    implements(eu_dir_2022_2555_art_23_4_a).
undue_delay_result(early_warning_without_undue_delay, unsure, needs_legal_review(open_textured(early_warning_without_undue_delay, cite(eu_dir_2022_2555_art_23_4_a)), [inputs_relied_on([early_warning_without_undue_delay - unsure])])) :-
    implements(eu_dir_2022_2555_art_23_4_a).
undue_delay_result(incident_notification_without_undue_delay, absent, indeterminate([incident_notification_without_undue_delay])) :-
    implements(eu_dir_2022_2555_art_23_4_b).
undue_delay_result(incident_notification_without_undue_delay, true, on_time) :-
    implements(eu_dir_2022_2555_art_23_4_b).
undue_delay_result(incident_notification_without_undue_delay, false, late(without_undue_delay)) :-
    implements(eu_dir_2022_2555_art_23_4_b).
undue_delay_result(incident_notification_without_undue_delay, unsure, needs_legal_review(open_textured(incident_notification_without_undue_delay, cite(eu_dir_2022_2555_art_23_4_b)), [inputs_relied_on([incident_notification_without_undue_delay - unsure])])) :-
    implements(eu_dir_2022_2555_art_23_4_b).

decide_nis2_incident_reporting(Profile, nis2_incident_reporting_verdict(Status, Citations)) :-
    incident_significance(Profile, Status, Citations).

nis2_incident_reporting_status(Profile, Status) :-
    decide_nis2_incident_reporting(Profile, nis2_incident_reporting_verdict(Status, _Citations)).

nis2_incident_reporting_checklist(Profile, Items) :-
    nis2_incident_reporting_input_problems(Profile, Problems),
    checklist_for_problems(Problems, Profile, Items).

checklist_for_problems([Problem|OtherProblems], _, [item(input_check, unmet(input_problems([Problem|OtherProblems])), cite(eu_dir_2022_2555_art_23_3))]).
checklist_for_problems([], Profile, [item(operational_or_financial_limb, SevereStatus, cite(eu_dir_2022_2555_art_23_3_a)), item(damage_to_other_persons_limb, DamageStatus, cite(eu_dir_2022_2555_art_23_3_b)), item(recorded_classification, ClassificationStatus, cite(eu_dir_2022_2555_art_23_3))]) :-
    key_state(Profile, severe_operational_disruption_or_financial_loss, SevereState),
    key_state(Profile, considerable_damage_to_other_persons, DamageState),
    key_state(Profile, incident_classified_as_significant, ClassificationState),
    limb_item_status(SevereState, severe_operational_disruption_or_financial_loss, SevereStatus),
    limb_item_status(DamageState, considerable_damage_to_other_persons, DamageStatus),
    classification_item_status(ClassificationState, ClassificationStatus).

limb_item_status(true, _, met) :-
    implements(eu_dir_2022_2555_art_23_3).
limb_item_status(false, _, unmet(limb_not_met)) :-
    implements(eu_dir_2022_2555_art_23_3).
limb_item_status(unsure, _, unmet(judgement_unsure)) :-
    implements(eu_dir_2022_2555_art_23_3).
limb_item_status(absent, ProfileKey, unknown([ProfileKey])) :-
    implements(eu_dir_2022_2555_art_23_3).

classification_item_status(true, met) :-
    implements(eu_dir_2022_2555_art_23_3).
classification_item_status(false, unmet(recorded_not_significant)) :-
    implements(eu_dir_2022_2555_art_23_3).
classification_item_status(absent, unmet(not_recorded)) :-
    implements(eu_dir_2022_2555_art_23_3).

nis2_incident_reporting_decision_resolvable(Profile) :-
    decide_nis2_incident_reporting(Profile, _Verdict).

test(limb_a_true_is_significant_citing_point_a) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, true)], significant, [cite(eu_dir_2022_2555_art_23_3_a)]).
test(limb_b_true_with_limb_a_absent_cites_point_b) :-
    incident_significance([attribute(considerable_damage_to_other_persons, true)], significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(both_limbs_false_is_not_significant) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], not_significant, [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).
test(an_empty_profile_names_limb_a) :-
    incident_significance([], indeterminate([severe_operational_disruption_or_financial_loss]), []).
test(limb_a_false_and_limb_b_absent_names_limb_b) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, false)], indeterminate([considerable_damage_to_other_persons]), []).
test(an_absent_limb_b_is_named_before_an_unsure_limb_a) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, unsure)], indeterminate([considerable_damage_to_other_persons]), []).
test(an_unsure_limb_a_refers) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(considerable_damage_to_other_persons, false)], needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])]), []).
test(an_unsure_limb_b_refers) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, unsure)], needs_legal_review(open_textured(considerable_damage_to_other_persons, cite(eu_dir_2022_2555_art_23_3_b)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - false, considerable_damage_to_other_persons - unsure])]), []).
test(a_recorded_classification_true_settles_significance) :-
    incident_significance([attribute(incident_classified_as_significant, true)], significant, [cite(eu_dir_2022_2555_art_23_3), cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).
test(a_recorded_classification_false_changes_nothing) :-
    incident_significance([attribute(incident_classified_as_significant, false)], indeterminate([severe_operational_disruption_or_financial_loss]), []).
test(a_recorded_false_beside_limb_b_true_is_significant) :-
    incident_significance([attribute(considerable_damage_to_other_persons, true), attribute(incident_classified_as_significant, false)], significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(significance_yields_one_solution) :-
    findall(Status - Citations, incident_significance([attribute(severe_operational_disruption_or_financial_loss, true), attribute(considerable_damage_to_other_persons, true), attribute(incident_classified_as_significant, true)], Status, Citations), Answers),
    length(Answers, 1).
test(a_profile_that_is_not_a_list_has_input_problems) :-
    incident_significance(not_a_list, input_problems([wrong_type(profile)]), []).
test(steps_for_a_significant_incident_of_an_ordinary_entity) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, true), attribute(trust_service_provider_incident_affects_trust_services, false), attribute(incident_ongoing_at_final_report_due, false)], [step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(72), cite(eu_dir_2022_2555_art_23_4_b)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))]).
test(steps_for_a_trust_service_provider_with_an_ongoing_incident) :-
    incident_reporting_steps([attribute(considerable_damage_to_other_persons, true), attribute(trust_service_provider_incident_affects_trust_services, true), attribute(incident_ongoing_at_final_report_due, true)], [step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d)), step_due(progress_report, at_final_report_due, cite(eu_dir_2022_2555_art_23_4_e)), step_due(final_report_after_handling, months_after_handling(1), cite(eu_dir_2022_2555_art_23_4_e))]).
test(steps_of_a_significant_incident_name_an_absent_trust_service_key) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, true)], indeterminate([trust_service_provider_incident_affects_trust_services])).
test(steps_of_a_significant_incident_name_an_absent_ongoing_key) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, true), attribute(trust_service_provider_incident_affects_trust_services, false)], indeterminate([incident_ongoing_at_final_report_due])).
test(no_step_for_an_incident_that_is_not_significant) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], []).
test(an_unsure_limb_names_the_trust_service_key_first) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(considerable_damage_to_other_persons, false)], indeterminate([trust_service_provider_incident_affects_trust_services])).
test(an_unsure_limb_refers_once_both_step_keys_are_given) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(considerable_damage_to_other_persons, false), attribute(trust_service_provider_incident_affects_trust_services, false), attribute(incident_ongoing_at_final_report_due, false)], needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])])).
test(an_absent_limb_a_beside_an_unsure_limb_b_is_named) :-
    incident_reporting_steps([attribute(considerable_damage_to_other_persons, unsure)], indeterminate([severe_operational_disruption_or_financial_loss])).
test(a_duplicate_key_is_an_input_problem_of_the_steps) :-
    incident_reporting_steps([attribute(severe_operational_disruption_or_financial_loss, true), attribute(severe_operational_disruption_or_financial_loss, true)], input_problems([duplicate_key(severe_operational_disruption_or_financial_loss)])).
test(settled_steps_wait_on_the_trust_service_key) :-
    incident_reporting_steps_settled([attribute(severe_operational_disruption_or_financial_loss, true)], [step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))], [trust_service_provider_incident_affects_trust_services]).
test(settled_steps_wait_on_the_ongoing_key) :-
    incident_reporting_steps_settled([attribute(severe_operational_disruption_or_financial_loss, true), attribute(trust_service_provider_incident_affects_trust_services, true)], [step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))], [incident_ongoing_at_final_report_due]).
test(settled_steps_equal_the_steps_when_nothing_waits) :-
    Profile = [attribute(incident_classified_as_significant, true), attribute(trust_service_provider_incident_affects_trust_services, false), attribute(incident_ongoing_at_final_report_due, true)],
    incident_reporting_steps(Profile, Steps),
    incident_reporting_steps_settled(Profile, Steps, []).
test(settled_steps_for_an_incident_that_is_not_significant) :-
    incident_reporting_steps_settled([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], [], []).
test(settled_steps_keep_the_significance_question) :-
    incident_reporting_steps_settled([attribute(severe_operational_disruption_or_financial_loss, unsure), attribute(considerable_damage_to_other_persons, false)], indeterminate([trust_service_provider_incident_affects_trust_services]), []).
test(settled_steps_yield_one_solution) :-
    findall(Steps - WaitingKeys, incident_reporting_steps_settled([attribute(severe_operational_disruption_or_financial_loss, true)], Steps, WaitingKeys), Answers),
    length(Answers, 1).
test(an_early_warning_after_twenty_five_hours_is_late) :-
    reporting_step_timeliness([], early_warning, 25, late(hour_limit)).
test(an_early_warning_at_twenty_four_hours_without_undue_delay_is_on_time) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], early_warning, 24, on_time).
test(an_early_warning_names_its_absent_judgement) :-
    reporting_step_timeliness([], early_warning, 24, indeterminate([early_warning_without_undue_delay])).
test(an_early_warning_with_undue_delay_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, false)], early_warning, 10, late(without_undue_delay)).
test(an_unsure_early_warning_judgement_refers) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, unsure)], early_warning, 5, needs_legal_review(open_textured(early_warning_without_undue_delay, cite(eu_dir_2022_2555_art_23_4_a)), [inputs_relied_on([early_warning_without_undue_delay - unsure])])).
test(a_notification_after_seventy_three_hours_is_late) :-
    reporting_step_timeliness([], incident_notification, 73, late(hour_limit)).
test(a_notification_at_seventy_two_hours_needs_the_trust_service_key) :-
    reporting_step_timeliness([], incident_notification, 72, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(a_trust_service_notification_after_twenty_five_hours_is_late) :-
    reporting_step_timeliness([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, 25, late(hour_limit)).
test(an_ordinary_notification_at_seventy_two_hours_is_on_time) :-
    reporting_step_timeliness([attribute(trust_service_provider_incident_affects_trust_services, false), attribute(incident_notification_without_undue_delay, true)], incident_notification, 72, on_time).
test(a_notification_within_twenty_four_hours_does_not_read_the_trust_service_key) :-
    reporting_step_timeliness([attribute(incident_notification_without_undue_delay, true)], incident_notification, 24, on_time).
test(an_unsure_notification_judgement_refers) :-
    reporting_step_timeliness([attribute(incident_notification_without_undue_delay, unsure)], incident_notification, 3, needs_legal_review(open_textured(incident_notification_without_undue_delay, cite(eu_dir_2022_2555_art_23_4_b)), [inputs_relied_on([incident_notification_without_undue_delay - unsure])])).
test(an_unknown_step_is_a_wrong_type) :-
    reporting_step_timeliness([], final_report, 3, input_problems([wrong_type(step)])).
test(a_negative_hour_count_is_a_wrong_type) :-
    reporting_step_timeliness([], early_warning, -1, input_problems([wrong_type(hours_elapsed)])).
test(a_fractional_hour_count_is_a_wrong_type) :-
    reporting_step_timeliness([], early_warning, 5/2, input_problems([wrong_type(hours_elapsed)])).
test(profile_problems_come_before_argument_problems) :-
    reporting_step_timeliness(not_a_list, final_report, -1, input_problems([wrong_type(profile), wrong_type(step), wrong_type(hours_elapsed)])).
test(timeliness_yields_one_solution) :-
    findall(Result, reporting_step_timeliness([attribute(incident_notification_without_undue_delay, true)], incident_notification, 24, Result), Results),
    Results == [on_time].
test(twenty_four_hours_thirty_minutes_count_as_twenty_five_hours) :-
    datetime(2026, 1, 1, 0, 0, 0, AwareAt),
    datetime(2026, 1, 2, 0, 30, 0, SubmittedAt),
    hours_elapsed_since_awareness(AwareAt, SubmittedAt, HoursElapsed),
    HoursElapsed =:= 25.
test(exactly_twenty_four_hours_count_as_twenty_four_hours) :-
    datetime(2026, 1, 1, 6, 0, 0, AwareAt),
    datetime(2026, 1, 2, 6, 0, 0, SubmittedAt),
    hours_elapsed_since_awareness(AwareAt, SubmittedAt, HoursElapsed),
    HoursElapsed =:= 24.
test(the_facade_verdict_reads_significance) :-
    decide_nis2_incident_reporting([attribute(severe_operational_disruption_or_financial_loss, true)], nis2_incident_reporting_verdict(significant, [cite(eu_dir_2022_2555_art_23_3_a)])).
test(the_status_projection) :-
    nis2_incident_reporting_status([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], not_significant).
test(the_checklist_has_one_row_per_ground) :-
    nis2_incident_reporting_checklist([attribute(severe_operational_disruption_or_financial_loss, true)], [item(operational_or_financial_limb, met, cite(eu_dir_2022_2555_art_23_3_a)), item(damage_to_other_persons_limb, unknown([considerable_damage_to_other_persons]), cite(eu_dir_2022_2555_art_23_3_b)), item(recorded_classification, unmet(not_recorded), cite(eu_dir_2022_2555_art_23_3))]).
test(every_well_formed_profile_is_resolvable) :-
    nis2_incident_reporting_decision_resolvable([]).

test(both_limbs_false_is_not_significant_status, fail) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, false)], significant, _).
test(an_early_warning_after_twenty_five_hours_is_not_on_time, fail) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], early_warning, 25, on_time).
