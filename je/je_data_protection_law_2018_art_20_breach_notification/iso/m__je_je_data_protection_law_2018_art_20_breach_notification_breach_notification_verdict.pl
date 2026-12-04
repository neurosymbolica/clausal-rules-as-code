% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2, breach_notification_verdict_status/2, breach_notification_verdict_checklist/2, breach_notification_verdict_decision_resolvable/1, breach_notification_verdict_status_values/1, breach_notification_verdict/4, notification_obligation/2, authority_notification_content_check/2, data_subject_communication_check/2, authority_notification_period_end/3, notification_period_end_other_reading/4, no_notification_required/1, notify_supervisory_authority/1, notify_controller/1, document_breach/1, communicate_to_data_subject/1, no_communication_required/1, public_communication_or_similar_measure/1, notification_requirement_not_met/1, drafters_reading/1, requirements_not_met/1, information_to_follow_in_phases/1, indeterminate/1, needs_legal_review/2, open_textured/2, contradictory_inputs/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [if_/3, memberd_t/3]).
:- use_module(clausal_datetime, [timedelta/3, date_add/3]).
:- use_module(formalize_lib, [profile_get/3]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_citations, [implements/1]).

breach_notification_verdict_status_values([eligible, ineligible, not_a_personal_data_breach]).

referral_citation(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)).
referral_citation(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)).
referral_citation(breach_likely_to_result_in_high_risk, cite(je_dp_law_2018_art_20_p_6)).
referral_citation(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)).
referral_citation(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)).
referral_citation(proportionate_protection_measures_applied_to_affected_data, cite(je_dp_law_2018_art_20_p_7_a)).
referral_citation(subsequent_measures_ensure_high_risk_no_longer_likely, cite(je_dp_law_2018_art_20_p_7_b)).
referral_citation(communication_would_involve_disproportionate_effort, cite(je_dp_law_2018_art_20_p_7_c)).
referral_citation(categories_and_approximate_numbers_possible, cite(je_dp_law_2018_art_20_p_3_a)).
referral_citation(mitigation_measures_appropriate, cite(je_dp_law_2018_art_20_p_3_d)).
referral_citation(information_not_possible_to_provide_at_the_same_time, cite(je_dp_law_2018_art_20_p_4)).
referral_citation(communication_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_6_a)).
referral_citation(communication_describes_nature_in_clear_and_plain_language, cite(je_dp_law_2018_art_20_p_6_b)).

authority_decision_term(required_communication, communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_a_condition_met, no_communication_required(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_b_condition_met, no_communication_required(cite(je_dp_law_2018_art_20_p_8))).
authority_decision_term(decided_point_c_condition_met, public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))).

no_notification_required(cite(_)).

notify_supervisory_authority(cite(_)).

notify_controller(cite(_)).

document_breach(cite(_)).

communicate_to_data_subject(cite(_)).

no_communication_required(cite(_)).

public_communication_or_similar_measure(cite(_)).

notification_requirement_not_met(in_writing).
notification_requirement_not_met(without_undue_delay).
notification_requirement_not_met(reasons_for_delay).

drafters_reading(start_of_hour).

requirements_not_met([_|_]).

information_to_follow_in_phases([_|_]).

indeterminate([_]).

needs_legal_review(open_textured(_, cite(_)), _).

open_textured(_, cite(_)).

contradictory_inputs([_, _]).

profile_key_state(Profile, KeyName, State) :-
    findall(Value, profile_get(Profile, KeyName, Value), Values),
    values_state(Values, State).

values_state([], absent).
values_state([Value], Value).

state_is_truth(State, Wanted, Truth) :-
    if_(State = Wanted, Truth = true, Truth = false).

state_differs_truth(State, Unwanted, Truth) :-
    if_(State = Unwanted, Truth = false, Truth = true).

not_true_present(false).
not_true_present(unsure).

kept_entries([], []).
kept_entries([true - Entry|Remaining], [Entry|Kept]) :-
    kept_entries(Remaining, Kept).
kept_entries([false - _|Remaining], Kept) :-
    kept_entries(Remaining, Kept).

first_absent([], none).
first_absent([KeyName - State|Remaining], Result) :-
    if_(State = absent, Result = missing(KeyName), first_absent(Remaining, Result)).

first_unsure(Pairs, Result) :-
    first_unsure_after(Pairs, [], Result).

first_unsure_after([], _, none).
first_unsure_after([KeyName - Value|Remaining], Seen, Result) :-
    append(Seen, [KeyName - Value], Prefix),
    if_(Value = unsure, Result = unsure(KeyName, Prefix), first_unsure_after(Remaining, Prefix, Result)).

true_count(Truths, Count) :-
    findall(true, member(true, Truths), Found),
    length(Found, Count).

integer_truth(Term, Truth) :-
    findall(Term, integer(Term), Found),
    found_truth(Found, Truth).

found_truth([], false).
found_truth([_|_], true).

flag_truth(1, true).
flag_truth(0, false).

judgement_referral(KeyName, Pairs, needs_legal_review(open_textured(KeyName, Citation), [inputs_relied_on(Pairs)])) :-
    referral_citation(KeyName, Citation).

breach_gate(false, _, not_a_personal_data_breach) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach).
breach_gate(absent, Steps, Answer) :-
    call(Steps, Answer).
breach_gate(true, Steps, Answer) :-
    call(Steps, Answer).
breach_gate(unsure, Steps, Answer) :-
    call(Steps, InnerAnswer),
    breach_unsure_answer(InnerAnswer, Answer).

breach_unsure_answer(InnerAnswer, Answer) :-
    functor(InnerAnswer, Functor, _),
    if_(Functor = indeterminate, Answer = InnerAnswer, breach_referral(Answer)).

breach_referral(Answer) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach),
    judgement_referral(personal_data_breach_occurred, [personal_data_breach_occurred - unsure], Answer).

notification_obligation(Profile, Obligation) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    obligation_after_check(Problems, Profile, Obligation).

obligation_after_check([Problem|Problems], _, input_problems([Problem|Problems])).
obligation_after_check([], Profile, Obligation) :-
    profile_key_state(Profile, personal_data_breach_occurred, BreachState),
    breach_gate(BreachState, obligation_steps(Profile), Obligation).

obligation_steps(Profile, Obligation) :-
    profile_key_state(Profile, party_role, RoleState),
    role_obligation(RoleState, Profile, Obligation).

role_obligation(absent, _, indeterminate([party_role])).
role_obligation(processor, _, [notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]) :-
    implements(je_dp_law_2018_art_22_p_1),
    implements(je_dp_law_2018_art_22_p_1_g).
role_obligation(controller, Profile, Obligation) :-
    implements(je_dp_law_2018_art_20_p_1),
    profile_key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    profile_key_state(Profile, supervisory_authority_decision_on_communication, AuthorityState),
    controller_obligation(RiskState, AuthorityState, Profile, Obligation).

controller_obligation(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk])).
controller_obligation(RiskState, absent, _, indeterminate([supervisory_authority_decision_on_communication])) :-
    dif(RiskState, absent).
controller_obligation(RiskState, AuthorityState, Profile, Obligation) :-
    dif(RiskState, absent),
    dif(AuthorityState, absent),
    communication_outcome(AuthorityState, RiskState, Profile, Outcome, CommunicationPairs),
    controller_answer(Outcome, [breach_unlikely_to_result_in_risk - RiskState|CommunicationPairs], RiskState, Obligation).

communication_outcome(AuthorityState, _, _, term(Term), []) :-
    dif(AuthorityState, no_decision),
    implements(je_dp_law_2018_art_20_p_8),
    authority_decision_term(AuthorityState, Term).
communication_outcome(no_decision, RiskState, Profile, Outcome, Pairs) :-
    implements(je_dp_law_2018_art_20_p_6),
    risk_communication_outcome(RiskState, Profile, Outcome, Pairs).

risk_communication_outcome(true, _, term(no_communication_required(cite(je_dp_law_2018_art_20_p_6))), []) :-
    implements(je_dp_law_2018_art_20_p_6).
risk_communication_outcome(RiskState, Profile, Outcome, Pairs) :-
    dif(RiskState, true),
    implements(je_dp_law_2018_art_20_p_6),
    profile_key_state(Profile, breach_likely_to_result_in_high_risk, HighRiskState),
    high_risk_outcome(HighRiskState, Profile, Outcome, Pairs).

high_risk_outcome(absent, _, missing(breach_likely_to_result_in_high_risk), []).
high_risk_outcome(false, _, term(no_communication_required(cite(je_dp_law_2018_art_20_p_6))), [breach_likely_to_result_in_high_risk - false]) :-
    implements(je_dp_law_2018_art_20_p_6).
high_risk_outcome(true, Profile, Outcome, [breach_likely_to_result_in_high_risk - true|ExemptionPairs]) :-
    implements(je_dp_law_2018_art_20_p_6),
    exemption_outcome(Profile, Outcome, ExemptionPairs).
high_risk_outcome(unsure, Profile, Outcome, [breach_likely_to_result_in_high_risk - unsure|ExemptionPairs]) :-
    implements(je_dp_law_2018_art_20_p_6),
    exemption_outcome(Profile, Outcome, ExemptionPairs).

exemption_outcome(Profile, Outcome, Pairs) :-
    implements(je_dp_law_2018_art_20_p_7),
    profile_key_state(Profile, proportionate_protection_measures_applied_to_affected_data, ProtectionState),
    profile_key_state(Profile, subsequent_measures_ensure_high_risk_no_longer_likely, SubsequentState),
    profile_key_state(Profile, communication_would_involve_disproportionate_effort, EffortState),
    exemption_conditions(ProtectionState, SubsequentState, EffortState, Outcome, Pairs).

exemption_conditions(true, _, _, term(no_communication_required(cite(je_dp_law_2018_art_20_p_7))), []) :-
    implements(je_dp_law_2018_art_20_p_7_a).
exemption_conditions(ProtectionState, true, _, term(no_communication_required(cite(je_dp_law_2018_art_20_p_7))), []) :-
    dif(ProtectionState, true),
    implements(je_dp_law_2018_art_20_p_7_b).
exemption_conditions(absent, SubsequentState, _, missing(proportionate_protection_measures_applied_to_affected_data), []) :-
    dif(SubsequentState, true).
exemption_conditions(ProtectionState, absent, _, missing(subsequent_measures_ensure_high_risk_no_longer_likely), []) :-
    not_true_present(ProtectionState).
exemption_conditions(ProtectionState, SubsequentState, absent, missing(communication_would_involve_disproportionate_effort), []) :-
    not_true_present(ProtectionState),
    not_true_present(SubsequentState).
exemption_conditions(ProtectionState, SubsequentState, EffortState, Outcome, [proportionate_protection_measures_applied_to_affected_data - ProtectionState, subsequent_measures_ensure_high_risk_no_longer_likely - SubsequentState, communication_would_involve_disproportionate_effort - EffortState]) :-
    not_true_present(ProtectionState),
    not_true_present(SubsequentState),
    dif(EffortState, absent),
    implements(je_dp_law_2018_art_20_p_7_c),
    memberd_t(unsure, [ProtectionState, SubsequentState, EffortState], AnyUnsure),
    effort_outcome(AnyUnsure, EffortState, Outcome).

effort_outcome(true, _, undecided).
effort_outcome(false, true, term(public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c)))) :-
    implements(je_dp_law_2018_art_20_p_7_c).
effort_outcome(false, false, term(communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6)))) :-
    implements(je_dp_law_2018_art_20_p_6).

controller_answer(missing(KeyName), _, _, indeterminate([KeyName])).
controller_answer(term(CommunicationTerm), Pairs, RiskState, Obligation) :-
    first_unsure(Pairs, Unsure),
    controller_final(Unsure, RiskState, CommunicationTerm, Obligation).
controller_answer(undecided, Pairs, _, Obligation) :-
    first_unsure(Pairs, unsure(KeyName, Prefix)),
    judgement_referral(KeyName, Prefix, Obligation).

controller_final(unsure(KeyName, Prefix), _, _, Obligation) :-
    judgement_referral(KeyName, Prefix, Obligation).
controller_final(none, RiskState, CommunicationTerm, [NotificationTerm, document_breach(cite(je_dp_law_2018_art_20_p_5)), CommunicationTerm]) :-
    implements(je_dp_law_2018_art_20_p_5),
    notification_term(RiskState, NotificationTerm).

notification_term(true, no_notification_required(cite(je_dp_law_2018_art_20_p_1))) :-
    implements(je_dp_law_2018_art_20_p_1).
notification_term(false, notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1))) :-
    implements(je_dp_law_2018_art_20_p_1),
    implements(je_dp_law_2018_art_1_p_1_def_authority),
    implements(je_dp_law_2018_art_1_p_1_def_authoritylaw),
    implements(je_dp_law_2018_art_1_p_1_def_supervisoryauthority).

breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, ProfileProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems),
    verdict_after_check(Problems, Profile, HoursElapsed, Verdict, Citations).

hours_problems(HoursElapsed, Problems) :-
    integer_truth(HoursElapsed, IsInteger),
    hours_type_problems(IsInteger, HoursElapsed, Problems).

hours_type_problems(false, _, [wrong_type(hours_elapsed)]).
hours_type_problems(true, HoursElapsed, []) :-
    HoursElapsed #>= 0.
hours_type_problems(true, HoursElapsed, [wrong_type(hours_elapsed)]) :-
    HoursElapsed #< 0.

verdict_after_check([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
verdict_after_check([], Profile, HoursElapsed, Verdict, Citations) :-
    profile_key_state(Profile, personal_data_breach_occurred, BreachState),
    verdict_for_breach(BreachState, Profile, HoursElapsed, Verdict, Citations).

verdict_for_breach(false, _, _, not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]) :-
    implements(je_dp_law_2018_art_1_p_1_def_personaldatabreach).
verdict_for_breach(absent, Profile, HoursElapsed, Verdict, Citations) :-
    verdict_steps(Profile, HoursElapsed, Verdict, Citations).
verdict_for_breach(true, Profile, HoursElapsed, Verdict, Citations) :-
    verdict_steps(Profile, HoursElapsed, Verdict, Citations).
verdict_for_breach(unsure, Profile, HoursElapsed, Verdict, []) :-
    verdict_steps(Profile, HoursElapsed, InnerVerdict, _),
    breach_unsure_answer(InnerVerdict, Verdict).

verdict_steps(Profile, HoursElapsed, Verdict, Citations) :-
    profile_key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    risk_verdict(RiskState, Profile, HoursElapsed, Verdict, Citations).

risk_verdict(absent, _, _, indeterminate([breach_unlikely_to_result_in_risk]), []).
risk_verdict(true, _, _, ineligible, [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
risk_verdict(RiskState, Profile, HoursElapsed, Verdict, Citations) :-
    not_true_present(RiskState),
    implements(je_dp_law_2018_art_20_p_1),
    profile_key_state(Profile, notification_made_in_writing, WritingState),
    writing_verdict(WritingState, RiskState, Profile, HoursElapsed, Verdict, Citations).

writing_verdict(absent, _, _, _, indeterminate([notification_made_in_writing]), []).
writing_verdict(false, unsure, _, _, Verdict, []) :-
    risk_referral(Verdict).
writing_verdict(false, false, _, _, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
writing_verdict(true, RiskState, Profile, HoursElapsed, Verdict, Citations) :-
    timing_period(HoursElapsed, Period),
    timing_verdict(Period, RiskState, Profile, HoursElapsed, Verdict, Citations).

risk_referral(Verdict) :-
    judgement_referral(breach_unlikely_to_result_in_risk, [breach_unlikely_to_result_in_risk - unsure], Verdict).

timing_period(HoursElapsed, within) :-
    implements(je_dp_law_2018_art_20_p_1),
    HoursElapsed #< 73.
timing_period(HoursElapsed, after) :-
    implements(je_dp_law_2018_art_20_p_2),
    HoursElapsed #> 72.

timing_verdict(within, RiskState, Profile, HoursElapsed, Verdict, Citations) :-
    profile_key_state(Profile, notification_made_without_undue_delay, DelayState),
    undue_delay_verdict(DelayState, RiskState, HoursElapsed, Verdict, Citations).
timing_verdict(after, RiskState, Profile, HoursElapsed, Verdict, Citations) :-
    profile_key_state(Profile, notification_accompanied_by_reasons_for_delay, ReasonsState),
    reasons_verdict(ReasonsState, RiskState, Profile, HoursElapsed, Verdict, Citations).

undue_delay_verdict(absent, _, _, indeterminate([notification_made_without_undue_delay]), []).
undue_delay_verdict(DelayState, unsure, _, Verdict, []) :-
    dif(DelayState, absent),
    risk_referral(Verdict).
undue_delay_verdict(true, false, _, eligible, [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
undue_delay_verdict(false, false, _, notification_requirement_not_met(without_undue_delay), [cite(je_dp_law_2018_art_20_p_1)]) :-
    implements(je_dp_law_2018_art_20_p_1).
undue_delay_verdict(unsure, false, HoursElapsed, needs_legal_review(open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, notification_made_without_undue_delay - unsure])]), []) :-
    implements(je_dp_law_2018_art_20_p_1).

reasons_verdict(absent, _, _, _, indeterminate([notification_accompanied_by_reasons_for_delay]), []).
reasons_verdict(false, unsure, _, _, Verdict, []) :-
    risk_referral(Verdict).
reasons_verdict(false, false, _, _, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]) :-
    implements(je_dp_law_2018_art_20_p_2).
reasons_verdict(true, RiskState, Profile, HoursElapsed, Verdict, Citations) :-
    implements(je_dp_law_2018_art_20_p_2),
    profile_key_state(Profile, delay_justified_by_reasons, JustifiedState),
    justified_verdict(JustifiedState, RiskState, HoursElapsed, Verdict, Citations).

justified_verdict(absent, _, _, indeterminate([delay_justified_by_reasons]), []).
justified_verdict(JustifiedState, unsure, _, Verdict, []) :-
    dif(JustifiedState, absent),
    risk_referral(Verdict).
justified_verdict(true, false, _, eligible, [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]) :-
    implements(je_dp_law_2018_art_20_p_2).
justified_verdict(JustifiedState, false, HoursElapsed, needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - HoursElapsed, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - JustifiedState])]), []) :-
    not_true_present(JustifiedState),
    implements(je_dp_law_2018_art_20_p_2).

authority_notification_content_check(Profile, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    notification_content_after_check(Problems, Profile, Result).

notification_content_after_check([Problem|Problems], _, input_problems([Problem|Problems])).
notification_content_after_check([], Profile, Result) :-
    profile_key_state(Profile, personal_data_breach_occurred, BreachState),
    breach_gate(BreachState, notification_content_steps(Profile), Result).

crisp_item(absent, true, false).
crisp_item(false, true, true).
crisp_item(true, false, false).

judged_item(true, _, false, false, false).
judged_item(absent, absent, true, false, false).
judged_item(absent, true, true, false, false).
judged_item(absent, unsure, true, false, false).
judged_item(absent, false, false, false, false).
judged_item(false, absent, true, false, false).
judged_item(false, true, true, true, false).
judged_item(false, unsure, true, false, true).
judged_item(false, false, false, false, false).

phases_needed_truth(AlreadyCount, _, _, true) :-
    AlreadyCount #>= 1.
phases_needed_truth(0, CouldCount, _, true) :-
    CouldCount #>= 2.
phases_needed_truth(0, 1, 1, true).
phases_needed_truth(0, 1, 0, false).
phases_needed_truth(0, 0, _, false).

notification_content_steps(Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_3),
    implements(je_dp_law_2018_art_20_p_3_b),
    implements(je_dp_law_2018_art_20_p_3_c),
    profile_key_state(Profile, notification_describes_nature_of_breach, NatureState),
    profile_key_state(Profile, notification_gives_categories_and_approximate_numbers, CategoriesState),
    profile_key_state(Profile, categories_and_approximate_numbers_possible, PossibleState),
    profile_key_state(Profile, notification_gives_contact_point, ContactState),
    profile_key_state(Profile, notification_describes_likely_consequences, ConsequencesState),
    profile_key_state(Profile, notification_describes_measures_taken_or_proposed, MeasuresState),
    profile_key_state(Profile, notification_describes_mitigation_measures, MitigationState),
    profile_key_state(Profile, mitigation_measures_appropriate, AppropriateState),
    profile_key_state(Profile, information_not_possible_to_provide_at_the_same_time, PhasesState),
    crisp_item(NatureState, NatureCould, NatureAlready),
    judged_item(CategoriesState, PossibleState, CategoriesCould, CategoriesAlready, CategoriesPending),
    crisp_item(ContactState, ContactCould, ContactAlready),
    crisp_item(ConsequencesState, ConsequencesCould, ConsequencesAlready),
    crisp_item(MeasuresState, MeasuresCould, MeasuresAlready),
    judged_item(MitigationState, AppropriateState, MitigationCould, MitigationAlready, MitigationPending),
    true_count([NatureCould, CategoriesCould, ContactCould, ConsequencesCould, MeasuresCould, MitigationCould], CouldCount),
    true_count([NatureAlready, CategoriesAlready, ContactAlready, ConsequencesAlready, MeasuresAlready, MitigationAlready], AlreadyCount),
    true_count([CategoriesPending, MitigationPending], PendingCount),
    phases_needed_truth(AlreadyCount, CouldCount, PendingCount, PhasesNeeded),
    state_differs_truth(PossibleState, false, CategoriesNeeded),
    state_is_truth(CategoriesState, false, PossibleNeeded),
    state_differs_truth(AppropriateState, false, MitigationNeeded),
    state_is_truth(MitigationState, false, AppropriateNeeded),
    kept_entries([true - (notification_describes_nature_of_breach - NatureState), CategoriesNeeded - (notification_gives_categories_and_approximate_numbers - CategoriesState), PossibleNeeded - (categories_and_approximate_numbers_possible - PossibleState), true - (notification_gives_contact_point - ContactState), true - (notification_describes_likely_consequences - ConsequencesState), true - (notification_describes_measures_taken_or_proposed - MeasuresState), MitigationNeeded - (notification_describes_mitigation_measures - MitigationState), AppropriateNeeded - (mitigation_measures_appropriate - AppropriateState), PhasesNeeded - (information_not_possible_to_provide_at_the_same_time - PhasesState)], NeededEntries),
    first_absent(NeededEntries, Absent),
    kept_entries([PossibleNeeded - (categories_and_approximate_numbers_possible - PossibleState), AppropriateNeeded - (mitigation_measures_appropriate - AppropriateState)], JudgementPairs),
    kept_entries([NatureAlready - nature_of_breach, CategoriesAlready - categories_and_approximate_numbers, ContactAlready - contact_point, ConsequencesAlready - likely_consequences, MeasuresAlready - measures_taken_or_proposed, MitigationAlready - mitigation_measures], Items),
    notification_content_answer(Absent, JudgementPairs, Items, PhasesState, Result).

notification_content_answer(missing(KeyName), _, _, _, indeterminate([KeyName])).
notification_content_answer(none, JudgementPairs, Items, PhasesState, Result) :-
    first_unsure(JudgementPairs, Unsure),
    notification_items_answer(Unsure, JudgementPairs, Items, PhasesState, Result).

notification_items_answer(unsure(KeyName, Prefix), _, _, _, Result) :-
    judgement_referral(KeyName, Prefix, Result).
notification_items_answer(none, _, [], _, all_requirements_met) :-
    implements(je_dp_law_2018_art_20_p_3).
notification_items_answer(none, JudgementPairs, [Item|Items], PhasesState, Result) :-
    implements(je_dp_law_2018_art_20_p_4),
    append(JudgementPairs, [information_not_possible_to_provide_at_the_same_time - PhasesState], Pairs),
    phases_answer(PhasesState, Pairs, [Item|Items], Result).

phases_answer(unsure, Pairs, _, Result) :-
    judgement_referral(information_not_possible_to_provide_at_the_same_time, Pairs, Result).
phases_answer(true, _, Items, information_to_follow_in_phases(Items)) :-
    implements(je_dp_law_2018_art_20_p_4).
phases_answer(false, _, Items, requirements_not_met(Items)) :-
    implements(je_dp_law_2018_art_20_p_3).

data_subject_communication_check(Profile, Result) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems),
    communication_content_after_check(Problems, Profile, Result).

communication_content_after_check([Problem|Problems], _, input_problems([Problem|Problems])).
communication_content_after_check([], Profile, Result) :-
    profile_key_state(Profile, personal_data_breach_occurred, BreachState),
    breach_gate(BreachState, communication_content_steps(Profile), Result).

communication_content_steps(Profile, Result) :-
    implements(je_dp_law_2018_art_20_p_6_c),
    profile_key_state(Profile, mitigation_measures_appropriate, AppropriateState),
    profile_key_state(Profile, communication_made_without_undue_delay, DelayState),
    profile_key_state(Profile, communication_describes_nature_in_clear_and_plain_language, LanguageState),
    profile_key_state(Profile, communication_gives_contact_point, ContactState),
    profile_key_state(Profile, communication_describes_likely_consequences, ConsequencesState),
    profile_key_state(Profile, communication_describes_measures_taken_or_proposed, MeasuresState),
    profile_key_state(Profile, communication_describes_mitigation_measures, MitigationState),
    state_is_truth(MitigationState, false, AppropriateNeeded),
    state_differs_truth(AppropriateState, false, MitigationNeeded),
    kept_entries([AppropriateNeeded - (mitigation_measures_appropriate - AppropriateState), true - (communication_made_without_undue_delay - DelayState), true - (communication_describes_nature_in_clear_and_plain_language - LanguageState), true - (communication_gives_contact_point - ContactState), true - (communication_describes_likely_consequences - ConsequencesState), true - (communication_describes_measures_taken_or_proposed - MeasuresState), MitigationNeeded - (communication_describes_mitigation_measures - MitigationState)], NeededEntries),
    first_absent(NeededEntries, Absent),
    kept_entries([AppropriateNeeded - (mitigation_measures_appropriate - AppropriateState), true - (communication_made_without_undue_delay - DelayState), true - (communication_describes_nature_in_clear_and_plain_language - LanguageState)], JudgementPairs),
    state_is_truth(DelayState, false, DelayItem),
    state_is_truth(LanguageState, false, LanguageItem),
    state_is_truth(ContactState, false, ContactItem),
    state_is_truth(ConsequencesState, false, ConsequencesItem),
    state_is_truth(MeasuresState, false, MeasuresItem),
    judged_item(MitigationState, AppropriateState, _, MitigationItem, _),
    kept_entries([DelayItem - without_undue_delay, LanguageItem - nature_of_breach_in_clear_and_plain_language, ContactItem - contact_point, ConsequencesItem - likely_consequences, MeasuresItem - measures_taken_or_proposed, MitigationItem - mitigation_measures], Items),
    communication_content_answer(Absent, JudgementPairs, Items, Result).

communication_content_answer(missing(KeyName), _, _, indeterminate([KeyName])).
communication_content_answer(none, JudgementPairs, Items, Result) :-
    first_unsure(JudgementPairs, Unsure),
    communication_items_answer(Unsure, Items, Result).

communication_items_answer(unsure(KeyName, Prefix), _, Result) :-
    judgement_referral(KeyName, Prefix, Result).
communication_items_answer(none, [], all_requirements_met) :-
    implements(je_dp_law_2018_art_20_p_6).
communication_items_answer(none, [Item|Items], requirements_not_met([Item|Items])) :-
    implements(je_dp_law_2018_art_20_p_6).

period_days(PeriodDays) :-
    implements(je_dp_law_2018_art_20_p_1),
    PeriodHours #= 72,
    HoursPerDay #= 24,
    PeriodDays #= PeriodHours // HoursPerDay.

days_after(StartDate, DayCount, LaterDate) :-
    timedelta(DayCount, 0, DayShift),
    date_add(StartDate, DayShift, LaterDate).

argument_problems(AwarenessDate, AwarenessHour, Problems) :-
    date_problems(AwarenessDate, DateProblems),
    hour_problems(AwarenessHour, HourProblems),
    append(DateProblems, HourProblems, Problems).

date_problems(AwarenessDate, Problems) :-
    findall(YearNumber - MonthNumber - DayNumber, date_parts(AwarenessDate, YearNumber, MonthNumber, DayNumber), Found),
    date_parts_problems(Found, Problems).

date_parts(AwarenessDate, YearNumber, MonthNumber, DayNumber) :-
    nonvar(AwarenessDate),
    AwarenessDate = date(YearNumber, MonthNumber, DayNumber),
    integer(YearNumber),
    integer(MonthNumber),
    integer(DayNumber).

date_parts_problems([], [wrong_type(awareness_date)]).
date_parts_problems([YearNumber - MonthNumber - DayNumber], Problems) :-
    calendar_day_truth(YearNumber, MonthNumber, DayNumber, Truth),
    date_truth_problems(Truth, Problems).

date_truth_problems(true, []).
date_truth_problems(false, [wrong_type(awareness_date)]).

calendar_day_truth(YearNumber, MonthNumber, DayNumber, Truth) :-
    LastYear #= 9999,
    YearMonthFlag #<==> YearNumber #>= 1 #/\ YearNumber #=< LastYear #/\ MonthNumber #>= 1 #/\ MonthNumber #=< 12,
    day_in_month_truth(YearMonthFlag, YearNumber, MonthNumber, DayNumber, Truth).

day_in_month_truth(0, _, _, _, false).
day_in_month_truth(1, YearNumber, MonthNumber, DayNumber, Truth) :-
    month_days(YearNumber, MonthNumber, LastDay),
    LastYear #= 9999,
    period_days(PeriodDays),
    LastDecemberDay #= 31 - PeriodDays,
    DayFlag #<==> DayNumber #>= 1 #/\ DayNumber #=< LastDay #/\ #\ (YearNumber #= LastYear #/\ MonthNumber #= 12 #/\ DayNumber #> LastDecemberDay),
    flag_truth(DayFlag, Truth).

month_days(YearNumber, 2, LastDay) :-
    leap_flag(YearNumber, LeapFlag),
    february_days(LeapFlag, LastDay).
month_days(_, MonthNumber, LastDay) :-
    dif(MonthNumber, 2),
    month_length(MonthNumber, LastDay).

leap_flag(YearNumber, LeapFlag) :-
    LeapFlag #<==> YearNumber mod 4 #= 0 #/\ YearNumber mod 100 #\= 0 #\/ YearNumber mod 400 #= 0.

february_days(1, 29).
february_days(0, 28).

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

hour_problems(AwarenessHour, Problems) :-
    integer_truth(AwarenessHour, IsInteger),
    hour_type_problems(IsInteger, AwarenessHour, Problems).

hour_type_problems(false, _, [wrong_type(awareness_hour)]).
hour_type_problems(true, AwarenessHour, Problems) :-
    HoursPerDay #= 24,
    HourFlag #<==> AwarenessHour #>= 0 #/\ AwarenessHour #< HoursPerDay,
    hour_flag_problems(HourFlag, Problems).

hour_flag_problems(1, []).
hour_flag_problems(0, [wrong_type(awareness_hour)]).

authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd) :-
    argument_problems(AwarenessDate, AwarenessHour, Problems),
    own_period_end(Problems, AwarenessDate, AwarenessHour, PeriodEnd).

own_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
own_period_end([], AwarenessDate, AwarenessHour, period_end(EndDay, EndHour)) :-
    implements(je_dp_law_2018_art_20_p_1),
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_a),
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    period_days(PeriodDays),
    days_after(AwarenessDate, PeriodDays, EndDay),
    EndHour #= AwarenessHour + 1.

notification_period_end_other_reading(AwarenessDate, AwarenessHour, drafters_reading(start_of_hour), PeriodEnd) :-
    argument_problems(AwarenessDate, AwarenessHour, Problems),
    other_period_end(Problems, AwarenessDate, AwarenessHour, PeriodEnd).

other_period_end([Problem|Problems], _, _, input_problems([Problem|Problems])).
other_period_end([], AwarenessDate, AwarenessHour, PeriodEnd) :-
    implements(je_dp_law_2018_art_20_p_1),
    period_days(PeriodDays),
    start_of_hour_end(AwarenessHour, AwarenessDate, PeriodDays, PeriodEnd).

start_of_hour_end(0, AwarenessDate, PeriodDays, period_end(EndDay, EndHour)) :-
    implements(je_dp_law_2018_art_20_p_1),
    PreviousDays #= PeriodDays - 1,
    days_after(AwarenessDate, PreviousDays, EndDay),
    EndHour #= 24.
start_of_hour_end(AwarenessHour, AwarenessDate, PeriodDays, period_end(EndDay, AwarenessHour)) :-
    implements(je_dp_law_2018_art_20_p_1),
    AwarenessHour #>= 1,
    days_after(AwarenessDate, PeriodDays, EndDay).

decide_breach_notification_verdict(request(Profile, HoursElapsed), breach_notification_verdict_verdict(Status, Citations)) :-
    breach_notification_verdict(Profile, HoursElapsed, Status, Citations).

breach_notification_verdict_status(Request, Status) :-
    decide_breach_notification_verdict(Request, breach_notification_verdict_verdict(Status, _Citations)).

breach_notification_verdict_decision_resolvable(Request) :-
    decide_breach_notification_verdict(Request, _Verdict).

breach_notification_verdict_checklist(request(Profile, HoursElapsed), Items) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, ProfileProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems),
    checklist_after_check(Problems, Profile, HoursElapsed, Items).

checklist_after_check([Problem|Problems], _, _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(je_dp_law_2018_art_20_p_1))]).
checklist_after_check([], Profile, HoursElapsed, [item(personal_data_breach, BreachStatus, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), item(risk_to_rights_and_freedoms, RiskStatus, cite(je_dp_law_2018_art_20_p_1)), item(notification_in_writing, WritingStatus, cite(je_dp_law_2018_art_20_p_1)), item(notification_timing, TimingStatus, TimingCitation)]) :-
    profile_key_state(Profile, personal_data_breach_occurred, BreachState),
    profile_key_state(Profile, breach_unlikely_to_result_in_risk, RiskState),
    profile_key_state(Profile, notification_made_in_writing, WritingState),
    breach_row_status(BreachState, BreachStatus),
    risk_row_status(RiskState, RiskStatus),
    writing_row_status(WritingState, WritingStatus),
    timing_period(HoursElapsed, Period),
    timing_row(Period, Profile, TimingStatus, TimingCitation).

breach_row_status(absent, met).
breach_row_status(true, met).
breach_row_status(false, unmet(not_a_personal_data_breach)).
breach_row_status(unsure, unknown([personal_data_breach_occurred])).

risk_row_status(false, met).
risk_row_status(true, unmet(breach_unlikely_to_result_in_risk)).
risk_row_status(absent, unknown([breach_unlikely_to_result_in_risk])).
risk_row_status(unsure, unknown([breach_unlikely_to_result_in_risk])).

writing_row_status(true, met).
writing_row_status(false, unmet(in_writing)).
writing_row_status(absent, unknown([notification_made_in_writing])).

timing_row(within, Profile, Status, cite(je_dp_law_2018_art_20_p_1)) :-
    profile_key_state(Profile, notification_made_without_undue_delay, DelayState),
    undue_row_status(DelayState, Status).
timing_row(after, Profile, Status, cite(je_dp_law_2018_art_20_p_2)) :-
    profile_key_state(Profile, notification_accompanied_by_reasons_for_delay, ReasonsState),
    profile_key_state(Profile, delay_justified_by_reasons, JustifiedState),
    reasons_row_status(ReasonsState, JustifiedState, Status).

undue_row_status(true, met).
undue_row_status(false, unmet(without_undue_delay)).
undue_row_status(absent, unknown([notification_made_without_undue_delay])).
undue_row_status(unsure, unknown([notification_made_without_undue_delay])).

reasons_row_status(false, _, unmet(reasons_for_delay)).
reasons_row_status(absent, _, unknown([notification_accompanied_by_reasons_for_delay])).
reasons_row_status(true, true, met).
reasons_row_status(true, JustifiedState, unknown([delay_justified_by_reasons])) :-
    dif(JustifiedState, true).

test(an_empty_profile_asks_for_the_risk_judgement) :-
    findall(Verdict - Citations, breach_notification_verdict([], 10, Verdict, Citations), Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_risk]) - []].
test(a_written_timely_notification_without_undue_delay_is_eligible) :-
    findall(Verdict - Citations, breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Citations), Answers),
    Answers == [eligible - [cite(je_dp_law_2018_art_20_p_1)]].
test(a_late_notification_with_unjustified_reasons_refers) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 73, Verdict, []),
    Verdict == needs_legal_review(open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2)), [inputs_relied_on([hours_elapsed - 73, breach_unlikely_to_result_in_risk - false, delay_justified_by_reasons - false])]).
test(a_late_notification_without_reasons_is_not_met) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 100, notification_requirement_not_met(reasons_for_delay), [cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]).
test(a_notification_not_in_writing_names_the_form) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, false)], 200, notification_requirement_not_met(in_writing), [cite(je_dp_law_2018_art_20_p_1)]).
test(a_negative_hour_count_is_an_input_problem) :-
    breach_notification_verdict([], -1, input_problems([wrong_type(hours_elapsed)]), []).
test(not_a_personal_data_breach_gives_the_bare_atom) :-
    breach_notification_verdict([attribute(personal_data_breach_occurred, false)], 5, not_a_personal_data_breach, [cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]).
test(an_unsure_breach_refers_on_the_breach_key) :-
    breach_notification_verdict([attribute(personal_data_breach_occurred, unsure), attribute(breach_unlikely_to_result_in_risk, true)], 5, Verdict, []),
    Verdict == needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred - unsure])]).
test(the_processor_notifies_the_controller) :-
    findall(Obligation, notification_obligation([attribute(party_role, processor)], Obligation), Obligations),
    Obligations == [[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]].
test(a_controller_with_high_risk_tells_the_data_subjects) :-
    findall(Obligation, notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false), attribute(supervisory_authority_decision_on_communication, no_decision), attribute(breach_likely_to_result_in_high_risk, true), attribute(proportionate_protection_measures_applied_to_affected_data, false), attribute(subsequent_measures_ensure_high_risk_no_longer_likely, false), attribute(communication_would_involve_disproportionate_effort, false)], Obligation), Obligations),
    Obligations == [[notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1)), document_breach(cite(je_dp_law_2018_art_20_p_5)), communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))]].
test(a_controller_without_the_authority_key_is_asked_for_it) :-
    notification_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure)], indeterminate([supervisory_authority_decision_on_communication])).
test(a_false_breach_key_gives_no_obligation_list) :-
    notification_obligation([attribute(personal_data_breach_occurred, false), attribute(party_role, processor)], not_a_personal_data_breach).
test(an_empty_notification_check_asks_for_the_nature) :-
    authority_notification_content_check([], indeterminate([notification_describes_nature_of_breach])).
test(missing_items_may_follow_in_phases) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, false), attribute(notification_gives_categories_and_approximate_numbers, true), attribute(notification_gives_contact_point, true), attribute(notification_describes_likely_consequences, true), attribute(notification_describes_measures_taken_or_proposed, true), attribute(notification_describes_mitigation_measures, true), attribute(information_not_possible_to_provide_at_the_same_time, true)], information_to_follow_in_phases([nature_of_breach])).
test(an_empty_communication_check_asks_for_the_delay_judgement) :-
    data_subject_communication_check([], indeterminate([communication_made_without_undue_delay])).
test(the_own_end_crosses_a_month_end) :-
    authority_notification_period_end(date(2025, 10, 31), 10, period_end(date(2025, 11, 3), 11)).
test(the_own_end_of_hour_twenty_three_is_hour_twenty_four) :-
    authority_notification_period_end(date(2025, 12, 30), 23, period_end(date(2026, 1, 2), 24)).
test(the_other_reading_of_hour_zero_in_a_leap_year) :-
    notification_period_end_other_reading(date(2032, 2, 27), 0, drafters_reading(start_of_hour), period_end(date(2032, 2, 29), 24)).
test(the_other_reading_is_one_hour_earlier) :-
    notification_period_end_other_reading(date(2025, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2025, 12, 4), 10)).
test(the_last_days_of_the_date_range_are_refused) :-
    authority_notification_period_end(date(9999, 12, 29), 5, input_problems([wrong_type(awareness_date)])).
test(an_hour_above_twenty_three_is_refused) :-
    notification_period_end_other_reading(date(2025, 1, 1), 24, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_hour)])).

test(a_timely_notification_is_not_ineligible, fail) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72, ineligible, _).
