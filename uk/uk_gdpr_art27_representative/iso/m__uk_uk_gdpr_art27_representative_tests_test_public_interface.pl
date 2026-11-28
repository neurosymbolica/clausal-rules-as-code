% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [decide_uk_gdpr_art27_representative/2, uk_gdpr_art27_representative_status/2, uk_gdpr_art27_representative_checklist/2, uk_gdpr_art27_representative_decision_resolvable/1, uk_gdpr_art27_representative_status_values/1, uk_gdpr_territorial_scope/3, representative_designation_duty/3, representative_designation_check/3]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_subject/1, uk_gdpr_art27_representative_profile_for/2, uk_gdpr_art27_representative_assess/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).

subject_answers_once(Subject) :-
    findall(Verdict, uk_gdpr_art27_representative_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

territorial_answer(Subject, Result, Citations) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    findall(Found - FoundCitations, uk_gdpr_territorial_scope(Profile, Found, FoundCitations), Answers),
    Answers = [Result - Citations].

duty_answer(Subject, Result, Citations) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    findall(Found - FoundCitations, representative_designation_duty(Profile, Found, FoundCitations), Answers),
    Answers = [Result - Citations].

check_answer(Subject, Result, Citations) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    findall(Found - FoundCitations, representative_designation_check(Profile, Found, FoundCitations), Answers),
    Answers = [Result - Citations].

checklist_is_non_empty(Subject) :-
    uk_gdpr_art27_representative_profile_for(Subject, Profile),
    uk_gdpr_art27_representative_checklist(Profile, [_|_]).

test(the_registry_holds_twenty_subjects) :-
    findall(Subject, uk_gdpr_art27_representative_subject(Subject), Subjects),
    length(Subjects, 20).
test(every_subject_has_a_profile) :-
    findall(Subject, uk_gdpr_art27_representative_subject(Subject), Subjects),
    maplist(uk_gdpr_art27_representative_profile_for, Subjects, _Profiles).
test(every_subject_answers_exactly_once) :-
    findall(Subject, uk_gdpr_art27_representative_subject(Subject), Subjects),
    maplist(subject_answers_once, Subjects).
test(every_subject_is_resolvable) :-
    findall(Profile, (uk_gdpr_art27_representative_subject(Subject), uk_gdpr_art27_representative_profile_for(Subject, Profile)), Profiles),
    maplist(uk_gdpr_art27_representative_decision_resolvable, Profiles).
test(the_status_values_are_the_duty_results) :-
    uk_gdpr_art27_representative_status_values(StatusValues),
    StatusValues == [required, exempt_art27_2_b, exempt_art27_2_a, not_applicable].
test(uk_established_controller_applies_by_establishment) :-
    territorial_answer(uk_established_controller, applies_by_establishment, [cite(uk_gdpr_art_3_1)]).
test(uk_established_controller_duty_not_applicable) :-
    uk_gdpr_art27_representative_assess(uk_established_controller, uk_gdpr_art27_representative_verdict(not_applicable, [cite(uk_gdpr_art_27_1)])).
test(uk_established_controller_check_asks_whether_designated) :-
    check_answer(uk_established_controller, indeterminate([representative_designated]), []).
test(outside_establishment_context_scope_not_met) :-
    territorial_answer(uk_established_processing_outside_establishment_context, territorial_scope_not_met, [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]).
test(outside_establishment_context_duty_not_applicable) :-
    uk_gdpr_art27_representative_assess(uk_established_processing_outside_establishment_context, uk_gdpr_art27_representative_verdict(not_applicable, [cite(uk_gdpr_art_27_1)])).
test(online_retailer_applies_by_targeting) :-
    territorial_answer(non_uk_online_retailer_targeting, applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(online_retailer_must_designate) :-
    uk_gdpr_art27_representative_assess(non_uk_online_retailer_targeting, uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)])).
test(online_retailer_status_is_required) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    uk_gdpr_art27_representative_status(Profile, required).
test(retailer_without_uk_data_subjects_scope_not_met) :-
    territorial_answer(non_uk_retailer_without_uk_data_subjects, territorial_scope_not_met, [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]).
test(retailer_without_uk_data_subjects_duty_not_applicable) :-
    uk_gdpr_art27_representative_assess(non_uk_retailer_without_uk_data_subjects, uk_gdpr_art27_representative_verdict(not_applicable, [cite(uk_gdpr_art_27_1)])).
test(public_body_is_exempt_under_point_b) :-
    uk_gdpr_art27_representative_assess(non_uk_public_body_targeting, uk_gdpr_art27_representative_verdict(exempt_art27_2_b, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_b)])).
test(public_body_applies_by_targeting) :-
    territorial_answer(non_uk_public_body_targeting, applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(private_body_must_designate) :-
    uk_gdpr_art27_representative_assess(non_uk_private_body_targeting, uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)])).
test(occasional_low_risk_processor_is_exempt_under_point_a) :-
    uk_gdpr_art27_representative_assess(non_uk_occasional_low_risk_processor, uk_gdpr_art27_representative_verdict(exempt_art27_2_a, [cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_a)])).
test(occasional_low_risk_processor_applies_by_targeting) :-
    territorial_answer(non_uk_occasional_low_risk_processor, applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(large_scale_special_data_processor_must_designate) :-
    uk_gdpr_art27_representative_assess(non_uk_occasional_large_scale_special_data_processor, uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)])).
test(public_authority_unstated_is_asked_for) :-
    duty_answer(non_uk_processor_public_authority_unstated, indeterminate([public_authority_or_body]), []).
test(public_authority_unstated_still_applies_by_targeting) :-
    territorial_answer(non_uk_processor_public_authority_unstated, applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(embassy_controller_applies_by_public_international_law) :-
    territorial_answer(embassy_controller_public_international_law, applies_by_public_international_law, [cite(uk_gdpr_art_3_3)]).
test(embassy_controller_duty_not_applicable) :-
    uk_gdpr_art27_representative_assess(embassy_controller_public_international_law, uk_gdpr_art27_representative_verdict(not_applicable, [cite(uk_gdpr_art_27_1)])).
test(processor_no_ground_scope_not_met) :-
    territorial_answer(non_uk_processor_no_ground, territorial_scope_not_met, [cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]).
test(processor_no_ground_duty_not_applicable) :-
    uk_gdpr_art27_representative_assess(non_uk_processor_no_ground, uk_gdpr_art27_representative_verdict(not_applicable, [cite(uk_gdpr_art_27_1)])).
test(fully_compliant_designation_meets_all_requirements) :-
    check_answer(designation_fully_compliant, all_requirements_met, [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(fully_compliant_designation_duty_is_required) :-
    uk_gdpr_art27_representative_assess(designation_fully_compliant, uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)])).
test(designation_not_in_writing_fails_one_requirement) :-
    check_answer(designation_not_in_writing, requirements_not_met([designation_in_writing]), [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(oral_offshore_partial_mandate_fails_three_requirements_in_order) :-
    check_answer(designation_oral_offshore_partial_mandate, requirements_not_met([designation_in_writing, representative_in_united_kingdom, mandate_on_all_issues_related_to_processing]), [cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]).
test(no_designation_made_is_named) :-
    check_answer(no_designation_made, no_representative_designated, [cite(uk_gdpr_art_27_1)]).
test(no_designation_made_duty_is_still_required) :-
    uk_gdpr_art27_representative_assess(no_designation_made, uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)])).
test(empty_profile_territorial_asks_for_establishment) :-
    territorial_answer(empty_profile, indeterminate([established_in_united_kingdom]), []).
test(empty_profile_duty_asks_for_establishment) :-
    uk_gdpr_art27_representative_assess(empty_profile, uk_gdpr_art27_representative_verdict(indeterminate([established_in_united_kingdom]), [])).
test(empty_profile_check_asks_whether_designated) :-
    check_answer(empty_profile, indeterminate([representative_designated]), []).
test(unsure_monitoring_territorial_is_referred) :-
    territorial_answer(unsure_monitoring_only_ground, Result, []),
    Result == needs_legal_review(open_textured(monitoring_behaviour_of_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_b)), [inputs_relied_on([established_in_united_kingdom - false, relevant_processing_of_personal_data - true, data_subjects_in_united_kingdom - true, offering_goods_or_services_to_data_subjects_in_united_kingdom - false, monitoring_behaviour_of_data_subjects_in_united_kingdom - unsure, party_role - processor, domestic_law_applies_by_public_international_law - false])]).
test(unsure_monitoring_duty_is_referred) :-
    uk_gdpr_art27_representative_assess(unsure_monitoring_only_ground, uk_gdpr_art27_representative_verdict(Result, [])),
    Result == needs_legal_review(open_textured(monitoring_behaviour_of_data_subjects_in_united_kingdom, cite(uk_gdpr_art_3_2_b)), [inputs_relied_on([established_in_united_kingdom - false, relevant_processing_of_personal_data - true, data_subjects_in_united_kingdom - true, offering_goods_or_services_to_data_subjects_in_united_kingdom - false, monitoring_behaviour_of_data_subjects_in_united_kingdom - unsure, public_authority_or_body - false, occasional_processing - false, special_or_criminal_data_on_large_scale - false, unlikely_to_result_in_risk - false])]).
test(confirmed_monitoring_applies_by_targeting) :-
    territorial_answer(confirmed_monitoring_only_ground, applies_by_targeting, [cite(uk_gdpr_art_3_2)]).
test(confirmed_monitoring_must_designate) :-
    uk_gdpr_art27_representative_assess(confirmed_monitoring_only_ground, uk_gdpr_art27_representative_verdict(required, [cite(uk_gdpr_art_27_1)])).
test(malformed_profile_problems_are_listed) :-
    uk_gdpr_art27_representative_profile_for(malformed_duplicate_and_unknown, Profile),
    uk_gdpr_art27_representative_input_problems(Profile, [duplicate_key(party_role), unknown_key(colour)]).
test(malformed_profile_duty_gives_input_problems) :-
    uk_gdpr_art27_representative_assess(malformed_duplicate_and_unknown, uk_gdpr_art27_representative_verdict(input_problems([duplicate_key(party_role), unknown_key(colour)]), [])).
test(malformed_profile_territorial_gives_input_problems) :-
    territorial_answer(malformed_duplicate_and_unknown, input_problems([duplicate_key(party_role), unknown_key(colour)]), []).
test(malformed_profile_check_gives_input_problems) :-
    check_answer(malformed_duplicate_and_unknown, input_problems([duplicate_key(party_role), unknown_key(colour)]), []).
test(well_formed_single_party_role_has_no_problem) :-
    uk_gdpr_art27_representative_profile_for(well_formed_single_party_role, Profile),
    uk_gdpr_art27_representative_input_problems(Profile, []).
test(well_formed_single_party_role_asks_for_establishment) :-
    uk_gdpr_art27_representative_assess(well_formed_single_party_role, uk_gdpr_art27_representative_verdict(indeterminate([established_in_united_kingdom]), [])).
test(provenance_constructor_marks_the_deciding_clause) :-
    Term = provenance(article_3_2_point_b, [cite(uk_gdpr_art_3_2_b)]),
    Term = provenance(Clause, Citations),
    Clause == article_3_2_point_b,
    Citations == [cite(uk_gdpr_art_3_2_b)].
test(provenance_is_the_last_item_of_a_referral_context) :-
    Context = [inputs_relied_on([monitoring_behaviour_of_data_subjects_in_united_kingdom - unsure]), provenance(article_3_2_point_b, [cite(uk_gdpr_art_3_2_b)])],
    last(Context, provenance(Clause, Citations)),
    Clause == article_3_2_point_b,
    Citations == [cite(uk_gdpr_art_3_2_b)].
test(well_formed_subjects_have_a_non_empty_checklist) :-
    maplist(checklist_is_non_empty, [uk_established_controller, non_uk_online_retailer_targeting, non_uk_public_body_targeting, non_uk_occasional_low_risk_processor, embassy_controller_public_international_law, designation_fully_compliant, empty_profile, unsure_monitoring_only_ground, well_formed_single_party_role]).
test(public_body_checklist_rows_are_cited) :-
    uk_gdpr_art27_representative_profile_for(non_uk_public_body_targeting, Profile),
    uk_gdpr_art27_representative_checklist(Profile, Items),
    Items == [item(article_3_2_applies, met, cite(uk_gdpr_art_3_2)), item(public_authority_or_body_exemption, met, cite(uk_gdpr_art_27_2_b)), item(occasional_processing_exemption, unmet(occasional_processing_exemption_not_met), cite(uk_gdpr_art_27_2_a))].
test(retailer_checklist_has_the_targeting_row_met) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    uk_gdpr_art27_representative_checklist(Profile, Items),
    member(item(article_3_2_applies, met, cite(uk_gdpr_art_3_2)), Items).

test(uk_established_controller_is_not_targeting, fail) :-
    territorial_answer(uk_established_controller, applies_by_targeting, _).
test(outside_establishment_context_is_not_establishment, fail) :-
    territorial_answer(uk_established_processing_outside_establishment_context, applies_by_establishment, _).
test(online_retailer_is_not_not_applicable, fail) :-
    uk_gdpr_art27_representative_assess(non_uk_online_retailer_targeting, uk_gdpr_art27_representative_verdict(not_applicable, _)).
test(retailer_without_uk_data_subjects_is_not_required, fail) :-
    uk_gdpr_art27_representative_assess(non_uk_retailer_without_uk_data_subjects, uk_gdpr_art27_representative_verdict(required, _)).
test(public_body_is_not_required, fail) :-
    uk_gdpr_art27_representative_assess(non_uk_public_body_targeting, uk_gdpr_art27_representative_verdict(required, _)).
test(private_body_is_not_exempt_under_point_b, fail) :-
    uk_gdpr_art27_representative_assess(non_uk_private_body_targeting, uk_gdpr_art27_representative_verdict(exempt_art27_2_b, _)).
test(occasional_low_risk_processor_is_not_required, fail) :-
    uk_gdpr_art27_representative_assess(non_uk_occasional_low_risk_processor, uk_gdpr_art27_representative_verdict(required, _)).
test(large_scale_special_data_processor_is_not_exempt, fail) :-
    uk_gdpr_art27_representative_assess(non_uk_occasional_large_scale_special_data_processor, uk_gdpr_art27_representative_verdict(exempt_art27_2_a, _)).
test(public_authority_unstated_is_not_exempt_under_point_a, fail) :-
    duty_answer(non_uk_processor_public_authority_unstated, exempt_art27_2_a, _).
test(processor_is_never_within_article_3_3, fail) :-
    territorial_answer(non_uk_processor_no_ground, applies_by_public_international_law, _).
test(designation_not_in_writing_is_not_all_met, fail) :-
    check_answer(designation_not_in_writing, all_requirements_met, _).
test(oral_offshore_partial_mandate_is_not_all_met, fail) :-
    check_answer(designation_oral_offshore_partial_mandate, all_requirements_met, _).
test(no_designation_made_is_not_all_met, fail) :-
    check_answer(no_designation_made, all_requirements_met, _).
test(unsure_monitoring_is_not_required, fail) :-
    uk_gdpr_art27_representative_assess(unsure_monitoring_only_ground, uk_gdpr_art27_representative_verdict(required, _)).
test(malformed_profile_has_no_checklist, fail) :-
    checklist_is_non_empty(malformed_duplicate_and_unknown).
test(well_formed_single_party_role_is_not_refused, fail) :-
    uk_gdpr_art27_representative_assess(well_formed_single_party_role, uk_gdpr_art27_representative_verdict(input_problems(_), _)).
test(retailer_checklist_has_no_met_exemption, fail) :-
    uk_gdpr_art27_representative_profile_for(non_uk_online_retailer_targeting, Profile),
    uk_gdpr_art27_representative_checklist(Profile, Items),
    member(item(public_authority_or_body_exemption, met, _), Items).

cp_test_names([the_registry_holds_twenty_subjects, every_subject_has_a_profile, every_subject_answers_exactly_once, every_subject_is_resolvable, the_status_values_are_the_duty_results, uk_established_controller_applies_by_establishment, uk_established_controller_duty_not_applicable, uk_established_controller_check_asks_whether_designated, outside_establishment_context_scope_not_met, outside_establishment_context_duty_not_applicable, online_retailer_applies_by_targeting, online_retailer_must_designate, online_retailer_status_is_required, retailer_without_uk_data_subjects_scope_not_met, retailer_without_uk_data_subjects_duty_not_applicable, public_body_is_exempt_under_point_b, public_body_applies_by_targeting, private_body_must_designate, occasional_low_risk_processor_is_exempt_under_point_a, occasional_low_risk_processor_applies_by_targeting, large_scale_special_data_processor_must_designate, public_authority_unstated_is_asked_for, public_authority_unstated_still_applies_by_targeting, embassy_controller_applies_by_public_international_law, embassy_controller_duty_not_applicable, processor_no_ground_scope_not_met, processor_no_ground_duty_not_applicable, fully_compliant_designation_meets_all_requirements, fully_compliant_designation_duty_is_required, designation_not_in_writing_fails_one_requirement, oral_offshore_partial_mandate_fails_three_requirements_in_order, no_designation_made_is_named, no_designation_made_duty_is_still_required, empty_profile_territorial_asks_for_establishment, empty_profile_duty_asks_for_establishment, empty_profile_check_asks_whether_designated, unsure_monitoring_territorial_is_referred, unsure_monitoring_duty_is_referred, confirmed_monitoring_applies_by_targeting, confirmed_monitoring_must_designate, malformed_profile_problems_are_listed, malformed_profile_duty_gives_input_problems, malformed_profile_territorial_gives_input_problems, malformed_profile_check_gives_input_problems, well_formed_single_party_role_has_no_problem, well_formed_single_party_role_asks_for_establishment, provenance_constructor_marks_the_deciding_clause, provenance_is_the_last_item_of_a_referral_context, well_formed_subjects_have_a_non_empty_checklist, public_body_checklist_rows_are_cited, retailer_checklist_has_the_targeting_row_met]).
cp_test_fail_names([uk_established_controller_is_not_targeting, outside_establishment_context_is_not_establishment, online_retailer_is_not_not_applicable, retailer_without_uk_data_subjects_is_not_required, public_body_is_not_required, private_body_is_not_exempt_under_point_b, occasional_low_risk_processor_is_not_required, large_scale_special_data_processor_is_not_exempt, public_authority_unstated_is_not_exempt_under_point_a, processor_is_never_within_article_3_3, designation_not_in_writing_is_not_all_met, oral_offshore_partial_mandate_is_not_all_met, no_designation_made_is_not_all_met, unsure_monitoring_is_not_required, malformed_profile_has_no_checklist, well_formed_single_party_role_is_not_refused, retailer_checklist_has_no_met_exemption]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
