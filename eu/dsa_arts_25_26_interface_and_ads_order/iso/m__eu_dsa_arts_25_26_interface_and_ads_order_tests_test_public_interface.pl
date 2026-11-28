% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [decide_dsa_arts_25_26_interface_and_ads_order/2, dsa_arts_25_26_interface_and_ads_order_status/2, dsa_arts_25_26_interface_and_ads_order_checklist/2, dsa_arts_25_26_interface_and_ads_order_decision_resolvable/1, dsa_arts_25_26_interface_and_ads_order_status_values/1, section_3_application_status/4, art_25_interface_design_status/4, art_26_1_advertisement_transparency_status/4, art_26_2_commercial_communications_status/4, art_26_3_profiling_advertising_status/4]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_subject/1, dsa_arts_25_26_interface_and_ads_order_profile_for/2, dsa_arts_25_26_interface_and_ads_order_assess/2]).

expected_status(large_platform_all_duties_met, compliant).
expected_status(deceptive_interface_not_covered, not_compliant).
expected_status(deceptive_interface_covered_by_other_instruments, compliant).
expected_status(advertisement_payer_differs_unidentified, not_compliant).
expected_status(advertisement_payer_differs_identified, compliant).
expected_status(no_declaration_functionality, not_compliant).
expected_status(declaration_functionality_provided, compliant).
expected_status(declared_content_unidentifiable, not_compliant).
expected_status(declared_content_identifiable, compliant).
expected_status(sensitive_profiling_advertisement, not_compliant).
expected_status(profiling_without_special_categories, compliant).
expected_status(micro_enterprise_not_designated, not_applicable).
expected_status(micro_enterprise_designated, compliant).
expected_status(micro_enterprise_designation_absent, unresolved).
expected_status(within_twelve_months_after_losing_status_not_designated, not_applicable).
expected_status(past_twelve_months_after_losing_status_not_designated, compliant).
expected_status(interface_judgement_unsure, unresolved).
expected_status(interface_judgement_settled, compliant).
expected_status(enterprise_status_missing, unresolved).
expected_status(enterprise_status_stated, compliant).
expected_status(malformed_value, unresolved).
expected_status(well_formed_value, compliant).

near_miss(deceptive_interface_not_covered, deceptive_interface_covered_by_other_instruments).
near_miss(advertisement_payer_differs_unidentified, advertisement_payer_differs_identified).
near_miss(no_declaration_functionality, declaration_functionality_provided).
near_miss(declared_content_unidentifiable, declared_content_identifiable).
near_miss(sensitive_profiling_advertisement, profiling_without_special_categories).
near_miss(micro_enterprise_not_designated, micro_enterprise_designated).
near_miss(within_twelve_months_after_losing_status_not_designated, past_twelve_months_after_losing_status_not_designated).
near_miss(micro_enterprise_designation_absent, micro_enterprise_designated).
near_miss(interface_judgement_unsure, interface_judgement_settled).
near_miss(enterprise_status_missing, enterprise_status_stated).
near_miss(malformed_value, well_formed_value).

subject_status(Subject, Status) :-
    dsa_arts_25_26_interface_and_ads_order_assess(Subject, dsa_arts_25_26_interface_and_ads_order_verdict(Status, _Citations)).

subject_checklist(Subject, Items) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items).

item_cited(item(_RowIdentifier, _Status, [_FirstCitation|_OtherCitations])).

section_citations([cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).

article_25_citations([cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2)]).

article_26_1_citations([cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d)]).

article_26_2_citations([cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_2)]).

article_26_3_citations([cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_3)]).

medium_enterprise_attributes([attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)]).

medium_profile(Attributes, Profile) :-
    medium_enterprise_attributes(Enterprise),
    append(Attributes, Enterprise, Profile).

not_designated_url_statement(attested(false, attestation(host_operator, attestation_time, commission_designation_list_checked, url('https://digital-strategy.ec.europa.eu/en/policies/list-designated-vlops-and-vloses', retrieval_time)))).

designated_document_statement(attested(true, attestation(host_operator, attestation_time, commission_decision_uploaded, document(upload_identifier_one, sha256_value_one)))).

designation_referral(Pairs, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on(Pairs)])).

test(every_subject_has_its_expected_status) :-
    findall(Subject - Status, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), subject_status(Subject, Status)), Answers),
    findall(Subject - Status, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), expected_status(Subject, Status)), Expected),
    Answers == Expected.
test(every_subject_answers_exactly_once) :-
    findall(Subject, dsa_arts_25_26_interface_and_ads_order_subject(Subject), Subjects),
    findall(Subject, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), subject_status(Subject, _)), Answered),
    Answered == Subjects,
    sort(Subjects, DistinctSubjects),
    length(Subjects, SubjectCount),
    length(DistinctSubjects, SubjectCount).
test(every_status_is_in_the_status_table) :-
    dsa_arts_25_26_interface_and_ads_order_status_values(StatusValues),
    findall(Status, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), subject_status(Subject, Status), member(Status, StatusValues)), InTable),
    findall(Subject, dsa_arts_25_26_interface_and_ads_order_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    length(InTable, SubjectCount).
test(near_miss_controls_get_a_different_status) :-
    findall(Positive - Control, (near_miss(Positive, Control), subject_status(Positive, PositiveStatus), subject_status(Control, ControlStatus), dif(PositiveStatus, ControlStatus)), Differing),
    findall(Positive - Control, near_miss(Positive, Control), Pairs),
    Differing == Pairs.
test(large_platform_is_compliant) :-
    subject_status(large_platform_all_duties_met, compliant).
test(large_platform_cites_every_provision) :-
    dsa_arts_25_26_interface_and_ads_order_assess(large_platform_all_duties_met, dsa_arts_25_26_interface_and_ads_order_verdict(compliant, Citations)),
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d), cite(eu_reg_2022_2065_art_26_2), cite(eu_reg_2022_2065_art_26_3)].
test(deceptive_interface_is_not_compliant) :-
    subject_status(deceptive_interface_not_covered, not_compliant).
test(deceptive_interface_row_is_prohibited) :-
    subject_checklist(deceptive_interface_not_covered, Items),
    member(item(article_25_interface_design, unmet(art_25_1_interface_design_prohibited), _), Items).
test(covered_practice_is_compliant) :-
    subject_status(deceptive_interface_covered_by_other_instruments, compliant).
test(covered_practice_row_is_not_prohibited) :-
    subject_checklist(deceptive_interface_covered_by_other_instruments, Items),
    member(item(article_25_interface_design, met, _), Items).
test(unidentified_payer_is_not_compliant) :-
    subject_status(advertisement_payer_differs_unidentified, not_compliant).
test(unidentified_payer_row_is_not_compliant) :-
    subject_checklist(advertisement_payer_differs_unidentified, Items),
    member(item(article_26_1_advertisement_transparency, unmet(art_26_1_transparency_not_compliant), _), Items).
test(identified_payer_is_compliant) :-
    subject_status(advertisement_payer_differs_identified, compliant).
test(missing_functionality_is_not_compliant) :-
    subject_status(no_declaration_functionality, not_compliant).
test(missing_functionality_row_is_not_compliant) :-
    subject_checklist(no_declaration_functionality, Items),
    member(item(article_26_2_commercial_communications, unmet(art_26_2_declaration_duties_not_compliant), _), Items).
test(provided_functionality_is_compliant) :-
    subject_status(declaration_functionality_provided, compliant).
test(unidentifiable_declared_content_is_not_compliant) :-
    subject_status(declared_content_unidentifiable, not_compliant).
test(identifiable_declared_content_is_compliant) :-
    subject_status(declared_content_identifiable, compliant).
test(sensitive_profiling_is_not_compliant) :-
    subject_status(sensitive_profiling_advertisement, not_compliant).
test(sensitive_profiling_row_is_prohibited) :-
    subject_checklist(sensitive_profiling_advertisement, Items),
    member(item(article_26_3_profiling_advertising, unmet(art_26_3_presentation_prohibited), _), Items).
test(profiling_without_special_categories_is_compliant) :-
    subject_status(profiling_without_special_categories, compliant).
test(micro_enterprise_not_designated_is_not_applicable) :-
    subject_status(micro_enterprise_not_designated, not_applicable).
test(micro_enterprise_not_designated_section_row_is_inapplicable) :-
    subject_checklist(micro_enterprise_not_designated, [item(section_3_application, inapplicable, Citations)|_]),
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)].
test(micro_enterprise_designated_is_compliant) :-
    subject_status(micro_enterprise_designated, compliant).
test(micro_enterprise_designated_section_row_applies) :-
    subject_checklist(micro_enterprise_designated, [item(section_3_application, applicable, _)|_]).
test(within_twelve_months_is_not_applicable) :-
    subject_status(within_twelve_months_after_losing_status_not_designated, not_applicable).
test(past_twelve_months_is_compliant) :-
    subject_status(past_twelve_months_after_losing_status_not_designated, compliant).
test(absent_designation_is_unresolved) :-
    subject_status(micro_enterprise_designation_absent, unresolved).
test(absent_designation_is_referred_on) :-
    subject_checklist(micro_enterprise_designation_absent, [item(section_3_application, unknown(Result), _)|_]),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]).
test(unsure_interface_judgement_is_unresolved) :-
    subject_status(interface_judgement_unsure, unresolved).
test(unsure_interface_judgement_goes_to_a_lawyer) :-
    subject_checklist(interface_judgement_unsure, Items),
    member(item(article_25_interface_design, unknown(Result), _), Items),
    Result == needs_legal_review(open_textured(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, cite(eu_reg_2022_2065_art_25_1)), [inputs_relied_on([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - unsure, practice_covered_by_directive_2005_29_or_regulation_2016_679 - false])]).
test(settled_interface_judgement_is_compliant) :-
    subject_status(interface_judgement_settled, compliant).
test(missing_enterprise_status_is_unresolved) :-
    subject_status(enterprise_status_missing, unresolved).
test(missing_enterprise_status_names_the_first_key) :-
    subject_checklist(enterprise_status_missing, [item(section_3_application, unknown(indeterminate([provider_qualifies_as_micro_or_small_enterprise])), _)|_]).
test(stated_enterprise_status_is_compliant) :-
    subject_status(enterprise_status_stated, compliant).
test(malformed_value_is_unresolved_without_citations) :-
    dsa_arts_25_26_interface_and_ads_order_assess(malformed_value, dsa_arts_25_26_interface_and_ads_order_verdict(unresolved, [])).
test(malformed_value_rows_carry_the_input_problems) :-
    subject_checklist(malformed_value, [item(section_3_application, unknown(input_problems([wrong_type(advertisements_presented_to_recipient_on_interface)])), _)|_]).
test(well_formed_value_is_compliant) :-
    subject_status(well_formed_value, compliant).
test(every_checklist_has_five_cited_rows) :-
    findall(Subject, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), subject_checklist(Subject, Items), length(Items, 5), maplist(item_cited, Items)), Cited),
    findall(Subject, dsa_arts_25_26_interface_and_ads_order_subject(Subject), Subjects),
    Cited == Subjects.
test(status_is_the_projection_of_the_verdict) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(sensitive_profiling_advertisement, Profile),
    findall(Status, dsa_arts_25_26_interface_and_ads_order_status(Profile, Status), Statuses),
    Statuses == [not_compliant].
test(every_subject_is_resolvable) :-
    findall(Subject, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile), dsa_arts_25_26_interface_and_ads_order_decision_resolvable(Profile)), Resolvable),
    findall(Subject, dsa_arts_25_26_interface_and_ads_order_subject(Subject), Subjects),
    Resolvable == Subjects.
test(a_non_list_profile_is_unresolved) :-
    findall(Verdict, decide_dsa_arts_25_26_interface_and_ads_order(not_a_profile, Verdict), Verdicts),
    Verdicts == [dsa_arts_25_26_interface_and_ads_order_verdict(unresolved, [])].
test(provenance_constructor_builds) :-
    Term = provenance(pinned_source, unit_detail),
    functor(Term, provenance, 2).
test(url_constructor_builds) :-
    Term = url('https://digital-strategy.ec.europa.eu/en/policies/list-designated-vlops-and-vloses', retrieval_time),
    functor(Term, url, 2).
test(document_constructor_builds) :-
    Term = document(upload_identifier_one, sha256_value_one),
    functor(Term, document, 2).
test(section_3_applies_to_a_medium_enterprise) :-
    medium_profile([], Profile),
    findall(Result - Basis - Citations, section_3_application_status(Profile, Result, Basis, Citations), Answers),
    section_citations(Expected),
    Answers == [section_3_applies - [] - Expected].
test(section_3_not_applicable_copies_a_url_attestation) :-
    not_designated_url_statement(Statement),
    findall(Result - Basis - Citations, section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Statement)], Result, Basis, Citations), Answers),
    section_citations(Expected),
    Answers == [section_3_not_applicable - [outside_fact(designated_as_very_large_online_platform, Statement)] - Expected].
test(section_3_applies_to_a_designated_micro_enterprise_with_document_evidence) :-
    designated_document_statement(Statement),
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Statement)], Result, Basis, Citations),
    section_citations(Expected),
    Result == section_3_applies,
    Basis == [],
    Citations == Expected.
test(section_3_absent_designation_is_referred_on) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true)], Result, Basis, Citations),
    designation_referral([designated_as_very_large_online_platform - absent], Expected),
    Result == Expected,
    Basis == [],
    Citations == [].
test(section_3_names_the_missing_twelve_month_key) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, false)], Result, [], []),
    Result == indeterminate([provider_within_12_months_after_losing_micro_or_small_status]).
test(section_3_duplicate_key_is_an_input_problem) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false)], Result, [], []),
    Result == input_problems([duplicate_key(provider_qualifies_as_micro_or_small_enterprise)]).
test(article_25_prohibits_a_deceptive_uncovered_design) :-
    medium_profile([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false)], Profile),
    findall(Result - Basis - Citations, art_25_interface_design_status(Profile, Result, Basis, Citations), Answers),
    article_25_citations(Expected),
    Answers == [art_25_1_interface_design_prohibited - [] - Expected].
test(article_25_does_not_prohibit_a_fair_design) :-
    medium_profile([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, false)], Profile),
    art_25_interface_design_status(Profile, Result, Basis, Citations),
    article_25_citations(Expected),
    Result == art_25_1_interface_design_not_prohibited,
    Basis == [],
    Citations == Expected.
test(article_25_names_the_missing_judgement) :-
    art_25_interface_design_status([], Result, [], []),
    Result == indeterminate([interface_deceives_manipulates_or_impairs_free_and_informed_decisions]).
test(article_25_unsure_judgement_goes_to_a_lawyer) :-
    medium_profile([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, unsure), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false)], Profile),
    art_25_interface_design_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, cite(eu_reg_2022_2065_art_25_1)), [inputs_relied_on([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - unsure, practice_covered_by_directive_2005_29_or_regulation_2016_679 - false])]).
test(article_25_absent_designation_is_referred_on) :-
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false), attribute(provider_qualifies_as_micro_or_small_enterprise, true)], Result, [], []),
    designation_referral([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - true, practice_covered_by_directive_2005_29_or_regulation_2016_679 - false, designated_as_very_large_online_platform - absent], Expected),
    Result == Expected.
test(article_26_1_all_items_met_is_compliant) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, false)], Profile),
    findall(Result - Basis - Citations, art_26_1_advertisement_transparency_status(Profile, Result, Basis, Citations), Answers),
    article_26_1_citations(Expected),
    Answers == [art_26_1_transparency_compliant - [] - Expected].
test(article_26_1_unmarked_advertisement_is_not_compliant) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, false), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, false)], Profile),
    art_26_1_advertisement_transparency_status(Profile, Result, Basis, Citations),
    article_26_1_citations(Expected),
    Result == art_26_1_transparency_not_compliant,
    Basis == [],
    Citations == Expected.
test(article_26_1_no_advertisement_is_not_required) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, false)], Result, Basis, Citations),
    article_26_1_citations(Expected),
    Result == art_26_1_transparency_not_required,
    Basis == [],
    Citations == Expected.
test(article_26_1_names_the_missing_presentation_key) :-
    art_26_1_advertisement_transparency_status([], Result, [], []),
    Result == indeterminate([advertisements_presented_to_recipient_on_interface]).
test(article_26_1_unsure_marking_goes_to_a_lawyer) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, unsure), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, false)], Profile),
    art_26_1_advertisement_transparency_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(recipients_can_identify_that_information_is_advertisement, cite(eu_reg_2022_2065_art_26_1_a)), [inputs_relied_on([recipients_can_identify_that_information_is_advertisement - unsure, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented - true, recipients_can_access_meaningful_information_on_main_parameters - true])]).
test(article_26_2_functionality_without_declaration_is_compliant) :-
    medium_profile([attribute(commercial_communications_declaration_functionality_provided, true), attribute(recipient_declared_content_contains_commercial_communications, false)], Profile),
    findall(Result - Basis - Citations, art_26_2_commercial_communications_status(Profile, Result, Basis, Citations), Answers),
    article_26_2_citations(Expected),
    Answers == [art_26_2_declaration_duties_compliant - [] - Expected].
test(article_26_2_no_functionality_is_not_compliant) :-
    medium_profile([attribute(commercial_communications_declaration_functionality_provided, false)], Profile),
    art_26_2_commercial_communications_status(Profile, Result, Basis, Citations),
    article_26_2_citations(Expected),
    Result == art_26_2_declaration_duties_not_compliant,
    Basis == [],
    Citations == Expected.
test(article_26_2_excluded_micro_enterprise_is_not_required) :-
    not_designated_url_statement(Statement),
    art_26_2_commercial_communications_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Statement)], Result, Basis, Citations),
    article_26_2_citations(Expected),
    Result == art_26_2_declaration_duties_not_required,
    Basis == [],
    Citations == Expected.
test(article_26_2_names_the_missing_functionality_key) :-
    art_26_2_commercial_communications_status([], Result, [], []),
    Result == indeterminate([commercial_communications_declaration_functionality_provided]).
test(article_26_2_unsure_identifiability_goes_to_a_lawyer) :-
    medium_profile([attribute(commercial_communications_declaration_functionality_provided, true), attribute(recipient_declared_content_contains_commercial_communications, true), attribute(other_recipients_can_identify_declared_commercial_communications, unsure)], Profile),
    art_26_2_commercial_communications_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(other_recipients_can_identify_declared_commercial_communications, cite(eu_reg_2022_2065_art_26_2)), [inputs_relied_on([other_recipients_can_identify_declared_commercial_communications - unsure])]).
test(article_26_3_sensitive_profiling_is_prohibited) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, true)], Profile),
    findall(Result - Basis - Citations, art_26_3_profiling_advertising_status(Profile, Result, Basis, Citations), Answers),
    article_26_3_citations(Expected),
    Answers == [art_26_3_presentation_prohibited - [] - Expected].
test(article_26_3_ordinary_profiling_is_not_prohibited) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, false)], Profile),
    art_26_3_profiling_advertising_status(Profile, Result, Basis, Citations),
    article_26_3_citations(Expected),
    Result == art_26_3_presentation_not_prohibited,
    Basis == [],
    Citations == Expected.
test(article_26_3_names_the_missing_presentation_key) :-
    art_26_3_profiling_advertising_status([], Result, [], []),
    Result == indeterminate([advertisements_presented_to_recipient_on_interface]).
test(article_26_3_unsure_profiling_goes_to_a_lawyer) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, unsure)], Profile),
    art_26_3_profiling_advertising_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(advertisements_based_on_profiling_using_special_categories_of_personal_data, cite(eu_reg_2022_2065_art_26_3)), [inputs_relied_on([advertisements_based_on_profiling_using_special_categories_of_personal_data - unsure])]).

test(large_platform_is_not_not_compliant, fail) :-
    subject_status(large_platform_all_duties_met, not_compliant).
test(deceptive_interface_is_not_compliant_only, fail) :-
    subject_status(deceptive_interface_not_covered, compliant).
test(identified_payer_is_not_not_compliant, fail) :-
    subject_status(advertisement_payer_differs_identified, not_compliant).
test(identifiable_declared_content_is_not_not_compliant, fail) :-
    subject_status(declared_content_identifiable, not_compliant).
test(micro_enterprise_not_designated_is_not_compliant_only, fail) :-
    subject_status(micro_enterprise_not_designated, compliant).
test(well_formed_value_is_not_unresolved, fail) :-
    subject_status(well_formed_value, unresolved).
test(section_3_medium_enterprise_is_not_excluded, fail) :-
    medium_profile([], Profile),
    section_3_application_status(Profile, section_3_not_applicable, _, _).
test(article_25_fair_design_is_not_prohibited_only, fail) :-
    medium_profile([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, false)], Profile),
    art_25_interface_design_status(Profile, art_25_1_interface_design_prohibited, _, _).
test(article_26_1_unmarked_advertisement_is_not_compliant_only, fail) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, false), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, false)], Profile),
    art_26_1_advertisement_transparency_status(Profile, art_26_1_transparency_compliant, _, _).
test(article_26_2_no_functionality_is_not_compliant_only, fail) :-
    medium_profile([attribute(commercial_communications_declaration_functionality_provided, false)], Profile),
    art_26_2_commercial_communications_status(Profile, art_26_2_declaration_duties_compliant, _, _).
test(article_26_3_ordinary_profiling_is_not_prohibited_only, fail) :-
    medium_profile([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, false)], Profile),
    art_26_3_profiling_advertising_status(Profile, art_26_3_presentation_prohibited, _, _).

cp_test_names([every_subject_has_its_expected_status, every_subject_answers_exactly_once, every_status_is_in_the_status_table, near_miss_controls_get_a_different_status, large_platform_is_compliant, large_platform_cites_every_provision, deceptive_interface_is_not_compliant, deceptive_interface_row_is_prohibited, covered_practice_is_compliant, covered_practice_row_is_not_prohibited, unidentified_payer_is_not_compliant, unidentified_payer_row_is_not_compliant, identified_payer_is_compliant, missing_functionality_is_not_compliant, missing_functionality_row_is_not_compliant, provided_functionality_is_compliant, unidentifiable_declared_content_is_not_compliant, identifiable_declared_content_is_compliant, sensitive_profiling_is_not_compliant, sensitive_profiling_row_is_prohibited, profiling_without_special_categories_is_compliant, micro_enterprise_not_designated_is_not_applicable, micro_enterprise_not_designated_section_row_is_inapplicable, micro_enterprise_designated_is_compliant, micro_enterprise_designated_section_row_applies, within_twelve_months_is_not_applicable, past_twelve_months_is_compliant, absent_designation_is_unresolved, absent_designation_is_referred_on, unsure_interface_judgement_is_unresolved, unsure_interface_judgement_goes_to_a_lawyer, settled_interface_judgement_is_compliant, missing_enterprise_status_is_unresolved, missing_enterprise_status_names_the_first_key, stated_enterprise_status_is_compliant, malformed_value_is_unresolved_without_citations, malformed_value_rows_carry_the_input_problems, well_formed_value_is_compliant, every_checklist_has_five_cited_rows, status_is_the_projection_of_the_verdict, every_subject_is_resolvable, a_non_list_profile_is_unresolved, provenance_constructor_builds, url_constructor_builds, document_constructor_builds, section_3_applies_to_a_medium_enterprise, section_3_not_applicable_copies_a_url_attestation, section_3_applies_to_a_designated_micro_enterprise_with_document_evidence, section_3_absent_designation_is_referred_on, section_3_names_the_missing_twelve_month_key, section_3_duplicate_key_is_an_input_problem, article_25_prohibits_a_deceptive_uncovered_design, article_25_does_not_prohibit_a_fair_design, article_25_names_the_missing_judgement, article_25_unsure_judgement_goes_to_a_lawyer, article_25_absent_designation_is_referred_on, article_26_1_all_items_met_is_compliant, article_26_1_unmarked_advertisement_is_not_compliant, article_26_1_no_advertisement_is_not_required, article_26_1_names_the_missing_presentation_key, article_26_1_unsure_marking_goes_to_a_lawyer, article_26_2_functionality_without_declaration_is_compliant, article_26_2_no_functionality_is_not_compliant, article_26_2_excluded_micro_enterprise_is_not_required, article_26_2_names_the_missing_functionality_key, article_26_2_unsure_identifiability_goes_to_a_lawyer, article_26_3_sensitive_profiling_is_prohibited, article_26_3_ordinary_profiling_is_not_prohibited, article_26_3_names_the_missing_presentation_key, article_26_3_unsure_profiling_goes_to_a_lawyer]).
cp_test_fail_names([large_platform_is_not_not_compliant, deceptive_interface_is_not_compliant_only, identified_payer_is_not_not_compliant, identifiable_declared_content_is_not_not_compliant, micro_enterprise_not_designated_is_not_compliant_only, well_formed_value_is_not_unresolved, section_3_medium_enterprise_is_not_excluded, article_25_fair_design_is_not_prohibited_only, article_26_1_unmarked_advertisement_is_not_compliant_only, article_26_2_no_functionality_is_not_compliant_only, article_26_3_ordinary_profiling_is_not_prohibited_only]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
