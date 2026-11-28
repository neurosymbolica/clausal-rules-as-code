% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_subject/1, data_act_exceptional_need_data_sharing_profile_for/2, data_act_exceptional_need_data_sharing_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [decide_data_act_exceptional_need_data_sharing/2]).

data_act_exceptional_need_data_sharing_subject(duty_public_emergency_must_be_made_available).
data_act_exceptional_need_data_sharing_subject(duty_union_body_must_be_made_available).
data_act_exceptional_need_data_sharing_subject(duty_other_requester_not_applicable).
data_act_exceptional_need_data_sharing_subject(duty_law_enforcement_not_applicable).
data_act_exceptional_need_data_sharing_subject(duty_natural_person_holder_not_applicable).
data_act_exceptional_need_data_sharing_subject(duty_need_not_limited_no_duty).
data_act_exceptional_need_data_sharing_subject(duty_request_not_duly_reasoned_no_duty).
data_act_exceptional_need_data_sharing_subject(duty_article_17_unmet_may_be_declined).
data_act_exceptional_need_data_sharing_subject(duty_no_control_may_be_declined).
data_act_exceptional_need_data_sharing_subject(duty_earlier_similar_request_may_be_declined).
data_act_exceptional_need_data_sharing_subject(duty_other_need_must_be_made_available).
data_act_exceptional_need_data_sharing_subject(duty_other_need_small_enterprise_no_duty).
data_act_exceptional_need_data_sharing_subject(duty_other_need_personal_data_no_duty).
data_act_exceptional_need_data_sharing_subject(duty_statistics_relief_public_sector_body_must_be_made_available).
data_act_exceptional_need_data_sharing_subject(duty_statistics_relief_commission_no_duty).
data_act_exceptional_need_data_sharing_subject(duty_reasons_absent_indeterminate).
data_act_exceptional_need_data_sharing_subject(duty_reasons_unsure_needs_legal_review).
data_act_exceptional_need_data_sharing_subject(duty_unlisted_key_input_problem).
data_act_exceptional_need_data_sharing_subject(decline_emergency_at_limit).
data_act_exceptional_need_data_sharing_subject(decline_emergency_beyond_limit).
data_act_exceptional_need_data_sharing_subject(decline_other_need_at_limit).
data_act_exceptional_need_data_sharing_subject(decline_other_need_beyond_limit).

scope_attributes(RequesterKind, LawEnforcement, LegalPerson, [attribute(requester_kind, RequesterKind), attribute(request_serves_law_enforcement_customs_or_taxation, LawEnforcement), attribute(data_holder_is_legal_person_not_public_sector_body, LegalPerson)]).

emergency_need_attributes([attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, true), attribute(data_necessary_to_respond_to_public_emergency, true), attribute(data_not_obtainable_by_alternative_means_in_time, true)]).

other_need_attributes(PersonalData, SmallEnterprise, PurchaseExhausted, OfficialStatistics, PurchaseBanned, [attribute(need_limited_in_time_and_scope, true), attribute(public_emergency_exists, false), attribute(data_requested_include_personal_data, PersonalData), attribute(data_holder_is_micro_or_small_enterprise, SmallEnterprise), attribute(specific_task_and_data_gap_identified, true), attribute(purchase_on_market_exhausted, PurchaseExhausted), attribute(task_is_official_statistics, OfficialStatistics), attribute(purchase_not_allowed_by_national_law, PurchaseBanned), attribute(other_means_exhausted, true)]).

reasons_attributes(Reasoned, [attribute(request_duly_reasoned, Reasoned)]).

decline_ground_attributes(ArticleSeventeen, Control, EarlierRequest, [attribute(request_meets_article_17_requirements, ArticleSeventeen), attribute(data_holder_has_control_over_requested_data, Control), attribute(earlier_similar_request_not_erased, EarlierRequest)]).

decline_attributes(Basis, WorkingDays, [attribute(request_made_under, Basis), attribute(working_days_from_receipt_to_decline, WorkingDays), attribute(decline_without_undue_delay, true)]).

emergency_duty_profile(RequesterKind, LawEnforcement, LegalPerson, Reasoned, ArticleSeventeen, Control, EarlierRequest, Profile) :-
    scope_attributes(RequesterKind, LawEnforcement, LegalPerson, ScopeAttributes),
    emergency_need_attributes(NeedAttributes),
    reasons_attributes(Reasoned, ReasonsAttributes),
    decline_ground_attributes(ArticleSeventeen, Control, EarlierRequest, GroundAttributes),
    append([ScopeAttributes, NeedAttributes, ReasonsAttributes, GroundAttributes], Profile).

other_need_duty_profile(RequesterKind, PersonalData, SmallEnterprise, PurchaseExhausted, OfficialStatistics, PurchaseBanned, Profile) :-
    scope_attributes(RequesterKind, false, true, ScopeAttributes),
    other_need_attributes(PersonalData, SmallEnterprise, PurchaseExhausted, OfficialStatistics, PurchaseBanned, NeedAttributes),
    reasons_attributes(true, ReasonsAttributes),
    decline_ground_attributes(true, true, false, GroundAttributes),
    append([ScopeAttributes, NeedAttributes, ReasonsAttributes, GroundAttributes], Profile).

data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, true, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_union_body_must_be_made_available, Profile) :-
    emergency_duty_profile(union_body, false, true, true, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_other_requester_not_applicable, Profile) :-
    emergency_duty_profile(other_requester, false, true, true, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_law_enforcement_not_applicable, Profile) :-
    emergency_duty_profile(public_sector_body, true, true, true, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_natural_person_holder_not_applicable, Profile) :-
    emergency_duty_profile(public_sector_body, false, false, true, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_need_not_limited_no_duty, Profile) :-
    scope_attributes(public_sector_body, false, true, ScopeAttributes),
    reasons_attributes(true, ReasonsAttributes),
    decline_ground_attributes(true, true, false, GroundAttributes),
    append([ScopeAttributes, [attribute(need_limited_in_time_and_scope, false)], ReasonsAttributes, GroundAttributes], Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_request_not_duly_reasoned_no_duty, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, false, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_article_17_unmet_may_be_declined, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, true, false, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_no_control_may_be_declined, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, true, true, false, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_earlier_similar_request_may_be_declined, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, true, true, true, true, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_other_need_must_be_made_available, Profile) :-
    other_need_duty_profile(public_sector_body, false, false, true, false, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_other_need_small_enterprise_no_duty, Profile) :-
    other_need_duty_profile(public_sector_body, false, true, true, false, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_other_need_personal_data_no_duty, Profile) :-
    other_need_duty_profile(public_sector_body, true, false, true, false, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_statistics_relief_public_sector_body_must_be_made_available, Profile) :-
    other_need_duty_profile(public_sector_body, false, false, false, true, true, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_statistics_relief_commission_no_duty, Profile) :-
    other_need_duty_profile(commission, false, false, false, true, true, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_reasons_absent_indeterminate, Profile) :-
    scope_attributes(public_sector_body, false, true, ScopeAttributes),
    emergency_need_attributes(NeedAttributes),
    decline_ground_attributes(true, true, false, GroundAttributes),
    append([ScopeAttributes, NeedAttributes, GroundAttributes], Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_reasons_unsure_needs_legal_review, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, unsure, true, true, false, Profile).
data_act_exceptional_need_data_sharing_profile_for(duty_unlisted_key_input_problem, Profile) :-
    emergency_duty_profile(public_sector_body, false, true, true, true, true, false, Attributes),
    append(Attributes, [attribute(request_reference_number, 42)], Profile).
data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile) :-
    decline_attributes(article_15_1_a, 5, Profile).
data_act_exceptional_need_data_sharing_profile_for(decline_emergency_beyond_limit, Profile) :-
    decline_attributes(article_15_1_a, 6, Profile).
data_act_exceptional_need_data_sharing_profile_for(decline_other_need_at_limit, Profile) :-
    decline_attributes(article_15_1_b, 30, Profile).
data_act_exceptional_need_data_sharing_profile_for(decline_other_need_beyond_limit, Profile) :-
    decline_attributes(article_15_1_b, 31, Profile).

data_act_exceptional_need_data_sharing_assess(Subject, Result) :-
    data_act_exceptional_need_data_sharing_profile_for(Subject, Profile),
    decide_data_act_exceptional_need_data_sharing(Profile, Result).
