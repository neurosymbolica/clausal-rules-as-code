% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [facilitation_duty_status/3, acknowledgement_status/6, response_steps_status/4, outcome_information_status/4, decide_uk_duaa_complaints_to_controllers/2, uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_checklist/2, uk_duaa_complaints_to_controllers_decision_resolvable/1, uk_duaa_complaints_to_controllers_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_citations, [implements/1]).

duties_commencement_day(date(2026, 6, 19), cite(uk_si_2026_82_reg_7)).

referral_row(facilitation_of_complaints, steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)).
referral_row(enquiries_into_subject_matter, enquiries_made_to_extent_appropriate, cite(uk_dpa_2018_s_164a_5_a)).
referral_row(information_about_progress, complainant_informed_about_progress, cite(uk_dpa_2018_s_164a_5_b)).
referral_row(appropriate_response_steps, appropriate_response_steps_taken_without_undue_delay, cite(uk_dpa_2018_s_164a_4_a)).
referral_row(information_about_outcome, complainant_informed_of_outcome_without_undue_delay, cite(uk_dpa_2018_s_164a_4_b)).

response_judgement_keys([enquiries_made_to_extent_appropriate, complainant_informed_about_progress, appropriate_response_steps_taken_without_undue_delay]).

uk_duaa_complaints_to_controllers_status_values([not_a_controller, duty_met, duty_not_met, complaint_received_before_19_june_2026, not_a_complaint_under_section_164a, acknowledged_within_period, acknowledged_after_period, acknowledgement_period_running, acknowledgement_period_expired]).

month_length(1, 31).
month_length(3, 31).
month_length(4, 30).
month_length(5, 31).
month_length(6, 30).
month_length(7, 31).
month_length(8, 31).
month_length(9, 30).
month_length(10, 31).
month_length(11, 30).
month_length(12, 31).

february_length(true, 29).
february_length(false, 28).

leap_year_t(Year, true) :-
    implements(uk_dpa_2018_s_164a_3),
    Year mod 400 #= 0.
leap_year_t(Year, true) :-
    implements(uk_dpa_2018_s_164a_3),
    Year mod 4 #= 0,
    Year mod 100 #\= 0.
leap_year_t(Year, false) :-
    implements(uk_dpa_2018_s_164a_3),
    Year mod 4 #\= 0.
leap_year_t(Year, false) :-
    implements(uk_dpa_2018_s_164a_3),
    Year mod 100 #= 0,
    Year mod 400 #\= 0.

month_days(Year, 2, LastDay) :-
    implements(uk_dpa_2018_s_164a_3),
    leap_year_t(Year, Leap),
    february_length(Leap, LastDay).
month_days(_, Month, LastDay) :-
    implements(uk_dpa_2018_s_164a_3),
    month_length(Month, LastDay).

next_calendar_day(date(Year, Month, Day), date(Year, Month, NextDay)) :-
    implements(uk_dpa_2018_s_164a_3),
    month_days(Year, Month, LastDay),
    Day #< LastDay,
    NextDay #= Day + 1.
next_calendar_day(date(Year, Month, Day), date(Year, NextMonth, 1)) :-
    implements(uk_dpa_2018_s_164a_3),
    month_days(Year, Month, LastDay),
    Day #= LastDay,
    Month #< 12,
    NextMonth #= Month + 1.
next_calendar_day(date(Year, 12, 31), date(NextYear, 1, 1)) :-
    implements(uk_dpa_2018_s_164a_3),
    NextYear #= Year + 1.

add_calendar_days(Date, 0, Date).
add_calendar_days(Date, Days, Result) :-
    implements(uk_dpa_2018_s_164a_3),
    Days #> 0,
    next_calendar_day(Date, Next),
    RemainingDays #= Days - 1,
    add_calendar_days(Next, RemainingDays, Result).

acknowledgement_last_day(Receipt, LastDay) :-
    implements(uk_dpa_2018_s_164a_3),
    OffsetDays #= 30 - 1,
    add_calendar_days(Receipt, OffsetDays, LastDay).

calendar_key(date(Year, Month, Day), Key) :-
    Key #= Year * 10000 + Month * 100 + Day.

valid_date_t(Term, Truth) :-
    term_variables(Term, Variables),
    ground_date_t(Variables, Term, Truth).

ground_date_t([_|_], _, false).
ground_date_t([], Term, Truth) :-
    date_shape_t(Term, Truth).

date_shape_t(Term, Truth) :-
    Term = date(Year, Month, Day),
    date_parts_t(Year, Month, Day, Truth).
date_shape_t(Term, false) :-
    Term \= date(_, _, _).

date_parts_t(Year, Month, Day, Truth) :-
    numlist(1900, 2199, Years),
    memberd_t(Year, Years, YearInRange),
    numlist(1, 12, Months),
    memberd_t(Month, Months, MonthInRange),
    truth_and(YearInRange, MonthInRange, YearAndMonth),
    day_in_month_t(YearAndMonth, Year, Month, Day, Truth).

day_in_month_t(false, _, _, _, false).
day_in_month_t(true, Year, Month, Day, Truth) :-
    month_days(Year, Month, LastDay),
    numlist(1, LastDay, Days),
    memberd_t(Day, Days, Truth).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

acknowledgement_kind(Acknowledgement, Kind) :-
    valid_date_t(Acknowledgement, IsDate),
    acknowledgement_date_kind(IsDate, Acknowledgement, Kind).

acknowledgement_date_kind(true, _, given).
acknowledgement_date_kind(false, Acknowledgement, Kind) :-
    not_acknowledged_t(Acknowledgement, IsNotAcknowledged),
    acknowledgement_atom_kind(IsNotAcknowledged, Kind).

not_acknowledged_t(Acknowledgement, true) :-
    Acknowledgement == not_acknowledged.
not_acknowledged_t(Acknowledgement, false) :-
    Acknowledgement \== not_acknowledged.

acknowledgement_atom_kind(true, none).
acknowledgement_atom_kind(false, malformed).

not_earlier_t(Earlier, Later, true) :-
    calendar_key(Earlier, EarlierKey),
    calendar_key(Later, LaterKey),
    LaterKey #>= EarlierKey.
not_earlier_t(Earlier, Later, false) :-
    calendar_key(Earlier, EarlierKey),
    calendar_key(Later, LaterKey),
    LaterKey #< EarlierKey.

guarded_not_earlier_t(false, _, _, true).
guarded_not_earlier_t(true, Earlier, Later, Truth) :-
    not_earlier_t(Earlier, Later, Truth).

problem_unless(true, _, []).
problem_unless(false, Problem, [Problem]).

receipt_argument_problems(Receipt, Problems) :-
    valid_date_t(Receipt, ReceiptValid),
    problem_unless(ReceiptValid, wrong_type(receipt_date), Problems).

acknowledgement_argument_problems(Receipt, Acknowledgement, Assessed, Problems) :-
    valid_date_t(Receipt, ReceiptValid),
    valid_date_t(Assessed, AssessedValid),
    problem_unless(ReceiptValid, wrong_type(receipt_date), ReceiptProblems),
    acknowledgement_kind(Acknowledgement, Kind),
    acknowledgement_in_order_t(Kind, Acknowledgement, ReceiptValid, Receipt, AssessedValid, Assessed, AcknowledgementOk),
    problem_unless(AcknowledgementOk, wrong_type(acknowledgement), AcknowledgementProblems),
    assessment_in_order_t(AssessedValid, Assessed, ReceiptValid, Receipt, AssessedOk),
    problem_unless(AssessedOk, wrong_type(assessment_date), AssessmentProblems),
    append([ReceiptProblems, AcknowledgementProblems, AssessmentProblems], Problems).

acknowledgement_in_order_t(malformed, _, _, _, _, _, false).
acknowledgement_in_order_t(none, _, _, _, _, _, true).
acknowledgement_in_order_t(given, Acknowledgement, ReceiptValid, Receipt, AssessedValid, Assessed, Truth) :-
    guarded_not_earlier_t(ReceiptValid, Receipt, Acknowledgement, NotBeforeReceipt),
    guarded_not_earlier_t(AssessedValid, Acknowledgement, Assessed, NotAfterAssessment),
    truth_and(NotBeforeReceipt, NotAfterAssessment, Truth).

assessment_in_order_t(false, _, _, _, false).
assessment_in_order_t(true, Assessed, ReceiptValid, Receipt, Truth) :-
    guarded_not_earlier_t(ReceiptValid, Receipt, Assessed, Truth).

question_form(facilitation(_)).
question_form(acknowledgement(_, _, _, _)).
question_form(response_steps(_, _)).
question_form(outcome_information(_, _)).

question_problems(facilitation(Profile), Problems) :-
    uk_duaa_complaints_to_controllers_input_problems(Profile, Problems).
question_problems(acknowledgement(Profile, Receipt, Acknowledgement, Assessed), Problems) :-
    uk_duaa_complaints_to_controllers_input_problems(Profile, ProfileProblems),
    acknowledgement_argument_problems(Receipt, Acknowledgement, Assessed, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).
question_problems(response_steps(Profile, Receipt), Problems) :-
    uk_duaa_complaints_to_controllers_input_problems(Profile, ProfileProblems),
    receipt_argument_problems(Receipt, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).
question_problems(outcome_information(Profile, Receipt), Problems) :-
    uk_duaa_complaints_to_controllers_input_problems(Profile, ProfileProblems),
    receipt_argument_problems(Receipt, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

question_verdict(Question, Result, Citations) :-
    question_problems(Question, Problems),
    question_after_check(Problems, Question, Result, Citations).

question_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
question_after_check([], Question, Result, Citations) :-
    question_ladder(Question, Result, Citations).

profile_reading(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).
profile_reading(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

receipt_timing(Receipt, received_before_commencement) :-
    implements(uk_si_2026_82_reg_7),
    duties_commencement_day(Commencement, cite(uk_si_2026_82_reg_7)),
    calendar_key(Receipt, ReceiptKey),
    calendar_key(Commencement, CommencementKey),
    ReceiptKey #< CommencementKey.
receipt_timing(Receipt, received_on_or_after_commencement) :-
    implements(uk_si_2026_82_reg_7),
    duties_commencement_day(Commencement, cite(uk_si_2026_82_reg_7)),
    calendar_key(Receipt, ReceiptKey),
    calendar_key(Commencement, CommencementKey),
    ReceiptKey #>= CommencementKey.

first_key_with_value(Target, [Key|_], [Target|_], Key).
first_key_with_value(Target, [_|Keys], [Value|Values], Key) :-
    dif(Value, Target),
    first_key_with_value(Target, Keys, Values, Key).

question_ladder(facilitation(Profile), Result, Citations) :-
    profile_reading(Profile, is_a_controller, Controller),
    profile_reading(Profile, steps_taken_to_facilitate_complaints, Steps),
    facilitation_route(Controller, Steps, Result, Citations).
question_ladder(acknowledgement(Profile, Receipt, Acknowledgement, Assessed), Result, Citations) :-
    receipt_timing(Receipt, Timing),
    acknowledgement_timing_route(Timing, Profile, Receipt, Acknowledgement, Assessed, Result, Citations).
question_ladder(response_steps(Profile, Receipt), Result, Citations) :-
    receipt_timing(Receipt, Timing),
    response_timing_route(Timing, Profile, Result, Citations).
question_ladder(outcome_information(Profile, Receipt), Result, Citations) :-
    receipt_timing(Receipt, Timing),
    outcome_timing_route(Timing, Profile, Result, Citations).

facilitation_route(false, _, not_a_controller, [cite(uk_dpa_2018_s_164a_2)]) :-
    implements(uk_dpa_2018_s_164a_2).
facilitation_route(absent, _, indeterminate([is_a_controller]), []).
facilitation_route(true, absent, indeterminate([steps_taken_to_facilitate_complaints]), []).
facilitation_route(true, false, duty_not_met, [cite(uk_dpa_2018_s_164a_2)]) :-
    implements(uk_dpa_2018_s_164a_2).
facilitation_route(true, unsure, needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, Citation), [inputs_relied_on([steps_taken_to_facilitate_complaints - unsure])]), []) :-
    implements(uk_dpa_2018_s_164a_2),
    referral_row(facilitation_of_complaints, steps_taken_to_facilitate_complaints, Citation).
facilitation_route(true, true, duty_met, [cite(uk_dpa_2018_s_164a_2)]) :-
    implements(uk_dpa_2018_s_164a_2).

acknowledgement_timing_route(received_before_commencement, _, _, _, _, complaint_received_before_19_june_2026, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_si_2026_82_reg_7).
acknowledgement_timing_route(received_on_or_after_commencement, Profile, Receipt, Acknowledgement, Assessed, Result, Citations) :-
    profile_reading(Profile, complaint_received_under_section_164a, Complaint),
    acknowledgement_complaint_route(Complaint, Receipt, Acknowledgement, Assessed, Result, Citations).

acknowledgement_complaint_route(false, _, _, _, not_a_complaint_under_section_164a, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_3)]) :-
    implements(uk_dpa_2018_s_164a_1).
acknowledgement_complaint_route(absent, _, _, _, indeterminate([complaint_received_under_section_164a]), []).
acknowledgement_complaint_route(true, Receipt, Acknowledgement, Assessed, Result, Citations) :-
    acknowledgement_last_day(Receipt, LastDay),
    acknowledgement_kind(Acknowledgement, Kind),
    acknowledgement_period_route(Kind, Acknowledgement, Assessed, LastDay, Result, Citations).

acknowledgement_period_route(given, Acknowledgement, _, LastDay, acknowledged_within_period, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_3),
    calendar_key(Acknowledgement, AcknowledgementKey),
    calendar_key(LastDay, LastKey),
    AcknowledgementKey #=< LastKey.
acknowledgement_period_route(given, Acknowledgement, _, LastDay, acknowledged_after_period, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_3),
    calendar_key(Acknowledgement, AcknowledgementKey),
    calendar_key(LastDay, LastKey),
    AcknowledgementKey #> LastKey.
acknowledgement_period_route(none, _, Assessed, LastDay, acknowledgement_period_running, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_3),
    calendar_key(Assessed, AssessedKey),
    calendar_key(LastDay, LastKey),
    AssessedKey #=< LastKey.
acknowledgement_period_route(none, _, Assessed, LastDay, acknowledgement_period_expired, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_3),
    calendar_key(Assessed, AssessedKey),
    calendar_key(LastDay, LastKey),
    AssessedKey #> LastKey.

response_timing_route(received_before_commencement, _, complaint_received_before_19_june_2026, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_si_2026_82_reg_7).
response_timing_route(received_on_or_after_commencement, Profile, Result, Citations) :-
    profile_reading(Profile, complaint_received_under_section_164a, Complaint),
    response_complaint_route(Complaint, Profile, Result, Citations).

response_complaint_route(false, _, not_a_complaint_under_section_164a, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_4)]) :-
    implements(uk_dpa_2018_s_164a_1).
response_complaint_route(absent, _, indeterminate([complaint_received_under_section_164a]), []).
response_complaint_route(true, Profile, Result, Citations) :-
    response_judgement_keys(Keys),
    maplist(profile_reading(Profile), Keys, Values),
    memberd_t(false, Values, HasFalse),
    response_after_false(HasFalse, Keys, Values, Result, Citations).

response_after_false(true, _, _, duty_not_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_a), cite(uk_dpa_2018_s_164a_5), cite(uk_dpa_2018_s_164a_5_a), cite(uk_dpa_2018_s_164a_5_b), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_5).
response_after_false(false, Keys, Values, Result, Citations) :-
    memberd_t(absent, Values, HasAbsent),
    response_after_absent(HasAbsent, Keys, Values, Result, Citations).

response_after_absent(true, Keys, Values, indeterminate([Key]), []) :-
    first_key_with_value(absent, Keys, Values, Key).
response_after_absent(false, Keys, Values, Result, Citations) :-
    memberd_t(unsure, Values, HasUnsure),
    response_after_unsure(HasUnsure, Keys, Values, Result, Citations).

response_after_unsure(true, Keys, Values, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(uk_dpa_2018_s_164a_4_a),
    first_key_with_value(unsure, Keys, Values, Key),
    referral_row(_, Key, Citation),
    pairs_keys_values(Pairs, Keys, Values).
response_after_unsure(false, _, _, duty_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_a), cite(uk_dpa_2018_s_164a_5), cite(uk_dpa_2018_s_164a_5_a), cite(uk_dpa_2018_s_164a_5_b), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_4_a).

outcome_timing_route(received_before_commencement, _, complaint_received_before_19_june_2026, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_si_2026_82_reg_7).
outcome_timing_route(received_on_or_after_commencement, Profile, Result, Citations) :-
    profile_reading(Profile, complaint_received_under_section_164a, Complaint),
    outcome_complaint_route(Complaint, Profile, Result, Citations).

outcome_complaint_route(false, _, not_a_complaint_under_section_164a, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_4)]) :-
    implements(uk_dpa_2018_s_164a_1).
outcome_complaint_route(absent, _, indeterminate([complaint_received_under_section_164a]), []).
outcome_complaint_route(true, Profile, Result, Citations) :-
    profile_reading(Profile, complainant_informed_of_outcome_without_undue_delay, Informed),
    outcome_route(Informed, Result, Citations).

outcome_route(absent, indeterminate([complainant_informed_of_outcome_without_undue_delay]), []).
outcome_route(false, duty_not_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_4_b).
outcome_route(unsure, needs_legal_review(open_textured(complainant_informed_of_outcome_without_undue_delay, Citation), [inputs_relied_on([complainant_informed_of_outcome_without_undue_delay - unsure])]), []) :-
    implements(uk_dpa_2018_s_164a_4_b),
    referral_row(information_about_outcome, complainant_informed_of_outcome_without_undue_delay, Citation).
outcome_route(true, duty_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)]) :-
    implements(uk_dpa_2018_s_164a_4_b).

facilitation_duty_status(Profile, Result, Citations) :-
    question_verdict(facilitation(Profile), Result, Citations).

acknowledgement_status(Profile, Receipt, Acknowledgement, Assessed, Result, Citations) :-
    question_verdict(acknowledgement(Profile, Receipt, Acknowledgement, Assessed), Result, Citations).

response_steps_status(Profile, Receipt, Result, Citations) :-
    question_verdict(response_steps(Profile, Receipt), Result, Citations).

outcome_information_status(Profile, Receipt, Result, Citations) :-
    question_verdict(outcome_information(Profile, Receipt), Result, Citations).

decide_uk_duaa_complaints_to_controllers(Question, uk_duaa_complaints_to_controllers_verdict(Result, Citations)) :-
    nonvar(Question),
    question_form(Question),
    question_verdict(Question, Result, Citations).
decide_uk_duaa_complaints_to_controllers(Profile, uk_duaa_complaints_to_controllers_verdict(Result, Citations)) :-
    clausal_is_list(Profile),
    question_verdict(facilitation(Profile), Result, Citations).

uk_duaa_complaints_to_controllers_status(Question, Status) :-
    decide_uk_duaa_complaints_to_controllers(Question, uk_duaa_complaints_to_controllers_verdict(Status, _Citations)).

uk_duaa_complaints_to_controllers_checklist(Question, Items) :-
    question_problems(Question, Problems),
    checklist_after_check(Problems, Question, Items).

checklist_after_check([Problem|Problems], _, [item(well_formed_input, unmet(input_problems([Problem|Problems])), [])]).
checklist_after_check([], Question, Items) :-
    question_items(Question, Items).

reading_status(true, _, met).
reading_status(false, Key, unmet(Key)).
reading_status(absent, Key, unknown([Key])).
reading_status(unsure, Key, unknown([Key])).

key_item_status(Profile, Key, Status) :-
    profile_reading(Profile, Key, Reading),
    reading_status(Reading, Key, Status).

timing_status(received_on_or_after_commencement, met).
timing_status(received_before_commencement, unmet(complaint_received_before_19_june_2026)).

period_result_status(acknowledged_within_period, met).
period_result_status(acknowledgement_period_running, met).
period_result_status(acknowledged_after_period, unmet(acknowledged_after_period)).
period_result_status(acknowledgement_period_expired, unmet(acknowledgement_period_expired)).

acknowledgement_item_status(Receipt, Acknowledgement, Assessed, Status) :-
    acknowledgement_last_day(Receipt, LastDay),
    acknowledgement_kind(Acknowledgement, Kind),
    acknowledgement_period_route(Kind, Acknowledgement, Assessed, LastDay, PeriodResult, _),
    period_result_status(PeriodResult, Status).

question_items(facilitation(Profile), [item(is_a_controller, ControllerStatus, cite(uk_dpa_2018_s_164a_2)), item(steps_taken_to_facilitate_complaints, StepsStatus, cite(uk_dpa_2018_s_164a_2))]) :-
    key_item_status(Profile, is_a_controller, ControllerStatus),
    key_item_status(Profile, steps_taken_to_facilitate_complaints, StepsStatus).
question_items(acknowledgement(Profile, Receipt, Acknowledgement, Assessed), [item(received_on_or_after_commencement, TimingStatus, cite(uk_si_2026_82_reg_7)), item(complaint_received_under_section_164a, ComplaintStatus, cite(uk_dpa_2018_s_164a_1)), item(acknowledgement_of_receipt, PeriodStatus, cite(uk_dpa_2018_s_164a_3))]) :-
    receipt_timing(Receipt, Timing),
    timing_status(Timing, TimingStatus),
    key_item_status(Profile, complaint_received_under_section_164a, ComplaintStatus),
    acknowledgement_item_status(Receipt, Acknowledgement, Assessed, PeriodStatus).
question_items(response_steps(Profile, Receipt), [item(received_on_or_after_commencement, TimingStatus, cite(uk_si_2026_82_reg_7)), item(complaint_received_under_section_164a, ComplaintStatus, cite(uk_dpa_2018_s_164a_1)), item(enquiries_made_to_extent_appropriate, EnquiriesStatus, cite(uk_dpa_2018_s_164a_5_a)), item(complainant_informed_about_progress, ProgressStatus, cite(uk_dpa_2018_s_164a_5_b)), item(appropriate_response_steps_taken_without_undue_delay, StepsStatus, cite(uk_dpa_2018_s_164a_4_a))]) :-
    receipt_timing(Receipt, Timing),
    timing_status(Timing, TimingStatus),
    key_item_status(Profile, complaint_received_under_section_164a, ComplaintStatus),
    key_item_status(Profile, enquiries_made_to_extent_appropriate, EnquiriesStatus),
    key_item_status(Profile, complainant_informed_about_progress, ProgressStatus),
    key_item_status(Profile, appropriate_response_steps_taken_without_undue_delay, StepsStatus).
question_items(outcome_information(Profile, Receipt), [item(received_on_or_after_commencement, TimingStatus, cite(uk_si_2026_82_reg_7)), item(complaint_received_under_section_164a, ComplaintStatus, cite(uk_dpa_2018_s_164a_1)), item(complainant_informed_of_outcome_without_undue_delay, OutcomeStatus, cite(uk_dpa_2018_s_164a_4_b))]) :-
    receipt_timing(Receipt, Timing),
    timing_status(Timing, TimingStatus),
    key_item_status(Profile, complaint_received_under_section_164a, ComplaintStatus),
    key_item_status(Profile, complainant_informed_of_outcome_without_undue_delay, OutcomeStatus).

uk_duaa_complaints_to_controllers_decision_resolvable(Question) :-
    decide_uk_duaa_complaints_to_controllers(Question, _Verdict).

test(last_day_from_nineteen_june) :-
    acknowledgement_last_day(date(2026, 6, 19), date(2026, 7, 18)).
test(last_day_crosses_the_year) :-
    acknowledgement_last_day(date(2026, 12, 15), date(2027, 1, 13)).
test(last_day_in_a_leap_february) :-
    acknowledgement_last_day(date(2028, 2, 10), date(2028, 3, 10)).
test(last_day_in_a_common_february) :-
    acknowledgement_last_day(date(2027, 2, 10), date(2027, 3, 11)).
test(last_day_may_fall_in_2200) :-
    acknowledgement_last_day(date(2199, 12, 31), date(2200, 1, 29)).
test(a_twenty_ninth_february_of_a_common_year_is_not_a_date) :-
    valid_date_t(date(2027, 2, 29), false).
test(a_twenty_ninth_february_of_a_leap_year_is_a_date) :-
    valid_date_t(date(2024, 2, 29), true).
test(a_year_outside_the_range_is_not_a_date) :-
    valid_date_t(date(2200, 1, 1), false).
test(facilitation_not_a_controller) :-
    findall(Result - Citations, facilitation_duty_status([attribute(is_a_controller, false)], Result, Citations), Solutions),
    Solutions == [not_a_controller - [cite(uk_dpa_2018_s_164a_2)]].
test(facilitation_met) :-
    findall(Result, facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, true)], Result, _), Solutions),
    Solutions == [duty_met].
test(facilitation_missing_controller) :-
    facilitation_duty_status([], indeterminate([is_a_controller]), []).
test(facilitation_referred) :-
    facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, unsure)], needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)), [inputs_relied_on([steps_taken_to_facilitate_complaints - unsure])]), []).
test(acknowledgement_before_commencement_beats_an_absent_key) :-
    findall(Result, acknowledgement_status([], date(2026, 6, 18), not_acknowledged, date(2026, 7, 1), Result, _), Solutions),
    Solutions == [complaint_received_before_19_june_2026].
test(acknowledgement_on_the_last_day_is_within) :-
    findall(Result, acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 18), date(2026, 8, 1), Result, _), Solutions),
    Solutions == [acknowledged_within_period].
test(acknowledgement_the_day_after_is_late) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 19), date(2026, 8, 1), acknowledged_after_period, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]).
test(acknowledgement_period_running_on_the_last_day) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 18), acknowledgement_period_running, _).
test(acknowledgement_period_expired_after_the_last_day) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 19), acknowledgement_period_expired, _).
test(acknowledgement_earlier_than_receipt_is_wrong_type) :-
    findall(Result, acknowledgement_status([], date(2030, 5, 10), date(2030, 5, 9), date(2030, 5, 20), Result, _), Solutions),
    Solutions == [input_problems([wrong_type(acknowledgement)])].
test(acknowledgement_later_than_assessment_is_wrong_type) :-
    acknowledgement_status([], date(2030, 5, 10), date(2030, 5, 21), date(2030, 5, 20), input_problems([wrong_type(acknowledgement)]), []).
test(assessment_earlier_than_receipt_names_only_itself) :-
    acknowledgement_status([], date(2030, 5, 10), not_acknowledged, date(2030, 5, 9), input_problems([wrong_type(assessment_date)]), []).
test(all_dates_on_the_same_day_are_valid) :-
    acknowledgement_argument_problems(date(2030, 5, 10), date(2030, 5, 10), date(2030, 5, 10), []).
test(an_unbound_receipt_is_wrong_type) :-
    findall(Result, acknowledgement_status([], _, not_acknowledged, date(2030, 5, 10), Result, _), Solutions),
    Solutions == [input_problems([wrong_type(receipt_date)])].
test(response_any_false_is_not_met) :-
    findall(Result, response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_about_progress, false)], date(2026, 7, 1), Result, _), Solutions),
    Solutions == [duty_not_met].
test(response_first_absent_is_named) :-
    response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, unsure)], date(2026, 7, 1), indeterminate([complainant_informed_about_progress]), []).
test(response_first_unsure_is_referred) :-
    response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, unsure), attribute(appropriate_response_steps_taken_without_undue_delay, unsure)], date(2026, 7, 1), needs_legal_review(open_textured(complainant_informed_about_progress, cite(uk_dpa_2018_s_164a_5_b)), [inputs_relied_on([enquiries_made_to_extent_appropriate - true, complainant_informed_about_progress - unsure, appropriate_response_steps_taken_without_undue_delay - unsure])]), []).
test(response_all_true_is_met) :-
    findall(Result, response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 7, 1), Result, _), Solutions),
    Solutions == [duty_met].
test(response_not_a_complaint) :-
    response_steps_status([attribute(complaint_received_under_section_164a, false)], date(2026, 7, 1), not_a_complaint_under_section_164a, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_4)]).
test(outcome_false_is_not_met) :-
    outcome_information_status([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, false)], date(2026, 7, 1), duty_not_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)]).
test(outcome_absent_complaint_key) :-
    findall(Result, outcome_information_status([], date(2026, 7, 1), Result, _), Solutions),
    Solutions == [indeterminate([complaint_received_under_section_164a])].
test(outcome_before_commencement) :-
    outcome_information_status([attribute(complaint_received_under_section_164a, false)], date(2026, 6, 18), complaint_received_before_19_june_2026, _).
test(outcome_profile_problem_comes_first) :-
    outcome_information_status([attribute(is_a_controller, maybe)], date(2026, 6, 18), input_problems([wrong_type(is_a_controller)]), []).
test(checklist_for_response_steps) :-
    uk_duaa_complaints_to_controllers_checklist(response_steps([attribute(complaint_received_under_section_164a, true)], date(2026, 7, 1)), Items),
    member(item(enquiries_made_to_extent_appropriate, unknown([enquiries_made_to_extent_appropriate]), cite(uk_dpa_2018_s_164a_5_a)), Items).
test(decide_reads_a_question_term) :-
    decide_uk_duaa_complaints_to_controllers(facilitation([attribute(is_a_controller, false)]), uk_duaa_complaints_to_controllers_verdict(not_a_controller, _)).

test(facilitation_met_is_not_not_met, fail) :-
    facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, true)], duty_not_met, _).
