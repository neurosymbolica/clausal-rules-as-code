% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_uae_pdpl_controller_processor_duties, [pdpl_dpo_required/3, pdpl_dpia_required/3, pdpl_dpia_content/3, pdpl_controller_record_content/3, pdpl_processor_record_content/3, pdpl_security_measures/3, decide_uae_pdpl_controller_processor_duties/2, uae_pdpl_controller_processor_duties_status/2, uae_pdpl_controller_processor_duties_checklist/2, uae_pdpl_controller_processor_duties_decision_resolvable/1, uae_pdpl_controller_processor_duties_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_kernel, [uae_pdpl_controller_processor_duties_input_problems/2, uae_pdpl_controller_processor_duties_key_presence/3, uae_pdpl_controller_processor_duties_present_pairs/3]).
:- use_module(m__ae_uae_pdpl_controller_processor_duties_citations, [implements/1]).

officer_case_keys([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, processing_on_large_volume_of_sensitive_personal_data]).

officer_referral_citation(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, cite(uae_pdpl_art_10_1_a)).
officer_referral_citation(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, cite(uae_pdpl_art_10_1_b)).
officer_referral_citation(processing_on_large_volume_of_sensitive_personal_data, cite(uae_pdpl_art_10_1_c)).

impact_assessment_case_keys([processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, processing_on_large_volume_of_sensitive_personal_data]).

impact_assessment_root_keys([processing_on_large_volume_of_sensitive_personal_data, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects]).

impact_assessment_referral_citation(processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, cite(uae_pdpl_art_21_1)).
impact_assessment_referral_citation(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, cite(uae_pdpl_art_21_2_a)).
impact_assessment_referral_citation(processing_on_large_volume_of_sensitive_personal_data, cite(uae_pdpl_art_21_2_b)).

impact_assessment_content_rows([row(item_a_explanation_of_processing_operations_and_purpose, single(assessment_explains_processing_operations_and_purpose), cite(uae_pdpl_art_21_3_a)), row(item_b_necessity_and_suitability_of_processing, single(assessment_evaluates_necessity_and_suitability_for_purpose), cite(uae_pdpl_art_21_3_b)), row(item_c_risks_to_privacy_and_confidentiality, single(assessment_evaluates_risks_to_privacy_and_confidentiality), cite(uae_pdpl_art_21_3_c)), row(item_d_measures_to_reduce_risks, single(assessment_gives_measures_to_reduce_risks), cite(uae_pdpl_art_21_3_d))]).

controller_record_rows([row(record_item_controller_data, single(record_gives_controller_data), cite(uae_pdpl_art_7_4)), row(record_item_data_protection_officer_data, officer_data, cite(uae_pdpl_art_7_4)), row(record_item_categories_of_personal_data, single(record_describes_categories_of_personal_data), cite(uae_pdpl_art_7_4)), row(record_item_persons_authorised_to_access, single(record_gives_persons_authorised_to_access), cite(uae_pdpl_art_7_4)), row(record_item_processing_times_limits_and_scope, single(record_gives_processing_times_limits_and_scope), cite(uae_pdpl_art_7_4)), row(record_item_erasure_modification_and_processing_mechanism, single(record_gives_erasure_modification_and_processing_mechanism), cite(uae_pdpl_art_7_4)), row(record_item_purpose_of_processing, single(record_gives_purpose_of_processing), cite(uae_pdpl_art_7_4)), row(record_item_cross_border_movement_and_processing_data, single(record_gives_cross_border_movement_and_processing_data), cite(uae_pdpl_art_7_4)), row(record_item_information_security_and_processing_measures, single(record_gives_information_security_and_processing_measures), cite(uae_pdpl_art_7_4))]).

processor_record_rows([row(record_item_controller_data, single(record_gives_controller_data), cite(uae_pdpl_art_8_7)), row(record_item_processor_data, single(record_gives_processor_data), cite(uae_pdpl_art_8_7)), row(record_item_data_protection_officer_data, officer_data, cite(uae_pdpl_art_8_7)), row(record_item_categories_of_personal_data, single(record_describes_categories_of_personal_data), cite(uae_pdpl_art_8_7)), row(record_item_persons_authorised_to_access, single(record_gives_persons_authorised_to_access), cite(uae_pdpl_art_8_7)), row(record_item_processing_times_limits_and_scope, single(record_gives_processing_times_limits_and_scope), cite(uae_pdpl_art_8_7)), row(record_item_erasure_modification_and_processing_mechanism, single(record_gives_erasure_modification_and_processing_mechanism), cite(uae_pdpl_art_8_7)), row(record_item_purpose_of_processing, single(record_gives_purpose_of_processing), cite(uae_pdpl_art_8_7)), row(record_item_cross_border_movement_and_processing_data, single(record_gives_cross_border_movement_and_processing_data), cite(uae_pdpl_art_8_7)), row(record_item_information_security_and_processing_measures, single(record_gives_information_security_and_processing_measures), cite(uae_pdpl_art_8_7))]).

security_measure_rows([row(measure_a_encryption_and_pseudonymisation, single(security_measures_include_encryption_and_pseudonymisation), cite(uae_pdpl_art_20_1_a)), row(measure_b_continuous_confidentiality_safety_accuracy_and_flexibility, single(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility), cite(uae_pdpl_art_20_1_b)), row(measure_c_timely_retrieval_and_access_after_failure, single(security_measures_ensure_timely_retrieval_and_access_after_failure), cite(uae_pdpl_art_20_1_c)), row(measure_d_testing_and_evaluation_of_effectiveness, single(security_measures_ensure_testing_and_evaluation_of_effectiveness), cite(uae_pdpl_art_20_1_d))]).

security_root_keys([security_measures_ensure_highest_standard_suitable_for_risks, security_measures_include_encryption_and_pseudonymisation, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, security_measures_ensure_timely_retrieval_and_access_after_failure, security_measures_ensure_testing_and_evaluation_of_effectiveness]).

pdpl_dpo_required(Profile, input_problems([Problem|Problems]), []) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]).
pdpl_dpo_required(Profile, Result, Citations) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    officer_answer(Profile, Result, Citations).

pdpl_dpia_required(Profile, input_problems([Problem|Problems]), []) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]).
pdpl_dpia_required(Profile, Result, Citations) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    impact_assessment_answer(Profile, Result, Citations).

pdpl_dpia_content(Profile, input_problems([Problem|Problems]), []) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]).
pdpl_dpia_content(Profile, Result, Citations) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    impact_assessment_content_answer(Profile, Result, Citations).

pdpl_controller_record_content(Profile, input_problems([Problem|Problems]), []) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]).
pdpl_controller_record_content(Profile, Result, Citations) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    controller_record_answer(Profile, Result, Citations).

pdpl_processor_record_content(Profile, input_problems([Problem|Problems]), []) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]).
pdpl_processor_record_content(Profile, Result, Citations) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    processor_record_answer(Profile, Result, Citations).

pdpl_security_measures(Profile, input_problems([Problem|Problems]), []) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]).
pdpl_security_measures(Profile, Result, Citations) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    security_answer(Profile, Result, Citations).

any_true_t([], false).
any_true_t([given(true)|_], true).
any_true_t([given(false)|Presences], Truth) :-
    any_true_t(Presences, Truth).
any_true_t([given(unsure)|Presences], Truth) :-
    any_true_t(Presences, Truth).
any_true_t([not_given|Presences], Truth) :-
    any_true_t(Presences, Truth).

first_absent([], [], none).
first_absent([Key|_], [not_given|_], absent(Key)).
first_absent([_|Keys], [given(_)|Presences], Outcome) :-
    first_absent(Keys, Presences, Outcome).

first_unsure([], [], none).
first_unsure([Key|_], [given(unsure)|_], unsure(Key)).
first_unsure([_|Keys], [given(false)|Presences], Outcome) :-
    first_unsure(Keys, Presences, Outcome).

first_open_case(Keys, Presences, Open) :-
    first_absent(Keys, Presences, Absent),
    open_after_absent(Absent, Keys, Presences, Open).

open_after_absent(absent(Key), _, _, absent(Key)).
open_after_absent(none, Keys, Presences, Open) :-
    first_unsure(Keys, Presences, Open).

key_presences(Profile, Keys, Presences) :-
    maplist(uae_pdpl_controller_processor_duties_key_presence(Profile), Keys, Presences).

first_unmet([], _, all_met).
first_unmet([Row|Rows], Profile, Outcome) :-
    row_status(Row, Profile, Status),
    continue_after_row(Status, Row, Rows, Profile, Outcome).

continue_after_row(met, _, Rows, Profile, Outcome) :-
    first_unmet(Rows, Profile, Outcome).
continue_after_row(failing, Row, _, _, failing(Row)).
continue_after_row(open(Key), _, _, _, open(Key)).

row_status(row(_, single(Key), _), Profile, Status) :-
    uae_pdpl_controller_processor_duties_key_presence(Profile, Key, Presence),
    crisp_status(Presence, Key, Status).
row_status(row(_, officer_data, _), Profile, Status) :-
    implements(uae_pdpl_art_1_data_protection_officer),
    uae_pdpl_controller_processor_duties_key_presence(Profile, data_protection_officer_appointed, AppointedPresence),
    uae_pdpl_controller_processor_duties_key_presence(Profile, record_gives_data_protection_officer_data, GivenPresence),
    officer_data_status(AppointedPresence, GivenPresence, Status).

crisp_status(given(true), _, met).
crisp_status(given(false), _, failing).
crisp_status(not_given, Key, open(Key)).

officer_data_status(given(false), _, met).
officer_data_status(given(true), given(true), met).
officer_data_status(given(true), given(false), failing).
officer_data_status(given(true), not_given, open(record_gives_data_protection_officer_data)).
officer_data_status(not_given, given(true), met).
officer_data_status(not_given, given(false), open(data_protection_officer_appointed)).
officer_data_status(not_given, not_given, open(data_protection_officer_appointed)).

officer_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_10_1),
    implements(uae_pdpl_art_10),
    implements(uae_pdpl_art_1),
    implements(uae_pdpl_art_1_sensitive_personal_data),
    implements(uae_pdpl_art_1_profiling),
    implements(uae_pdpl_art_1_automated_processing),
    implements(uae_pdpl_art_1_data_subject),
    officer_case_keys(Keys),
    key_presences(Profile, Keys, Presences),
    any_true_t(Presences, AnyTrue),
    officer_by_case(AnyTrue, Profile, Keys, Presences, Result, Citations).

officer_by_case(true, _, _, _, officer_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]) :-
    implements(uae_pdpl_art_10_1),
    implements(uae_pdpl_art_10_3),
    implements(uae_pdpl_art_1_office).
officer_by_case(false, Profile, Keys, Presences, Result, Citations) :-
    implements(uae_pdpl_art_10_1),
    first_open_case(Keys, Presences, Open),
    officer_open(Open, Profile, Result, Citations).

officer_open(absent(Key), _, indeterminate([Key]), []).
officer_open(unsure(Key), Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_10_1),
    officer_referral_citation(Key, Citation),
    officer_case_keys(RootKeys),
    uae_pdpl_controller_processor_duties_present_pairs(Profile, RootKeys, Pairs).
officer_open(none, _, officer_not_required, [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_1_a), cite(uae_pdpl_art_10_1_b), cite(uae_pdpl_art_10_1_c)]) :-
    implements(uae_pdpl_art_10_1),
    implements(uae_pdpl_art_10_1_a),
    implements(uae_pdpl_art_10_1_b),
    implements(uae_pdpl_art_10_1_c).

impact_assessment_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_21_1),
    implements(uae_pdpl_art_21_2),
    implements(uae_pdpl_art_21),
    impact_assessment_case_keys(Keys),
    key_presences(Profile, Keys, Presences),
    any_true_t(Presences, AnyTrue),
    impact_assessment_by_case(AnyTrue, Profile, Keys, Presences, Result, Citations).

impact_assessment_by_case(true, _, _, _, assessment_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]) :-
    implements(uae_pdpl_art_21_1),
    implements(uae_pdpl_art_21_2).
impact_assessment_by_case(false, Profile, Keys, Presences, Result, Citations) :-
    implements(uae_pdpl_art_21_2),
    first_open_case(Keys, Presences, Open),
    impact_assessment_open(Open, Profile, Result, Citations).

impact_assessment_open(absent(Key), _, indeterminate([Key]), []).
impact_assessment_open(unsure(Key), Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_21_2),
    impact_assessment_referral_citation(Key, Citation),
    impact_assessment_root_keys(RootKeys),
    uae_pdpl_controller_processor_duties_present_pairs(Profile, RootKeys, Pairs).
impact_assessment_open(none, _, assessment_not_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2), cite(uae_pdpl_art_21_2_a), cite(uae_pdpl_art_21_2_b)]) :-
    implements(uae_pdpl_art_21_2),
    implements(uae_pdpl_art_21_2_a),
    implements(uae_pdpl_art_21_2_b).

impact_assessment_content_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_21_3),
    implements(uae_pdpl_art_21_3_a),
    implements(uae_pdpl_art_21_3_b),
    implements(uae_pdpl_art_21_3_c),
    implements(uae_pdpl_art_21_3_d),
    impact_assessment_content_rows(Rows),
    first_unmet(Rows, Profile, Outcome),
    impact_assessment_content_outcome(Outcome, Result, Citations).

impact_assessment_content_outcome(all_met, assessment_content_complete, [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_a), cite(uae_pdpl_art_21_3_b), cite(uae_pdpl_art_21_3_c), cite(uae_pdpl_art_21_3_d)]) :-
    implements(uae_pdpl_art_21_3).
impact_assessment_content_outcome(failing(row(Item, _, Citation)), assessment_missing_item(Item), [cite(uae_pdpl_art_21_3), Citation]) :-
    implements(uae_pdpl_art_21_3).
impact_assessment_content_outcome(open(Key), indeterminate([Key]), []).

controller_record_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_7_4),
    implements(uae_pdpl_art_7),
    implements(uae_pdpl_art_1_controller),
    implements(uae_pdpl_art_1_personal_data),
    controller_record_rows(Rows),
    first_unmet(Rows, Profile, Outcome),
    controller_record_outcome(Outcome, Result, Citations).

controller_record_outcome(all_met, record_complete, [cite(uae_pdpl_art_7_4)]) :-
    implements(uae_pdpl_art_7_4).
controller_record_outcome(failing(row(Item, _, _)), record_missing_item(Item), [cite(uae_pdpl_art_7_4)]) :-
    implements(uae_pdpl_art_7_4).
controller_record_outcome(open(Key), indeterminate([Key]), []).

processor_record_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_8_7),
    implements(uae_pdpl_art_8),
    implements(uae_pdpl_art_1_processor),
    processor_record_rows(Rows),
    first_unmet(Rows, Profile, Outcome),
    processor_record_outcome(Outcome, Result, Citations).

processor_record_outcome(all_met, record_complete, [cite(uae_pdpl_art_8_7)]) :-
    implements(uae_pdpl_art_8_7).
processor_record_outcome(failing(row(Item, _, _)), record_missing_item(Item), [cite(uae_pdpl_art_8_7)]) :-
    implements(uae_pdpl_art_8_7).
processor_record_outcome(open(Key), indeterminate([Key]), []).

security_answer(Profile, Result, Citations) :-
    implements(uae_pdpl_art_20_1),
    implements(uae_pdpl_art_20),
    implements(uae_pdpl_art_1_pseudonymisation),
    uae_pdpl_controller_processor_duties_key_presence(Profile, security_measures_ensure_highest_standard_suitable_for_risks, Presence),
    security_by_standard(Presence, Profile, Result, Citations).

security_by_standard(given(false), _, security_standard_not_met, [cite(uae_pdpl_art_20_1)]) :-
    implements(uae_pdpl_art_20_1).
security_by_standard(not_given, _, indeterminate([security_measures_ensure_highest_standard_suitable_for_risks]), []).
security_by_standard(given(true), Profile, Result, Citations) :-
    implements(uae_pdpl_art_20_1),
    implements(uae_pdpl_art_20_1_a),
    implements(uae_pdpl_art_20_1_b),
    implements(uae_pdpl_art_20_1_c),
    implements(uae_pdpl_art_20_1_d),
    security_measure_rows(Rows),
    first_unmet(Rows, Profile, Outcome),
    security_standard_ensured_outcome(Outcome, Result, Citations).
security_by_standard(given(unsure), Profile, Result, Citations) :-
    implements(uae_pdpl_art_20_1),
    security_measure_rows(Rows),
    first_unmet(Rows, Profile, Outcome),
    security_standard_unsure_outcome(Outcome, Profile, Result, Citations).

security_standard_ensured_outcome(all_met, security_measures_met, [cite(uae_pdpl_art_20_1), cite(uae_pdpl_art_20_1_a), cite(uae_pdpl_art_20_1_b), cite(uae_pdpl_art_20_1_c), cite(uae_pdpl_art_20_1_d)]) :-
    implements(uae_pdpl_art_20_1).
security_standard_ensured_outcome(failing(row(Item, _, Citation)), security_missing_measure(Item), [cite(uae_pdpl_art_20_1), Citation]) :-
    implements(uae_pdpl_art_20_1).
security_standard_ensured_outcome(open(Key), indeterminate([Key]), []).

security_standard_unsure_outcome(open(Key), _, indeterminate([Key]), []).
security_standard_unsure_outcome(failing(_), Profile, needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_20_1),
    security_root_keys(RootKeys),
    uae_pdpl_controller_processor_duties_present_pairs(Profile, RootKeys, Pairs).
security_standard_unsure_outcome(all_met, Profile, needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on(Pairs)]), []) :-
    implements(uae_pdpl_art_20_1),
    security_root_keys(RootKeys),
    uae_pdpl_controller_processor_duties_present_pairs(Profile, RootKeys, Pairs).

uae_pdpl_controller_processor_duties_status_values([duties_compliant, duties_non_compliant, duties_indeterminate, duties_referred_to_legal_review, duties_input_invalid]).

query_identifiers([pdpl_dpo_required, pdpl_dpia_required, pdpl_dpia_content, pdpl_controller_record_content, pdpl_processor_record_content, pdpl_security_measures]).

query_governing(pdpl_dpo_required, [cite(uae_pdpl_art_10_1)]).
query_governing(pdpl_dpia_required, [cite(uae_pdpl_art_21_1), cite(uae_pdpl_art_21_2)]).
query_governing(pdpl_dpia_content, [cite(uae_pdpl_art_21_3)]).
query_governing(pdpl_controller_record_content, [cite(uae_pdpl_art_7_4)]).
query_governing(pdpl_processor_record_content, [cite(uae_pdpl_art_8_7)]).
query_governing(pdpl_security_measures, [cite(uae_pdpl_art_20_1)]).

query_keys(pdpl_dpo_required, Keys) :-
    officer_case_keys(Keys).
query_keys(pdpl_dpia_required, Keys) :-
    impact_assessment_root_keys(Keys).
query_keys(pdpl_dpia_content, [assessment_explains_processing_operations_and_purpose, assessment_evaluates_necessity_and_suitability_for_purpose, assessment_evaluates_risks_to_privacy_and_confidentiality, assessment_gives_measures_to_reduce_risks]).
query_keys(pdpl_controller_record_content, [record_gives_controller_data, data_protection_officer_appointed, record_gives_data_protection_officer_data, record_describes_categories_of_personal_data, record_gives_persons_authorised_to_access, record_gives_processing_times_limits_and_scope, record_gives_erasure_modification_and_processing_mechanism, record_gives_purpose_of_processing, record_gives_cross_border_movement_and_processing_data, record_gives_information_security_and_processing_measures]).
query_keys(pdpl_processor_record_content, [record_gives_controller_data, record_gives_processor_data, data_protection_officer_appointed, record_gives_data_protection_officer_data, record_describes_categories_of_personal_data, record_gives_persons_authorised_to_access, record_gives_processing_times_limits_and_scope, record_gives_erasure_modification_and_processing_mechanism, record_gives_purpose_of_processing, record_gives_cross_border_movement_and_processing_data, record_gives_information_security_and_processing_measures]).
query_keys(pdpl_security_measures, Keys) :-
    security_root_keys(Keys).

decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(duties_input_invalid, Checklist)) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, [Problem|Problems]),
    query_identifiers(Queries),
    maplist(invalid_row([Problem|Problems]), Queries, Checklist).
decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(Status, Checklist)) :-
    uae_pdpl_controller_processor_duties_input_problems(Profile, []),
    query_identifiers(Queries),
    maplist(valid_row(Profile), Queries, Checklist),
    maplist(row_class, Checklist, Classes),
    overall_status(Classes, Status).

invalid_row(Problems, Query, item(Query, answer(input_problems(Problems), []), Governing)) :-
    query_governing(Query, Governing).

valid_row(Profile, Query, item(Query, Answer, Governing)) :-
    query_governing(Query, Governing),
    query_keys(Query, Keys),
    uae_pdpl_controller_processor_duties_present_pairs(Profile, Keys, Pairs),
    asked_answer(Pairs, Query, Profile, Answer).

asked_answer([], _, _, not_asked).
asked_answer([_|_], Query, Profile, answer(Result, Citations)) :-
    call(Query, Profile, Result, Citations).

row_class(item(_, not_asked, _), not_asked).
row_class(item(_, answer(Result, _), _), Class) :-
    result_class(Result, Class).

result_class(officer_required, settled).
result_class(officer_not_required, settled).
result_class(assessment_required, settled).
result_class(assessment_not_required, settled).
result_class(assessment_content_complete, settled).
result_class(record_complete, settled).
result_class(security_measures_met, settled).
result_class(security_standard_not_met, failing).
result_class(assessment_missing_item(_), failing).
result_class(record_missing_item(_), failing).
result_class(security_missing_measure(_), failing).
result_class(indeterminate(_), open).
result_class(needs_legal_review(_, _), referred).
result_class(input_problems(_), input).

overall_status(Classes, duties_input_invalid) :-
    memberd_t(input, Classes, true).
overall_status(Classes, duties_non_compliant) :-
    memberd_t(input, Classes, false),
    memberd_t(failing, Classes, true).
overall_status(Classes, duties_indeterminate) :-
    memberd_t(input, Classes, false),
    memberd_t(failing, Classes, false),
    memberd_t(open, Classes, true).
overall_status(Classes, duties_referred_to_legal_review) :-
    memberd_t(input, Classes, false),
    memberd_t(failing, Classes, false),
    memberd_t(open, Classes, false),
    memberd_t(referred, Classes, true).
overall_status(Classes, duties_compliant) :-
    memberd_t(input, Classes, false),
    memberd_t(failing, Classes, false),
    memberd_t(open, Classes, false),
    memberd_t(referred, Classes, false),
    memberd_t(settled, Classes, true).
overall_status(Classes, duties_indeterminate) :-
    memberd_t(input, Classes, false),
    memberd_t(failing, Classes, false),
    memberd_t(open, Classes, false),
    memberd_t(referred, Classes, false),
    memberd_t(settled, Classes, false).

uae_pdpl_controller_processor_duties_status(Profile, Status) :-
    decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(Status, _Checklist)).

uae_pdpl_controller_processor_duties_checklist(Profile, Checklist) :-
    decide_uae_pdpl_controller_processor_duties(Profile, uae_pdpl_controller_processor_duties_verdict(_Status, Checklist)).

uae_pdpl_controller_processor_duties_decision_resolvable(Profile) :-
    decide_uae_pdpl_controller_processor_duties(Profile, _Verdict).

test(officer_required_when_one_case_true_even_with_others_absent) :-
    findall(Result - Citations, pdpl_dpo_required([attribute(processing_on_large_volume_of_sensitive_personal_data, true)], Result, Citations), Answers),
    Answers == [officer_required - [cite(uae_pdpl_art_10_1), cite(uae_pdpl_art_10_3)]].
test(officer_first_absent_case_is_named) :-
    findall(Result, pdpl_dpo_required([attribute(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, unsure)], Result, _), Results),
    Results == [indeterminate([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data])].
test(officer_unsure_case_is_referred_with_all_pairs) :-
    findall(Result - Citations, pdpl_dpo_required([attribute(processing_on_large_volume_of_sensitive_personal_data, unsure), attribute(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, false), attribute(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, unsure)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, cite(uae_pdpl_art_10_1_b)), [inputs_relied_on([processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data - false, processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data - unsure, processing_on_large_volume_of_sensitive_personal_data - unsure])]) - []].
test(officer_not_required_when_all_false) :-
    findall(Result, pdpl_dpo_required([attribute(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, false), attribute(processing_involves_systematic_and_comprehensive_assessment_of_sensitive_personal_data, false), attribute(processing_on_large_volume_of_sensitive_personal_data, false)], Result, _), Results),
    Results == [officer_not_required].
test(officer_input_problems_come_first) :-
    findall(Result - Citations, pdpl_dpo_required([attribute(processing_on_large_volume_of_sensitive_personal_data, true), attribute(stray_key, true)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(stray_key)]) - []].
test(assessment_required_on_large_volume_alone) :-
    findall(Result, pdpl_dpia_required([attribute(processing_on_large_volume_of_sensitive_personal_data, true)], Result, _), Results),
    Results == [assessment_required].
test(assessment_referral_pairs_in_root_order) :-
    findall(Result, pdpl_dpia_required([attribute(processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, unsure), attribute(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, false), attribute(processing_on_large_volume_of_sensitive_personal_data, false)], Result, _), Results),
    Results == [needs_legal_review(open_textured(processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, cite(uae_pdpl_art_21_1)), [inputs_relied_on([processing_on_large_volume_of_sensitive_personal_data - false, processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality - unsure, processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects - false])])].
test(assessment_absent_key_named_in_ladder_order) :-
    findall(Result, pdpl_dpia_required([attribute(processing_on_large_volume_of_sensitive_personal_data, false)], Result, _), Results),
    Results == [indeterminate([processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality])].
test(assessment_not_required_when_all_false) :-
    findall(Result, pdpl_dpia_required([attribute(processing_uses_modern_technologies_posing_high_risk_to_privacy_and_confidentiality, false), attribute(processing_includes_systematic_automated_assessment_of_personal_aspects_with_legal_or_serious_effects, false), attribute(processing_on_large_volume_of_sensitive_personal_data, false)], Result, _), Results),
    Results == [assessment_not_required].
test(assessment_content_first_missing_item) :-
    findall(Result - Citations, pdpl_dpia_content([attribute(assessment_explains_processing_operations_and_purpose, true), attribute(assessment_evaluates_necessity_and_suitability_for_purpose, false)], Result, Citations), Answers),
    Answers == [assessment_missing_item(item_b_necessity_and_suitability_of_processing) - [cite(uae_pdpl_art_21_3), cite(uae_pdpl_art_21_3_b)]].
test(assessment_content_earlier_open_item_named_before_later_failing) :-
    findall(Result, pdpl_dpia_content([attribute(assessment_evaluates_necessity_and_suitability_for_purpose, false)], Result, _), Results),
    Results == [indeterminate([assessment_explains_processing_operations_and_purpose])].
test(assessment_content_complete) :-
    findall(Result, pdpl_dpia_content([attribute(assessment_explains_processing_operations_and_purpose, true), attribute(assessment_evaluates_necessity_and_suitability_for_purpose, true), attribute(assessment_evaluates_risks_to_privacy_and_confidentiality, true), attribute(assessment_gives_measures_to_reduce_risks, true)], Result, _), Results),
    Results == [assessment_content_complete].
test(controller_record_complete_without_an_officer) :-
    findall(Result - Citations, pdpl_controller_record_content([attribute(record_gives_controller_data, true), attribute(data_protection_officer_appointed, false), attribute(record_gives_data_protection_officer_data, false), attribute(record_describes_categories_of_personal_data, true), attribute(record_gives_persons_authorised_to_access, true), attribute(record_gives_processing_times_limits_and_scope, true), attribute(record_gives_erasure_modification_and_processing_mechanism, true), attribute(record_gives_purpose_of_processing, true), attribute(record_gives_cross_border_movement_and_processing_data, true), attribute(record_gives_information_security_and_processing_measures, true)], Result, Citations), Answers),
    Answers == [record_complete - [cite(uae_pdpl_art_7_4)]].
test(controller_record_officer_data_missing) :-
    findall(Result, pdpl_controller_record_content([attribute(record_gives_controller_data, true), attribute(data_protection_officer_appointed, true), attribute(record_gives_data_protection_officer_data, false)], Result, _), Results),
    Results == [record_missing_item(record_item_data_protection_officer_data)].
test(controller_record_officer_appointed_key_named_first) :-
    findall(Result, pdpl_controller_record_content([attribute(record_gives_controller_data, true)], Result, _), Results),
    Results == [indeterminate([data_protection_officer_appointed])].
test(controller_record_officer_data_key_named_when_appointed) :-
    findall(Result, pdpl_controller_record_content([attribute(record_gives_controller_data, true), attribute(data_protection_officer_appointed, true)], Result, _), Results),
    Results == [indeterminate([record_gives_data_protection_officer_data])].
test(controller_record_ignores_processor_key) :-
    findall(Result, pdpl_controller_record_content([attribute(record_gives_controller_data, true), attribute(record_gives_processor_data, false), attribute(record_gives_data_protection_officer_data, true), attribute(record_describes_categories_of_personal_data, false)], Result, _), Results),
    Results == [record_missing_item(record_item_categories_of_personal_data)].
test(processor_record_missing_processor_data) :-
    findall(Result - Citations, pdpl_processor_record_content([attribute(record_gives_controller_data, true), attribute(record_gives_processor_data, false)], Result, Citations), Answers),
    Answers == [record_missing_item(record_item_processor_data) - [cite(uae_pdpl_art_8_7)]].
test(security_standard_not_met_whatever_the_measures) :-
    findall(Result - Citations, pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, false), attribute(security_measures_include_encryption_and_pseudonymisation, true)], Result, Citations), Answers),
    Answers == [security_standard_not_met - [cite(uae_pdpl_art_20_1)]].
test(security_standard_absent_named_first) :-
    findall(Result, pdpl_security_measures([attribute(security_measures_include_encryption_and_pseudonymisation, false)], Result, _), Results),
    Results == [indeterminate([security_measures_ensure_highest_standard_suitable_for_risks])].
test(security_missing_measure_when_standard_ensured) :-
    findall(Result - Citations, pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, true), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, false)], Result, Citations), Answers),
    Answers == [security_missing_measure(measure_b_continuous_confidentiality_safety_accuracy_and_flexibility) - [cite(uae_pdpl_art_20_1), cite(uae_pdpl_art_20_1_b)]].
test(security_unsure_with_failing_measure_refers_with_present_pairs) :-
    findall(Result, pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, unsure), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, false), attribute(security_measures_ensure_testing_and_evaluation_of_effectiveness, true)], Result, _), Results),
    Results == [needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), [inputs_relied_on([security_measures_ensure_highest_standard_suitable_for_risks - unsure, security_measures_include_encryption_and_pseudonymisation - true, security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility - false, security_measures_ensure_testing_and_evaluation_of_effectiveness - true])])].
test(security_unsure_with_absent_measure_names_the_measure) :-
    findall(Result, pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, unsure)], Result, _), Results),
    Results == [indeterminate([security_measures_include_encryption_and_pseudonymisation])].
test(security_measures_met) :-
    findall(Result, pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, true), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, true), attribute(security_measures_ensure_timely_retrieval_and_access_after_failure, true), attribute(security_measures_ensure_testing_and_evaluation_of_effectiveness, true)], Result, _), Results),
    Results == [security_measures_met].
test(security_all_taken_with_standard_unsure_is_referred) :-
    pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, unsure), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, true), attribute(security_measures_ensure_timely_retrieval_and_access_after_failure, true), attribute(security_measures_ensure_testing_and_evaluation_of_effectiveness, true)], needs_legal_review(open_textured(security_measures_ensure_highest_standard_suitable_for_risks, cite(uae_pdpl_art_20_1)), _), []).
test(facade_compliant_with_one_query_asked) :-
    findall(Status, uae_pdpl_controller_processor_duties_status([attribute(processing_would_cause_high_level_risk_through_new_technologies_or_volume_of_data, true)], Status), Statuses),
    Statuses == [duties_compliant].
test(facade_non_compliant_on_missing_record_item) :-
    uae_pdpl_controller_processor_duties_status([attribute(record_gives_controller_data, false)], duties_non_compliant).
test(facade_input_invalid) :-
    uae_pdpl_controller_processor_duties_status(not_a_list, duties_input_invalid).
test(facade_empty_profile_is_indeterminate) :-
    uae_pdpl_controller_processor_duties_status([], duties_indeterminate).
test(facade_checklist_has_six_cited_rows) :-
    uae_pdpl_controller_processor_duties_checklist([], Checklist),
    length(Checklist, 6),
    member(item(pdpl_security_measures, not_asked, [cite(uae_pdpl_art_20_1)]), Checklist).

test(security_measures_met_is_not_returned_when_standard_unsure, fail) :-
    pdpl_security_measures([attribute(security_measures_ensure_highest_standard_suitable_for_risks, unsure), attribute(security_measures_include_encryption_and_pseudonymisation, true), attribute(security_measures_ensure_continuous_confidentiality_safety_accuracy_and_flexibility, true), attribute(security_measures_ensure_timely_retrieval_and_access_after_failure, true), attribute(security_measures_ensure_testing_and_evaluation_of_effectiveness, true)], security_measures_met, _).
