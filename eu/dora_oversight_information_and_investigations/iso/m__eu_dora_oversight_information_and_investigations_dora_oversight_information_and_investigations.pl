% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_information_and_investigations_dora_oversight_information_and_investigations, [ctpp_oversight_powers/3, ctpp_oversight_act_content_status/3, ctpp_oversight_duties_required/3, ctpp_information_decision_time_limit_status/3, ctpp_lead_overseer_duties_to_provider/3, ctpp_recommendation_period_status/3, decide_dora_oversight_information_and_investigations/2, dora_oversight_information_and_investigations_status/2, dora_oversight_information_and_investigations_checklist/2, dora_oversight_information_and_investigations_decision_resolvable/1, dora_oversight_information_and_investigations_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(library(clpz)).
:- use_module(clausal_dates, [days_between/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_kernel, [dora_oversight_information_and_investigations_input_problems/2]).
:- use_module(m__eu_dora_oversight_information_and_investigations_citations, [implements/1]).

dora_oversight_information_and_investigations_status_values([oversight_powers_available, oversight_powers_unavailable, provider_not_designated, oversight_undetermined, oversight_input_rejected]).

recommendation_period(3, months, cite(eu_reg_2022_2554_art_40_3)).

designation_citations(ctpp_oversight_powers, [cite(eu_reg_2022_2554_art_36_1), cite(eu_reg_2022_2554_art_37_1), cite(eu_reg_2022_2554_art_38_1), cite(eu_reg_2022_2554_art_39_1)]).
designation_citations(ctpp_oversight_act_content_status, [cite(eu_reg_2022_2554_art_37_2), cite(eu_reg_2022_2554_art_37_3), cite(eu_reg_2022_2554_art_38_3), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_2), cite(eu_reg_2022_2554_art_39_6)]).
designation_citations(ctpp_oversight_duties_required, [cite(eu_reg_2022_2554_art_37_2_e), cite(eu_reg_2022_2554_art_37_4), cite(eu_reg_2022_2554_art_38_4), cite(eu_reg_2022_2554_art_39_6)]).
designation_citations(ctpp_information_decision_time_limit_status, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]).
designation_citations(ctpp_lead_overseer_duties_to_provider, [cite(eu_reg_2022_2554_art_39_5), cite(eu_reg_2022_2554_art_39_7), cite(eu_reg_2022_2554_art_40_4)]).
designation_citations(ctpp_recommendation_period_status, [cite(eu_reg_2022_2554_art_40_3)]).

oversight_query(ctpp_oversight_powers).
oversight_query(ctpp_oversight_act_content_status).
oversight_query(ctpp_oversight_duties_required).
oversight_query(ctpp_information_decision_time_limit_status).
oversight_query(ctpp_lead_overseer_duties_to_provider).
oversight_query(ctpp_recommendation_period_status).

oversight_power(information_request, request_information_by_simple_request, union_and_third_country, cite(eu_reg_2022_2554_art_37_1)).
oversight_power(information_request, require_information_by_decision, union_and_third_country, cite(eu_reg_2022_2554_art_37_1)).
oversight_power(general_investigation, examine_records, union_and_third_country, cite(eu_reg_2022_2554_art_38_2_a)).
oversight_power(general_investigation, take_certified_copies_or_extracts, union_and_third_country, cite(eu_reg_2022_2554_art_38_2_b)).
oversight_power(general_investigation, summon_representatives_for_explanations, union_only, cite(eu_reg_2022_2554_art_38_2_c)).
oversight_power(general_investigation, interview_consenting_persons, union_and_third_country, cite(eu_reg_2022_2554_art_38_2_d)).
oversight_power(general_investigation, request_telephone_and_data_traffic_records, union_only, cite(eu_reg_2022_2554_art_38_2_e)).
oversight_power(inspection, conduct_on_site_inspections, union_and_third_country, cite(eu_reg_2022_2554_art_39_1)).
oversight_power(inspection, conduct_off_site_inspections, union_and_third_country, cite(eu_reg_2022_2554_art_39_1)).
oversight_power(inspection, enter_business_premises, union_and_third_country, cite(eu_reg_2022_2554_art_39_2_a)).
oversight_power(inspection, seal_premises_books_or_records, union_only, cite(eu_reg_2022_2554_art_39_2_b)).

scope_reaches(union_and_third_country, union).
scope_reaches(union_and_third_country, third_country).
scope_reaches(union_only, union).

activity_citation(information_request, cite(eu_reg_2022_2554_art_37_1)).
activity_citation(general_investigation, cite(eu_reg_2022_2554_art_38_1)).
activity_citation(inspection, cite(eu_reg_2022_2554_art_39_1)).

third_country_point(information_request, cite(eu_reg_2022_2554_art_36_1_a)).
third_country_point(general_investigation, cite(eu_reg_2022_2554_art_36_1_b)).
third_country_point(inspection, cite(eu_reg_2022_2554_art_36_1_b)).

third_country_condition(oversight_objectives_not_attainable_in_union, cite(eu_reg_2022_2554_art_36_1)).
third_country_condition(third_country_premises_serve_union_financial_entities, cite(eu_reg_2022_2554_art_36_1)).
third_country_condition(lead_overseer_deems_third_country_inspection_necessary, cite(eu_reg_2022_2554_art_36_1_i)).
third_country_condition(third_country_inspection_directly_related_to_union_services, cite(eu_reg_2022_2554_art_36_1_ii)).
third_country_condition(provider_consents_to_third_country_inspection, cite(eu_reg_2022_2554_art_36_1_iii)).
third_country_condition(third_country_authority_notified_and_not_objecting, cite(eu_reg_2022_2554_art_36_1_iv)).

content_element_key(refer_to_article_37_as_legal_basis, act_refers_to_article_37_as_legal_basis).
content_element_key(state_purpose, act_states_purpose).
content_element_key(specify_information_required, act_specifies_information_required).
content_element_key(set_time_limit, act_sets_time_limit).
content_element_key(inform_no_obligation_to_provide_information, act_informs_no_obligation_to_provide_information).
content_element_key(specify_subject_matter_and_purpose, act_specifies_subject_matter_and_purpose).
content_element_key(fix_inspection_start_date, act_fixes_inspection_start_date).
content_element_key(indicate_periodic_penalty_payments, act_indicates_periodic_penalty_payments).
content_element_key(indicate_right_of_appeal_and_court_review, act_indicates_right_of_appeal_and_court_review).
content_element_key(indicate_legal_remedies_and_court_review, act_indicates_legal_remedies_and_court_review).

act_citation(simple_information_request, cite(eu_reg_2022_2554_art_37_2)).
act_citation(information_decision, cite(eu_reg_2022_2554_art_37_3)).
act_citation(investigation_authorisation, cite(eu_reg_2022_2554_art_38_3)).
act_citation(investigation_decision, cite(eu_reg_2022_2554_art_38_4)).
act_citation(inspection_authorisation, cite(eu_reg_2022_2554_art_39_2)).
act_citation(inspection_decision, cite(eu_reg_2022_2554_art_39_6)).

act_element(simple_information_request, refer_to_article_37_as_legal_basis, cite(eu_reg_2022_2554_art_37_2_a)).
act_element(simple_information_request, state_purpose, cite(eu_reg_2022_2554_art_37_2_b)).
act_element(simple_information_request, specify_information_required, cite(eu_reg_2022_2554_art_37_2_c)).
act_element(simple_information_request, set_time_limit, cite(eu_reg_2022_2554_art_37_2_d)).
act_element(simple_information_request, inform_no_obligation_to_provide_information, cite(eu_reg_2022_2554_art_37_2_e)).
act_element(information_decision, refer_to_article_37_as_legal_basis, cite(eu_reg_2022_2554_art_37_3_a)).
act_element(information_decision, state_purpose, cite(eu_reg_2022_2554_art_37_3_b)).
act_element(information_decision, specify_information_required, cite(eu_reg_2022_2554_art_37_3_c)).
act_element(information_decision, set_time_limit, cite(eu_reg_2022_2554_art_37_3_d)).
act_element(information_decision, indicate_periodic_penalty_payments, cite(eu_reg_2022_2554_art_37_3_e)).
act_element(information_decision, indicate_right_of_appeal_and_court_review, cite(eu_reg_2022_2554_art_37_3_f)).
act_element(investigation_authorisation, specify_subject_matter_and_purpose, no_point_citation).
act_element(investigation_authorisation, indicate_periodic_penalty_payments, no_point_citation).
act_element(investigation_decision, specify_subject_matter_and_purpose, no_point_citation).
act_element(investigation_decision, indicate_periodic_penalty_payments, no_point_citation).
act_element(investigation_decision, indicate_legal_remedies_and_court_review, no_point_citation).
act_element(inspection_authorisation, specify_subject_matter_and_purpose, no_point_citation).
act_element(inspection_authorisation, indicate_periodic_penalty_payments, no_point_citation).
act_element(inspection_decision, specify_subject_matter_and_purpose, no_point_citation).
act_element(inspection_decision, fix_inspection_start_date, no_point_citation).
act_element(inspection_decision, indicate_periodic_penalty_payments, no_point_citation).
act_element(inspection_decision, indicate_legal_remedies_and_court_review, no_point_citation).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, value(Value)) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

key_outcome(absent, ProfileKey, missing(ProfileKey)).
key_outcome(value(Truth), _, settled(Truth)).

first_missing([], none).
first_missing([duty(_, missing(MissingKey), _)|_], missing(MissingKey)).
first_missing([duty(_, settled(_), _)|Remaining], Missing) :-
    first_missing(Remaining, Missing).

ctpp_oversight_powers(Profile, Result, Citations) :-
    query_answer(ctpp_oversight_powers, Profile, Result, Citations).

ctpp_oversight_act_content_status(Profile, Result, Citations) :-
    query_answer(ctpp_oversight_act_content_status, Profile, Result, Citations).

ctpp_oversight_duties_required(Profile, Result, Citations) :-
    query_answer(ctpp_oversight_duties_required, Profile, Result, Citations).

ctpp_information_decision_time_limit_status(Profile, Result, Citations) :-
    query_answer(ctpp_information_decision_time_limit_status, Profile, Result, Citations).

ctpp_lead_overseer_duties_to_provider(Profile, Result, Citations) :-
    query_answer(ctpp_lead_overseer_duties_to_provider, Profile, Result, Citations).

ctpp_recommendation_period_status(Profile, Result, Citations) :-
    query_answer(ctpp_recommendation_period_status, Profile, Result, Citations).

query_answer(Query, Profile, Result, Citations) :-
    dora_oversight_information_and_investigations_input_problems(Profile, Problems),
    answer_route(Problems, Query, Profile, Result, Citations).

answer_route([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
answer_route([], Query, Profile, Result, Citations) :-
    key_state(Profile, provider_designated_as_critical, Designation),
    designation_route(Designation, Query, Profile, Result, Citations).

designation_route(value(false), Query, _, not_designated_as_critical, Citations) :-
    designation_citations(Query, Citations).
designation_route(absent, _, _, indeterminate([provider_designated_as_critical]), []).
designation_route(value(true), Query, Profile, Result, Citations) :-
    designated_answer(Query, Profile, Result, Citations).

designated_answer(ctpp_oversight_powers, Profile, Result, Citations) :-
    key_state(Profile, oversight_activity, Activity),
    key_state(Profile, exercise_location, Location),
    findall(ConditionKey - State, (third_country_condition(ConditionKey, _), key_state(Profile, ConditionKey, State)), ConditionStates),
    condition_summary(ConditionStates, Summary),
    powers_route(Location, Summary, Activity, Result, Citations).
designated_answer(ctpp_oversight_act_content_status, Profile, Result, Citations) :-
    key_state(Profile, oversight_act, ActState),
    act_route(ActState, Profile, Result, Citations).
designated_answer(ctpp_oversight_duties_required, Profile, Result, Citations) :-
    key_state(Profile, simple_request_for_information_received, SimpleRequest),
    key_state(Profile, voluntary_reply_given, VoluntaryReply),
    key_state(Profile, decision_to_supply_information_received, SupplyDecision),
    key_state(Profile, investigation_decision_received, InvestigationDecision),
    key_state(Profile, on_site_inspection_decision_received, InspectionDecision),
    simple_request_outcome(SimpleRequest, VoluntaryReply, SimpleOutcome),
    key_outcome(SupplyDecision, decision_to_supply_information_received, SupplyOutcome),
    key_outcome(InvestigationDecision, investigation_decision_received, InvestigationOutcome),
    key_outcome(InspectionDecision, on_site_inspection_decision_received, InspectionOutcome),
    DutyItems = [duty(provide_no_incorrect_or_misleading_information, SimpleOutcome, cite(eu_reg_2022_2554_art_37_2_e)), duty(supply_requested_information, SupplyOutcome, cite(eu_reg_2022_2554_art_37_4)), duty(submit_to_investigation, InvestigationOutcome, cite(eu_reg_2022_2554_art_38_4)), duty(submit_to_on_site_inspection, InspectionOutcome, cite(eu_reg_2022_2554_art_39_6))],
    first_missing(DutyItems, Missing),
    provider_duty_route(Missing, DutyItems, Result, Citations).
designated_answer(ctpp_information_decision_time_limit_status, Profile, Result, Citations) :-
    key_state(Profile, information_time_limit_last_day, LastDayState),
    key_state(Profile, information_supply, SupplyState),
    key_state(Profile, information_supplied_on, SuppliedOnState),
    key_state(Profile, assessment_date, AssessmentState),
    time_limit_route(LastDayState, SupplyState, SuppliedOnState, AssessmentState, Result, Citations).
designated_answer(ctpp_lead_overseer_duties_to_provider, Profile, Result, Citations) :-
    key_state(Profile, on_site_inspection_planned, Planned),
    key_state(Profile, notice_impossible_due_to_emergency_or_crisis, Emergency),
    key_state(Profile, notice_would_make_inspection_ineffective, Ineffective),
    key_state(Profile, provider_opposes_ordered_inspection, Opposes),
    key_state(Profile, recommendations_adopted, Adopted),
    NoticeFacts = [fact(on_site_inspection_planned, Planned, false), fact(notice_impossible_due_to_emergency_or_crisis, Emergency, true), fact(notice_would_make_inspection_ineffective, Ineffective, true)],
    notice_outcome(NoticeFacts, NoticeOutcome),
    opposition_outcome(Opposes, OpposeOutcome),
    recommendation_outcome(Adopted, AdoptedOutcome),
    DutyItems = [duty(give_reasonable_notice_of_on_site_inspection, NoticeOutcome, cite(eu_reg_2022_2554_art_39_5)), duty(inform_of_consequences_of_opposition, OpposeOutcome, cite(eu_reg_2022_2554_art_39_7)), duty(communicate_recommendations_immediately, AdoptedOutcome, cite(eu_reg_2022_2554_art_40_4))],
    first_missing(DutyItems, Missing),
    lead_overseer_route(Missing, DutyItems, Result, Citations).
designated_answer(ctpp_recommendation_period_status, Profile, Result, Citations) :-
    key_state(Profile, investigation_or_inspection_completed_on, CompletedState),
    key_state(Profile, assessment_date, AssessmentState),
    recommendation_route(CompletedState, AssessmentState, Result, Citations).

condition_summary(ConditionStates, Summary) :-
    implements(eu_reg_2022_2554_art_36_1),
    condition_false_t(ConditionStates, SomeFalse),
    summary_from(SomeFalse, ConditionStates, Summary).

condition_false_t([], false).
condition_false_t([_ - value(false)|_], true).
condition_false_t([_ - value(true)|Remaining], Truth) :-
    condition_false_t(Remaining, Truth).
condition_false_t([_ - absent|Remaining], Truth) :-
    condition_false_t(Remaining, Truth).

summary_from(true, _, some_false).
summary_from(false, ConditionStates, Summary) :-
    absent_summary(ConditionStates, Summary).

absent_summary([], all_true).
absent_summary([ConditionKey - absent|_], first_absent(ConditionKey)).
absent_summary([_ - value(true)|Remaining], Summary) :-
    absent_summary(Remaining, Summary).

powers_route(value(third_country), some_false, _, third_country_powers_not_available, [cite(eu_reg_2022_2554_art_36_1)]) :-
    implements(eu_reg_2022_2554_art_36_1).
powers_route(absent, some_false, _, indeterminate([exercise_location]), []).
powers_route(value(third_country), first_absent(ConditionKey), _, indeterminate([ConditionKey]), []).
powers_route(value(union), _, absent, indeterminate([oversight_activity]), []).
powers_route(value(third_country), all_true, absent, indeterminate([oversight_activity]), []).
powers_route(absent, first_absent(_), absent, indeterminate([oversight_activity]), []).
powers_route(absent, all_true, absent, indeterminate([oversight_activity]), []).
powers_route(absent, first_absent(_), value(_), indeterminate([exercise_location]), []).
powers_route(absent, all_true, value(_), indeterminate([exercise_location]), []).
powers_route(value(union), _, value(Activity), powers(Powers), Citations) :-
    activity_powers(Activity, union, Powers, Citations).
powers_route(value(third_country), all_true, value(Activity), powers(Powers), Citations) :-
    implements(eu_reg_2022_2554_art_36_1),
    activity_powers(Activity, third_country, Powers, PowerCitations),
    third_country_point(Activity, PointCitation),
    findall(ConditionCitation, third_country_condition(_, ConditionCitation), ConditionCitations),
    append([[PointCitation], ConditionCitations, PowerCitations], AllCitations),
    sort(AllCitations, Citations).

activity_powers(information_request, Location, Powers, Citations) :-
    implements(eu_reg_2022_2554_art_37_1),
    located_powers(information_request, Location, Powers, Citations).
activity_powers(general_investigation, Location, Powers, Citations) :-
    implements(eu_reg_2022_2554_art_38_1),
    located_powers(general_investigation, Location, Powers, Citations).
activity_powers(inspection, Location, Powers, Citations) :-
    implements(eu_reg_2022_2554_art_39_1),
    located_powers(inspection, Location, Powers, Citations).

located_powers(Activity, Location, Powers, Citations) :-
    activity_citation(Activity, ActivityCitation),
    findall(Power - PowerCitation, (oversight_power(Activity, Power, Scope, PowerCitation), scope_reaches(Scope, Location)), PowerPairs),
    pairs_keys_values(PowerPairs, Powers, PowerCitations),
    sort([ActivityCitation|PowerCitations], Citations).

act_route(absent, _, indeterminate([oversight_act]), []).
act_route(value(ActName), Profile, Result, Citations) :-
    act_content(ActName, Profile, Result, Citations).

act_content(simple_information_request, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_37_2),
    element_check(simple_information_request, Profile, Result, Citations).
act_content(information_decision, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_37_3),
    element_check(information_decision, Profile, Result, Citations).
act_content(investigation_authorisation, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_38_3),
    element_check(investigation_authorisation, Profile, Result, Citations).
act_content(investigation_decision, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_38_4),
    element_check(investigation_decision, Profile, Result, Citations).
act_content(inspection_authorisation, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_39_2),
    element_check(inspection_authorisation, Profile, Result, Citations).
act_content(inspection_decision, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_39_6),
    element_check(inspection_decision, Profile, Result, Citations).

element_check(ActName, Profile, Result, Citations) :-
    act_citation(ActName, ActCitation),
    findall(element(Element, ElementKey, State, Point), (act_element(ActName, Element, Point), content_element_key(Element, ElementKey), key_state(Profile, ElementKey, State)), ElementRows),
    absent_element(ElementRows, Absence),
    element_route(Absence, ElementRows, ActCitation, Result, Citations).

absent_element([], none).
absent_element([element(_, ElementKey, absent, _)|_], first_absent(ElementKey)).
absent_element([element(_, _, value(_), _)|Remaining], Absence) :-
    absent_element(Remaining, Absence).

element_route(first_absent(ElementKey), _, _, indeterminate([ElementKey]), []).
element_route(none, ElementRows, ActCitation, Result, Citations) :-
    findall(Element, member(element(Element, _, value(false), _), ElementRows), Lacking),
    findall(Point, (member(element(_, _, value(false), Point), ElementRows), Point = cite(_)), PointCitations),
    lacking_route(Lacking, ActCitation, PointCitations, Result, Citations).

lacking_route([], ActCitation, _, content_complete, [ActCitation]).
lacking_route([Element|Elements], ActCitation, PointCitations, content_lacking([Element|Elements]), Citations) :-
    sort([ActCitation|PointCitations], Citations).

simple_request_outcome(absent, value(true), missing(simple_request_for_information_received)).
simple_request_outcome(absent, absent, missing(simple_request_for_information_received)).
simple_request_outcome(absent, value(false), settled(false)).
simple_request_outcome(value(true), absent, missing(voluntary_reply_given)).
simple_request_outcome(value(true), value(true), settled(true)) :-
    implements(eu_reg_2022_2554_art_37_2_e).
simple_request_outcome(value(true), value(false), settled(false)).
simple_request_outcome(value(false), _, settled(false)).

provider_duty_route(missing(MissingKey), _, indeterminate([MissingKey]), []).
provider_duty_route(none, DutyItems, Result, Citations) :-
    findall(DutyName - DutyCitation, member(duty(DutyName, settled(true), DutyCitation), DutyItems), DutyPairs),
    pairs_keys_values(DutyPairs, Duties, DutyCitations),
    findall(AnyCitation, member(duty(_, _, AnyCitation), DutyItems), AllCitations),
    provider_duties_result(Duties, DutyCitations, AllCitations, Result, Citations).

provider_duties_result([], _, AllCitations, no_duty_under_articles_37_to_39, Citations) :-
    implements(eu_reg_2022_2554_art_37_4),
    sort(AllCitations, Citations).
provider_duties_result([DutyName|Duties], DutyCitations, _, required([DutyName|Duties]), Citations) :-
    implements(eu_reg_2022_2554_art_37_4),
    sort(DutyCitations, Citations).

time_limit_route(absent, _, _, _, indeterminate([information_time_limit_last_day]), []).
time_limit_route(value(_), absent, _, _, indeterminate([information_supply]), []).
time_limit_route(value(_), value(complete), absent, _, indeterminate([information_supplied_on]), []).
time_limit_route(value(LastDay), value(complete), value(SuppliedOn), _, Result, Citations) :-
    day_relation(SuppliedOn, LastDay, Relation),
    complete_result(Relation, Result, Citations).
time_limit_route(value(_), value(Supply), _, absent, indeterminate([assessment_date]), []) :-
    partial_supply(Supply).
time_limit_route(value(LastDay), value(Supply), _, value(AssessmentDate), Result, Citations) :-
    partial_supply(Supply),
    day_relation(AssessmentDate, LastDay, Relation),
    partial_result(Relation, Supply, LastDay, Result, Citations).

partial_supply(incomplete).
partial_supply(not_supplied).

day_relation(GivenDate, ReferenceDate, on_or_before) :-
    days_between(GivenDate, ReferenceDate, DayDifference),
    DayDifference #< 1.
day_relation(GivenDate, ReferenceDate, after) :-
    days_between(GivenDate, ReferenceDate, DayDifference),
    DayDifference #> 0.

complete_result(on_or_before, information_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d)]) :-
    implements(eu_reg_2022_2554_art_37_3_d).
complete_result(after, information_not_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]) :-
    implements(eu_reg_2022_2554_art_37_3_e).

partial_result(on_or_before, _, LastDay, time_limit_running(LastDay), [cite(eu_reg_2022_2554_art_37_3_d)]) :-
    implements(eu_reg_2022_2554_art_37_3_d).
partial_result(after, incomplete, _, information_incomplete, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]) :-
    implements(eu_reg_2022_2554_art_37_3_e).
partial_result(after, not_supplied, _, information_not_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d), cite(eu_reg_2022_2554_art_37_3_e)]) :-
    implements(eu_reg_2022_2554_art_37_3_e).

notice_outcome(NoticeFacts, Outcome) :-
    implements(eu_reg_2022_2554_art_39_5),
    settling_t(NoticeFacts, Settled),
    settled_notice_outcome(Settled, NoticeFacts, Outcome).

settling_t([], false).
settling_t([fact(_, value(SettlingValue), SettlingValue)|_], true).
settling_t([fact(_, value(Value), SettlingValue)|Remaining], Truth) :-
    dif(Value, SettlingValue),
    settling_t(Remaining, Truth).
settling_t([fact(_, absent, _)|Remaining], Truth) :-
    settling_t(Remaining, Truth).

settled_notice_outcome(true, _, settled(false)).
settled_notice_outcome(false, NoticeFacts, Outcome) :-
    unsettled_notice_outcome(NoticeFacts, Outcome).

unsettled_notice_outcome([], settled(true)).
unsettled_notice_outcome([fact(FactKey, absent, _)|_], missing(FactKey)).
unsettled_notice_outcome([fact(_, value(_), _)|Remaining], Outcome) :-
    unsettled_notice_outcome(Remaining, Outcome).

opposition_outcome(State, Outcome) :-
    implements(eu_reg_2022_2554_art_39_7),
    key_outcome(State, provider_opposes_ordered_inspection, Outcome).

recommendation_outcome(State, Outcome) :-
    implements(eu_reg_2022_2554_art_40_4),
    key_outcome(State, recommendations_adopted, Outcome).

lead_overseer_route(missing(MissingKey), _, indeterminate([MissingKey]), []).
lead_overseer_route(none, DutyItems, Result, Citations) :-
    findall(DutyName - DutyCitation, member(duty(DutyName, settled(true), DutyCitation), DutyItems), DutyPairs),
    pairs_keys_values(DutyPairs, Duties, DutyCitations),
    findall(AnyCitation, member(duty(_, _, AnyCitation), DutyItems), AllCitations),
    lead_overseer_result(Duties, DutyCitations, AllCitations, Result, Citations).

lead_overseer_result([], _, AllCitations, no_lead_overseer_duty_to_provider, Citations) :-
    sort(AllCitations, Citations).
lead_overseer_result([DutyName|Duties], DutyCitations, _, lead_overseer_duties([DutyName|Duties]), Citations) :-
    sort(DutyCitations, Citations).

recommendation_route(absent, _, indeterminate([investigation_or_inspection_completed_on]), []).
recommendation_route(value(_), absent, indeterminate([assessment_date]), []).
recommendation_route(value(CompletedOn), value(AssessmentDate), Result, Citations) :-
    implements(eu_reg_2022_2554_art_40_3),
    recommendation_period(PeriodMonths, months, PeriodCitation),
    months_later(CompletedOn, PeriodMonths, LastDay),
    period_position(AssessmentDate, CompletedOn, LastDay, Position),
    period_result(Position, LastDay, PeriodCitation, Result, Citations).

months_later(date(StartYear, StartMonth, DayNumber), PeriodMonths, date(LaterYear, LaterMonth, LaterDay)) :-
    implements(eu_reg_2022_2554_art_40_3),
    MonthIndex #= StartYear * 12 + StartMonth - 1 + PeriodMonths,
    LaterYear #= MonthIndex // 12,
    LaterMonth #= MonthIndex mod 12 + 1,
    month_length_days(LaterYear, LaterMonth, MonthLength),
    LaterDay #= min(DayNumber, MonthLength).

month_length_days(CalendarYear, CalendarMonth, MonthLength) :-
    next_month_start(CalendarYear, CalendarMonth, NextStart),
    days_between(NextStart, date(CalendarYear, CalendarMonth, 1), MonthLength).

next_month_start(CalendarYear, 12, date(NextYear, 1, 1)) :-
    NextYear #= CalendarYear + 1.
next_month_start(CalendarYear, CalendarMonth, date(CalendarYear, NextMonth, 1)) :-
    CalendarMonth #< 12,
    NextMonth #= CalendarMonth + 1.

period_position(AssessmentDate, CompletedOn, _, not_started) :-
    days_between(AssessmentDate, CompletedOn, SinceCompletion),
    SinceCompletion #< 0.
period_position(AssessmentDate, CompletedOn, LastDay, running) :-
    days_between(AssessmentDate, CompletedOn, SinceCompletion),
    SinceCompletion #>= 0,
    days_between(AssessmentDate, LastDay, PastLastDay),
    PastLastDay #< 1.
period_position(AssessmentDate, _, LastDay, ended) :-
    days_between(AssessmentDate, LastDay, PastLastDay),
    PastLastDay #> 0.

period_result(not_started, LastDay, PeriodCitation, recommendation_period_not_started(LastDay), [PeriodCitation]).
period_result(running, LastDay, PeriodCitation, recommendation_period_running(LastDay), [PeriodCitation]).
period_result(ended, LastDay, PeriodCitation, recommendation_period_ended(LastDay), [PeriodCitation]).

decide_dora_oversight_information_and_investigations(Profile, dora_oversight_information_and_investigations_verdict(Status, Citations)) :-
    ctpp_oversight_powers(Profile, Result, Citations),
    powers_verdict_status(Result, Status).

powers_verdict_status(powers(_), oversight_powers_available).
powers_verdict_status(third_country_powers_not_available, oversight_powers_unavailable).
powers_verdict_status(not_designated_as_critical, provider_not_designated).
powers_verdict_status(indeterminate(_), oversight_undetermined).
powers_verdict_status(input_problems(_), oversight_input_rejected).

dora_oversight_information_and_investigations_status(Profile, Status) :-
    decide_dora_oversight_information_and_investigations(Profile, dora_oversight_information_and_investigations_verdict(Status, _Citations)).

dora_oversight_information_and_investigations_checklist(Profile, Items) :-
    findall(item(Query, Result, Citations), (oversight_query(Query), query_answer(Query, Profile, Result, Citations)), Items).

dora_oversight_information_and_investigations_decision_resolvable(Profile) :-
    decide_dora_oversight_information_and_investigations(Profile, _Verdict).

test(powers_in_the_union_for_an_information_request) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activity, information_request), attribute(exercise_location, union)], Result, Citations),
    Result == powers([request_information_by_simple_request, require_information_by_decision]),
    Citations == [cite(eu_reg_2022_2554_art_37_1)].
test(powers_give_exactly_one_solution) :-
    findall(Result, ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activity, inspection), attribute(exercise_location, union)], Result, _), Results),
    Results == [powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises, seal_premises_books_or_records])].
test(not_designated_cites_the_fixed_list) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, false)], not_designated_as_critical, Citations),
    length(Citations, 4).
test(designation_is_asked_first) :-
    ctpp_oversight_powers([], indeterminate([provider_designated_as_critical]), []).
test(a_false_third_country_condition) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(exercise_location, third_country), attribute(provider_consents_to_third_country_inspection, false)], third_country_powers_not_available, [cite(eu_reg_2022_2554_art_36_1)]).
test(a_false_condition_without_location_names_the_location) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(provider_consents_to_third_country_inspection, false)], indeterminate([exercise_location]), []).
test(the_activity_is_named_before_the_location) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true)], indeterminate([oversight_activity]), []).
test(third_country_inspection_powers) :-
    ctpp_oversight_powers([attribute(provider_designated_as_critical, true), attribute(oversight_activity, inspection), attribute(exercise_location, third_country), attribute(oversight_objectives_not_attainable_in_union, true), attribute(third_country_premises_serve_union_financial_entities, true), attribute(lead_overseer_deems_third_country_inspection_necessary, true), attribute(third_country_inspection_directly_related_to_union_services, true), attribute(provider_consents_to_third_country_inspection, true), attribute(third_country_authority_notified_and_not_objecting, true)], powers([conduct_on_site_inspections, conduct_off_site_inspections, enter_business_premises]), _).
test(an_input_problem_comes_first) :-
    ctpp_oversight_powers([attribute(colour, red)], input_problems([unknown_key(colour)]), []).
test(an_information_decision_lacking_penalties) :-
    ctpp_oversight_act_content_status([attribute(provider_designated_as_critical, true), attribute(oversight_act, information_decision), attribute(act_refers_to_article_37_as_legal_basis, true), attribute(act_states_purpose, true), attribute(act_specifies_information_required, true), attribute(act_sets_time_limit, true), attribute(act_indicates_periodic_penalty_payments, false), attribute(act_indicates_right_of_appeal_and_court_review, true)], Result, Citations),
    Result == content_lacking([indicate_periodic_penalty_payments]),
    Citations == [cite(eu_reg_2022_2554_art_37_3), cite(eu_reg_2022_2554_art_37_3_e)].
test(an_inspection_decision_names_its_first_absent_element) :-
    ctpp_oversight_act_content_status([attribute(provider_designated_as_critical, true), attribute(oversight_act, inspection_decision), attribute(act_specifies_subject_matter_and_purpose, true)], indeterminate([act_fixes_inspection_start_date]), []).
test(a_complete_investigation_authorisation) :-
    ctpp_oversight_act_content_status([attribute(provider_designated_as_critical, true), attribute(oversight_act, investigation_authorisation), attribute(act_specifies_subject_matter_and_purpose, true), attribute(act_indicates_periodic_penalty_payments, true)], content_complete, [cite(eu_reg_2022_2554_art_38_3)]).
test(no_provider_duty) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(voluntary_reply_given, false), attribute(decision_to_supply_information_received, false), attribute(investigation_decision_received, false), attribute(on_site_inspection_decision_received, false)], no_duty_under_articles_37_to_39, Citations),
    length(Citations, 4).
test(the_simple_request_is_asked_when_a_reply_is_given) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(voluntary_reply_given, true)], indeterminate([simple_request_for_information_received]), []).
test(duties_on_a_decision) :-
    ctpp_oversight_duties_required([attribute(provider_designated_as_critical, true), attribute(simple_request_for_information_received, false), attribute(decision_to_supply_information_received, true), attribute(investigation_decision_received, false), attribute(on_site_inspection_decision_received, true)], required([supply_requested_information, submit_to_on_site_inspection]), _).
test(information_supplied_on_the_last_day_is_in_time) :-
    ctpp_information_decision_time_limit_status([attribute(provider_designated_as_critical, true), attribute(information_time_limit_last_day, date(2026, 3, 31)), attribute(information_supply, complete), attribute(information_supplied_on, date(2026, 3, 31))], information_supplied_within_time_limit, [cite(eu_reg_2022_2554_art_37_3_d)]).
test(an_incomplete_production_before_the_last_day_is_running) :-
    ctpp_information_decision_time_limit_status([attribute(provider_designated_as_critical, true), attribute(information_time_limit_last_day, date(2026, 3, 31)), attribute(information_supply, incomplete), attribute(assessment_date, date(2026, 3, 1))], time_limit_running(date(2026, 3, 31)), _).
test(an_incomplete_production_after_the_last_day) :-
    ctpp_information_decision_time_limit_status([attribute(provider_designated_as_critical, true), attribute(information_time_limit_last_day, date(2026, 3, 31)), attribute(information_supply, incomplete), attribute(assessment_date, date(2026, 4, 1))], information_incomplete, _).
test(lead_overseer_duty_on_opposition) :-
    ctpp_lead_overseer_duties_to_provider([attribute(provider_designated_as_critical, true), attribute(on_site_inspection_planned, false), attribute(provider_opposes_ordered_inspection, true), attribute(recommendations_adopted, false)], lead_overseer_duties([inform_of_consequences_of_opposition]), [cite(eu_reg_2022_2554_art_39_7)]).
test(a_settled_notice_item_asks_no_notice_fact) :-
    ctpp_lead_overseer_duties_to_provider([attribute(provider_designated_as_critical, true), attribute(notice_would_make_inspection_ineffective, true)], indeterminate([provider_opposes_ordered_inspection]), []).
test(an_unsettled_notice_item_asks_the_planned_inspection) :-
    ctpp_lead_overseer_duties_to_provider([attribute(provider_designated_as_critical, true)], indeterminate([on_site_inspection_planned]), []).
test(recommendation_period_ends_on_the_last_day_of_february) :-
    ctpp_recommendation_period_status([attribute(provider_designated_as_critical, true), attribute(investigation_or_inspection_completed_on, date(2025, 11, 30)), attribute(assessment_date, date(2026, 2, 28))], recommendation_period_running(date(2026, 2, 28)), [cite(eu_reg_2022_2554_art_40_3)]).
test(recommendation_period_has_ended) :-
    ctpp_recommendation_period_status([attribute(provider_designated_as_critical, true), attribute(investigation_or_inspection_completed_on, date(2025, 11, 30)), attribute(assessment_date, date(2026, 3, 1))], recommendation_period_ended(date(2026, 2, 28)), _).
test(recommendation_period_not_started) :-
    ctpp_recommendation_period_status([attribute(provider_designated_as_critical, true), attribute(investigation_or_inspection_completed_on, date(2025, 12, 15)), attribute(assessment_date, date(2025, 12, 14))], recommendation_period_not_started(date(2026, 3, 15)), _).
test(recommendation_period_not_designated) :-
    ctpp_recommendation_period_status([attribute(provider_designated_as_critical, false)], not_designated_as_critical, [cite(eu_reg_2022_2554_art_40_3)]).
test(the_facade_verdict) :-
    dora_oversight_information_and_investigations_status([attribute(provider_designated_as_critical, false)], provider_not_designated).
test(the_checklist_has_one_row_per_query) :-
    dora_oversight_information_and_investigations_checklist([attribute(provider_designated_as_critical, false)], Items),
    length(Items, 6).

test(the_facade_verdict_is_not_available_when_not_designated, fail) :-
    dora_oversight_information_and_investigations_status([attribute(provider_designated_as_critical, false)], oversight_powers_available).
