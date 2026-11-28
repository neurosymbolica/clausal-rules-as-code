% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_subject/1, dora_rts_physical_hr_identity_and_access_profile_for/2, dora_rts_physical_hr_identity_and_access_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [decide_dora_rts_physical_hr_identity_and_access/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_queries, [dora_rts_physical_hr_identity_and_access_profile_keys/1]).

dora_rts_physical_hr_identity_and_access_subject(all_duties_performed).
dora_rts_physical_hr_identity_and_access_subject(one_point_duty_failed).
dora_rts_physical_hr_identity_and_access_subject(article_16_1_entity).
dora_rts_physical_hr_identity_and_access_subject(gate_absent).
dora_rts_physical_hr_identity_and_access_subject(article_21_closing_duties_failed).
dora_rts_physical_hr_identity_and_access_subject(failed_and_unsure).
dora_rts_physical_hr_identity_and_access_subject(unsure_without_failure).
dora_rts_physical_hr_identity_and_access_subject(absent_before_unsure).
dora_rts_physical_hr_identity_and_access_subject(gate_given_unsure).
dora_rts_physical_hr_identity_and_access_subject(duplicate_gate_key).
dora_rts_physical_hr_identity_and_access_subject(unknown_key_given).
dora_rts_physical_hr_identity_and_access_subject(wrong_type_and_unknown_key).
dora_rts_physical_hr_identity_and_access_subject(not_an_attribute_list).

dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile) :-
    performed_profile(false, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile) :-
    performed_profile(false, Performed),
    with_value(Performed, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, false, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile) :-
    performed_profile(true, Performed),
    with_value(Performed, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, false, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile) :-
    performed_profile(false, Performed),
    without_key(Performed, financial_entity_is_article_16_1_entity, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(article_21_closing_duties_failed, Profile) :-
    performed_profile(false, Performed),
    with_value(Performed, access_control_policy_developed_documented_and_implemented, false, FirstFailed),
    with_value(FirstFailed, retention_period_for_the_purposes_of_point_e_i_established, false, SecondFailed),
    with_value(SecondFailed, dedicated_accounts_used_for_administrative_tasks_where_possible, false, ThirdFailed),
    with_value(ThirdFailed, automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate, false, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(failed_and_unsure, Profile) :-
    performed_profile(false, Performed),
    with_value(Performed, automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate, false, Failed),
    with_value(Failed, physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, unsure, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(unsure_without_failure, Profile) :-
    performed_profile(false, Performed),
    with_value(Performed, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, unsure, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(absent_before_unsure, Profile) :-
    performed_profile(false, Performed),
    with_value(Performed, physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, unsure, Unsure),
    without_key(Unsure, access_control_policy_uses_strong_authentication_methods_where_required, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(gate_given_unsure, Profile) :-
    performed_profile(unsure, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(duplicate_gate_key, [attribute(financial_entity_is_article_16_1_entity, false)|Performed]) :-
    performed_profile(false, Performed).
dora_rts_physical_hr_identity_and_access_profile_for(unknown_key_given, Profile) :-
    performed_profile(false, Performed),
    append(Performed, [attribute(turnover_band, small)], Profile).
dora_rts_physical_hr_identity_and_access_profile_for(wrong_type_and_unknown_key, Profile) :-
    performed_profile(false, Performed),
    with_value(Performed, access_control_policy_contains_segregation_of_duties, 7, WrongType),
    append([attribute(turnover_band, small)], WrongType, Profile).
dora_rts_physical_hr_identity_and_access_profile_for(not_an_attribute_list, [attribute(financial_entity_is_article_16_1_entity, false), entity(bank)]).

performed_profile(GateValue, [attribute(GateKey, GateValue)|DutyAttributes]) :-
    dora_rts_physical_hr_identity_and_access_profile_keys([GateKey|DutyKeys]),
    maplist(performed_attribute, DutyKeys, DutyAttributes).

performed_attribute(Key, attribute(Key, true)).

with_value([], _, _, []).
with_value([attribute(Key, _)|Remaining], Key, Value, [attribute(Key, Value)|Replaced]) :-
    with_value(Remaining, Key, Value, Replaced).
with_value([attribute(OtherKey, OtherValue)|Remaining], Key, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, Key),
    with_value(Remaining, Key, Value, Replaced).

without_key([], _, []).
without_key([attribute(Key, _)|Remaining], Key, Kept) :-
    without_key(Remaining, Key, Kept).
without_key([attribute(OtherKey, OtherValue)|Remaining], Key, [attribute(OtherKey, OtherValue)|Kept]) :-
    dif(OtherKey, Key),
    without_key(Remaining, Key, Kept).

dora_rts_physical_hr_identity_and_access_assess(Subject, Result) :-
    dora_rts_physical_hr_identity_and_access_profile_for(Subject, Profile),
    decide_dora_rts_physical_hr_identity_and_access(Profile, Result).
