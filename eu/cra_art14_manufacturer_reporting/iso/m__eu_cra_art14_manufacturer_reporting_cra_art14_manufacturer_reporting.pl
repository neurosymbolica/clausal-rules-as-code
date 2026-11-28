% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [decide_cra_art14_manufacturer_reporting/2, cra_art14_manufacturer_reporting_status/2, cra_art14_manufacturer_reporting_checklist/2, cra_art14_manufacturer_reporting_decision_resolvable/1, cra_art14_manufacturer_reporting_status_values/1, severe_incident_status/3, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_kernel, [cra_art14_manufacturer_reporting_input_problems/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_citations, [implements/1]).

cra_art14_manufacturer_reporting_status_values([severe, not_severe]).

article_14_application_date(date(2026, 9, 11), cite(eu_reg_2024_2847_art_71_2)).

reporting_step(actively_exploited_vulnerability, early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_2_a)).
reporting_step(actively_exploited_vulnerability, notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_2_b)).
reporting_step(actively_exploited_vulnerability, final_report, days_after_measure_available(14), cite(eu_reg_2024_2847_art_14_2_c)).
reporting_step(actively_exploited_vulnerability, intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6)).
reporting_step(incident_impacting_product_security, early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_4_a)).
reporting_step(incident_impacting_product_security, notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_4_b)).
reporting_step(incident_impacting_product_security, final_report, months_after_notification(1), cite(eu_reg_2024_2847_art_14_4_c)).
reporting_step(incident_impacting_product_security, intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6)).

not_reporting_citations(importer, [cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)]).
not_reporting_citations(distributor, [cite(eu_reg_2024_2847_art_3_17), cite(eu_reg_2024_2847_art_20), cite(eu_reg_2024_2847_art_21)]).
not_reporting_citations(other, [cite(eu_reg_2024_2847_art_3_13), cite(eu_reg_2024_2847_art_22_1)]).

undue_delay_key(early_warning, early_warning_without_undue_delay).
undue_delay_key(notification, notification_without_undue_delay).

reportable_event(actively_exploited_vulnerability) :-
    implements(eu_reg_2024_2847_art_3_42),
    implements(eu_reg_2024_2847_art_3_40).
reportable_event(incident_impacting_product_security) :-
    implements(eu_reg_2024_2847_art_3_44),
    implements(eu_reg_2024_2847_art_3_43).

timed_step(early_warning).
timed_step(notification).

importer_like(importer).
importer_like(distributor).

reads_trademark_key(importer).
reads_trademark_key(distributor).
reads_trademark_key(unsure).

judgement_value(true).
judgement_value(false).
judgement_value(unsure).

not_true(not_given).
not_true(false).
not_true(unsure).

given_not_true(false).
given_not_true(unsure).

month_days(1, 31).
month_days(3, 31).
month_days(4, 30).
month_days(5, 31).
month_days(6, 30).
month_days(7, 31).
month_days(8, 31).
month_days(9, 30).
month_days(10, 31).
month_days(11, 30).
month_days(12, 31).

profile_key_class(Profile, ProfileKey, not_given) :-
    profile_lacks(Profile, ProfileKey).
profile_key_class(Profile, ProfileKey, Value) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

event_problems(Event, [wrong_type(event)]) :-
    var(Event).
event_problems(Event, []) :-
    nonvar(Event),
    reportable_event(Event).
event_problems(Event, [wrong_type(event)]) :-
    nonvar(Event),
    Event \== actively_exploited_vulnerability,
    Event \== incident_impacting_product_security.

step_problems(StepName, [wrong_type(step)]) :-
    var(StepName).
step_problems(StepName, []) :-
    nonvar(StepName),
    timed_step(StepName).
step_problems(StepName, [wrong_type(step)]) :-
    nonvar(StepName),
    StepName \== early_warning,
    StepName \== notification.

hours_problems(HoursElapsed, Problems) :-
    integer_truth(HoursElapsed, IsInteger),
    hours_problems_by_type(IsInteger, HoursElapsed, Problems).

hours_problems_by_type(false, _, [wrong_type(hours_elapsed)]).
hours_problems_by_type(true, HoursElapsed, []) :-
    HoursElapsed #>= 0.
hours_problems_by_type(true, HoursElapsed, [wrong_type(hours_elapsed)]) :-
    HoursElapsed #< 0.

integer_truth(Term, Truth) :-
    catch(integer_check(Term, Truth), _, Truth = false).

integer_check(Term, true) :-
    must_be(integer, Term).

date_problems(AwarenessDate, []) :-
    calendar_date_truth(AwarenessDate, true).
date_problems(AwarenessDate, [wrong_type(awareness_date)]) :-
    calendar_date_truth(AwarenessDate, false).

calendar_date_truth(AwarenessDate, false) :-
    var(AwarenessDate).
calendar_date_truth(AwarenessDate, Truth) :-
    nonvar(AwarenessDate),
    AwarenessDate = date(Year, Month, Day),
    integer_truth(Year, YearIsInteger),
    integer_truth(Month, MonthIsInteger),
    integer_truth(Day, DayIsInteger),
    integer_parts_truth(YearIsInteger, MonthIsInteger, DayIsInteger, Year, Month, Day, Truth).
calendar_date_truth(AwarenessDate, false) :-
    nonvar(AwarenessDate),
    AwarenessDate \= date(_, _, _).

integer_parts_truth(true, true, true, Year, Month, Day, Truth) :-
    day_in_calendar_truth(Year, Month, Day, Truth).
integer_parts_truth(false, _, _, _, _, _, false).
integer_parts_truth(true, false, _, _, _, _, false).
integer_parts_truth(true, true, false, _, _, _, false).

day_in_calendar_truth(_, Month, _, false) :-
    Month #< 1.
day_in_calendar_truth(_, Month, _, false) :-
    Month #> 12.
day_in_calendar_truth(Year, Month, Day, Truth) :-
    Month #>= 1,
    Month #< 13,
    month_length(Year, Month, Length),
    day_within_truth(Day, Length, Truth).

day_within_truth(Day, Length, true) :-
    Day #>= 1,
    Day #=< Length.
day_within_truth(Day, _, false) :-
    Day #< 1.
day_within_truth(Day, Length, false) :-
    Day #> Length.

month_length(_, Month, Length) :-
    month_days(Month, Length).
month_length(Year, 2, Length) :-
    leap_year_truth(Year, IsLeapYear),
    february_length(IsLeapYear, Length).

february_length(true, 29).
february_length(false, 28).

leap_year_truth(Year, true) :-
    Year mod 400 #= 0.
leap_year_truth(Year, false) :-
    Year mod 400 #\= 0,
    Year mod 100 #= 0.
leap_year_truth(Year, true) :-
    Year mod 100 #\= 0,
    Year mod 4 #= 0.
leap_year_truth(Year, false) :-
    Year mod 4 #\= 0.

date_order_key(date(Year, Month, Day), OrderKey) :-
    OrderKey #= Year * 10000 + Month * 100 + Day.

steps_problems(Profile, Event, AwarenessDate, Problems) :-
    cra_art14_manufacturer_reporting_input_problems(Profile, ProfileProblems),
    event_problems(Event, EventProblems),
    date_problems(AwarenessDate, DateProblems),
    append([ProfileProblems, EventProblems, DateProblems], Problems).

timeliness_problems(Profile, Event, StepName, HoursElapsed, Problems) :-
    cra_art14_manufacturer_reporting_input_problems(Profile, ProfileProblems),
    event_problems(Event, EventProblems),
    step_problems(StepName, StepProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append([ProfileProblems, EventProblems, StepProblems, HoursProblems], Problems).

severity_route(true, _, severe, [cite(eu_reg_2024_2847_art_14_5)]) :-
    implements(eu_reg_2024_2847_art_14_5).
severity_route(AffectsClass, true, severe, [cite(eu_reg_2024_2847_art_14_5)]) :-
    implements(eu_reg_2024_2847_art_14_5),
    not_true(AffectsClass).
severity_route(not_given, MaliciousCodeClass, indeterminate([affects_protection_of_sensitive_or_important_data_or_functions]), []) :-
    implements(eu_reg_2024_2847_art_14_5),
    not_true(MaliciousCodeClass).
severity_route(AffectsClass, not_given, indeterminate([leads_to_malicious_code_in_product_or_user_systems]), []) :-
    implements(eu_reg_2024_2847_art_14_5),
    given_not_true(AffectsClass).
severity_route(unsure, MaliciousCodeClass, needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - unsure, leads_to_malicious_code_in_product_or_user_systems - MaliciousCodeClass])]), []) :-
    implements(eu_reg_2024_2847_art_14_5_a),
    given_not_true(MaliciousCodeClass).
severity_route(false, unsure, needs_legal_review(open_textured(leads_to_malicious_code_in_product_or_user_systems, cite(eu_reg_2024_2847_art_14_5_b)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - false, leads_to_malicious_code_in_product_or_user_systems - unsure])]), []) :-
    implements(eu_reg_2024_2847_art_14_5_b).
severity_route(false, false, not_severe, [cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)]) :-
    implements(eu_reg_2024_2847_art_14_5).

severity_of(Profile, Status, Citations) :-
    profile_key_class(Profile, affects_protection_of_sensitive_or_important_data_or_functions, AffectsClass),
    profile_key_class(Profile, leads_to_malicious_code_in_product_or_user_systems, MaliciousCodeClass),
    severity_route(AffectsClass, MaliciousCodeClass, Status, Citations).

severe_incident_status(Profile, input_problems([Problem|Problems]), []) :-
    cra_art14_manufacturer_reporting_input_problems(Profile, [Problem|Problems]).
severe_incident_status(Profile, Status, Citations) :-
    cra_art14_manufacturer_reporting_input_problems(Profile, []),
    severity_of(Profile, Status, Citations).

manufacturer_reporting_steps(Profile, Event, AwarenessDate, input_problems([Problem|Problems])) :-
    steps_problems(Profile, Event, AwarenessDate, [Problem|Problems]).
manufacturer_reporting_steps(Profile, Event, AwarenessDate, Steps) :-
    steps_problems(Profile, Event, AwarenessDate, []),
    steps_after_check(Profile, Event, AwarenessDate, Steps).

steps_after_check(_, _, AwarenessDate, []) :-
    implements(eu_reg_2024_2847_art_71_2),
    article_14_application_date(ApplicationDate, _),
    date_order_key(AwarenessDate, AwarenessKey),
    date_order_key(ApplicationDate, ApplicationKey),
    AwarenessKey #< ApplicationKey.
steps_after_check(Profile, Event, AwarenessDate, Steps) :-
    implements(eu_reg_2024_2847_art_71_2),
    article_14_application_date(ApplicationDate, _),
    date_order_key(AwarenessDate, AwarenessKey),
    date_order_key(ApplicationDate, ApplicationKey),
    AwarenessKey #>= ApplicationKey,
    profile_key_class(Profile, economic_operator_role, RoleValue),
    profile_key_class(Profile, operator_carried_out_substantial_modification, ModificationClass),
    profile_key_class(Profile, operator_places_product_under_own_name_or_trademark, TrademarkClass),
    profile_key_class(Profile, affects_protection_of_sensitive_or_important_data_or_functions, AffectsClass),
    profile_key_class(Profile, leads_to_malicious_code_in_product_or_user_systems, MaliciousCodeClass),
    role_question(RoleValue, ModificationClass, TrademarkClass, Question),
    question_steps(Question, RoleValue, ModificationClass, TrademarkClass, Event, AffectsClass, MaliciousCodeClass, Steps).

role_question(not_given, _, _, proceed) :-
    implements(eu_reg_2024_2847_art_14_1).
role_question(manufacturer, _, _, proceed) :-
    implements(eu_reg_2024_2847_art_3_13),
    implements(eu_reg_2024_2847_art_3_12).
role_question(RoleValue, true, _, proceed) :-
    implements(eu_reg_2024_2847_art_21),
    implements(eu_reg_2024_2847_art_3_30),
    importer_like(RoleValue).
role_question(RoleValue, ModificationClass, true, proceed) :-
    implements(eu_reg_2024_2847_art_21),
    implements(eu_reg_2024_2847_art_3_21),
    importer_like(RoleValue),
    not_true(ModificationClass).
role_question(RoleValue, false, false, settled(not_a_reporting_manufacturer(Citations))) :-
    implements(eu_reg_2024_2847_art_21),
    importer_like(RoleValue),
    not_reporting_citations(RoleValue, Citations).
role_question(RoleValue, ModificationClass, TrademarkClass, open) :-
    implements(eu_reg_2024_2847_art_21),
    importer_like(RoleValue),
    open_pair(ModificationClass, TrademarkClass).
role_question(other, true, _, proceed) :-
    implements(eu_reg_2024_2847_art_22_1),
    implements(eu_reg_2024_2847_art_22_2),
    implements(eu_reg_2024_2847_art_3_22).
role_question(other, false, _, settled(not_a_reporting_manufacturer(Citations))) :-
    implements(eu_reg_2024_2847_art_22_1),
    not_reporting_citations(other, Citations).
role_question(other, not_given, _, open) :-
    implements(eu_reg_2024_2847_art_22_1).
role_question(other, unsure, _, open) :-
    implements(eu_reg_2024_2847_art_22_1).
role_question(unsure, true, _, proceed) :-
    implements(eu_reg_2024_2847_art_22_1).
role_question(unsure, ModificationClass, _, open) :-
    implements(eu_reg_2024_2847_art_3_13),
    not_true(ModificationClass).

open_pair(not_given, not_given).
open_pair(not_given, false).
open_pair(not_given, unsure).
open_pair(false, not_given).
open_pair(false, unsure).
open_pair(unsure, not_given).
open_pair(unsure, false).
open_pair(unsure, unsure).

question_steps(proceed, _, _, _, Event, AffectsClass, MaliciousCodeClass, Steps) :-
    event_steps(Event, AffectsClass, MaliciousCodeClass, Steps).
question_steps(settled(Steps), _, _, _, _, _, _, Steps).
question_steps(open, RoleValue, ModificationClass, TrademarkClass, Event, AffectsClass, MaliciousCodeClass, Steps) :-
    open_answer(RoleValue, ModificationClass, TrademarkClass, Event, AffectsClass, MaliciousCodeClass, Steps).

open_answer(_, not_given, _, _, _, _, indeterminate([operator_carried_out_substantial_modification])) :-
    implements(eu_reg_2024_2847_art_21).
open_answer(RoleValue, ModificationClass, TrademarkClass, _, _, _, indeterminate([operator_places_product_under_own_name_or_trademark])) :-
    implements(eu_reg_2024_2847_art_21),
    given_not_true(ModificationClass),
    trademark_gap(RoleValue, TrademarkClass, missing).
open_answer(RoleValue, ModificationClass, TrademarkClass, Event, AffectsClass, MaliciousCodeClass, indeterminate([SeverityKey])) :-
    implements(eu_reg_2024_2847_art_14_5),
    given_not_true(ModificationClass),
    trademark_gap(RoleValue, TrademarkClass, none),
    severity_gap(Event, AffectsClass, MaliciousCodeClass, missing(SeverityKey)).
open_answer(RoleValue, ModificationClass, TrademarkClass, Event, AffectsClass, MaliciousCodeClass, Referral) :-
    implements(eu_reg_2024_2847_art_21),
    given_not_true(ModificationClass),
    trademark_gap(RoleValue, TrademarkClass, none),
    severity_gap(Event, AffectsClass, MaliciousCodeClass, none),
    role_referral(RoleValue, ModificationClass, TrademarkClass, Referral).

trademark_gap(other, _, none).
trademark_gap(RoleValue, not_given, missing) :-
    reads_trademark_key(RoleValue).
trademark_gap(RoleValue, TrademarkClass, none) :-
    reads_trademark_key(RoleValue),
    judgement_value(TrademarkClass).

severity_gap(actively_exploited_vulnerability, _, _, none).
severity_gap(incident_impacting_product_security, true, _, none).
severity_gap(incident_impacting_product_security, AffectsClass, true, none) :-
    not_true(AffectsClass).
severity_gap(incident_impacting_product_security, not_given, MaliciousCodeClass, missing(affects_protection_of_sensitive_or_important_data_or_functions)) :-
    not_true(MaliciousCodeClass).
severity_gap(incident_impacting_product_security, AffectsClass, not_given, missing(leads_to_malicious_code_in_product_or_user_systems)) :-
    given_not_true(AffectsClass).
severity_gap(incident_impacting_product_security, AffectsClass, MaliciousCodeClass, none) :-
    given_not_true(AffectsClass),
    given_not_true(MaliciousCodeClass).

role_referral(unsure, ModificationClass, TrademarkClass, needs_legal_review(open_textured(economic_operator_role, cite(eu_reg_2024_2847_art_3_13)), [inputs_relied_on([economic_operator_role - unsure, operator_carried_out_substantial_modification - ModificationClass, operator_places_product_under_own_name_or_trademark - TrademarkClass])])) :-
    implements(eu_reg_2024_2847_art_3_13).
role_referral(RoleValue, unsure, TrademarkClass, needs_legal_review(open_textured(operator_carried_out_substantial_modification, cite(eu_reg_2024_2847_art_21)), [inputs_relied_on([economic_operator_role - RoleValue, operator_carried_out_substantial_modification - unsure, operator_places_product_under_own_name_or_trademark - TrademarkClass])])) :-
    implements(eu_reg_2024_2847_art_21),
    importer_like(RoleValue).
role_referral(RoleValue, false, unsure, needs_legal_review(open_textured(operator_places_product_under_own_name_or_trademark, cite(eu_reg_2024_2847_art_21)), [inputs_relied_on([economic_operator_role - RoleValue, operator_carried_out_substantial_modification - false, operator_places_product_under_own_name_or_trademark - unsure])])) :-
    implements(eu_reg_2024_2847_art_21),
    importer_like(RoleValue).
role_referral(other, unsure, _, needs_legal_review(open_textured(operator_carried_out_substantial_modification, cite(eu_reg_2024_2847_art_22_1)), [inputs_relied_on([economic_operator_role - other, operator_carried_out_substantial_modification - unsure])])) :-
    implements(eu_reg_2024_2847_art_22_1).

event_steps(actively_exploited_vulnerability, _, _, Steps) :-
    implements(eu_reg_2024_2847_art_14_1),
    due_steps(actively_exploited_vulnerability, Steps).
event_steps(incident_impacting_product_security, AffectsClass, MaliciousCodeClass, Steps) :-
    implements(eu_reg_2024_2847_art_14_3),
    severity_route(AffectsClass, MaliciousCodeClass, Status, _),
    incident_answer(Status, Steps).

incident_answer(severe, Steps) :-
    implements(eu_reg_2024_2847_art_14_3),
    due_steps(incident_impacting_product_security, Steps).
incident_answer(not_severe, []) :-
    implements(eu_reg_2024_2847_art_14_3).
incident_answer(indeterminate(MissingKeys), indeterminate(MissingKeys)).
incident_answer(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).

due_steps(actively_exploited_vulnerability, Steps) :-
    implements(eu_reg_2024_2847_art_14_1),
    implements(eu_reg_2024_2847_art_3_1),
    findall(step_due(StepName, Limit, Citation), reporting_step(actively_exploited_vulnerability, StepName, Limit, Citation), StepRows),
    Steps = StepRows.
due_steps(incident_impacting_product_security, Steps) :-
    implements(eu_reg_2024_2847_art_14_3),
    implements(eu_reg_2024_2847_art_3_1),
    findall(step_due(StepName, Limit, Citation), reporting_step(incident_impacting_product_security, StepName, Limit, Citation), StepRows),
    Steps = StepRows.

manufacturer_reporting_step_timeliness(Profile, Event, StepName, HoursElapsed, input_problems([Problem|Problems])) :-
    timeliness_problems(Profile, Event, StepName, HoursElapsed, [Problem|Problems]).
manufacturer_reporting_step_timeliness(Profile, Event, StepName, HoursElapsed, Result) :-
    timeliness_problems(Profile, Event, StepName, HoursElapsed, []),
    step_timing(Profile, Event, StepName, HoursElapsed, Result).

step_timing(_, actively_exploited_vulnerability, StepName, HoursElapsed, late(hour_limit)) :-
    implements(eu_reg_2024_2847_art_14_1),
    reporting_step(actively_exploited_vulnerability, StepName, hours_after_awareness(Limit), _),
    HoursElapsed #> Limit.
step_timing(Profile, actively_exploited_vulnerability, StepName, HoursElapsed, Result) :-
    implements(eu_reg_2024_2847_art_14_1),
    reporting_step(actively_exploited_vulnerability, StepName, hours_after_awareness(Limit), Citation),
    HoursElapsed #=< Limit,
    undue_delay_key(StepName, DelayKey),
    profile_key_class(Profile, DelayKey, DelayClass),
    undue_delay_answer(actively_exploited_vulnerability, DelayClass, DelayKey, Citation, Result).
step_timing(_, incident_impacting_product_security, StepName, HoursElapsed, late(hour_limit)) :-
    implements(eu_reg_2024_2847_art_14_3),
    reporting_step(incident_impacting_product_security, StepName, hours_after_awareness(Limit), _),
    HoursElapsed #> Limit.
step_timing(Profile, incident_impacting_product_security, StepName, HoursElapsed, Result) :-
    implements(eu_reg_2024_2847_art_14_3),
    reporting_step(incident_impacting_product_security, StepName, hours_after_awareness(Limit), Citation),
    HoursElapsed #=< Limit,
    undue_delay_key(StepName, DelayKey),
    profile_key_class(Profile, DelayKey, DelayClass),
    undue_delay_answer(incident_impacting_product_security, DelayClass, DelayKey, Citation, Result).

undue_delay_answer(actively_exploited_vulnerability, not_given, DelayKey, _, indeterminate([DelayKey])) :-
    implements(eu_reg_2024_2847_art_14_1).
undue_delay_answer(actively_exploited_vulnerability, true, _, _, on_time) :-
    implements(eu_reg_2024_2847_art_14_1).
undue_delay_answer(actively_exploited_vulnerability, false, _, _, late(without_undue_delay)) :-
    implements(eu_reg_2024_2847_art_14_1).
undue_delay_answer(actively_exploited_vulnerability, unsure, DelayKey, Citation, needs_legal_review(open_textured(DelayKey, Citation), [inputs_relied_on([DelayKey - unsure])])) :-
    implements(eu_reg_2024_2847_art_14_1).
undue_delay_answer(incident_impacting_product_security, not_given, DelayKey, _, indeterminate([DelayKey])) :-
    implements(eu_reg_2024_2847_art_14_3).
undue_delay_answer(incident_impacting_product_security, true, _, _, on_time) :-
    implements(eu_reg_2024_2847_art_14_3).
undue_delay_answer(incident_impacting_product_security, false, _, _, late(without_undue_delay)) :-
    implements(eu_reg_2024_2847_art_14_3).
undue_delay_answer(incident_impacting_product_security, unsure, DelayKey, Citation, needs_legal_review(open_textured(DelayKey, Citation), [inputs_relied_on([DelayKey - unsure])])) :-
    implements(eu_reg_2024_2847_art_14_3).

decide_cra_art14_manufacturer_reporting(Profile, cra_art14_manufacturer_reporting_verdict(Status, Citations)) :-
    severe_incident_status(Profile, Status, Citations).

cra_art14_manufacturer_reporting_status(Profile, Status) :-
    decide_cra_art14_manufacturer_reporting(Profile, cra_art14_manufacturer_reporting_verdict(Status, _Citations)).

cra_art14_manufacturer_reporting_checklist(Profile, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2024_2847_art_14_5))]) :-
    cra_art14_manufacturer_reporting_input_problems(Profile, [Problem|Problems]).
cra_art14_manufacturer_reporting_checklist(Profile, [AffectsItem, MaliciousCodeItem]) :-
    cra_art14_manufacturer_reporting_input_problems(Profile, []),
    profile_key_class(Profile, affects_protection_of_sensitive_or_important_data_or_functions, AffectsClass),
    profile_key_class(Profile, leads_to_malicious_code_in_product_or_user_systems, MaliciousCodeClass),
    limb_item(limb_sensitive_or_important_data_or_functions, affects_protection_of_sensitive_or_important_data_or_functions, AffectsClass, cite(eu_reg_2024_2847_art_14_5_a), AffectsItem),
    limb_item(limb_malicious_code, leads_to_malicious_code_in_product_or_user_systems, MaliciousCodeClass, cite(eu_reg_2024_2847_art_14_5_b), MaliciousCodeItem).

limb_item(ItemName, _, true, Citation, item(ItemName, met, Citation)) :-
    implements(eu_reg_2024_2847_art_14_5).
limb_item(ItemName, _, false, Citation, item(ItemName, unmet(limb_not_met), Citation)) :-
    implements(eu_reg_2024_2847_art_14_5).
limb_item(ItemName, LimbKey, unsure, Citation, item(ItemName, unknown([LimbKey]), Citation)) :-
    implements(eu_reg_2024_2847_art_14_5).
limb_item(ItemName, LimbKey, not_given, Citation, item(ItemName, unknown([LimbKey]), Citation)) :-
    implements(eu_reg_2024_2847_art_14_5).

cra_art14_manufacturer_reporting_decision_resolvable(Profile) :-
    decide_cra_art14_manufacturer_reporting(Profile, _Verdict).

test(severe_when_limb_a_is_true) :-
    findall(Status - Citations, severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, true)], Status, Citations), Answers),
    Answers == [severe - [cite(eu_reg_2024_2847_art_14_5)]].
test(severe_when_limb_b_is_true_beside_an_unsure_limb_a) :-
    severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, unsure), attribute(leads_to_malicious_code_in_product_or_user_systems, true)], severe, [cite(eu_reg_2024_2847_art_14_5)]).
test(absent_limb_a_with_limb_b_false_names_limb_a) :-
    severe_incident_status([attribute(leads_to_malicious_code_in_product_or_user_systems, false)], indeterminate([affects_protection_of_sensitive_or_important_data_or_functions]), []).
test(unsure_limb_a_with_absent_limb_b_names_limb_b) :-
    severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, unsure)], indeterminate([leads_to_malicious_code_in_product_or_user_systems]), []).
test(unsure_limb_a_refers) :-
    severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, unsure), attribute(leads_to_malicious_code_in_product_or_user_systems, false)], needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - unsure, leads_to_malicious_code_in_product_or_user_systems - false])]), []).
test(both_limbs_false_is_not_severe) :-
    severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, false), attribute(leads_to_malicious_code_in_product_or_user_systems, false)], not_severe, [cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)]).
test(an_unknown_key_is_an_input_problem) :-
    severe_incident_status([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(before_application_no_step_is_due) :-
    findall(Steps, manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2026, 9, 10), Steps), Answers),
    Answers == [[]].
test(vulnerability_on_application_date_lists_four_steps) :-
    findall(Steps, manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2026, 9, 11), Steps), Answers),
    Answers == [[step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_2_a)), step_due(notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_2_b)), step_due(final_report, days_after_measure_available(14), cite(eu_reg_2024_2847_art_14_2_c)), step_due(intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6))]].
test(severe_incident_lists_four_steps) :-
    manufacturer_reporting_steps([attribute(leads_to_malicious_code_in_product_or_user_systems, true)], incident_impacting_product_security, date(2027, 1, 5), [step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_4_a)), step_due(notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_4_b)), step_due(final_report, months_after_notification(1), cite(eu_reg_2024_2847_art_14_4_c)), step_due(intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6))]).
test(incident_not_severe_lists_no_step) :-
    manufacturer_reporting_steps([attribute(affects_protection_of_sensitive_or_important_data_or_functions, false), attribute(leads_to_malicious_code_in_product_or_user_systems, false)], incident_impacting_product_security, date(2027, 1, 5), []).
test(importer_without_either_limb_is_not_a_reporting_manufacturer) :-
    findall(Steps, manufacturer_reporting_steps([attribute(economic_operator_role, importer), attribute(operator_carried_out_substantial_modification, false), attribute(operator_places_product_under_own_name_or_trademark, false)], actively_exploited_vulnerability, date(2027, 1, 5), Steps), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)])].
test(other_person_without_modification_is_not_a_reporting_manufacturer) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, other), attribute(operator_carried_out_substantial_modification, false)], actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_13), cite(eu_reg_2024_2847_art_22_1)])).
test(distributor_under_own_name_lists_the_steps) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, distributor), attribute(operator_places_product_under_own_name_or_trademark, true)], actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(unsure_role_with_modification_lists_the_steps) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, unsure), attribute(operator_carried_out_substantial_modification, true)], actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(importer_with_absent_modification_names_it) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, importer)], actively_exploited_vulnerability, date(2027, 1, 5), indeterminate([operator_carried_out_substantial_modification])).
test(importer_with_absent_trademark_names_it) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, importer), attribute(operator_carried_out_substantial_modification, false)], actively_exploited_vulnerability, date(2027, 1, 5), indeterminate([operator_places_product_under_own_name_or_trademark])).
test(open_role_for_incident_names_the_severity_key) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, importer), attribute(operator_carried_out_substantial_modification, unsure), attribute(operator_places_product_under_own_name_or_trademark, false)], incident_impacting_product_security, date(2027, 1, 5), indeterminate([affects_protection_of_sensitive_or_important_data_or_functions])).
test(importer_with_unsure_modification_refers_on_article_21) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, importer), attribute(operator_carried_out_substantial_modification, unsure), attribute(operator_places_product_under_own_name_or_trademark, false)], actively_exploited_vulnerability, date(2027, 1, 5), needs_legal_review(open_textured(operator_carried_out_substantial_modification, cite(eu_reg_2024_2847_art_21)), [inputs_relied_on([economic_operator_role - importer, operator_carried_out_substantial_modification - unsure, operator_places_product_under_own_name_or_trademark - false])])).
test(unsure_role_refers_on_the_role) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, unsure), attribute(operator_carried_out_substantial_modification, false), attribute(operator_places_product_under_own_name_or_trademark, false)], actively_exploited_vulnerability, date(2027, 1, 5), needs_legal_review(open_textured(economic_operator_role, cite(eu_reg_2024_2847_art_3_13)), [inputs_relied_on([economic_operator_role - unsure, operator_carried_out_substantial_modification - false, operator_places_product_under_own_name_or_trademark - false])])).
test(other_person_with_unsure_modification_refers_on_article_22) :-
    manufacturer_reporting_steps([attribute(economic_operator_role, other), attribute(operator_carried_out_substantial_modification, unsure)], actively_exploited_vulnerability, date(2027, 1, 5), needs_legal_review(open_textured(operator_carried_out_substantial_modification, cite(eu_reg_2024_2847_art_22_1)), [inputs_relied_on([economic_operator_role - other, operator_carried_out_substantial_modification - unsure])])).
test(a_day_that_does_not_exist_is_a_wrong_date) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2027, 2, 29), input_problems([wrong_type(awareness_date)])).
test(a_leap_day_is_a_real_date) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2028, 2, 29), [_, _, _, _]).
test(a_wrong_event_and_date_follow_the_profile_problems) :-
    manufacturer_reporting_steps(nothing, unknown_event, today, input_problems([wrong_type(profile), wrong_type(event), wrong_type(awareness_date)])).
test(early_warning_at_twenty_four_hours_is_on_time) :-
    findall(Result, manufacturer_reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], actively_exploited_vulnerability, early_warning, 24, Result), Answers),
    Answers == [on_time].
test(early_warning_at_twenty_five_hours_is_late) :-
    manufacturer_reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], actively_exploited_vulnerability, early_warning, 25, late(hour_limit)).
test(notification_with_undue_delay_is_late) :-
    manufacturer_reporting_step_timeliness([attribute(notification_without_undue_delay, false)], actively_exploited_vulnerability, notification, 72, late(without_undue_delay)).
test(notification_without_its_judgement_names_it) :-
    manufacturer_reporting_step_timeliness([], incident_impacting_product_security, notification, 10, indeterminate([notification_without_undue_delay])).
test(unsure_incident_notification_refers_on_article_14_4_b) :-
    manufacturer_reporting_step_timeliness([attribute(notification_without_undue_delay, unsure)], incident_impacting_product_security, notification, 10, needs_legal_review(open_textured(notification_without_undue_delay, cite(eu_reg_2024_2847_art_14_4_b)), [inputs_relied_on([notification_without_undue_delay - unsure])])).
test(wrong_step_and_negative_hours_are_input_problems) :-
    manufacturer_reporting_step_timeliness([], actively_exploited_vulnerability, final_report, -1, input_problems([wrong_type(step), wrong_type(hours_elapsed)])).
test(facade_projects_the_severity) :-
    cra_art14_manufacturer_reporting_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, true)], severe).

test(both_limbs_false_is_not_severe_only, fail) :-
    severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, false), attribute(leads_to_malicious_code_in_product_or_user_systems, false)], severe, _).
test(a_bound_non_list_answer_fails_without_raising, fail) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer(_)).
test(early_warning_at_twenty_five_hours_is_not_on_time, fail) :-
    manufacturer_reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], actively_exploited_vulnerability, early_warning, 25, on_time).
