% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [certification_status/5, code_monitoring_status/3, accreditation_status/6, decide_gdpr_codes_and_certification/2, gdpr_codes_and_certification_status/2, gdpr_codes_and_certification_checklist/2, gdpr_codes_and_certification_decision_resolvable/1, gdpr_codes_and_certification_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_subject/1, gdpr_codes_and_certification_profile_for/2, gdpr_codes_and_certification_assess/2]).

accredited_body_monitoring(monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons])).

code_pairs(Prepared, Approved, [processing_by_public_authority_or_body - false, code_prepared_by_body_representing_controllers_or_processors - Prepared, code_approved_by_competent_supervisory_authority - Approved, code_contains_monitoring_mechanisms - true, monitoring_body_accredited - true, code_adhered_to_by_party_not_subject_to_regulation - false]).

monitoring_body_pairs(Independence, NoConflict, Infringement, [monitoring_body_accreditation_revoked - false, monitoring_body_independence_and_expertise_demonstrated - Independence, monitoring_body_eligibility_monitoring_and_review_procedures_established - true, monitoring_body_complaint_procedures_and_structures_established - true, monitoring_body_no_conflict_of_interests_demonstrated - NoConflict, monitoring_body_actions_infringe_regulation - Infringement]).

certification_body_pairs(Independence, NoConflict, Infringement, [certification_body_accreditation_revoked - false, certification_body_accrediting_entity - national_accreditation_body, certification_body_independence_and_expertise_demonstrated - Independence, certification_body_undertook_to_respect_approved_criteria - true, certification_body_issuing_review_and_withdrawal_procedures_established - true, certification_body_complaint_procedures_and_structures_established - true, certification_body_no_conflict_of_interests_demonstrated - NoConflict, certification_body_actions_infringe_regulation - Infringement]).

expected_result(certification_within_maximum_period, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_on_last_day_of_period, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_day_after_last_day_of_period, certification_result(maximum_period_ended, not_relied_on_for_transfers)).
expected_result(certification_leap_day_start_on_last_day, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_leap_day_start_day_after_last_day, certification_result(maximum_period_ended, not_relied_on_for_transfers)).
expected_result(certification_checked_on_issue_day, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_checked_day_before_issue, certification_result(not_yet_issued, not_relied_on_for_transfers)).
expected_result(certification_period_ending_beyond_year_9999, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_by_other_issuer, certification_result(not_issued_by_competent_issuer, not_relied_on_for_transfers)).
expected_result(certification_by_accredited_certification_body, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_by_unaccredited_certification_body, certification_result(not_issued_by_competent_issuer, not_relied_on_for_transfers)).
expected_result(certification_issued_without_informing_authority, certification_result(issued_without_informing_supervisory_authority, not_relied_on_for_transfers)).
expected_result(certification_criteria_not_approved, certification_result(criteria_not_approved, not_relied_on_for_transfers)).
expected_result(certification_withdrawn_by_issuer, certification_result(withdrawn, not_relied_on_for_transfers)).
expected_result(certification_requirements_no_longer_met, certification_result(withdrawal_required, not_relied_on_for_transfers)).
expected_result(certification_requirements_unsure, needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)), [inputs_relied_on([certification_issuer - competent_supervisory_authority, certification_criteria_approved - true, certification_withdrawn - false, certification_requirements_not_met - unsure, certification_holder_not_subject_to_regulation - false])])).
expected_result(certification_transfer_conditions_met, certification_result(within_maximum_period, transfer_conditions_met)).
expected_result(certification_transfer_without_commitments, certification_result(within_maximum_period, transfer_conditions_not_met)).
expected_result(certification_transfer_criteria_not_approved, certification_result(criteria_not_approved, transfer_conditions_not_met)).
expected_result(certification_withdrawn_beside_transfer_conditions_met, certification_result(withdrawn, transfer_conditions_met)).
expected_result(certification_issuer_missing, indeterminate([certification_issuer])).
expected_result(certification_body_accreditation_key_missing, indeterminate([certification_body_accredited])).
expected_result(certification_transfer_commitments_missing, indeterminate([certification_holder_binding_commitments_made])).
expected_result(certification_transfer_absence_beats_validity_judgement, indeterminate([certification_holder_not_subject_to_regulation])).
expected_result(certification_with_unread_code_keys, certification_result(within_maximum_period, not_relied_on_for_transfers)).
expected_result(certification_invalid_issue_date, input_problems([wrong_type(issued_on)])).
expected_result(certification_check_date_beyond_year_9999, input_problems([wrong_type(check_date)])).
expected_result(certification_duplicate_key, input_problems([duplicate_key(certification_withdrawn)])).
expected_result(certification_attested_value, input_problems([wrong_type(certification_withdrawn)])).
expected_result(certification_unknown_key, input_problems([unknown_key(certification_seal_colour)])).
expected_result(code_monitored_by_accredited_body, code_result(Monitoring, not_relied_on_for_transfers)) :-
    accredited_body_monitoring(Monitoring).
expected_result(code_for_public_authority_processing, code_result(article_41_not_applicable, not_relied_on_for_transfers)).
expected_result(code_not_prepared_by_representative_body, code_result(not_a_code_under_article_40_2, not_relied_on_for_transfers)).
expected_result(code_without_approval, code_result(code_not_approved, not_relied_on_for_transfers)).
expected_result(code_without_monitoring_mechanisms, code_result(monitoring_mechanisms_missing, not_relied_on_for_transfers)).
expected_result(code_without_accredited_monitoring_body, code_result(no_accredited_monitoring_body, not_relied_on_for_transfers)).
expected_result(code_transfer_conditions_met, code_result(Monitoring, transfer_conditions_met)) :-
    accredited_body_monitoring(Monitoring).
expected_result(code_transfer_without_general_validity, code_result(Monitoring, transfer_conditions_not_met)) :-
    accredited_body_monitoring(Monitoring).
expected_result(code_transfer_adherence_missing, indeterminate([code_adhered_to_by_party_not_subject_to_regulation])).
expected_result(code_preparation_unsure, needs_legal_review(open_textured(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)), [inputs_relied_on(Pairs)])) :-
    code_pairs(unsure, true, Pairs).
expected_result(code_preparation_unsure_then_approval_missing, indeterminate([code_approved_by_competent_supervisory_authority])).
expected_result(code_preparation_unsure_then_not_approved, needs_legal_review(open_textured(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)), [inputs_relied_on(Pairs)])) :-
    code_pairs(unsure, false, Pairs).
expected_result(code_for_public_authority_beside_monitoring_body, code_result(article_41_not_applicable, not_relied_on_for_transfers)).
expected_result(monitoring_body_conditions_met, accreditation_conditions_met).
expected_result(monitoring_body_checked_on_accreditation_day, accreditation_conditions_met).
expected_result(monitoring_body_checked_day_before_accreditation, not_yet_accredited).
expected_result(monitoring_body_with_revoked_accreditation, accreditation_revoked).
expected_result(monitoring_body_complaint_procedures_missing, accreditation_conditions_not_met).
expected_result(monitoring_body_with_infringing_actions, revocation_required).
expected_result(monitoring_body_independence_unsure, needs_legal_review(open_textured(monitoring_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_41_2_a)), [inputs_relied_on(Pairs)])) :-
    monitoring_body_pairs(unsure, true, false, Pairs).
expected_result(monitoring_body_no_conflict_unsure, needs_legal_review(open_textured(monitoring_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_41_2_d)), [inputs_relied_on(Pairs)])) :-
    monitoring_body_pairs(true, unsure, false, Pairs).
expected_result(monitoring_body_infringement_unsure, needs_legal_review(open_textured(monitoring_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_41_5)), [inputs_relied_on(Pairs)])) :-
    monitoring_body_pairs(true, true, unsure, Pairs).
expected_result(monitoring_body_revocation_key_missing, indeterminate([monitoring_body_accreditation_revoked])).
expected_result(monitoring_body_beside_public_authority_code, accreditation_conditions_met).
expected_result(certification_body_conditions_met_on_last_day, accreditation_conditions_met).
expected_result(certification_body_day_after_last_day, maximum_period_ended).
expected_result(certification_body_checked_day_before_accreditation, not_yet_accredited).
expected_result(certification_body_leap_day_start_on_last_day, accreditation_conditions_met).
expected_result(certification_body_leap_day_start_day_after_last_day, maximum_period_ended).
expected_result(certification_body_with_revoked_accreditation, accreditation_revoked).
expected_result(certification_body_accredited_by_other_entity, not_accredited_by_entity_named_in_article_43_1).
expected_result(certification_body_accredited_by_both_named_entities, accreditation_conditions_met).
expected_result(certification_body_accrediting_entity_missing, indeterminate([certification_body_accrediting_entity])).
expected_result(certification_body_conflict_of_interests_not_excluded, accreditation_conditions_not_met).
expected_result(certification_body_with_infringing_actions, revocation_required).
expected_result(certification_body_independence_unsure, needs_legal_review(open_textured(certification_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_43_2_a)), [inputs_relied_on(Pairs)])) :-
    certification_body_pairs(unsure, true, false, Pairs).
expected_result(certification_body_no_conflict_unsure, needs_legal_review(open_textured(certification_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_43_2_e)), [inputs_relied_on(Pairs)])) :-
    certification_body_pairs(true, unsure, false, Pairs).
expected_result(certification_body_infringement_unsure, needs_legal_review(open_textured(certification_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_43_7)), [inputs_relied_on(Pairs)])) :-
    certification_body_pairs(true, true, unsure, Pairs).
expected_result(certification_body_false_point_beside_unsure, accreditation_conditions_not_met).
expected_result(certification_body_unknown_body_argument, input_problems([wrong_type(body)])).

profile_problem_subjects([certification_duplicate_key, certification_attested_value, certification_unknown_key]).

all_subjects(Subjects) :-
    findall(Subject, gdpr_codes_and_certification_subject(Subject), Subjects).

resolves_to_expected(Subject) :-
    expected_result(Subject, Expected),
    findall(Result, gdpr_codes_and_certification_assess(Subject, gdpr_codes_and_certification_verdict(Result, _Citations)), Results),
    Results == [Expected].

result_kind(input_problems(_Problems), open).
result_kind(indeterminate(_Keys), open).
result_kind(needs_legal_review(_Reason, _Context), open).
result_kind(certification_result(_Validity, _Transfer), final).
result_kind(code_result(_Monitoring, _Transfer), final).
result_kind(Result, final) :-
    atom(Result).

citations_for_kind(final, [_Citation|_Citations]).
citations_for_kind(open, []).

citations_match_kind(Subject) :-
    gdpr_codes_and_certification_assess(Subject, gdpr_codes_and_certification_verdict(Result, Citations)),
    result_kind(Result, Kind),
    citations_for_kind(Kind, Citations).

item_carries_citation(item(_Identifier, _Status, cite(_Key))).

checklist_has_cited_items(Subject) :-
    gdpr_codes_and_certification_profile_for(Subject, Profile),
    gdpr_codes_and_certification_checklist(Profile, Items),
    Items = [_FirstItem|_OtherItems],
    maplist(item_carries_citation, Items).

status_is_declared(Subject) :-
    gdpr_codes_and_certification_profile_for(Subject, Profile),
    gdpr_codes_and_certification_status(Profile, Status),
    gdpr_codes_and_certification_status_values(StatusValues),
    member(Status, StatusValues).

decision_is_resolvable(Subject) :-
    gdpr_codes_and_certification_profile_for(Subject, Profile),
    gdpr_codes_and_certification_decision_resolvable(Profile).

verdict_of(Subject, Result) :-
    gdpr_codes_and_certification_assess(Subject, gdpr_codes_and_certification_verdict(Result, _Citations)).

direct_base(certification, [attribute(certification_issuer, competent_supervisory_authority), attribute(certification_criteria_approved, true), attribute(certification_withdrawn, false), attribute(certification_requirements_not_met, false), attribute(certification_holder_not_subject_to_regulation, false)]).
direct_base(certification_body_issuer, [attribute(certification_issuer, certification_body), attribute(certification_body_accredited, true), attribute(certification_criteria_approved, true), attribute(supervisory_authority_informed_before_issue_or_renewal, true), attribute(certification_withdrawn, false), attribute(certification_requirements_not_met, false), attribute(certification_holder_not_subject_to_regulation, false)]).
direct_base(code, [attribute(processing_by_public_authority_or_body, false), attribute(code_prepared_by_body_representing_controllers_or_processors, true), attribute(code_approved_by_competent_supervisory_authority, true), attribute(code_contains_monitoring_mechanisms, true), attribute(monitoring_body_accredited, true), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)]).
direct_base(monitoring_body, [attribute(monitoring_body_accreditation_revoked, false), attribute(monitoring_body_independence_and_expertise_demonstrated, true), attribute(monitoring_body_eligibility_monitoring_and_review_procedures_established, true), attribute(monitoring_body_complaint_procedures_and_structures_established, true), attribute(monitoring_body_no_conflict_of_interests_demonstrated, true), attribute(monitoring_body_actions_infringe_regulation, false)]).
direct_base(certification_body, [attribute(certification_body_accreditation_revoked, false), attribute(certification_body_accrediting_entity, national_accreditation_body), attribute(certification_body_independence_and_expertise_demonstrated, true), attribute(certification_body_undertook_to_respect_approved_criteria, true), attribute(certification_body_issuing_review_and_withdrawal_procedures_established, true), attribute(certification_body_complaint_procedures_and_structures_established, true), attribute(certification_body_no_conflict_of_interests_demonstrated, true), attribute(certification_body_actions_infringe_regulation, false)]).

replaced([], _Key, _Value, []).
replaced([attribute(Key, _Old)|Attributes], Key, Value, [attribute(Key, Value)|Rest]) :-
    replaced(Attributes, Key, Value, Rest).
replaced([attribute(OtherKey, OtherValue)|Attributes], Key, Value, [attribute(OtherKey, OtherValue)|Rest]) :-
    dif(OtherKey, Key),
    replaced(Attributes, Key, Value, Rest).

dropped([], _Key, []).
dropped([attribute(Key, _Value)|Attributes], Key, Rest) :-
    dropped(Attributes, Key, Rest).
dropped([attribute(OtherKey, OtherValue)|Attributes], Key, [attribute(OtherKey, OtherValue)|Rest]) :-
    dif(OtherKey, Key),
    dropped(Attributes, Key, Rest).

variant(BaseName, Key, Value, Profile) :-
    direct_base(BaseName, Base),
    replaced(Base, Key, Value, Profile).

test(every_subject_has_exactly_one_expected_row) :-
    all_subjects(Subjects),
    sort(Subjects, SortedSubjects),
    length(Subjects, Count),
    length(SortedSubjects, Count),
    findall(Named, expected_result(Named, _Expected), NamedSubjects),
    sort(NamedSubjects, SortedNamed),
    SortedNamed == SortedSubjects.
test(every_subject_resolves_to_its_expected_answer_once) :-
    all_subjects(Subjects),
    maplist(resolves_to_expected, Subjects).
test(final_answers_cite_and_open_answers_do_not) :-
    all_subjects(Subjects),
    maplist(citations_match_kind, Subjects).
test(every_well_formed_profile_has_a_cited_checklist) :-
    all_subjects(Subjects),
    profile_problem_subjects(ProblemSubjects),
    subtract(Subjects, ProblemSubjects, WellFormedSubjects),
    maplist(checklist_has_cited_items, WellFormedSubjects).
test(every_status_is_a_declared_status_value) :-
    all_subjects(Subjects),
    maplist(status_is_declared, Subjects).
test(every_profile_is_resolvable) :-
    all_subjects(Subjects),
    maplist(decision_is_resolvable, Subjects).
test(decide_answers_the_code_query_as_assess_does) :-
    gdpr_codes_and_certification_profile_for(code_transfer_conditions_met, Profile),
    decide_gdpr_codes_and_certification(Profile, Verdict),
    gdpr_codes_and_certification_assess(code_transfer_conditions_met, Verdict).
test(certification_final_citations_hold_article_42_4) :-
    gdpr_codes_and_certification_assess(certification_within_maximum_period, gdpr_codes_and_certification_verdict(_Result, Citations)),
    member(cite(eu_reg_2016_679_art_42_4), Citations).
test(monitoring_body_final_citations_hold_article_41_1) :-
    gdpr_codes_and_certification_assess(monitoring_body_conditions_met, gdpr_codes_and_certification_verdict(_Result, Citations)),
    member(cite(eu_reg_2016_679_art_41_1), Citations).
test(certification_status_within_maximum_period_once) :-
    direct_base(certification, Profile),
    findall(Result - Citations, certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == certification_result(within_maximum_period, not_relied_on_for_transfers),
    member(cite(eu_reg_2016_679_art_42_5), Citations).
test(certification_status_not_yet_issued) :-
    direct_base(certification, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2023, 12, 31), Result, _Citations),
    Result == certification_result(not_yet_issued, not_relied_on_for_transfers).
test(certification_status_maximum_period_ended) :-
    direct_base(certification, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2027, 1, 2), Result, _Citations),
    Result == certification_result(maximum_period_ended, not_relied_on_for_transfers).
test(certification_status_not_issued_by_competent_issuer) :-
    variant(certification, certification_issuer, other_issuer, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(not_issued_by_competent_issuer, not_relied_on_for_transfers).
test(certification_status_unaccredited_body_is_not_competent) :-
    variant(certification_body_issuer, certification_body_accredited, false, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(not_issued_by_competent_issuer, not_relied_on_for_transfers).
test(certification_status_criteria_not_approved) :-
    variant(certification, certification_criteria_approved, false, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(criteria_not_approved, not_relied_on_for_transfers).
test(certification_status_issued_without_informing_supervisory_authority) :-
    variant(certification_body_issuer, supervisory_authority_informed_before_issue_or_renewal, false, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(issued_without_informing_supervisory_authority, not_relied_on_for_transfers).
test(certification_status_withdrawn) :-
    variant(certification, certification_withdrawn, true, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(withdrawn, not_relied_on_for_transfers).
test(certification_status_withdrawal_required) :-
    variant(certification, certification_requirements_not_met, true, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(withdrawal_required, not_relied_on_for_transfers).
test(certification_status_transfer_conditions_met) :-
    variant(certification, certification_holder_not_subject_to_regulation, true, Holder),
    append(Holder, [attribute(certification_holder_binding_commitments_made, true)], Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(within_maximum_period, transfer_conditions_met).
test(certification_status_transfer_conditions_not_met) :-
    variant(certification, certification_holder_not_subject_to_regulation, true, Holder),
    append(Holder, [attribute(certification_holder_binding_commitments_made, false)], Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, _Citations),
    Result == certification_result(within_maximum_period, transfer_conditions_not_met).
test(certification_status_indeterminate_names_the_issuer) :-
    direct_base(certification, Base),
    dropped(Base, certification_issuer, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, Citations),
    Result == indeterminate([certification_issuer]),
    Citations == [].
test(certification_status_unsure_requirements_are_referred) :-
    variant(certification, certification_requirements_not_met, unsure, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2026, 12, 31), Result, Citations),
    Result = needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)), [inputs_relied_on(Pairs)]),
    length(Pairs, 5),
    Citations == [].
test(certification_status_input_problems_on_invalid_date) :-
    direct_base(certification, Profile),
    certification_status(Profile, date(2023, 2, 29), date(2025, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(issued_on)]),
    Citations == [].
test(code_monitoring_status_monitoring_by_accredited_body_once) :-
    direct_base(code, Profile),
    findall(Result - Citations, code_monitoring_status(Profile, Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == code_result(monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons]), not_relied_on_for_transfers),
    member(cite(eu_reg_2016_679_art_41_4), Citations).
test(code_monitoring_status_article_41_not_applicable) :-
    variant(code, processing_by_public_authority_or_body, true, Profile),
    code_monitoring_status(Profile, Result, _Citations),
    Result == code_result(article_41_not_applicable, not_relied_on_for_transfers).
test(code_monitoring_status_not_a_code_under_article_40_2) :-
    variant(code, code_prepared_by_body_representing_controllers_or_processors, false, Profile),
    code_monitoring_status(Profile, Result, _Citations),
    Result == code_result(not_a_code_under_article_40_2, not_relied_on_for_transfers).
test(code_monitoring_status_code_not_approved) :-
    variant(code, code_approved_by_competent_supervisory_authority, false, Profile),
    code_monitoring_status(Profile, Result, _Citations),
    Result == code_result(code_not_approved, not_relied_on_for_transfers).
test(code_monitoring_status_monitoring_mechanisms_missing) :-
    variant(code, code_contains_monitoring_mechanisms, false, Profile),
    code_monitoring_status(Profile, Result, _Citations),
    Result == code_result(monitoring_mechanisms_missing, not_relied_on_for_transfers).
test(code_monitoring_status_no_accredited_monitoring_body) :-
    variant(code, monitoring_body_accredited, false, Profile),
    code_monitoring_status(Profile, Result, _Citations),
    Result == code_result(no_accredited_monitoring_body, not_relied_on_for_transfers).
test(code_monitoring_status_transfer_conditions_met) :-
    variant(code, code_adhered_to_by_party_not_subject_to_regulation, true, Adhered),
    append(Adhered, [attribute(code_has_general_validity, true), attribute(code_adherent_binding_commitments_made, true)], Profile),
    code_monitoring_status(Profile, code_result(_Monitoring, Transfer), _Citations),
    Transfer == transfer_conditions_met.
test(code_monitoring_status_transfer_conditions_not_met) :-
    variant(code, code_adhered_to_by_party_not_subject_to_regulation, true, Adhered),
    append(Adhered, [attribute(code_has_general_validity, false), attribute(code_adherent_binding_commitments_made, true)], Profile),
    code_monitoring_status(Profile, code_result(_Monitoring, Transfer), _Citations),
    Transfer == transfer_conditions_not_met.
test(code_monitoring_status_indeterminate) :-
    direct_base(code, Base),
    dropped(Base, code_adhered_to_by_party_not_subject_to_regulation, Profile),
    code_monitoring_status(Profile, Result, Citations),
    Result == indeterminate([code_adhered_to_by_party_not_subject_to_regulation]),
    Citations == [].
test(code_monitoring_status_unsure_preparation_is_referred) :-
    variant(code, code_prepared_by_body_representing_controllers_or_processors, unsure, Profile),
    code_monitoring_status(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)), [inputs_relied_on(_Pairs)]),
    Citations == [].
test(code_monitoring_status_input_problems) :-
    code_monitoring_status([attribute(code_has_general_validity, unsure)], Result, Citations),
    Result == input_problems([wrong_type(code_has_general_validity)]),
    Citations == [].
test(accreditation_status_monitoring_body_conditions_met_once) :-
    direct_base(monitoring_body, Profile),
    findall(Result - Citations, accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, Citations), Answers),
    Answers = [Result - Citations],
    Result == accreditation_conditions_met,
    member(cite(eu_reg_2016_679_art_41_5), Citations).
test(accreditation_status_monitoring_body_not_yet_accredited) :-
    direct_base(monitoring_body, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2019, 12, 31), Result, _Citations),
    Result == not_yet_accredited.
test(accreditation_status_monitoring_body_revoked) :-
    variant(monitoring_body, monitoring_body_accreditation_revoked, true, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, _Citations),
    Result == accreditation_revoked.
test(accreditation_status_monitoring_body_conditions_not_met) :-
    variant(monitoring_body, monitoring_body_eligibility_monitoring_and_review_procedures_established, false, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, _Citations),
    Result == accreditation_conditions_not_met.
test(accreditation_status_monitoring_body_revocation_required) :-
    variant(monitoring_body, monitoring_body_actions_infringe_regulation, true, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, _Citations),
    Result == revocation_required.
test(accreditation_status_monitoring_body_unsure_is_referred) :-
    variant(monitoring_body, monitoring_body_no_conflict_of_interests_demonstrated, unsure, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, Citations),
    Result = needs_legal_review(open_textured(monitoring_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_41_2_d)), [inputs_relied_on(Pairs)]),
    length(Pairs, 6),
    Citations == [].
test(accreditation_status_monitoring_body_indeterminate) :-
    direct_base(monitoring_body, Base),
    dropped(Base, monitoring_body_accreditation_revoked, Profile),
    accreditation_status(Profile, monitoring_body, date(2020, 1, 1), date(2030, 1, 1), Result, Citations),
    Result == indeterminate([monitoring_body_accreditation_revoked]),
    Citations == [].
test(accreditation_status_certification_body_conditions_met_on_last_day) :-
    direct_base(certification_body, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, Citations),
    Result == accreditation_conditions_met,
    member(cite(eu_reg_2016_679_art_43_4), Citations).
test(accreditation_status_certification_body_maximum_period_ended) :-
    direct_base(certification_body, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 2), Result, _Citations),
    Result == maximum_period_ended.
test(accreditation_status_certification_body_not_yet_accredited) :-
    direct_base(certification_body, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2019, 12, 31), Result, _Citations),
    Result == not_yet_accredited.
test(accreditation_status_certification_body_revoked) :-
    variant(certification_body, certification_body_accreditation_revoked, true, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, _Citations),
    Result == accreditation_revoked.
test(accreditation_status_certification_body_other_entity) :-
    variant(certification_body, certification_body_accrediting_entity, other_entity, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, _Citations),
    Result == not_accredited_by_entity_named_in_article_43_1.
test(accreditation_status_certification_body_conditions_not_met) :-
    variant(certification_body, certification_body_undertook_to_respect_approved_criteria, false, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, _Citations),
    Result == accreditation_conditions_not_met.
test(accreditation_status_certification_body_revocation_required) :-
    variant(certification_body, certification_body_actions_infringe_regulation, true, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, _Citations),
    Result == revocation_required.
test(accreditation_status_certification_body_unsure_is_referred) :-
    variant(certification_body, certification_body_actions_infringe_regulation, unsure, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, Citations),
    Result = needs_legal_review(open_textured(certification_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_43_7)), [inputs_relied_on(Pairs)]),
    length(Pairs, 8),
    Citations == [].
test(accreditation_status_certification_body_indeterminate) :-
    direct_base(certification_body, Base),
    dropped(Base, certification_body_accrediting_entity, Profile),
    accreditation_status(Profile, certification_body, date(2020, 1, 1), date(2025, 1, 1), Result, Citations),
    Result == indeterminate([certification_body_accrediting_entity]),
    Citations == [].
test(accreditation_status_wrong_body_is_input_problem) :-
    accreditation_status([], auditor, date(2020, 1, 1), date(2025, 1, 1), Result, Citations),
    Result == input_problems([wrong_type(body)]),
    Citations == [].
test(certification_last_day_is_within) :-
    verdict_of(certification_on_last_day_of_period, certification_result(within_maximum_period, not_relied_on_for_transfers)).
test(certification_day_after_has_ended) :-
    verdict_of(certification_day_after_last_day_of_period, certification_result(maximum_period_ended, not_relied_on_for_transfers)).
test(certification_leap_start_ends_on_twenty_eighth) :-
    verdict_of(certification_leap_day_start_on_last_day, certification_result(within_maximum_period, _Transfer)).
test(certification_leap_start_ended_on_first_of_march) :-
    verdict_of(certification_leap_day_start_day_after_last_day, certification_result(maximum_period_ended, _Transfer)).
test(certification_issue_day_is_within) :-
    verdict_of(certification_checked_on_issue_day, certification_result(within_maximum_period, _Transfer)).
test(certification_day_before_issue_is_not_yet_issued) :-
    verdict_of(certification_checked_day_before_issue, certification_result(not_yet_issued, _Transfer)).
test(certification_beyond_year_9999_raises_nothing) :-
    verdict_of(certification_period_ending_beyond_year_9999, certification_result(within_maximum_period, _Transfer)).
test(certification_by_other_issuer_is_not_competent) :-
    verdict_of(certification_by_other_issuer, certification_result(not_issued_by_competent_issuer, _Transfer)).
test(certification_by_accredited_body_is_within) :-
    verdict_of(certification_by_accredited_certification_body, certification_result(within_maximum_period, _Transfer)).
test(certification_by_unaccredited_body_is_not_competent) :-
    verdict_of(certification_by_unaccredited_certification_body, certification_result(not_issued_by_competent_issuer, _Transfer)).
test(withdrawn_certification_can_still_meet_transfer_conditions) :-
    verdict_of(certification_withdrawn_beside_transfer_conditions_met, certification_result(withdrawn, transfer_conditions_met)).
test(unread_code_keys_do_not_change_the_certification_answer) :-
    verdict_of(certification_within_maximum_period, Plain),
    verdict_of(certification_with_unread_code_keys, WithCodeKeys),
    Plain == WithCodeKeys.
test(code_with_accredited_body_names_the_duties) :-
    verdict_of(code_monitored_by_accredited_body, code_result(monitoring_by_accredited_body([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons]), not_relied_on_for_transfers)).
test(public_authority_code_is_article_41_not_applicable) :-
    verdict_of(code_for_public_authority_processing, code_result(article_41_not_applicable, not_relied_on_for_transfers)).
test(unsure_then_missing_names_the_missing_key) :-
    verdict_of(code_preparation_unsure_then_approval_missing, indeterminate([code_approved_by_competent_supervisory_authority])).
test(one_profile_two_questions_two_answers) :-
    verdict_of(code_for_public_authority_beside_monitoring_body, code_result(article_41_not_applicable, not_relied_on_for_transfers)),
    verdict_of(monitoring_body_beside_public_authority_code, accreditation_conditions_met).
test(monitoring_body_accreditation_day_is_met) :-
    verdict_of(monitoring_body_checked_on_accreditation_day, accreditation_conditions_met).
test(monitoring_body_day_before_is_not_yet_accredited) :-
    verdict_of(monitoring_body_checked_day_before_accreditation, not_yet_accredited).
test(monitoring_body_infringing_actions_require_revocation) :-
    verdict_of(monitoring_body_with_infringing_actions, revocation_required).
test(certification_body_last_day_is_met) :-
    verdict_of(certification_body_conditions_met_on_last_day, accreditation_conditions_met).
test(certification_body_day_after_has_ended) :-
    verdict_of(certification_body_day_after_last_day, maximum_period_ended).
test(certification_body_leap_start_last_day_is_met) :-
    verdict_of(certification_body_leap_day_start_on_last_day, accreditation_conditions_met).
test(certification_body_leap_start_day_after_has_ended) :-
    verdict_of(certification_body_leap_day_start_day_after_last_day, maximum_period_ended).
test(certification_body_other_entity_is_not_named) :-
    verdict_of(certification_body_accredited_by_other_entity, not_accredited_by_entity_named_in_article_43_1).
test(certification_body_both_named_entities_pass) :-
    verdict_of(certification_body_accredited_by_both_named_entities, accreditation_conditions_met).
test(certification_body_false_point_decides_over_unsure) :-
    verdict_of(certification_body_false_point_beside_unsure, accreditation_conditions_not_met).
test(certification_body_unknown_body_is_wrong_type) :-
    gdpr_codes_and_certification_assess(certification_body_unknown_body_argument, gdpr_codes_and_certification_verdict(input_problems([wrong_type(body)]), [])).

test(a_profile_with_a_duplicate_key_has_no_checklist, fail) :-
    gdpr_codes_and_certification_profile_for(certification_duplicate_key, Profile),
    gdpr_codes_and_certification_checklist(Profile, _Items).
test(certification_status_last_day_is_not_ended, fail) :-
    direct_base(certification, Profile),
    certification_status(Profile, date(2024, 1, 1), date(2027, 1, 1), certification_result(maximum_period_ended, _Transfer), _Citations).
test(certification_last_day_has_not_ended, fail) :-
    verdict_of(certification_on_last_day_of_period, certification_result(maximum_period_ended, _Transfer)).
test(certification_day_after_is_not_within, fail) :-
    verdict_of(certification_day_after_last_day_of_period, certification_result(within_maximum_period, _Transfer)).
test(certification_day_before_issue_is_not_within, fail) :-
    verdict_of(certification_checked_day_before_issue, certification_result(within_maximum_period, _Transfer)).
test(certification_by_other_issuer_is_not_within, fail) :-
    verdict_of(certification_by_other_issuer, certification_result(within_maximum_period, _Transfer)).
test(certification_transfer_without_commitments_is_not_met, fail) :-
    verdict_of(certification_transfer_without_commitments, certification_result(_Validity, transfer_conditions_met)).
test(public_authority_code_is_not_monitored_by_accredited_body, fail) :-
    verdict_of(code_for_public_authority_processing, code_result(monitoring_by_accredited_body(_Duties), _Transfer)).
test(later_false_does_not_decide_over_earlier_unsure, fail) :-
    verdict_of(code_preparation_unsure_then_not_approved, code_result(code_not_approved, _Transfer)).
test(code_without_general_validity_does_not_meet_transfer, fail) :-
    verdict_of(code_transfer_without_general_validity, code_result(_Monitoring, transfer_conditions_met)).
test(monitoring_body_day_before_is_not_met, fail) :-
    verdict_of(monitoring_body_checked_day_before_accreditation, accreditation_conditions_met).
test(monitoring_body_missing_point_is_not_revocation_required, fail) :-
    verdict_of(monitoring_body_complaint_procedures_missing, revocation_required).
test(certification_body_day_after_is_not_met, fail) :-
    verdict_of(certification_body_day_after_last_day, accreditation_conditions_met).
test(certification_body_other_entity_is_not_met, fail) :-
    verdict_of(certification_body_accredited_by_other_entity, accreditation_conditions_met).

cp_test_names([every_subject_has_exactly_one_expected_row, every_subject_resolves_to_its_expected_answer_once, final_answers_cite_and_open_answers_do_not, every_well_formed_profile_has_a_cited_checklist, every_status_is_a_declared_status_value, every_profile_is_resolvable, decide_answers_the_code_query_as_assess_does, certification_final_citations_hold_article_42_4, monitoring_body_final_citations_hold_article_41_1, certification_status_within_maximum_period_once, certification_status_not_yet_issued, certification_status_maximum_period_ended, certification_status_not_issued_by_competent_issuer, certification_status_unaccredited_body_is_not_competent, certification_status_criteria_not_approved, certification_status_issued_without_informing_supervisory_authority, certification_status_withdrawn, certification_status_withdrawal_required, certification_status_transfer_conditions_met, certification_status_transfer_conditions_not_met, certification_status_indeterminate_names_the_issuer, certification_status_unsure_requirements_are_referred, certification_status_input_problems_on_invalid_date, code_monitoring_status_monitoring_by_accredited_body_once, code_monitoring_status_article_41_not_applicable, code_monitoring_status_not_a_code_under_article_40_2, code_monitoring_status_code_not_approved, code_monitoring_status_monitoring_mechanisms_missing, code_monitoring_status_no_accredited_monitoring_body, code_monitoring_status_transfer_conditions_met, code_monitoring_status_transfer_conditions_not_met, code_monitoring_status_indeterminate, code_monitoring_status_unsure_preparation_is_referred, code_monitoring_status_input_problems, accreditation_status_monitoring_body_conditions_met_once, accreditation_status_monitoring_body_not_yet_accredited, accreditation_status_monitoring_body_revoked, accreditation_status_monitoring_body_conditions_not_met, accreditation_status_monitoring_body_revocation_required, accreditation_status_monitoring_body_unsure_is_referred, accreditation_status_monitoring_body_indeterminate, accreditation_status_certification_body_conditions_met_on_last_day, accreditation_status_certification_body_maximum_period_ended, accreditation_status_certification_body_not_yet_accredited, accreditation_status_certification_body_revoked, accreditation_status_certification_body_other_entity, accreditation_status_certification_body_conditions_not_met, accreditation_status_certification_body_revocation_required, accreditation_status_certification_body_unsure_is_referred, accreditation_status_certification_body_indeterminate, accreditation_status_wrong_body_is_input_problem, certification_last_day_is_within, certification_day_after_has_ended, certification_leap_start_ends_on_twenty_eighth, certification_leap_start_ended_on_first_of_march, certification_issue_day_is_within, certification_day_before_issue_is_not_yet_issued, certification_beyond_year_9999_raises_nothing, certification_by_other_issuer_is_not_competent, certification_by_accredited_body_is_within, certification_by_unaccredited_body_is_not_competent, withdrawn_certification_can_still_meet_transfer_conditions, unread_code_keys_do_not_change_the_certification_answer, code_with_accredited_body_names_the_duties, public_authority_code_is_article_41_not_applicable, unsure_then_missing_names_the_missing_key, one_profile_two_questions_two_answers, monitoring_body_accreditation_day_is_met, monitoring_body_day_before_is_not_yet_accredited, monitoring_body_infringing_actions_require_revocation, certification_body_last_day_is_met, certification_body_day_after_has_ended, certification_body_leap_start_last_day_is_met, certification_body_leap_start_day_after_has_ended, certification_body_other_entity_is_not_named, certification_body_both_named_entities_pass, certification_body_false_point_decides_over_unsure, certification_body_unknown_body_is_wrong_type]).
cp_test_fail_names([a_profile_with_a_duplicate_key_has_no_checklist, certification_status_last_day_is_not_ended, certification_last_day_has_not_ended, certification_day_after_is_not_within, certification_day_before_issue_is_not_within, certification_by_other_issuer_is_not_within, certification_transfer_without_commitments_is_not_met, public_authority_code_is_not_monitored_by_accredited_body, later_false_does_not_decide_over_earlier_unsure, code_without_general_validity_does_not_meet_transfer, monitoring_body_day_before_is_not_met, monitoring_body_missing_point_is_not_revocation_required, certification_body_day_after_is_not_met, certification_body_other_entity_is_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
