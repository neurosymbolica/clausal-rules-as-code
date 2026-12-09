% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [decide_dpdp_significant_fiduciary/2, dpdp_significant_fiduciary_status/2, dpdp_significant_fiduciary_checklist/2, dpdp_significant_fiduciary_decision_resolvable/1, dpdp_significant_fiduciary_status_values/1, duty_status/4, assessment_period/3, duty_contents/2, required/0, required_once_every_twelve_months/0, required_period_not_prescribed/0, not_required/0, not_in_force/0, before_notification/0, twelve_month_period/2, date/3, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, content_item/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_citations, [implements/1]).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2, real_calendar_day/1, calendar_day_before/2, calendar_day_on_or_after/2, day_before/2, clamped_same_day/4]).

required.

required_once_every_twelve_months.

required_period_not_prescribed.

not_required.

not_in_force.

before_notification.

date(Year, Month, DayNumber) :-
    real_calendar_day(date(Year, Month, DayNumber)).

twelve_month_period(PeriodStart, PeriodEnd) :-
    real_calendar_day(PeriodStart),
    real_calendar_day(PeriodEnd).

indeterminate([MissingKey]) :-
    atom(MissingKey).

needs_legal_review(open_textured(InputKey, cite(CitationKey)), [inputs_relied_on(Pairs)|_]) :-
    atom(InputKey),
    atom(CitationKey),
    clausal_is_list(Pairs).

open_textured(InputKey, cite(CitationKey)) :-
    atom(InputKey),
    atom(CitationKey).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(ClauseName, Citations) :-
    atom(ClauseName),
    clausal_is_list(Citations).

content_item(ItemName, cite(CitationKey)) :-
    atom(ItemName),
    atom(CitationKey).

input_problems([Problem|Problems]) :-
    nonvar(Problem),
    clausal_is_list(Problems).

unknown_key(ProfileKey) :-
    nonvar(ProfileKey).

wrong_type(ProfileKey) :-
    atom(ProfileKey).

duplicate_key(ProfileKey) :-
    atom(ProfileKey).

rules_gazette_publication(date(2025, 11, 13), cite(in_dpdp_rules_2025_r_1_4)).

dpdp_significant_fiduciary_status_values([subject_to_additional_obligations, not_subject_to_additional_obligations]).

duty_ladder(data_protection_officer, act).
duty_ladder(independent_data_auditor, act).
duty_ladder(periodic_impact_assessment, periodic).
duty_ladder(periodic_audit, periodic).
duty_ladder(report_to_board, rule_13).
duty_ladder(algorithmic_due_diligence, rule_13).
duty_ladder(specified_data_kept_in_india, localisation).

duty_roster([data_protection_officer, independent_data_auditor, periodic_impact_assessment, periodic_audit, report_to_board, algorithmic_due_diligence, specified_data_kept_in_india]).

duty_unit(data_protection_officer, cite(in_dpdp_act_2023_s_10_2_a)).
duty_unit(independent_data_auditor, cite(in_dpdp_act_2023_s_10_2_b)).
duty_unit(periodic_impact_assessment, cite(in_dpdp_act_2023_s_10_2_c_i)).
duty_unit(periodic_audit, cite(in_dpdp_act_2023_s_10_2_c_ii)).
duty_unit(report_to_board, cite(in_dpdp_rules_2025_r_13_2)).
duty_unit(algorithmic_due_diligence, cite(in_dpdp_rules_2025_r_13_3)).
duty_unit(specified_data_kept_in_india, cite(in_dpdp_rules_2025_r_13_4)).

duty_result_citations(data_protection_officer, not_in_force, [cite(in_dpdp_act_2023_s_10_2_a)]).
duty_result_citations(data_protection_officer, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]).
duty_result_citations(data_protection_officer, required, [cite(in_dpdp_act_2023_s_10_2_a), cite(in_dpdp_act_2023_s_2_l)]).
duty_result_citations(independent_data_auditor, not_in_force, [cite(in_dpdp_act_2023_s_10_2_b)]).
duty_result_citations(independent_data_auditor, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]).
duty_result_citations(independent_data_auditor, required, [cite(in_dpdp_act_2023_s_10_2_b)]).
duty_result_citations(periodic_impact_assessment, not_in_force, [cite(in_dpdp_act_2023_s_10_2_c_i)]).
duty_result_citations(periodic_impact_assessment, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]).
duty_result_citations(periodic_impact_assessment, required_period_not_prescribed, [cite(in_dpdp_act_2023_s_10_2_c_i), cite(in_dpdp_rules_2025_r_1_4)]).
duty_result_citations(periodic_impact_assessment, required_once_every_twelve_months, [cite(in_dpdp_act_2023_s_10_2_c_i), cite(in_dpdp_rules_2025_r_13_1)]).
duty_result_citations(periodic_audit, not_in_force, [cite(in_dpdp_act_2023_s_10_2_c_ii)]).
duty_result_citations(periodic_audit, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]).
duty_result_citations(periodic_audit, required_period_not_prescribed, [cite(in_dpdp_act_2023_s_10_2_c_ii), cite(in_dpdp_rules_2025_r_1_4)]).
duty_result_citations(periodic_audit, required_once_every_twelve_months, [cite(in_dpdp_act_2023_s_10_2_c_ii), cite(in_dpdp_rules_2025_r_13_1)]).
duty_result_citations(report_to_board, not_in_force, [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]).
duty_result_citations(report_to_board, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]).
duty_result_citations(report_to_board, required, [cite(in_dpdp_rules_2025_r_13_2)]).
duty_result_citations(algorithmic_due_diligence, not_in_force, [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]).
duty_result_citations(algorithmic_due_diligence, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]).
duty_result_citations(algorithmic_due_diligence, required, [cite(in_dpdp_rules_2025_r_13_3)]).
duty_result_citations(specified_data_kept_in_india, not_in_force, [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]).
duty_result_citations(specified_data_kept_in_india, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z), cite(in_dpdp_rules_2025_r_13_4)]).
duty_result_citations(specified_data_kept_in_india, required, [cite(in_dpdp_rules_2025_r_13_4)]).

duty_contents(data_protection_officer, [content_item(represents_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_2_a_i)), content_item(based_in_india, cite(in_dpdp_act_2023_s_10_2_a_ii)), content_item(individual_responsible_to_governing_body, cite(in_dpdp_act_2023_s_10_2_a_iii)), content_item(grievance_redressal_point_of_contact, cite(in_dpdp_act_2023_s_10_2_a_iv))]).
duty_contents(periodic_impact_assessment, [content_item(description_of_rights_and_purposes_of_processing, cite(in_dpdp_act_2023_s_10_2_c_i)), content_item(assessment_and_management_of_risk_to_rights, cite(in_dpdp_act_2023_s_10_2_c_i))]).
duty_contents(report_to_board, [content_item(significant_observations_of_assessment_and_audit, cite(in_dpdp_rules_2025_r_13_2))]).

rule_13_commencement_date(CommencementDay) :-
    implements(in_dpdp_rules_2025_r_1_4),
    rules_gazette_publication(date(PublicationYear, PublicationMonth, PublicationDayNumber), _),
    MonthIndex #= PublicationYear * 12 + PublicationMonth - 1 + 18,
    CommencementYear #= MonthIndex // 12,
    CommencementMonth #= MonthIndex mod 12 + 1,
    clamped_same_day(CommencementYear, CommencementMonth, PublicationDayNumber, CommencementDay).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_get(Profile, ProfileKey, Value).

reference_day_state(Profile, absent) :-
    profile_lacks(Profile, reference_date).
reference_day_state(Profile, before) :-
    implements(in_dpdp_rules_2025_r_1_4),
    profile_get(Profile, reference_date, ReferenceDay),
    rule_13_commencement_date(CommencementDay),
    calendar_day_before(ReferenceDay, CommencementDay).
reference_day_state(Profile, on_or_after) :-
    implements(in_dpdp_rules_2025_r_1_4),
    profile_get(Profile, reference_date, ReferenceDay),
    rule_13_commencement_date(CommencementDay),
    calendar_day_on_or_after(ReferenceDay, CommencementDay).

profile_key_states(Profile, key_states(InForce, Designation, ReferenceDay, Specified)) :-
    implements(in_dpdp_act_2023_s_2_i),
    key_state(Profile, section_10_in_force_on_reference_date, InForce),
    key_state(Profile, is_significant_data_fiduciary, Designation),
    reference_day_state(Profile, ReferenceDay),
    key_state(Profile, processes_specified_personal_data, Specified).

absent_or_true(absent).
absent_or_true(true).

absent_or_on_or_after(absent).
absent_or_on_or_after(on_or_after).

true_or_unsure(true).
true_or_unsure(unsure).

designation_not_denied(true).
designation_not_denied(unsure).
designation_not_denied(absent).

reference_day_given(before).
reference_day_given(on_or_after).

rule_13_family(rule_13).
rule_13_family(localisation).

ladder_result(act, key_states(absent, _, _, _), indeterminate([section_10_in_force_on_reference_date])).
ladder_result(act, key_states(false, _, _, _), not_in_force) :-
    implements(in_dpdp_act_2023_s_10_2_a),
    implements(in_dpdp_act_2023_s_10_2_b).
ladder_result(act, key_states(true, false, _, _), not_required) :-
    implements(in_dpdp_act_2023_s_10_1),
    implements(in_dpdp_act_2023_s_2_z).
ladder_result(act, key_states(true, absent, _, _), indeterminate([is_significant_data_fiduciary])).
ladder_result(act, key_states(true, unsure, _, _), needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])])) :-
    implements(in_dpdp_act_2023_s_10_1).
ladder_result(act, key_states(true, true, _, _), required) :-
    implements(in_dpdp_act_2023_s_10_2_a),
    implements(in_dpdp_act_2023_s_10_2_b),
    implements(in_dpdp_act_2023_s_2_l).
ladder_result(periodic, key_states(absent, _, _, _), indeterminate([section_10_in_force_on_reference_date])).
ladder_result(periodic, key_states(false, _, _, _), not_in_force) :-
    implements(in_dpdp_act_2023_s_10_2_c_i),
    implements(in_dpdp_act_2023_s_10_2_c_ii).
ladder_result(periodic, key_states(true, false, _, _), not_required) :-
    implements(in_dpdp_act_2023_s_10_1),
    implements(in_dpdp_act_2023_s_2_z).
ladder_result(periodic, key_states(true, absent, _, _), indeterminate([is_significant_data_fiduciary])).
ladder_result(periodic, key_states(true, Designation, absent, _), indeterminate([reference_date])) :-
    true_or_unsure(Designation).
ladder_result(periodic, key_states(true, unsure, ReferenceDay, _), needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])])) :-
    implements(in_dpdp_act_2023_s_10_1),
    reference_day_given(ReferenceDay).
ladder_result(periodic, key_states(true, true, before, _), required_period_not_prescribed) :-
    implements(in_dpdp_act_2023_s_10_2_c_i),
    implements(in_dpdp_act_2023_s_10_2_c_ii),
    implements(in_dpdp_rules_2025_r_1_4).
ladder_result(periodic, key_states(true, true, on_or_after, _), required_once_every_twelve_months) :-
    implements(in_dpdp_act_2023_s_10_2_c_i),
    implements(in_dpdp_act_2023_s_10_2_c_ii),
    implements(in_dpdp_rules_2025_r_13_1).
ladder_result(Ladder, key_states(false, _, _, _), not_in_force) :-
    implements(in_dpdp_act_2023_s_10_2_c_iii),
    implements(in_dpdp_rules_2025_r_1_4),
    rule_13_family(Ladder).
ladder_result(Ladder, key_states(InForce, _, before, _), not_in_force) :-
    implements(in_dpdp_act_2023_s_10_2_c_iii),
    implements(in_dpdp_rules_2025_r_1_4),
    rule_13_family(Ladder),
    absent_or_true(InForce).
ladder_result(Ladder, key_states(absent, _, ReferenceDay, _), indeterminate([section_10_in_force_on_reference_date])) :-
    rule_13_family(Ladder),
    absent_or_on_or_after(ReferenceDay).
ladder_result(Ladder, key_states(true, _, absent, _), indeterminate([reference_date])) :-
    rule_13_family(Ladder).
ladder_result(rule_13, key_states(true, false, on_or_after, _), not_required) :-
    implements(in_dpdp_act_2023_s_10_1),
    implements(in_dpdp_act_2023_s_2_z).
ladder_result(rule_13, key_states(true, absent, on_or_after, _), indeterminate([is_significant_data_fiduciary])).
ladder_result(rule_13, key_states(true, unsure, on_or_after, _), needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])])) :-
    implements(in_dpdp_act_2023_s_10_1).
ladder_result(rule_13, key_states(true, true, on_or_after, _), required) :-
    implements(in_dpdp_rules_2025_r_13_2),
    implements(in_dpdp_act_2023_s_2_c),
    implements(in_dpdp_rules_2025_r_13_3).
ladder_result(localisation, key_states(true, false, on_or_after, _), not_required) :-
    implements(in_dpdp_act_2023_s_10_1),
    implements(in_dpdp_act_2023_s_2_z),
    implements(in_dpdp_rules_2025_r_13_4).
ladder_result(localisation, key_states(true, Designation, on_or_after, false), not_required) :-
    implements(in_dpdp_rules_2025_r_13_4),
    designation_not_denied(Designation).
ladder_result(localisation, key_states(true, absent, on_or_after, Specified), indeterminate([is_significant_data_fiduciary])) :-
    absent_or_true(Specified).
ladder_result(localisation, key_states(true, Designation, on_or_after, absent), indeterminate([processes_specified_personal_data])) :-
    true_or_unsure(Designation).
ladder_result(localisation, key_states(true, unsure, on_or_after, true), needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])])) :-
    implements(in_dpdp_act_2023_s_10_1).
ladder_result(localisation, key_states(true, true, on_or_after, true), required) :-
    implements(in_dpdp_rules_2025_r_13_4).

result_citations(DutyName, Result, Citations) :-
    duty_result_citations(DutyName, Result, Citations).
result_citations(_, indeterminate(_), []).
result_citations(_, needs_legal_review(_, _), []).

duty_status(_, Profile, input_problems([Problem|Problems]), []) :-
    dpdp_significant_fiduciary_input_problems(Profile, [Problem|Problems]).
duty_status(DutyName, Profile, Result, Citations) :-
    dpdp_significant_fiduciary_input_problems(Profile, []),
    duty_ladder(DutyName, Ladder),
    profile_key_states(Profile, KeyStates),
    ladder_result(Ladder, KeyStates, Result),
    result_citations(DutyName, Result, Citations).

date_type_t(Term, true) :-
    dpdp_significant_fiduciary_input_problems([attribute(reference_date, Term)], []).
date_type_t(Term, false) :-
    dpdp_significant_fiduciary_input_problems([attribute(reference_date, Term)], [_|_]).

date_problems(Notified, OnDay, Problems) :-
    date_type_t(Notified, NotifiedIsDate),
    date_type_t(OnDay, OnDayIsDate),
    date_problem_list(NotifiedIsDate, OnDayIsDate, Problems).

date_problem_list(true, true, []).
date_problem_list(false, true, [wrong_type(notified_date)]).
date_problem_list(true, false, [wrong_type(on_date)]).
date_problem_list(false, false, [wrong_type(notified_date), wrong_type(on_date)]).

assessment_period(Notified, OnDay, input_problems([Problem|Problems])) :-
    date_problems(Notified, OnDay, [Problem|Problems]).
assessment_period(Notified, OnDay, before_notification) :-
    implements(in_dpdp_rules_2025_r_13_1),
    date_problems(Notified, OnDay, []),
    calendar_day_before(OnDay, Notified).
assessment_period(Notified, OnDay, twelve_month_period(PeriodStart, PeriodEnd)) :-
    implements(in_dpdp_rules_2025_r_13_1),
    date_problems(Notified, OnDay, []),
    calendar_day_on_or_after(OnDay, Notified),
    period_start_index(Notified, OnDay, StartIndex),
    anniversary(Notified, StartIndex, PeriodStart),
    NextIndex #= StartIndex + 1,
    anniversary(Notified, NextIndex, NextStart),
    day_before(NextStart, PeriodEnd).

anniversary(date(NotifiedYear, NotifiedMonth, NotifiedDayNumber), Index, Anniversary) :-
    implements(in_dpdp_rules_2025_r_13_1),
    AnniversaryYear #= NotifiedYear + Index,
    clamped_same_day(AnniversaryYear, NotifiedMonth, NotifiedDayNumber, Anniversary).

period_start_index(Notified, OnDay, StartIndex) :-
    implements(in_dpdp_rules_2025_r_13_1),
    Notified = date(NotifiedYear, _, _),
    OnDay = date(OnYear, _, _),
    Candidate #= OnYear - NotifiedYear,
    anniversary(Notified, Candidate, CandidateDay),
    candidate_index(CandidateDay, OnDay, Candidate, StartIndex).

candidate_index(CandidateDay, OnDay, Candidate, Candidate) :-
    calendar_day_on_or_after(OnDay, CandidateDay).
candidate_index(CandidateDay, OnDay, Candidate, StartIndex) :-
    calendar_day_before(OnDay, CandidateDay),
    StartIndex #= Candidate - 1.

verdict_status(required, subject_to_additional_obligations).
verdict_status(not_required, not_subject_to_additional_obligations).
verdict_status(not_in_force, not_subject_to_additional_obligations).
verdict_status(indeterminate(MissingKeys), indeterminate(MissingKeys)).
verdict_status(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
verdict_status(input_problems(Problems), input_problems(Problems)).

decide_dpdp_significant_fiduciary(Profile, dpdp_significant_fiduciary_verdict(Status, Citations)) :-
    duty_status(data_protection_officer, Profile, Result, Citations),
    verdict_status(Result, Status).

dpdp_significant_fiduciary_status(Profile, Status) :-
    decide_dpdp_significant_fiduciary(Profile, dpdp_significant_fiduciary_verdict(Status, _)).

duty_item(Profile, DutyName, item(DutyName, Result, Citation)) :-
    duty_unit(DutyName, Citation),
    duty_status(DutyName, Profile, Result, _).

dpdp_significant_fiduciary_checklist(Profile, ChecklistItems) :-
    duty_roster(DutyNames),
    maplist(duty_item(Profile), DutyNames, ChecklistItems).

dpdp_significant_fiduciary_decision_resolvable(Profile) :-
    decide_dpdp_significant_fiduciary(Profile, _).

test(rule_13_starts_on_13_may_2027) :-
    findall(CommencementDay, rule_13_commencement_date(CommencementDay), Answers),
    Answers == [date(2027, 5, 13)].
test(data_protection_officer_required) :-
    findall(Result - Citations, duty_status(data_protection_officer, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true)], Result, Citations), Answers),
    Answers == [required - [cite(in_dpdp_act_2023_s_10_2_a), cite(in_dpdp_act_2023_s_2_l)]].
test(empty_profile_names_section_10_first) :-
    findall(Result - Citations, duty_status(independent_data_auditor, [], Result, Citations), Answers),
    Answers == [indeterminate([section_10_in_force_on_reference_date]) - []].
test(not_in_force_before_not_required) :-
    findall(Result - Citations, duty_status(independent_data_auditor, [attribute(section_10_in_force_on_reference_date, false), attribute(is_significant_data_fiduciary, false)], Result, Citations), Answers),
    Answers == [not_in_force - [cite(in_dpdp_act_2023_s_10_2_b)]].
test(unsure_designation_goes_to_a_lawyer) :-
    findall(Result - Citations, duty_status(data_protection_officer, [attribute(is_significant_data_fiduciary, unsure), attribute(section_10_in_force_on_reference_date, true)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])]) - []].
test(periodic_before_rule_13_has_no_period) :-
    findall(Result - Citations, duty_status(periodic_audit, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 5, 12))], Result, Citations), Answers),
    Answers == [required_period_not_prescribed - [cite(in_dpdp_act_2023_s_10_2_c_ii), cite(in_dpdp_rules_2025_r_1_4)]].
test(periodic_on_rule_13_day_is_twelve_monthly) :-
    findall(Result - Citations, duty_status(periodic_impact_assessment, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 5, 13))], Result, Citations), Answers),
    Answers == [required_once_every_twelve_months - [cite(in_dpdp_act_2023_s_10_2_c_i), cite(in_dpdp_rules_2025_r_13_1)]].
test(periodic_unsure_without_day_names_the_day) :-
    findall(Result, duty_status(periodic_audit, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, unsure)], Result, _), Answers),
    Answers == [indeterminate([reference_date])].
test(report_before_rule_13_is_not_in_force_whatever_else) :-
    findall(Result - Citations, duty_status(report_to_board, [attribute(reference_date, date(2026, 12, 1))], Result, Citations), Answers),
    Answers == [not_in_force - [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]].
test(report_with_section_10_false_is_not_in_force_once) :-
    findall(Result, duty_status(report_to_board, [attribute(section_10_in_force_on_reference_date, false), attribute(reference_date, date(2026, 12, 1))], Result, _), Answers),
    Answers == [not_in_force].
test(report_names_the_day_before_the_designation) :-
    findall(Result, duty_status(algorithmic_due_diligence, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, false)], Result, _), Answers),
    Answers == [indeterminate([reference_date])].
test(due_diligence_required) :-
    findall(Result - Citations, duty_status(algorithmic_due_diligence, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2028, 1, 1))], Result, Citations), Answers),
    Answers == [required - [cite(in_dpdp_rules_2025_r_13_3)]].
test(localisation_unsure_names_specified_data_first) :-
    findall(Result, duty_status(specified_data_kept_in_india, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, unsure), attribute(reference_date, date(2028, 1, 1))], Result, _), Answers),
    Answers == [indeterminate([processes_specified_personal_data])].
test(localisation_no_specified_data_is_not_required) :-
    findall(Result - Citations, duty_status(specified_data_kept_in_india, [attribute(section_10_in_force_on_reference_date, true), attribute(reference_date, date(2028, 1, 1)), attribute(processes_specified_personal_data, false)], Result, Citations), Answers),
    Answers == [not_required - [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z), cite(in_dpdp_rules_2025_r_13_4)]].
test(localisation_required) :-
    findall(Result - Citations, duty_status(specified_data_kept_in_india, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2028, 1, 1)), attribute(processes_specified_personal_data, true)], Result, Citations), Answers),
    Answers == [required - [cite(in_dpdp_rules_2025_r_13_4)]].
test(input_problems_come_first) :-
    findall(Result - Citations, duty_status(data_protection_officer, [attribute(section_10_in_force_on_reference_date, unsure)], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(section_10_in_force_on_reference_date)]) - []].
test(first_period_starts_on_notification) :-
    findall(Period, assessment_period(date(2027, 6, 1), date(2027, 6, 1), Period), Answers),
    Answers == [twelve_month_period(date(2027, 6, 1), date(2028, 5, 31))].
test(day_before_anniversary_is_in_the_earlier_period) :-
    findall(Period, assessment_period(date(2027, 6, 1), date(2029, 5, 31), Period), Answers),
    Answers == [twelve_month_period(date(2028, 6, 1), date(2029, 5, 31))].
test(leap_day_notification_returns_on_28_february) :-
    findall(Period, assessment_period(date(2028, 2, 29), date(2029, 3, 1), Period), Answers),
    Answers == [twelve_month_period(date(2029, 2, 28), date(2030, 2, 27))].
test(leap_day_notification_back_to_29_february) :-
    findall(Period, assessment_period(date(2028, 2, 29), date(2032, 2, 28), Period), Answers),
    Answers == [twelve_month_period(date(2031, 2, 28), date(2032, 2, 28))].
test(a_day_before_notification) :-
    findall(Period, assessment_period(date(2028, 1, 10), date(2028, 1, 9), Period), Answers),
    Answers == [before_notification].
test(both_dates_wrong) :-
    findall(Period, assessment_period(date(2027, 2, 30), _, Period), Answers),
    Answers == [input_problems([wrong_type(notified_date), wrong_type(on_date)])].
test(on_date_wrong) :-
    findall(Period, assessment_period(date(2027, 2, 1), '2027-03-01', Period), Answers),
    Answers == [input_problems([wrong_type(on_date)])].
test(data_protection_officer_has_four_conditions) :-
    findall(ContentItems, duty_contents(data_protection_officer, ContentItems), Answers),
    Answers = [ContentItems],
    length(ContentItems, 4).
test(report_has_one_item) :-
    duty_contents(report_to_board, [content_item(significant_observations_of_assessment_and_audit, cite(in_dpdp_rules_2025_r_13_2))]).
test(checklist_has_one_row_per_duty) :-
    dpdp_significant_fiduciary_checklist([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2028, 1, 1)), attribute(processes_specified_personal_data, true)], ChecklistItems),
    length(ChecklistItems, 7),
    member(item(periodic_audit, required_once_every_twelve_months, cite(in_dpdp_act_2023_s_10_2_c_ii)), ChecklistItems).
test(verdict_subject) :-
    findall(Status, dpdp_significant_fiduciary_status([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true)], Status), Answers),
    Answers == [subject_to_additional_obligations].
test(verdict_not_subject) :-
    dpdp_significant_fiduciary_status([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, false)], not_subject_to_additional_obligations).
test(verdict_wrong_profile) :-
    dpdp_significant_fiduciary_status(not_a_profile, input_problems([wrong_type(profile)])).
test(the_constructors_hold_for_their_shapes) :-
    twelve_month_period(date(2027, 6, 1), date(2028, 5, 31)),
    indeterminate([reference_date]),
    open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)),
    content_item(based_in_india, cite(in_dpdp_act_2023_s_10_2_a_ii)),
    wrong_type(on_date).

test(data_protection_officer_is_not_not_required, fail) :-
    duty_status(data_protection_officer, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true)], not_required, _).
test(verdict_not_subject_is_not_subject, fail) :-
    dpdp_significant_fiduciary_status([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, false)], subject_to_additional_obligations).
test(the_date_constructor_refuses_a_day_that_does_not_exist, fail) :-
    date(2027, 2, 30).
