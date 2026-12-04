% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_kernel, [work_free_days_date_before/2, work_free_days_date_on_or_before/2, work_free_days_input_problems/2]).
:- use_module(m__si_work_free_days_citations, [citation/2, implements/1]).
:- use_module(m__si_work_free_days_work_free_days, [decide_work_free_days/2, decide_work_free_days_between/2, work_free_days_checklist/2, work_free_days_decision_resolvable/1, work_free_days_status/2, work_free_days_status_values/1]).
:- use_module(m__si_work_free_days_queries, [annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation/0, assumption_day/0, christmas/0, date/0, day_of_uprising_against_occupation/0, easter_monday/0, easter_sunday/0, from/0, holiday_not_work_free/1, holiday_not_work_free/2, incorporation_of_primorska_into_the_homeland/0, independence_and_unity_day/0, indeterminate/1, input_problems/1, labour_day/0, new_year/0, not_a_holiday/0, outside_pinned_period/0, preseren_day_slovenian_cultural_holiday/0, primoz_trubar_day/0, reformation_day/0, remembrance_day_for_the_dead/0, return_of_primorska_to_the_homeland/0, rudolf_maister_day/0, science_day/0, slovenian_sports_day/0, sovereignty_day/0, statehood_day/0, to/0, to_before_from/0, triglav_day/0, unification_of_prekmurje_slovenes_with_the_mother_nation/0, whit_sunday/0, work_free/1, work_free/2, work_free_day/3, work_free_days_between/3, work_free_days_profile_keys/1, work_free_days_what_if/4]).
:- use_module(m__si_work_free_days_fixtures, [work_free_days_assess/2, work_free_days_profile_for/2, work_free_days_subject/1]).

root_export(annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation).
root_export(assumption_day).
root_export(christmas).
root_export(date).
root_export(day_of_uprising_against_occupation).
root_export(duplicate_key).
root_export(easter_monday).
root_export(easter_sunday).
root_export(from).
root_export(incorporation_of_primorska_into_the_homeland).
root_export(independence_and_unity_day).
root_export(labour_day).
root_export(new_year).
root_export(not_a_holiday).
root_export(outside_pinned_period).
root_export(preseren_day_slovenian_cultural_holiday).
root_export(primoz_trubar_day).
root_export(reformation_day).
root_export(remembrance_day_for_the_dead).
root_export(return_of_primorska_to_the_homeland).
root_export(rudolf_maister_day).
root_export(science_day).
root_export(slovenian_sports_day).
root_export(sovereignty_day).
root_export(statehood_day).
root_export(to).
root_export(to_before_from).
root_export(triglav_day).
root_export(unification_of_prekmurje_slovenes_with_the_mother_nation).
root_export(unknown_key).
root_export(whit_sunday).
root_export(wrong_type).
