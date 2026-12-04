% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [incident_significance/3, incident_reporting_steps/2, reporting_step_timeliness/4, incident_notification_content_check/3, incident_notification_period_end/3, notification_period_end_other_reading/4, decide_uk_nis_regulations_incident_reporting/2, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_checklist/2, uk_nis_regulations_incident_reporting_decision_resolvable/1, uk_nis_regulations_incident_reporting_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_citations, [implements/1]).

uk_nis_regulations_incident_reporting_status_values([notification_due, notification_not_due]).

notification_route(operator_of_essential_services, designated_competent_authority, cite(uk_si_2018_506_reg_11_3_b_i)).
notification_route(relevant_digital_service_provider, information_commission, cite(uk_si_2018_506_reg_12_6_a)).

impact_test(operator_of_essential_services, significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1), [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]).
impact_test(relevant_digital_service_provider, substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3), [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_7)]).

undue_delay_requirement(operator_of_essential_services, operator_notification_without_undue_delay, cite(uk_si_2018_506_reg_11_3_b_i)).
undue_delay_requirement(relevant_digital_service_provider, provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)).

content_requirements(operator_of_essential_services, [requirement(notification_made_in_writing, in_writing, crisp, cite(uk_si_2018_506_reg_11_1)), requirement(notification_gives_name_and_services, name_and_services, judgement, cite(uk_si_2018_506_reg_11_3_a_i)), requirement(notification_gives_time_incident_occurred, time_incident_occurred, judgement, cite(uk_si_2018_506_reg_11_3_a_ii)), requirement(notification_gives_duration_of_incident, duration_of_incident, judgement, cite(uk_si_2018_506_reg_11_3_a_iii)), requirement(notification_gives_nature_and_impact_of_incident, nature_and_impact_of_incident, judgement, cite(uk_si_2018_506_reg_11_3_a_iv)), requirement(notification_gives_cross_border_impact_information, cross_border_impact_information, judgement, cite(uk_si_2018_506_reg_11_3_a_v)), requirement(notification_gives_other_helpful_information, other_helpful_information, judgement, cite(uk_si_2018_506_reg_11_3_a_vi)), requirement(notification_in_form_and_manner_determined_by_competent_authority, form_and_manner_determined_by_competent_authority, crisp, cite(uk_si_2018_506_reg_11_3_b_ii))]).
content_requirements(relevant_digital_service_provider, [requirement(notification_made_in_writing, in_writing, crisp, cite(uk_si_2018_506_reg_12_3)), requirement(notification_gives_name_and_services, name_and_services, judgement, cite(uk_si_2018_506_reg_12_5_a)), requirement(notification_gives_time_incident_occurred, time_incident_occurred, judgement, cite(uk_si_2018_506_reg_12_5_b)), requirement(notification_gives_duration_of_incident, duration_of_incident, judgement, cite(uk_si_2018_506_reg_12_5_c)), requirement(notification_gives_nature_and_impact_of_incident, nature_and_impact_of_incident, judgement, cite(uk_si_2018_506_reg_12_5_d)), requirement(notification_gives_cross_border_impact_information, cross_border_impact_information, judgement, cite(uk_si_2018_506_reg_12_5_e)), requirement(notification_gives_other_helpful_information, other_helpful_information, judgement, cite(uk_si_2018_506_reg_12_5_f)), requirement(notification_sufficient_to_determine_cross_border_significance, sufficient_information_on_cross_border_significance, judgement, cite(uk_si_2018_506_reg_12_6_b))]).

content_citations(operator_of_essential_services, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_3_a), cite(uk_si_2018_506_reg_11_3_b_ii), cite(uk_si_2018_506_reg_11_4)]).
content_citations(relevant_digital_service_provider, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_5), cite(uk_si_2018_506_reg_12_6_b)]).

provision_implemented(uk_si_2018_506_reg_11_1) :-
    implements(uk_si_2018_506_reg_11_1).
provision_implemented(uk_si_2018_506_reg_12_3) :-
    implements(uk_si_2018_506_reg_12_3).
provision_implemented(uk_si_2018_506_reg_11_3_b_i) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
provision_implemented(uk_si_2018_506_reg_12_6_a) :-
    implements(uk_si_2018_506_reg_12_6_a).
provision_implemented(uk_si_2018_506_reg_11_3_a_i) :-
    implements(uk_si_2018_506_reg_11_3_a_i).
provision_implemented(uk_si_2018_506_reg_11_3_a_ii) :-
    implements(uk_si_2018_506_reg_11_3_a_ii).
provision_implemented(uk_si_2018_506_reg_11_3_a_iii) :-
    implements(uk_si_2018_506_reg_11_3_a_iii).
provision_implemented(uk_si_2018_506_reg_11_3_a_iv) :-
    implements(uk_si_2018_506_reg_11_3_a_iv).
provision_implemented(uk_si_2018_506_reg_11_3_a_v) :-
    implements(uk_si_2018_506_reg_11_3_a_v).
provision_implemented(uk_si_2018_506_reg_11_3_a_vi) :-
    implements(uk_si_2018_506_reg_11_3_a_vi).
provision_implemented(uk_si_2018_506_reg_12_5_a) :-
    implements(uk_si_2018_506_reg_12_5_a).
provision_implemented(uk_si_2018_506_reg_12_5_b) :-
    implements(uk_si_2018_506_reg_12_5_b).
provision_implemented(uk_si_2018_506_reg_12_5_c) :-
    implements(uk_si_2018_506_reg_12_5_c).
provision_implemented(uk_si_2018_506_reg_12_5_d) :-
    implements(uk_si_2018_506_reg_12_5_d).
provision_implemented(uk_si_2018_506_reg_12_5_e) :-
    implements(uk_si_2018_506_reg_12_5_e).
provision_implemented(uk_si_2018_506_reg_12_5_f) :-
    implements(uk_si_2018_506_reg_12_5_f).
provision_implemented(uk_si_2018_506_reg_12_6_b) :-
    implements(uk_si_2018_506_reg_12_6_b).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, Value) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

integer_t(Term, Truth) :-
    catch(integer_shape(Term, Truth), _, Truth = false).

integer_shape(Term, true) :-
    must_be(integer, Term).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

incident_significance(Profile, Status, Citations) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, Problems),
    significance_answer(Problems, Profile, Status, Citations).

significance_answer([Problem|OtherProblems], _, input_problems([Problem|OtherProblems]), []).
significance_answer([], Profile, Status, Citations) :-
    key_state(Profile, entity_class, Class),
    significance_for_class(Class, Profile, Status, Citations).

significance_for_class(absent, _, indeterminate([entity_class]), []) :-
    implements(uk_si_2018_506_reg_11_1),
    implements(uk_si_2018_506_reg_12_3).
significance_for_class(operator_of_essential_services, Profile, Status, Citations) :-
    implements(uk_si_2018_506_reg_11_1),
    implements(uk_si_2018_506_reg_11_2),
    implements(uk_si_2018_506_reg_11_2_a),
    implements(uk_si_2018_506_reg_11_2_b),
    implements(uk_si_2018_506_reg_11_2_c),
    implements(uk_si_2018_506_reg_11_12),
    implements(uk_si_2018_506_reg_1_2),
    impact_test(operator_of_essential_services, ImpactKey, ReviewCitation, FinalCitations),
    key_state(Profile, ImpactKey, Judgement),
    impact_answer(Judgement, ImpactKey, ReviewCitation, FinalCitations, Status, Citations).
significance_for_class(relevant_digital_service_provider, Profile, Status, Citations) :-
    implements(uk_si_2018_506_reg_12_3),
    implements(uk_si_2018_506_reg_12_7),
    implements(uk_si_2018_506_reg_12_7_a),
    implements(uk_si_2018_506_reg_12_7_a_i),
    implements(uk_si_2018_506_reg_12_7_a_ii),
    implements(uk_si_2018_506_reg_12_7_a_iii),
    implements(uk_si_2018_506_reg_12_7_a_iv),
    implements(uk_si_2018_506_reg_12_7_a_v),
    implements(uk_si_2018_506_reg_12_7_b),
    implements(uk_si_2018_506_reg_12_1),
    implements(uk_si_2018_506_reg_12_1_a),
    implements(uk_si_2018_506_reg_12_1_b),
    implements(uk_si_2018_506_reg_12_1_c),
    implements(uk_si_2018_506_reg_1_3_e),
    implements(uk_si_2018_506_reg_1_3_e_i),
    implements(uk_si_2018_506_reg_1_3_e_ii),
    impact_test(relevant_digital_service_provider, ImpactKey, ReviewCitation, FinalCitations),
    key_state(Profile, ImpactKey, Judgement),
    impact_answer(Judgement, ImpactKey, ReviewCitation, FinalCitations, Status, Citations).

impact_answer(true, _, cite(ProvisionKey), FinalCitations, significant, FinalCitations) :-
    provision_implemented(ProvisionKey).
impact_answer(false, _, cite(ProvisionKey), FinalCitations, not_significant, FinalCitations) :-
    provision_implemented(ProvisionKey).
impact_answer(absent, ImpactKey, cite(ProvisionKey), _, indeterminate([ImpactKey]), []) :-
    provision_implemented(ProvisionKey).
impact_answer(unsure, ImpactKey, cite(ProvisionKey), _, needs_legal_review(open_textured(ImpactKey, cite(ProvisionKey)), [inputs_relied_on([ImpactKey - unsure])]), []) :-
    provision_implemented(ProvisionKey).

incident_reporting_steps(Profile, Steps) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, Problems),
    steps_answer(Problems, Profile, Steps).

steps_answer([Problem|OtherProblems], _, input_problems([Problem|OtherProblems])).
steps_answer([], Profile, Steps) :-
    key_state(Profile, entity_class, Class),
    steps_for_class(Class, Profile, Steps).

steps_for_class(absent, Profile, Steps) :-
    implements(uk_si_2018_506_reg_11_1),
    implements(uk_si_2018_506_reg_12_3),
    key_state(Profile, significant_impact_on_continuity_of_essential_service, OperatorImpact),
    key_state(Profile, substantial_impact_on_provision_of_digital_service, ProviderImpact),
    key_state(Profile, digital_service_provider_has_information_to_assess_impact, InformationAccess),
    classless_steps(OperatorImpact, ProviderImpact, InformationAccess, Steps).
steps_for_class(operator_of_essential_services, Profile, Steps) :-
    implements(uk_si_2018_506_reg_11_1),
    key_state(Profile, significant_impact_on_continuity_of_essential_service, OperatorImpact),
    operator_steps(OperatorImpact, Steps).
steps_for_class(relevant_digital_service_provider, Profile, Steps) :-
    implements(uk_si_2018_506_reg_12_3),
    key_state(Profile, substantial_impact_on_provision_of_digital_service, ProviderImpact),
    key_state(Profile, digital_service_provider_has_information_to_assess_impact, InformationAccess),
    provider_steps(ProviderImpact, InformationAccess, Steps).

classless_steps(false, false, _, []) :-
    implements(uk_si_2018_506_reg_12_3).
classless_steps(false, ProviderImpact, false, []) :-
    implements(uk_si_2018_506_reg_12_4),
    dif(ProviderImpact, false).
classless_steps(OperatorImpact, _, _, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_1),
    dif(OperatorImpact, false).
classless_steps(false, ProviderImpact, InformationAccess, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_12_4),
    dif(ProviderImpact, false),
    dif(InformationAccess, false).

operator_steps(true, [Step]) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_11_3_b),
    notification_step(operator_of_essential_services, Step).
operator_steps(false, []) :-
    implements(uk_si_2018_506_reg_11_1).
operator_steps(absent, indeterminate([significant_impact_on_continuity_of_essential_service])) :-
    implements(uk_si_2018_506_reg_11_1).
operator_steps(unsure, needs_legal_review(open_textured(significant_impact_on_continuity_of_essential_service, cite(uk_si_2018_506_reg_11_1)), [inputs_relied_on([significant_impact_on_continuity_of_essential_service - unsure])])) :-
    implements(uk_si_2018_506_reg_11_1).

provider_steps(false, _, []) :-
    implements(uk_si_2018_506_reg_12_3).
provider_steps(ProviderImpact, false, []) :-
    implements(uk_si_2018_506_reg_12_4),
    dif(ProviderImpact, false).
provider_steps(absent, InformationAccess, indeterminate([substantial_impact_on_provision_of_digital_service])) :-
    implements(uk_si_2018_506_reg_12_3),
    dif(InformationAccess, false).
provider_steps(true, absent, indeterminate([digital_service_provider_has_information_to_assess_impact])) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(unsure, absent, indeterminate([digital_service_provider_has_information_to_assess_impact])) :-
    implements(uk_si_2018_506_reg_12_4).
provider_steps(unsure, true, needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])])) :-
    implements(uk_si_2018_506_reg_12_3).
provider_steps(true, true, [Step]) :-
    implements(uk_si_2018_506_reg_12_6_a),
    notification_step(relevant_digital_service_provider, Step).

notification_step(operator_of_essential_services, step_due(incident_notification, Recipient, Limit, Citation)) :-
    implements(uk_si_2018_506_reg_1_3_d),
    notification_route(operator_of_essential_services, Recipient, Citation),
    notification_limit(Limit).
notification_step(relevant_digital_service_provider, step_due(incident_notification, Recipient, Limit, Citation)) :-
    implements(uk_si_2018_506_reg_12_3),
    notification_route(relevant_digital_service_provider, Recipient, Citation),
    notification_limit(Limit).

notification_limit(hours_after_awareness(LimitHours)) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    LimitHours #= 72.

reporting_step_timeliness(Profile, Step, HoursElapsed, Result) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, ProfileProblems),
    step_problems(Step, StepProblems),
    hours_elapsed_problems(HoursElapsed, HoursProblems),
    append([ProfileProblems, StepProblems, HoursProblems], Problems),
    timeliness_answer(Problems, Profile, HoursElapsed, Result).

step_problems(Step, []) :-
    Step == incident_notification.
step_problems(Step, [wrong_type(step)]) :-
    Step \== incident_notification.

hours_elapsed_problems(HoursElapsed, Problems) :-
    integer_t(HoursElapsed, IsInteger),
    hours_elapsed_range(IsInteger, HoursElapsed, Problems).

hours_elapsed_range(false, _, [wrong_type(hours_elapsed)]).
hours_elapsed_range(true, HoursElapsed, []) :-
    HoursElapsed #>= 0.
hours_elapsed_range(true, HoursElapsed, [wrong_type(hours_elapsed)]) :-
    HoursElapsed #< 0.

timeliness_answer([Problem|OtherProblems], _, _, input_problems([Problem|OtherProblems])).
timeliness_answer([], _Profile, HoursElapsed, late(hour_limit)) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    HoursElapsed #> 72.
timeliness_answer([], Profile, HoursElapsed, Result) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    HoursElapsed #< 73,
    key_state(Profile, entity_class, Class),
    timeliness_within_limit(Class, Profile, Result).

timeliness_within_limit(absent, Profile, Result) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    key_state(Profile, operator_notification_without_undue_delay, OperatorPromptness),
    key_state(Profile, provider_notification_without_undue_delay, ProviderPromptness),
    classless_timeliness(OperatorPromptness, ProviderPromptness, Result).
timeliness_within_limit(operator_of_essential_services, Profile, Result) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    undue_delay_requirement(operator_of_essential_services, PromptnessKey, Citation),
    key_state(Profile, PromptnessKey, Promptness),
    undue_delay_result(Promptness, PromptnessKey, Citation, Result).
timeliness_within_limit(relevant_digital_service_provider, Profile, Result) :-
    implements(uk_si_2018_506_reg_12_6_a),
    undue_delay_requirement(relevant_digital_service_provider, PromptnessKey, Citation),
    key_state(Profile, PromptnessKey, Promptness),
    undue_delay_result(Promptness, PromptnessKey, Citation, Result).

classless_timeliness(true, true, on_time) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
classless_timeliness(false, false, late(without_undue_delay)) :-
    implements(uk_si_2018_506_reg_11_3_b_i).
classless_timeliness(OperatorPromptness, ProviderPromptness, indeterminate([entity_class])) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    dif(OperatorPromptness - ProviderPromptness, true - true),
    dif(OperatorPromptness - ProviderPromptness, false - false).

undue_delay_result(true, _, cite(ProvisionKey), on_time) :-
    provision_implemented(ProvisionKey).
undue_delay_result(false, _, cite(ProvisionKey), late(without_undue_delay)) :-
    provision_implemented(ProvisionKey).
undue_delay_result(absent, PromptnessKey, cite(ProvisionKey), indeterminate([PromptnessKey])) :-
    provision_implemented(ProvisionKey).
undue_delay_result(unsure, PromptnessKey, cite(ProvisionKey), needs_legal_review(open_textured(PromptnessKey, cite(ProvisionKey)), [inputs_relied_on([PromptnessKey - unsure])])) :-
    provision_implemented(ProvisionKey).

incident_notification_content_check(Profile, Result, Citations) :-
    uk_nis_regulations_incident_reporting_input_problems(Profile, Problems),
    content_answer(Problems, Profile, Result, Citations).

content_answer([Problem|OtherProblems], _, input_problems([Problem|OtherProblems]), []).
content_answer([], Profile, Result, Citations) :-
    key_state(Profile, entity_class, Class),
    content_for_class(Class, Profile, Result, Citations).

content_for_class(absent, _, indeterminate([entity_class]), []) :-
    implements(uk_si_2018_506_reg_11_3_a),
    implements(uk_si_2018_506_reg_12_5).
content_for_class(operator_of_essential_services, Profile, Result, Citations) :-
    implements(uk_si_2018_506_reg_11_3_a),
    implements(uk_si_2018_506_reg_11_3),
    implements(uk_si_2018_506_reg_11_4),
    content_assessment(operator_of_essential_services, Profile, Result, Citations).
content_for_class(relevant_digital_service_provider, Profile, Result, Citations) :-
    implements(uk_si_2018_506_reg_12_5),
    implements(uk_si_2018_506_reg_12_6),
    content_assessment(relevant_digital_service_provider, Profile, Result, Citations).

content_assessment(Class, Profile, Result, Citations) :-
    content_requirements(Class, Requirements),
    requirement_states(Profile, Requirements, States),
    first_absent_key(States, AbsentFound),
    content_after_absent(AbsentFound, Class, States, Result, Citations).

requirement_states(_, [], []).
requirement_states(Profile, [Requirement|Requirements], [state(Requirement, Value)|States]) :-
    Requirement = requirement(ProfileKey, _, _, _),
    key_state(Profile, ProfileKey, Value),
    requirement_states(Profile, Requirements, States).

first_absent_key([], none).
first_absent_key([state(requirement(ProfileKey, _, _, _), absent)|_], key(ProfileKey)).
first_absent_key([state(_, Value)|States], AbsentFound) :-
    dif(Value, absent),
    first_absent_key(States, AbsentFound).

first_unsure_requirement([], none).
first_unsure_requirement([state(requirement(ProfileKey, _, _, Citation), unsure)|_], unsure(ProfileKey, Citation)).
first_unsure_requirement([state(_, Value)|States], UnsureFound) :-
    dif(Value, unsure),
    first_unsure_requirement(States, UnsureFound).

content_after_absent(key(ProfileKey), _, _, indeterminate([ProfileKey]), []).
content_after_absent(none, Class, States, Result, Citations) :-
    first_unsure_requirement(States, UnsureFound),
    content_after_unsure(UnsureFound, Class, States, Result, Citations).

content_after_unsure(unsure(ProfileKey, cite(ProvisionKey)), _, States, needs_legal_review(open_textured(ProfileKey, cite(ProvisionKey)), [inputs_relied_on(Pairs)]), []) :-
    provision_implemented(ProvisionKey),
    judgement_pairs(States, Pairs).
content_after_unsure(none, Class, States, Result, Citations) :-
    content_citations(Class, Citations),
    missing_items(States, Items),
    items_result(Items, Result).

judgement_pairs([], []).
judgement_pairs([state(requirement(ProfileKey, _, judgement, _), Value)|States], [ProfileKey - Value|Pairs]) :-
    judgement_pairs(States, Pairs).
judgement_pairs([state(requirement(_, _, crisp, _), _)|States], Pairs) :-
    judgement_pairs(States, Pairs).

missing_items([], []).
missing_items([state(requirement(_, Item, _, _), false)|States], [Item|Items]) :-
    missing_items(States, Items).
missing_items([state(_, true)|States], Items) :-
    missing_items(States, Items).

items_result([], all_requirements_met).
items_result([Item|Items], requirements_not_met([Item|Items])).

incident_notification_period_end(Aware, AwarenessHour, PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    own_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

own_period_end([Problem|OtherProblems], _, _, input_problems([Problem|OtherProblems])).
own_period_end([], Aware, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_a),
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    period_calendar_days(PeriodDays),
    calendar_days_after(Aware, PeriodDays, EndDay),
    EndHour #= AwarenessHour + 1.

notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    period_argument_problems(Aware, AwarenessHour, Problems),
    other_period_end(Problems, Aware, AwarenessHour, PeriodEnd).

other_period_end([Problem|OtherProblems], _, _, input_problems([Problem|OtherProblems])).
other_period_end([], Aware, AwarenessHour, period_end(EndDay, AwarenessHour)) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    AwarenessHour #>= 1,
    period_calendar_days(PeriodDays),
    calendar_days_after(Aware, PeriodDays, EndDay).
other_period_end([], Aware, 0, period_end(EndDay, EndHour)) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    implements(uk_si_2018_506_reg_12_6_a),
    period_calendar_days(PeriodDays),
    EarlierDays #= PeriodDays - 1,
    calendar_days_after(Aware, EarlierDays, EndDay),
    EndHour #= 24.

period_calendar_days(PeriodDays) :-
    implements(uk_si_2018_506_reg_11_3_b_i),
    PeriodDays #= 72 // 24.

calendar_days_after(Aware, DayCount, EndDay) :-
    timedelta(DayCount, 0, CalendarShift),
    date_add(Aware, CalendarShift, EndDay).

period_argument_problems(Aware, AwarenessHour, Problems) :-
    awareness_date_t(Aware, DateValid),
    awareness_hour_t(AwarenessHour, HourValid),
    argument_problem_list(DateValid, HourValid, Problems).

argument_problem_list(true, true, []).
argument_problem_list(true, false, [wrong_type(awareness_hour)]).
argument_problem_list(false, true, [wrong_type(awareness_date)]).
argument_problem_list(false, false, [wrong_type(awareness_date), wrong_type(awareness_hour)]).

awareness_hour_t(AwarenessHour, Valid) :-
    integer_t(AwarenessHour, IsInteger),
    hour_range_t(IsInteger, AwarenessHour, Valid).

hour_range_t(false, _, false).
hour_range_t(true, AwarenessHour, true) :-
    AwarenessHour #>= 0,
    AwarenessHour #< 24.
hour_range_t(true, AwarenessHour, false) :-
    AwarenessHour #< 0.
hour_range_t(true, AwarenessHour, false) :-
    AwarenessHour #> 23.

awareness_date_t(Aware, false) :-
    var(Aware).
awareness_date_t(Aware, false) :-
    nonvar(Aware),
    Aware \= date(_, _, _).
awareness_date_t(Aware, Valid) :-
    nonvar(Aware),
    Aware = date(Year, Month, DayOfMonth),
    integer_t(Year, YearIsInteger),
    integer_t(Month, MonthIsInteger),
    integer_t(DayOfMonth, DayIsInteger),
    truth_and(YearIsInteger, MonthIsInteger, YearAndMonthAreIntegers),
    truth_and(YearAndMonthAreIntegers, DayIsInteger, AllAreIntegers),
    calendar_day_t(AllAreIntegers, Year, Month, DayOfMonth, Valid).

calendar_day_t(false, _, _, _, false).
calendar_day_t(true, Year, _, _, false) :-
    Year #< 1.
calendar_day_t(true, Year, _, _, false) :-
    Year #> 9999.
calendar_day_t(true, Year, Month, DayOfMonth, Valid) :-
    Year #>= 1,
    Year #< 10000,
    month_day_t(Year, Month, DayOfMonth, Valid).

month_day_t(_, Month, _, false) :-
    Month #< 1.
month_day_t(_, Month, _, false) :-
    Month #> 12.
month_day_t(Year, Month, DayOfMonth, Valid) :-
    Month #>= 1,
    Month #< 13,
    month_length(Year, Month, LastDay),
    day_in_month_t(Year, Month, DayOfMonth, LastDay, Valid).

day_in_month_t(_, _, DayOfMonth, _, false) :-
    DayOfMonth #< 1.
day_in_month_t(_, _, DayOfMonth, LastDay, false) :-
    DayOfMonth #> LastDay.
day_in_month_t(Year, Month, DayOfMonth, LastDay, Valid) :-
    DayOfMonth #>= 1,
    DayOfMonth #=< LastDay,
    range_end_t(Year, Month, DayOfMonth, Valid).

range_end_t(Year, _, _, true) :-
    Year #< 9999.
range_end_t(9999, Month, _, true) :-
    Month #< 12.
range_end_t(9999, 12, DayOfMonth, true) :-
    DayOfMonth #< 29.
range_end_t(9999, 12, DayOfMonth, false) :-
    DayOfMonth #>= 29.

month_length(Year, 2, 29) :-
    leap_year(Year).
month_length(Year, 2, 28) :-
    common_year(Year).
month_length(_, Month, LastDay) :-
    month_days(Month, LastDay).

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

leap_year(Year) :-
    0 #= Year mod 400.
leap_year(Year) :-
    0 #= Year mod 4,
    0 #\= Year mod 100.

common_year(Year) :-
    0 #\= Year mod 4.
common_year(Year) :-
    0 #= Year mod 100,
    0 #\= Year mod 400.

decide_uk_nis_regulations_incident_reporting(Profile, Verdict) :-
    incident_reporting_steps(Profile, Steps),
    steps_verdict(Steps, Profile, Verdict).

steps_verdict([step_due(_, _, _, Citation)], _, uk_nis_regulations_incident_reporting_verdict(notification_due, [Citation])).
steps_verdict([], Profile, uk_nis_regulations_incident_reporting_verdict(notification_not_due, Citations)) :-
    not_due_citations(Profile, Citations).
steps_verdict(indeterminate(MissingKeys), _, uk_nis_regulations_incident_reporting_verdict(indeterminate(MissingKeys), [])).
steps_verdict(needs_legal_review(Reason, Context), _, uk_nis_regulations_incident_reporting_verdict(needs_legal_review(Reason, Context), [])).
steps_verdict(input_problems(Problems), _, uk_nis_regulations_incident_reporting_verdict(input_problems(Problems), [])).

not_due_citations(Profile, Citations) :-
    key_state(Profile, entity_class, Class),
    not_due_class_citations(Class, Citations).

not_due_class_citations(operator_of_essential_services, [cite(uk_si_2018_506_reg_11_1)]).
not_due_class_citations(relevant_digital_service_provider, [cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_4)]).
not_due_class_citations(absent, [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_12_3), cite(uk_si_2018_506_reg_12_4)]).

uk_nis_regulations_incident_reporting_status(Profile, Status) :-
    decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(Status, _Citations)).

uk_nis_regulations_incident_reporting_checklist(Profile, [item(incident_significance, SignificanceStatus, SignificanceCitations), item(incident_notification, NotificationStatus, NotificationCitations)]) :-
    incident_significance(Profile, SignificanceStatus, SignificanceCitations),
    decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(NotificationStatus, NotificationCitations)).

uk_nis_regulations_incident_reporting_decision_resolvable(Profile) :-
    decide_uk_nis_regulations_incident_reporting(Profile, _Verdict).

test(operator_significant_cites_both_paragraphs) :-
    findall(Status - Citations, incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], Status, Citations), Answers),
    Answers == [significant - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_2)]].
test(operator_not_significant) :-
    incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false)], not_significant, _).
test(significance_names_the_class_first) :-
    findall(Status - Citations, incident_significance([attribute(significant_impact_on_continuity_of_essential_service, true)], Status, Citations), Answers),
    Answers == [indeterminate([entity_class]) - []].
test(provider_unsure_refers) :-
    incident_significance([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, unsure)], Status, []),
    Status == needs_legal_review(open_textured(substantial_impact_on_provision_of_digital_service, cite(uk_si_2018_506_reg_12_3)), [inputs_relied_on([substantial_impact_on_provision_of_digital_service - unsure])]).
test(significance_reports_input_problems) :-
    incident_significance([attribute(entity_class, other)], input_problems([wrong_type(entity_class)]), []).
test(operator_step_due) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], Steps), Answers),
    Answers == [[step_due(incident_notification, designated_competent_authority, hours_after_awareness(72), cite(uk_si_2018_506_reg_11_3_b_i))]].
test(provider_step_due) :-
    incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, true), attribute(digital_service_provider_has_information_to_assess_impact, true)], Steps),
    Steps == [step_due(incident_notification, information_commission, hours_after_awareness(72), cite(uk_si_2018_506_reg_12_6_a))].
test(provider_without_information_owes_nothing) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, unsure), attribute(digital_service_provider_has_information_to_assess_impact, false)], Steps), Answers),
    Answers == [[]].
test(provider_unsure_names_information_first) :-
    findall(Steps, incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider), attribute(substantial_impact_on_provision_of_digital_service, unsure)], Steps), Answers),
    Answers == [indeterminate([digital_service_provider_has_information_to_assess_impact])].
test(provider_both_absent_names_the_impact) :-
    incident_reporting_steps([attribute(entity_class, relevant_digital_service_provider)], indeterminate([substantial_impact_on_provision_of_digital_service])).
test(classless_no_duty_either_class) :-
    findall(Steps, incident_reporting_steps([attribute(significant_impact_on_continuity_of_essential_service, false), attribute(digital_service_provider_has_information_to_assess_impact, false)], Steps), Answers),
    Answers == [[]].
test(classless_otherwise_names_the_class) :-
    findall(Steps, incident_reporting_steps([attribute(significant_impact_on_continuity_of_essential_service, false)], Steps), Answers),
    Answers == [indeterminate([entity_class])].
test(past_the_limit_is_late) :-
    findall(Result, reporting_step_timeliness([], incident_notification, 73, Result), Answers),
    Answers == [late(hour_limit)].
test(at_the_limit_operator_on_time) :-
    findall(Result, reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, true)], incident_notification, 72, Result), Answers),
    Answers == [on_time].
test(classless_both_prompt_is_on_time) :-
    reporting_step_timeliness([attribute(operator_notification_without_undue_delay, true), attribute(provider_notification_without_undue_delay, true)], incident_notification, 10, on_time).
test(classless_mixed_names_the_class) :-
    reporting_step_timeliness([attribute(operator_notification_without_undue_delay, true), attribute(provider_notification_without_undue_delay, unsure)], incident_notification, 10, indeterminate([entity_class])).
test(provider_undue_delay_unsure_refers) :-
    reporting_step_timeliness([attribute(entity_class, relevant_digital_service_provider), attribute(provider_notification_without_undue_delay, unsure)], incident_notification, 5, Result),
    Result == needs_legal_review(open_textured(provider_notification_without_undue_delay, cite(uk_si_2018_506_reg_12_6_a)), [inputs_relied_on([provider_notification_without_undue_delay - unsure])]).
test(timeliness_argument_problems_in_order) :-
    reporting_step_timeliness([attribute(entity_class, other)], other_step, -1, Result),
    Result == input_problems([wrong_type(entity_class), wrong_type(step), wrong_type(hours_elapsed)]).
test(operator_content_all_met) :-
    findall(Result - Citations, incident_notification_content_check([attribute(entity_class, operator_of_essential_services), attribute(notification_made_in_writing, true), attribute(notification_gives_name_and_services, true), attribute(notification_gives_time_incident_occurred, true), attribute(notification_gives_duration_of_incident, true), attribute(notification_gives_nature_and_impact_of_incident, true), attribute(notification_gives_cross_border_impact_information, true), attribute(notification_gives_other_helpful_information, true), attribute(notification_in_form_and_manner_determined_by_competent_authority, true)], Result, Citations), Answers),
    Answers == [all_requirements_met - [cite(uk_si_2018_506_reg_11_1), cite(uk_si_2018_506_reg_11_3_a), cite(uk_si_2018_506_reg_11_3_b_ii), cite(uk_si_2018_506_reg_11_4)]].
test(provider_content_missing_items_in_order) :-
    incident_notification_content_check([attribute(entity_class, relevant_digital_service_provider), attribute(notification_made_in_writing, false), attribute(notification_gives_name_and_services, true), attribute(notification_gives_time_incident_occurred, true), attribute(notification_gives_duration_of_incident, false), attribute(notification_gives_nature_and_impact_of_incident, true), attribute(notification_gives_cross_border_impact_information, true), attribute(notification_gives_other_helpful_information, true), attribute(notification_sufficient_to_determine_cross_border_significance, false)], Result, _),
    Result == requirements_not_met([in_writing, duration_of_incident, sufficient_information_on_cross_border_significance]).
test(content_absent_key_named_before_unsure) :-
    incident_notification_content_check([attribute(entity_class, operator_of_essential_services), attribute(notification_made_in_writing, true), attribute(notification_gives_name_and_services, unsure)], Result, []),
    Result == indeterminate([notification_gives_time_incident_occurred]).
test(content_unsure_refers_with_pairs) :-
    incident_notification_content_check([attribute(entity_class, operator_of_essential_services), attribute(notification_made_in_writing, true), attribute(notification_gives_name_and_services, true), attribute(notification_gives_time_incident_occurred, unsure), attribute(notification_gives_duration_of_incident, true), attribute(notification_gives_nature_and_impact_of_incident, false), attribute(notification_gives_cross_border_impact_information, true), attribute(notification_gives_other_helpful_information, true), attribute(notification_in_form_and_manner_determined_by_competent_authority, true)], Result, []),
    Result == needs_legal_review(open_textured(notification_gives_time_incident_occurred, cite(uk_si_2018_506_reg_11_3_a_ii)), [inputs_relied_on([notification_gives_name_and_services - true, notification_gives_time_incident_occurred - unsure, notification_gives_duration_of_incident - true, notification_gives_nature_and_impact_of_incident - false, notification_gives_cross_border_impact_information - true, notification_gives_other_helpful_information - true])]).
test(content_names_the_class_first) :-
    incident_notification_content_check([attribute(notification_made_in_writing, false)], indeterminate([entity_class]), []).
test(own_end_is_the_hour_after) :-
    findall(PeriodEnd, incident_notification_period_end(date(2026, 12, 1), 10, PeriodEnd), Answers),
    Answers = [period_end(date(2026, 12, 4), 11)].
test(own_end_crosses_a_leap_february) :-
    incident_notification_period_end(date(2028, 2, 27), 23, period_end(date(2028, 3, 1), 24)).
test(other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, period_end(date(2026, 12, 4), 10)),
    Reading == drafters_reading(start_of_hour).
test(other_reading_hour_zero_ends_the_second_day) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 0, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2026, 12, 3), 24)].
test(last_days_of_9999_are_refused) :-
    incident_notification_period_end(date(9999, 12, 29), 0, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date)]).
test(other_reading_refuses_9999_at_hour_zero) :-
    notification_period_end_other_reading(date(9999, 12, 31), 0, drafters_reading(start_of_hour), PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date)]).
test(not_a_leap_day_and_hour_24) :-
    incident_notification_period_end(date(2027, 2, 29), 24, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)]).
test(an_unbound_hour_is_wrong_type) :-
    incident_notification_period_end(date(2026, 12, 1), _, PeriodEnd),
    PeriodEnd == input_problems([wrong_type(awareness_hour)]).
test(facade_notification_due) :-
    decide_uk_nis_regulations_incident_reporting([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, true)], uk_nis_regulations_incident_reporting_verdict(notification_due, [cite(uk_si_2018_506_reg_11_3_b_i)])).
test(facade_notification_not_due) :-
    uk_nis_regulations_incident_reporting_status([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false)], notification_not_due).

test(operator_not_significant_is_not_significant, fail) :-
    incident_significance([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, false)], significant, _).
test(at_the_limit_is_not_hour_limit_late, fail) :-
    reporting_step_timeliness([attribute(entity_class, operator_of_essential_services), attribute(operator_notification_without_undue_delay, true)], incident_notification, 72, late(hour_limit)).
