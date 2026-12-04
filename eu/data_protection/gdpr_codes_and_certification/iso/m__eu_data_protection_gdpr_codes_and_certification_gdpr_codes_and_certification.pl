% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [decide_gdpr_codes_and_certification/2, gdpr_codes_and_certification_status/2, gdpr_codes_and_certification_checklist/2, gdpr_codes_and_certification_decision_resolvable/1, gdpr_codes_and_certification_status_values/1, certification_status/5, code_monitoring_status/3, accreditation_status/6, not_yet_issued/0, maximum_period_ended/0, not_issued_by_competent_issuer/0, criteria_not_approved/0, issued_without_informing_supervisory_authority/0, withdrawn/0, withdrawal_required/0, within_maximum_period/0, not_relied_on_for_transfers/0, transfer_conditions_not_met/0, transfer_conditions_met/0, article_41_not_applicable/0, not_a_code_under_article_40_2/0, code_not_approved/0, monitoring_mechanisms_missing/0, no_accredited_monitoring_body/0, not_yet_accredited/0, accreditation_revoked/0, not_accredited_by_entity_named_in_article_43_1/0, accreditation_conditions_not_met/0, revocation_required/0, accreditation_conditions_met/0, take_appropriate_action_on_infringement/0, inform_supervisory_authority_of_actions_and_reasons/0, certification_result/2, code_result/2, monitoring_by_accredited_body/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_kernel, [gdpr_codes_and_certification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_citations, [implements/1]).

maximum_period_years(certification, 3, cite(eu_reg_2016_679_art_42_7)).
maximum_period_years(certification_body_accreditation, 5, cite(eu_reg_2016_679_art_43_4)).

monitoring_body_duty(1, take_appropriate_action_on_infringement, cite(eu_reg_2016_679_art_41_4)).
monitoring_body_duty(2, inform_supervisory_authority_of_actions_and_reasons, cite(eu_reg_2016_679_art_41_4)).

referral_citation(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)).
referral_citation(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)).
referral_citation(monitoring_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_41_2_a)).
referral_citation(monitoring_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_41_2_d)).
referral_citation(monitoring_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_41_5)).
referral_citation(certification_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_43_2_a)).
referral_citation(certification_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_43_2_e)).
referral_citation(certification_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_43_7)).

query_keys(certification_status, [certification_issuer, certification_body_accredited, certification_criteria_approved, supervisory_authority_informed_before_issue_or_renewal, certification_withdrawn, certification_requirements_not_met, certification_holder_not_subject_to_regulation, certification_holder_binding_commitments_made]).
query_keys(code_monitoring_status, [processing_by_public_authority_or_body, code_prepared_by_body_representing_controllers_or_processors, code_approved_by_competent_supervisory_authority, code_contains_monitoring_mechanisms, monitoring_body_accredited, code_adhered_to_by_party_not_subject_to_regulation, code_has_general_validity, code_adherent_binding_commitments_made]).
query_keys(monitoring_body, [monitoring_body_accreditation_revoked, monitoring_body_independence_and_expertise_demonstrated, monitoring_body_eligibility_monitoring_and_review_procedures_established, monitoring_body_complaint_procedures_and_structures_established, monitoring_body_no_conflict_of_interests_demonstrated, monitoring_body_actions_infringe_regulation]).
query_keys(certification_body, [certification_body_accreditation_revoked, certification_body_accrediting_entity, certification_body_independence_and_expertise_demonstrated, certification_body_undertook_to_respect_approved_criteria, certification_body_issuing_review_and_withdrawal_procedures_established, certification_body_complaint_procedures_and_structures_established, certification_body_no_conflict_of_interests_demonstrated, certification_body_actions_infringe_regulation]).

query_citations(certification_status, [cite(eu_reg_2016_679_art_42_2), cite(eu_reg_2016_679_art_42_4), cite(eu_reg_2016_679_art_42_5), cite(eu_reg_2016_679_art_42_7), cite(eu_reg_2016_679_art_43_1)]).
query_citations(code_monitoring_status, [cite(eu_reg_2016_679_art_40_2), cite(eu_reg_2016_679_art_40_3), cite(eu_reg_2016_679_art_40_4), cite(eu_reg_2016_679_art_40_5), cite(eu_reg_2016_679_art_40_9), cite(eu_reg_2016_679_art_41_1), cite(eu_reg_2016_679_art_41_4), cite(eu_reg_2016_679_art_41_6)]).
query_citations(monitoring_body, [cite(eu_reg_2016_679_art_41_1), cite(eu_reg_2016_679_art_41_2), cite(eu_reg_2016_679_art_41_2_a), cite(eu_reg_2016_679_art_41_2_b), cite(eu_reg_2016_679_art_41_2_c), cite(eu_reg_2016_679_art_41_2_d), cite(eu_reg_2016_679_art_41_5)]).
query_citations(certification_body, [cite(eu_reg_2016_679_art_43_1), cite(eu_reg_2016_679_art_43_1_a), cite(eu_reg_2016_679_art_43_1_b), cite(eu_reg_2016_679_art_43_2), cite(eu_reg_2016_679_art_43_2_a), cite(eu_reg_2016_679_art_43_2_b), cite(eu_reg_2016_679_art_43_2_c), cite(eu_reg_2016_679_art_43_2_d), cite(eu_reg_2016_679_art_43_2_e), cite(eu_reg_2016_679_art_43_4), cite(eu_reg_2016_679_art_43_7)]).

final_result(certification_status, [Validity, Transfer], certification_result(Validity, Transfer)).
final_result(code_monitoring_status, [Monitoring, Transfer], code_result(Monitoring, Transfer)).
final_result(monitoring_body, [Answer], Answer).
final_result(certification_body, [Answer], Answer).

profile_contract_keys([certification_issuer, certification_body_accredited, certification_criteria_approved, supervisory_authority_informed_before_issue_or_renewal, certification_withdrawn, certification_requirements_not_met, certification_holder_not_subject_to_regulation, certification_holder_binding_commitments_made, processing_by_public_authority_or_body, code_prepared_by_body_representing_controllers_or_processors, code_approved_by_competent_supervisory_authority, code_contains_monitoring_mechanisms, monitoring_body_accredited, code_adhered_to_by_party_not_subject_to_regulation, code_has_general_validity, code_adherent_binding_commitments_made, monitoring_body_accreditation_revoked, monitoring_body_independence_and_expertise_demonstrated, monitoring_body_eligibility_monitoring_and_review_procedures_established, monitoring_body_complaint_procedures_and_structures_established, monitoring_body_no_conflict_of_interests_demonstrated, monitoring_body_actions_infringe_regulation, certification_body_accreditation_revoked, certification_body_accrediting_entity, certification_body_independence_and_expertise_demonstrated, certification_body_undertook_to_respect_approved_criteria, certification_body_issuing_review_and_withdrawal_procedures_established, certification_body_complaint_procedures_and_structures_established, certification_body_no_conflict_of_interests_demonstrated, certification_body_actions_infringe_regulation]).

argument_name(profile).
argument_name(body).
argument_name(issued_on).
argument_name(accredited_on).
argument_name(check_date).

certification_status(Profile, IssuedOn, CheckDate, Result, Citations) :-
    gdpr_codes_and_certification_input_problems(Profile, ProfileProblems),
    date_problems(IssuedOn, issued_on, IssuedOnProblems),
    date_problems(CheckDate, check_date, CheckDateProblems),
    append([ProfileProblems, IssuedOnProblems, CheckDateProblems], Problems),
    certification_answer(Problems, Profile, IssuedOn, CheckDate, Result, Citations).

certification_answer([Problem|Problems], _Profile, _IssuedOn, _CheckDate, input_problems([Problem|Problems]), []).
certification_answer([], Profile, IssuedOn, CheckDate, Result, Citations) :-
    certification_validity_part(Profile, IssuedOn, CheckDate, ValidityOutcome),
    certification_transfer_part(Profile, TransferOutcome),
    combine_parts([ValidityOutcome, TransferOutcome], Combined),
    query_answer(certification_status, Combined, Profile, Result, Citations).

code_monitoring_status(Profile, Result, Citations) :-
    gdpr_codes_and_certification_input_problems(Profile, Problems),
    code_monitoring_answer(Problems, Profile, Result, Citations).

code_monitoring_answer([Problem|Problems], _Profile, input_problems([Problem|Problems]), []).
code_monitoring_answer([], Profile, Result, Citations) :-
    code_monitoring_part(Profile, MonitoringOutcome),
    code_transfer_part(Profile, TransferOutcome),
    combine_parts([MonitoringOutcome, TransferOutcome], Combined),
    query_answer(code_monitoring_status, Combined, Profile, Result, Citations).

accreditation_status(Profile, Body, AccreditedOn, CheckDate, Result, Citations) :-
    gdpr_codes_and_certification_input_problems(Profile, ProfileProblems),
    body_truth(Body, BodyValid),
    body_problems(BodyValid, BodyProblems),
    date_problems(AccreditedOn, accredited_on, AccreditedOnProblems),
    date_problems(CheckDate, check_date, CheckDateProblems),
    append([ProfileProblems, BodyProblems, AccreditedOnProblems, CheckDateProblems], Problems),
    accreditation_answer(Problems, Profile, Body, AccreditedOn, CheckDate, Result, Citations).

accreditation_answer([Problem|Problems], _Profile, _Body, _AccreditedOn, _CheckDate, input_problems([Problem|Problems]), []).
accreditation_answer([], Profile, Body, AccreditedOn, CheckDate, Result, Citations) :-
    accreditation_part(Body, Profile, AccreditedOn, CheckDate, Outcome),
    combine_parts([Outcome], Combined),
    query_answer(Body, Combined, Profile, Result, Citations).

accreditation_part(monitoring_body, Profile, AccreditedOn, CheckDate, Outcome) :-
    monitoring_body_accreditation_part(Profile, AccreditedOn, CheckDate, Outcome).
accreditation_part(certification_body, Profile, AccreditedOn, CheckDate, Outcome) :-
    certification_body_accreditation_part(Profile, AccreditedOn, CheckDate, Outcome).

certification_validity_part(Profile, IssuedOn, CheckDate, Outcome) :-
    implements(eu_reg_2016_679_art_42_7),
    certification_issue_date_step(IssuedOn, CheckDate, IssueDateStep),
    certification_period_step(IssuedOn, CheckDate, PeriodStep),
    certification_issuer_step(Profile, IssuerStep),
    certification_body_accredited_step(Profile, AccreditedStep),
    certification_criteria_step(Profile, CriteriaStep),
    supervisory_authority_informed_step(Profile, InformedStep),
    certification_withdrawn_step(Profile, WithdrawnStep),
    certification_requirements_step(Profile, RequirementsStep),
    walk_ladder([IssueDateStep, PeriodStep, IssuerStep, AccreditedStep, CriteriaStep, InformedStep, WithdrawnStep, RequirementsStep], none, within_maximum_period, Outcome).

certification_issue_date_step(IssuedOn, CheckDate, Step) :-
    implements(eu_reg_2016_679_art_42_7),
    start_date_step(IssuedOn, CheckDate, not_yet_issued, Step).

certification_period_step(IssuedOn, CheckDate, Step) :-
    implements(eu_reg_2016_679_art_42_7),
    maximum_period_years(certification, Years, _Citation),
    period_end_step(IssuedOn, Years, CheckDate, Step).

certification_issuer_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_5),
    key_state(Profile, certification_issuer, IssuerState),
    certification_issuer_outcome(IssuerState, Step).

certification_issuer_outcome(absent, absent(certification_issuer)).
certification_issuer_outcome(value(other_issuer), decides(not_issued_by_competent_issuer)).
certification_issuer_outcome(value(certification_body), passed).
certification_issuer_outcome(value(competent_supervisory_authority), passed).

certification_body_accredited_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_5),
    certification_body_issuer_truth(Profile, IssuedByBody),
    scoped_boolean_step(IssuedByBody, Profile, certification_body_accredited, false, not_issued_by_competent_issuer, Step).

certification_criteria_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_5),
    boolean_step(Profile, certification_criteria_approved, false, criteria_not_approved, Step).

supervisory_authority_informed_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_43_1),
    certification_body_issuer_truth(Profile, IssuedByBody),
    scoped_boolean_step(IssuedByBody, Profile, supervisory_authority_informed_before_issue_or_renewal, false, issued_without_informing_supervisory_authority, Step).

certification_withdrawn_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_7),
    boolean_step(Profile, certification_withdrawn, true, withdrawn, Step).

certification_requirements_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_7),
    boolean_step(Profile, certification_requirements_not_met, true, withdrawal_required, Step).

certification_body_issuer_truth(Profile, Truth) :-
    key_state(Profile, certification_issuer, IssuerState),
    issuer_state_truth(IssuerState, Truth).

issuer_state_truth(absent, false).
issuer_state_truth(value(certification_body), true).
issuer_state_truth(value(competent_supervisory_authority), false).
issuer_state_truth(value(other_issuer), false).

certification_transfer_part(Profile, Outcome) :-
    implements(eu_reg_2016_679_art_42_2),
    certification_holder_step(Profile, HolderStep),
    certification_transfer_conditions_step(Profile, ConditionsStep),
    walk_ladder([HolderStep, ConditionsStep], none, transfer_conditions_met, Outcome).

certification_holder_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_2),
    boolean_step(Profile, certification_holder_not_subject_to_regulation, false, not_relied_on_for_transfers, Step).

certification_transfer_conditions_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_42_2),
    all_step(Profile, [certification_criteria_approved, certification_holder_binding_commitments_made], transfer_conditions_not_met, Step).

code_monitoring_part(Profile, Outcome) :-
    implements(eu_reg_2016_679_art_41_1),
    code_public_authority_step(Profile, PublicAuthorityStep),
    code_preparation_step(Profile, PreparationStep),
    code_approval_step(Profile, ApprovalStep),
    code_monitoring_mechanisms_step(Profile, MechanismsStep),
    code_monitoring_body_step(Profile, MonitoringBodyStep),
    monitoring_body_duties(Duties),
    walk_ladder([PublicAuthorityStep, PreparationStep, ApprovalStep, MechanismsStep, MonitoringBodyStep], none, monitoring_by_accredited_body(Duties), Outcome).

code_public_authority_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_41_6),
    boolean_step(Profile, processing_by_public_authority_or_body, true, article_41_not_applicable, Step).

code_preparation_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_40_2),
    boolean_step(Profile, code_prepared_by_body_representing_controllers_or_processors, false, not_a_code_under_article_40_2, Step).

code_approval_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_40_5),
    boolean_step(Profile, code_approved_by_competent_supervisory_authority, false, code_not_approved, Step).

code_monitoring_mechanisms_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_40_4),
    boolean_step(Profile, code_contains_monitoring_mechanisms, false, monitoring_mechanisms_missing, Step).

code_monitoring_body_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_41_1),
    boolean_step(Profile, monitoring_body_accredited, false, no_accredited_monitoring_body, Step).

monitoring_body_duties(Duties) :-
    implements(eu_reg_2016_679_art_41_4),
    findall(Duty, monitoring_body_duty(_Rank, Duty, _Citation), Duties).

code_transfer_part(Profile, Outcome) :-
    implements(eu_reg_2016_679_art_40_3),
    code_adherence_step(Profile, AdherenceStep),
    code_transfer_conditions_step(Profile, ConditionsStep),
    walk_ladder([AdherenceStep, ConditionsStep], none, transfer_conditions_met, Outcome).

code_adherence_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_40_3),
    boolean_step(Profile, code_adhered_to_by_party_not_subject_to_regulation, false, not_relied_on_for_transfers, Step).

code_transfer_conditions_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_40_9),
    all_step(Profile, [code_approved_by_competent_supervisory_authority, code_has_general_validity, code_adherent_binding_commitments_made], transfer_conditions_not_met, Step).

monitoring_body_accreditation_part(Profile, AccreditedOn, CheckDate, Outcome) :-
    implements(eu_reg_2016_679_art_41_2),
    monitoring_body_date_step(AccreditedOn, CheckDate, DateStep),
    monitoring_body_revoked_step(Profile, RevokedStep),
    monitoring_body_conditions_step(Profile, ConditionsStep),
    monitoring_body_infringement_step(Profile, InfringementStep),
    walk_ladder([DateStep, RevokedStep, ConditionsStep, InfringementStep], none, accreditation_conditions_met, Outcome).

monitoring_body_date_step(AccreditedOn, CheckDate, Step) :-
    implements(eu_reg_2016_679_art_41_2),
    start_date_step(AccreditedOn, CheckDate, not_yet_accredited, Step).

monitoring_body_revoked_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_41_5),
    boolean_step(Profile, monitoring_body_accreditation_revoked, true, accreditation_revoked, Step).

monitoring_body_conditions_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_41_2),
    all_step(Profile, [monitoring_body_independence_and_expertise_demonstrated, monitoring_body_eligibility_monitoring_and_review_procedures_established, monitoring_body_complaint_procedures_and_structures_established, monitoring_body_no_conflict_of_interests_demonstrated], accreditation_conditions_not_met, Step).

monitoring_body_infringement_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_41_5),
    boolean_step(Profile, monitoring_body_actions_infringe_regulation, true, revocation_required, Step).

certification_body_accreditation_part(Profile, AccreditedOn, CheckDate, Outcome) :-
    implements(eu_reg_2016_679_art_43_2),
    certification_body_date_step(AccreditedOn, CheckDate, DateStep),
    certification_body_period_step(AccreditedOn, CheckDate, PeriodStep),
    certification_body_revoked_step(Profile, RevokedStep),
    certification_body_entity_step(Profile, EntityStep),
    certification_body_conditions_step(Profile, ConditionsStep),
    certification_body_infringement_step(Profile, InfringementStep),
    walk_ladder([DateStep, PeriodStep, RevokedStep, EntityStep, ConditionsStep, InfringementStep], none, accreditation_conditions_met, Outcome).

certification_body_date_step(AccreditedOn, CheckDate, Step) :-
    implements(eu_reg_2016_679_art_43_4),
    start_date_step(AccreditedOn, CheckDate, not_yet_accredited, Step).

certification_body_period_step(AccreditedOn, CheckDate, Step) :-
    implements(eu_reg_2016_679_art_43_4),
    maximum_period_years(certification_body_accreditation, Years, _Citation),
    period_end_step(AccreditedOn, Years, CheckDate, Step).

certification_body_revoked_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_43_7),
    boolean_step(Profile, certification_body_accreditation_revoked, true, accreditation_revoked, Step).

certification_body_entity_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_43_1),
    key_state(Profile, certification_body_accrediting_entity, EntityState),
    accrediting_entity_outcome(EntityState, Step).

accrediting_entity_outcome(absent, absent(certification_body_accrediting_entity)).
accrediting_entity_outcome(value(other_entity), decides(not_accredited_by_entity_named_in_article_43_1)).
accrediting_entity_outcome(value(competent_supervisory_authority), passed).
accrediting_entity_outcome(value(national_accreditation_body), passed).
accrediting_entity_outcome(value(both_named_entities), passed).

certification_body_conditions_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_43_2),
    all_step(Profile, [certification_body_independence_and_expertise_demonstrated, certification_body_undertook_to_respect_approved_criteria, certification_body_issuing_review_and_withdrawal_procedures_established, certification_body_complaint_procedures_and_structures_established, certification_body_no_conflict_of_interests_demonstrated], accreditation_conditions_not_met, Step).

certification_body_infringement_step(Profile, Step) :-
    implements(eu_reg_2016_679_art_43_7),
    boolean_step(Profile, certification_body_actions_infringe_regulation, true, revocation_required, Step).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, value(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

boolean_step(Profile, Key, DecidingValue, Answer, Step) :-
    key_state(Profile, Key, State),
    step_outcome(State, Key, DecidingValue, Answer, Step).

step_outcome(absent, Key, _DecidingValue, _Answer, absent(Key)).
step_outcome(value(unsure), Key, _DecidingValue, _Answer, judgement(Key)).
step_outcome(value(DecidingValue), _Key, DecidingValue, Answer, decides(Answer)).
step_outcome(value(Value), _Key, DecidingValue, _Answer, passed) :-
    opposite_boolean(DecidingValue, Value).

opposite_boolean(true, false).
opposite_boolean(false, true).

scoped_boolean_step(false, _Profile, _Key, _DecidingValue, _Answer, passed).
scoped_boolean_step(true, Profile, Key, DecidingValue, Answer, Step) :-
    boolean_step(Profile, Key, DecidingValue, Answer, Step).

all_step(Profile, Keys, Answer, Step) :-
    maplist(key_state_pair(Profile), Keys, States),
    any_false_truth(States, AnyFalse),
    all_step_outcome(AnyFalse, States, Answer, Step).

key_state_pair(Profile, Key, Key - State) :-
    key_state(Profile, Key, State).

any_false_truth([], false).
any_false_truth([_Key - State|States], Truth) :-
    state_false_truth(State, StateFalse),
    any_false_truth(States, LaterFalse),
    truth_or(StateFalse, LaterFalse, Truth).

state_false_truth(absent, false).
state_false_truth(value(false), true).
state_false_truth(value(true), false).
state_false_truth(value(unsure), false).

all_step_outcome(true, _States, Answer, decides(Answer)).
all_step_outcome(false, States, _Answer, Step) :-
    first_absent_key(States, Absent),
    first_unsure_key(States, Unsure),
    all_open_outcome(Absent, Unsure, Step).

first_absent_key([], none).
first_absent_key([Key - absent|_States], found(Key)).
first_absent_key([_Key - value(_Value)|States], Found) :-
    first_absent_key(States, Found).

first_unsure_key([], none).
first_unsure_key([Key - value(unsure)|_States], found(Key)).
first_unsure_key([_Key - value(true)|States], Found) :-
    first_unsure_key(States, Found).
first_unsure_key([_Key - value(false)|States], Found) :-
    first_unsure_key(States, Found).
first_unsure_key([_Key - absent|States], Found) :-
    first_unsure_key(States, Found).

all_open_outcome(found(Key), _Unsure, absent(Key)).
all_open_outcome(none, found(Key), judgement(Key)).
all_open_outcome(none, none, passed).

truth_or(true, _Other, true).
truth_or(false, Other, Other).

truth_and(true, Other, Other).
truth_and(false, _Other, false).

all_true([], true).
all_true([Truth|Truths], Result) :-
    all_true(Truths, LaterTruth),
    truth_and(Truth, LaterTruth, Result).

walk_ladder([], none, FinalAnswer, answer(FinalAnswer)).
walk_ladder([], judged(Key), _FinalAnswer, open_judgement(Key)).
walk_ladder([passed|Steps], Remembered, FinalAnswer, Outcome) :-
    walk_ladder(Steps, Remembered, FinalAnswer, Outcome).
walk_ladder([decides(Answer)|_Steps], none, _FinalAnswer, answer(Answer)).
walk_ladder([decides(_Answer)|_Steps], judged(Key), _FinalAnswer, open_judgement(Key)).
walk_ladder([absent(Key)|_Steps], _Remembered, _FinalAnswer, open_absence(Key)).
walk_ladder([judgement(Key)|Steps], none, FinalAnswer, Outcome) :-
    walk_ladder(Steps, judged(Key), FinalAnswer, Outcome).
walk_ladder([judgement(_Later)|Steps], judged(Key), FinalAnswer, Outcome) :-
    walk_ladder(Steps, judged(Key), FinalAnswer, Outcome).

combine_parts(Outcomes, Combined) :-
    first_absence(Outcomes, Absence),
    first_judgement(Outcomes, Judgement),
    combined_outcome(Absence, Judgement, Outcomes, Combined).

first_absence([], none).
first_absence([open_absence(Key)|_Outcomes], found(Key)).
first_absence([answer(_Answer)|Outcomes], Found) :-
    first_absence(Outcomes, Found).
first_absence([open_judgement(_Key)|Outcomes], Found) :-
    first_absence(Outcomes, Found).

first_judgement([], none).
first_judgement([open_judgement(Key)|_Outcomes], found(Key)).
first_judgement([answer(_Answer)|Outcomes], Found) :-
    first_judgement(Outcomes, Found).
first_judgement([open_absence(_Key)|Outcomes], Found) :-
    first_judgement(Outcomes, Found).

combined_outcome(found(Key), _Judgement, _Outcomes, missing(Key)).
combined_outcome(none, found(Key), _Outcomes, review(Key)).
combined_outcome(none, none, Outcomes, answers(Answers)) :-
    maplist(outcome_answer, Outcomes, Answers).

outcome_answer(answer(Answer), Answer).

query_answer(_Query, missing(Key), _Profile, indeterminate([Key]), []).
query_answer(Query, review(Key), Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    referral_citation(Key, Citation),
    query_keys(Query, Keys),
    present_pairs(Keys, Profile, Pairs).
query_answer(Query, answers(Answers), _Profile, Result, Citations) :-
    final_result(Query, Answers, Result),
    query_citations(Query, Citations).

present_pairs([], _Profile, []).
present_pairs([Key|Keys], Profile, Pairs) :-
    key_state(Profile, Key, State),
    present_pairs(Keys, Profile, LaterPairs),
    add_pair(State, Key, LaterPairs, Pairs).

add_pair(absent, _Key, Pairs, Pairs).
add_pair(value(Value), Key, Pairs, [Key - Value|Pairs]).

body_truth(Body, false) :-
    var(Body).
body_truth(Body, Truth) :-
    nonvar(Body),
    memberd_t(Body, [monitoring_body, certification_body], Truth).

body_problems(true, []).
body_problems(false, [wrong_type(body)]).

date_problems(Term, Name, Problems) :-
    valid_date_truth(Term, Valid),
    date_problems_from(Valid, Name, Problems).

date_problems_from(true, _Name, []).
date_problems_from(false, Name, [wrong_type(Name)]).

valid_date_truth(Term, false) :-
    var(Term).
valid_date_truth(Term, false) :-
    nonvar(Term),
    Term \= date(_, _, _).
valid_date_truth(Term, Truth) :-
    nonvar(Term),
    Term = date(Year, Month, Day),
    integer_truth(Year, YearInteger),
    integer_truth(Month, MonthInteger),
    integer_truth(Day, DayInteger),
    all_true([YearInteger, MonthInteger, DayInteger], Integers),
    date_range_truth(Integers, Year, Month, Day, Truth).

integer_truth(Value, Truth) :-
    catch(integer_value_truth(Value, Truth), _Error, Truth = false).

integer_value_truth(Value, true) :-
    must_be(integer, Value).

date_range_truth(false, _Year, _Month, _Day, false).
date_range_truth(true, Year, Month, Day, Truth) :-
    range_truth(Year, 1, 9999, YearInRange),
    range_truth(Month, 1, 12, MonthInRange),
    month_day_truth(MonthInRange, Year, Month, Day, DayInRange),
    all_true([YearInRange, MonthInRange, DayInRange], Truth).

month_day_truth(false, _Year, _Month, _Day, false).
month_day_truth(true, Year, Month, Day, Truth) :-
    month_length(Year, Month, MonthDays),
    range_truth(Day, 1, MonthDays, Truth).

range_truth(Value, Lowest, Highest, true) :-
    Value #>= Lowest,
    Value #=< Highest.
range_truth(Value, Lowest, _Highest, false) :-
    Value #< Lowest.
range_truth(Value, _Lowest, Highest, false) :-
    Value #> Highest.

month_length(Year, 2, 29) :-
    leap_year_truth(Year, true).
month_length(Year, 2, 28) :-
    leap_year_truth(Year, false).
month_length(_Year, Month, MonthDays) :-
    month_days(Month, MonthDays).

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

leap_year_truth(Year, true) :-
    Year mod 400 #= 0.
leap_year_truth(Year, true) :-
    Year mod 4 #= 0,
    Year mod 100 #\= 0.
leap_year_truth(Year, false) :-
    Year mod 4 #\= 0.
leap_year_truth(Year, false) :-
    Year mod 100 #= 0,
    Year mod 400 #\= 0.

period_last_day(date(Year, Month, Day), Years, day(LastYear, Month, LastDayOfMonth)) :-
    LastYear #= Year + Years,
    month_length(LastYear, Month, MonthDays),
    LastDayOfMonth #= min(Day, MonthDays).

date_day(date(Year, Month, Day), day(Year, Month, Day)).

day_before_truth(First, Second, Truth) :-
    compare(Order, First, Second),
    order_before_truth(Order, Truth).

order_before_truth(<, true).
order_before_truth(=, false).
order_before_truth(>, false).

start_date_step(StartDate, CheckDate, Answer, Step) :-
    date_day(CheckDate, CheckDay),
    date_day(StartDate, StartDay),
    day_before_truth(CheckDay, StartDay, Before),
    date_step(Before, Answer, Step).

period_end_step(StartDate, Years, CheckDate, Step) :-
    period_last_day(StartDate, Years, LastDay),
    date_day(CheckDate, CheckDay),
    day_before_truth(LastDay, CheckDay, Ended),
    date_step(Ended, maximum_period_ended, Step).

date_step(true, Answer, decides(Answer)).
date_step(false, _Answer, passed).

not_yet_issued.

maximum_period_ended.

not_issued_by_competent_issuer.

criteria_not_approved.

issued_without_informing_supervisory_authority.

withdrawn.

withdrawal_required.

within_maximum_period.

not_relied_on_for_transfers.

transfer_conditions_not_met.

transfer_conditions_met.

article_41_not_applicable.

not_a_code_under_article_40_2.

code_not_approved.

monitoring_mechanisms_missing.

no_accredited_monitoring_body.

not_yet_accredited.

accreditation_revoked.

not_accredited_by_entity_named_in_article_43_1.

accreditation_conditions_not_met.

revocation_required.

accreditation_conditions_met.

take_appropriate_action_on_infringement.

inform_supervisory_authority_of_actions_and_reasons.

validity_answer(not_yet_issued).
validity_answer(maximum_period_ended).
validity_answer(not_issued_by_competent_issuer).
validity_answer(criteria_not_approved).
validity_answer(issued_without_informing_supervisory_authority).
validity_answer(withdrawn).
validity_answer(withdrawal_required).
validity_answer(within_maximum_period).

transfer_answer(not_relied_on_for_transfers).
transfer_answer(transfer_conditions_not_met).
transfer_answer(transfer_conditions_met).

monitoring_answer(article_41_not_applicable).
monitoring_answer(not_a_code_under_article_40_2).
monitoring_answer(code_not_approved).
monitoring_answer(monitoring_mechanisms_missing).
monitoring_answer(no_accredited_monitoring_body).
monitoring_answer(monitoring_by_accredited_body(Duties)) :-
    monitoring_body_duties(Duties).

certification_result(Validity, Transfer) :-
    validity_answer(Validity),
    transfer_answer(Transfer).

code_result(Monitoring, Transfer) :-
    monitoring_answer(Monitoring),
    transfer_answer(Transfer).

monitoring_by_accredited_body(Duties) :-
    monitoring_body_duties(Duties).

profile_key(Key) :-
    profile_contract_keys(Keys),
    member(Key, Keys).

indeterminate([Key]) :-
    profile_key(Key).

needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]) :-
    referral_citation(Key, Citation),
    clausal_is_list(Pairs).

open_textured(Key, Citation) :-
    referral_citation(Key, Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([Problem|Problems]) :-
    maplist(input_problem_term, [Problem|Problems]).

input_problem_term(duplicate_key(_Key)).
input_problem_term(wrong_type(_Name)).
input_problem_term(unknown_key(_Key)).

wrong_type(Name) :-
    profile_key(Name).
wrong_type(Name) :-
    argument_name(Name).

duplicate_key(Key) :-
    profile_key(Key).

gdpr_codes_and_certification_status_values([code_result, indeterminate, needs_legal_review, input_problems]).

decide_gdpr_codes_and_certification(Profile, gdpr_codes_and_certification_verdict(Result, Citations)) :-
    code_monitoring_status(Profile, Result, Citations).

gdpr_codes_and_certification_status(Profile, Status) :-
    decide_gdpr_codes_and_certification(Profile, gdpr_codes_and_certification_verdict(Result, _Citations)),
    result_status(Result, Status).

result_status(code_result(_Monitoring, _Transfer), code_result).
result_status(indeterminate(_Keys), indeterminate).
result_status(needs_legal_review(_Reason, _Context), needs_legal_review).
result_status(input_problems(_Problems), input_problems).

checklist_row(row(public_authority_processing, code_public_authority_step, cite(eu_reg_2016_679_art_41_6))).
checklist_row(row(code_preparation, code_preparation_step, cite(eu_reg_2016_679_art_40_2))).
checklist_row(row(code_approval, code_approval_step, cite(eu_reg_2016_679_art_40_5))).
checklist_row(row(monitoring_mechanisms, code_monitoring_mechanisms_step, cite(eu_reg_2016_679_art_40_4))).
checklist_row(row(accredited_monitoring_body, code_monitoring_body_step, cite(eu_reg_2016_679_art_41_1))).
checklist_row(row(transfer_adherence, code_adherence_step, cite(eu_reg_2016_679_art_40_3))).
checklist_row(row(transfer_conditions, code_transfer_conditions_step, cite(eu_reg_2016_679_art_40_9))).

gdpr_codes_and_certification_checklist(Profile, Items) :-
    gdpr_codes_and_certification_input_problems(Profile, []),
    findall(Row, checklist_row(Row), Rows),
    maplist(checklist_item(Profile), Rows, Items).

checklist_item(Profile, row(Identifier, StepPredicate, Citation), item(Identifier, Status, Citation)) :-
    call(StepPredicate, Profile, Step),
    step_status(Step, Status).

step_status(passed, met).
step_status(decides(Answer), unmet(Answer)).
step_status(absent(Key), unknown([Key])).
step_status(judgement(Key), unknown([Key])).

gdpr_codes_and_certification_decision_resolvable(Profile) :-
    decide_gdpr_codes_and_certification(Profile, _Verdict).

certification_fixture([attribute(certification_issuer, competent_supervisory_authority), attribute(certification_criteria_approved, true), attribute(certification_withdrawn, false), attribute(certification_requirements_not_met, false), attribute(certification_holder_not_subject_to_regulation, false)]).

monitoring_body_fixture([attribute(monitoring_body_accreditation_revoked, false), attribute(monitoring_body_independence_and_expertise_demonstrated, true), attribute(monitoring_body_eligibility_monitoring_and_review_procedures_established, true), attribute(monitoring_body_complaint_procedures_and_structures_established, true), attribute(monitoring_body_no_conflict_of_interests_demonstrated, true), attribute(monitoring_body_actions_infringe_regulation, false)]).

certification_body_fixture([attribute(certification_body_accreditation_revoked, false), attribute(certification_body_accrediting_entity, national_accreditation_body), attribute(certification_body_independence_and_expertise_demonstrated, true), attribute(certification_body_undertook_to_respect_approved_criteria, true), attribute(certification_body_issuing_review_and_withdrawal_procedures_established, true), attribute(certification_body_complaint_procedures_and_structures_established, true), attribute(certification_body_no_conflict_of_interests_demonstrated, true), attribute(certification_body_actions_infringe_regulation, false)]).

test(certification_within_period_once) :-
    certification_fixture(Profile),
    findall(Result, certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations), Results),
    Results == [certification_result(within_maximum_period, not_relied_on_for_transfers)].
test(certification_final_cites_article_42_4) :-
    certification_fixture(Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), _Result, Citations),
    member(cite(eu_reg_2016_679_art_42_4), Citations).
test(leap_day_start_ends_on_twenty_eighth) :-
    certification_fixture(Profile),
    certification_status(Profile, date(2024, 2, 29), date(2027, 2, 28), certification_result(within_maximum_period, _Transfer), _Citations).
test(leap_day_start_ended_on_first_of_march) :-
    certification_fixture(Profile),
    certification_status(Profile, date(2024, 2, 29), date(2027, 3, 1), certification_result(maximum_period_ended, _Transfer), _Citations).
test(check_before_issue_is_not_yet_issued) :-
    certification_fixture(Profile),
    certification_status(Profile, date(2024, 1, 1), date(2023, 12, 31), certification_result(not_yet_issued, not_relied_on_for_transfers), _Citations).
test(absent_issuer_is_named) :-
    certification_status([attribute(certification_holder_not_subject_to_regulation, false)], date(2024, 1, 1), date(2025, 1, 1), Result, Citations),
    Result == indeterminate([certification_issuer]),
    Citations == [].
test(certification_body_issuer_needs_accreditation_key) :-
    certification_status([attribute(certification_issuer, certification_body), attribute(certification_holder_not_subject_to_regulation, false)], date(2024, 1, 1), date(2025, 1, 1), Result, _Citations),
    Result == indeterminate([certification_body_accredited]).
test(unsure_requirements_are_referred) :-
    Profile = [attribute(certification_issuer, competent_supervisory_authority), attribute(certification_criteria_approved, true), attribute(certification_withdrawn, false), attribute(certification_requirements_not_met, unsure), attribute(certification_holder_not_subject_to_regulation, false)],
    certification_status(Profile, date(2024, 1, 1), date(2025, 1, 1), Result, Citations),
    Result == needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)), [inputs_relied_on([certification_issuer - competent_supervisory_authority, certification_criteria_approved - true, certification_withdrawn - false, certification_requirements_not_met - unsure, certification_holder_not_subject_to_regulation - false])]),
    Citations == [].
test(invalid_issue_date_is_wrong_type) :-
    certification_fixture(Profile),
    certification_status(Profile, date(2023, 2, 29), date(2025, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(issued_on)]),
    Citations == [].
test(bad_profile_and_bad_check_date) :-
    certification_status(nonsense, date(2024, 1, 1), _CheckDate, Result, _Citations),
    Result == input_problems([wrong_type(profile), wrong_type(check_date)]).
test(withdrawn_beside_transfer_conditions_not_met) :-
    Profile = [attribute(certification_issuer, competent_supervisory_authority), attribute(certification_criteria_approved, true), attribute(certification_withdrawn, true), attribute(certification_holder_not_subject_to_regulation, true), attribute(certification_holder_binding_commitments_made, false)],
    certification_status(Profile, date(2024, 1, 1), date(2025, 1, 1), certification_result(withdrawn, transfer_conditions_not_met), _Citations).
test(public_authority_code_once) :-
    Profile = [attribute(processing_by_public_authority_or_body, true), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)],
    findall(Result, code_monitoring_status(Profile, Result, _Citations), Results),
    Results == [code_result(article_41_not_applicable, not_relied_on_for_transfers)].
test(full_code_names_the_duties) :-
    Profile = [attribute(processing_by_public_authority_or_body, false), attribute(code_prepared_by_body_representing_controllers_or_processors, true), attribute(code_approved_by_competent_supervisory_authority, true), attribute(code_contains_monitoring_mechanisms, true), attribute(monitoring_body_accredited, true), attribute(code_adhered_to_by_party_not_subject_to_regulation, true), attribute(code_has_general_validity, true), attribute(code_adherent_binding_commitments_made, true)],
    code_monitoring_status(Profile, Result, _Citations),
    Result == code_result(monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons]), transfer_conditions_met).
test(later_false_does_not_decide_over_earlier_unsure) :-
    Profile = [attribute(processing_by_public_authority_or_body, false), attribute(code_prepared_by_body_representing_controllers_or_processors, unsure), attribute(code_approved_by_competent_supervisory_authority, false), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)],
    code_monitoring_status(Profile, Result, _Citations),
    Result == needs_legal_review(open_textured(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)), [inputs_relied_on([processing_by_public_authority_or_body - false, code_prepared_by_body_representing_controllers_or_processors - unsure, code_approved_by_competent_supervisory_authority - false, code_adhered_to_by_party_not_subject_to_regulation - false])]).
test(monitoring_body_conditions_met_once) :-
    monitoring_body_fixture(Profile),
    findall(Result, accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, _Citations), Results),
    Results == [accreditation_conditions_met].
test(monitoring_body_false_point_decides_over_unsure) :-
    Profile = [attribute(monitoring_body_accreditation_revoked, false), attribute(monitoring_body_independence_and_expertise_demonstrated, unsure), attribute(monitoring_body_eligibility_monitoring_and_review_procedures_established, false)],
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2021, 1, 1), accreditation_conditions_not_met, _Citations).
test(monitoring_body_unsure_point_referred_over_infringement) :-
    Profile = [attribute(monitoring_body_accreditation_revoked, false), attribute(monitoring_body_independence_and_expertise_demonstrated, unsure), attribute(monitoring_body_eligibility_monitoring_and_review_procedures_established, true), attribute(monitoring_body_complaint_procedures_and_structures_established, true), attribute(monitoring_body_no_conflict_of_interests_demonstrated, true), attribute(monitoring_body_actions_infringe_regulation, true)],
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2021, 1, 1), Result, _Citations),
    Result = needs_legal_review(open_textured(monitoring_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_41_2_a)), [inputs_relied_on(Pairs)]),
    length(Pairs, 6).
test(certification_body_last_day_is_within) :-
    certification_body_fixture(Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), accreditation_conditions_met, _Citations).
test(certification_body_after_five_years_ended) :-
    certification_body_fixture(Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 2), maximum_period_ended, _Citations).
test(certification_body_other_entity) :-
    accreditation_status([attribute(certification_body_accreditation_revoked, false), attribute(certification_body_accrediting_entity, other_entity)], certification_body, date(2020, 1, 1), date(2021, 1, 1), not_accredited_by_entity_named_in_article_43_1, _Citations).
test(wrong_body_is_wrong_type) :-
    accreditation_status([], auditor, date(2020, 1, 1), date(2021, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(body)]),
    Citations == [].
test(unbound_body_is_wrong_type) :-
    accreditation_status([], _Body, date(2020, 1, 1), date(2021, 1, 1), input_problems([wrong_type(body)]), []).
test(checklist_carries_citations) :-
    gdpr_codes_and_certification_checklist([attribute(processing_by_public_authority_or_body, true)], Items),
    member(item(public_authority_processing, unmet(article_41_not_applicable), cite(eu_reg_2016_679_art_41_6)), Items).
test(facade_status_is_indeterminate_for_empty_profile) :-
    gdpr_codes_and_certification_status([], indeterminate).

test(certification_within_is_not_ended, fail) :-
    certification_fixture(Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), certification_result(maximum_period_ended, _Transfer), _Citations).
