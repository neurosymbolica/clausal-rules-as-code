% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_subject/1, conformity_marking_registration_profile_for/2, conformity_marking_registration_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [decide_conformity_marking_registration/2]).

baseline_profile([attribute(annex_iii_point, annex_iii_point_3), attribute(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, false), attribute(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, false), attribute(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, false), attribute(placed_on_the_market_or_put_into_service_before_the_application_day, false), attribute(significant_changes_in_design_from_the_application_day, false), attribute(intended_to_be_used_by_public_authorities, false), attribute(harmonised_standards_or_common_specifications_applied_in_full, true), attribute(applied_harmonised_standard_published_with_a_restriction, false), attribute(harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, false), attribute(intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, false), attribute(already_subject_to_a_conformity_assessment_procedure, true), attribute(change_pre_determined_for_a_system_that_continues_to_learn, false), attribute(substantial_modification, false), attribute(other_union_harmonisation_legislation_requires_an_eu_declaration_of_conformity, false), attribute(provided_digitally, false), attribute(affixing_to_the_system_possible_and_warranted, true), attribute(notified_body_involved_in_the_conformity_assessment, false), attribute(other_union_law_provides_for_affixing_the_ce_marking, false), attribute(deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, true)]).

fixture_case(before_annex_iii_day, procedure(date(2027, 12, 1)), []).
fixture_case(annex_iii_day_itself, procedure(date(2027, 12, 2)), []).
fixture_case(section_a_only_before_annex_i_day, procedure(date(2028, 8, 1)), [set(annex_iii_point, not_listed_in_annex_iii), set(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true)]).
fixture_case(section_a_only_on_annex_i_day, procedure(date(2028, 8, 2)), [set(annex_iii_point, not_listed_in_annex_iii), set(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true)]).
fixture_case(section_a_option_standards_in_full, procedure(date(2031, 1, 1)), [set(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true), set(harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, true)]).
fixture_case(section_a_option_standards_not_in_full, procedure(date(2031, 1, 1)), [set(covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, true), set(harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, true), set(harmonised_standards_or_common_specifications_applied_in_full, false)]).
fixture_case(point_one_standards_not_in_full, procedure(date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1), set(harmonised_standards_or_common_specifications_applied_in_full, false)]).
fixture_case(point_one_restricted_standard, procedure(date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1), set(applied_harmonised_standard_published_with_a_restriction, true)]).
fixture_case(point_one_standards_in_full, procedure(date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1)]).
fixture_case(not_listed_and_not_covered, procedure(date(2031, 1, 1)), [set(annex_iii_point, not_listed_in_annex_iii)]).
fixture_case(concluded_not_high_risk_procedure, procedure(date(2031, 1, 1)), [set(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true)]).
fixture_case(annex_x_component_2030_12_30, procedure(date(2030, 12, 30)), [set(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, true)]).
fixture_case(annex_x_component_2030_12_31, procedure(date(2030, 12, 31)), [set(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, true)]).
fixture_case(public_authority_2030_08_01, procedure(date(2030, 8, 1)), [set(placed_on_the_market_or_put_into_service_before_the_application_day, true), set(intended_to_be_used_by_public_authorities, true)]).
fixture_case(public_authority_2030_08_02, procedure(date(2030, 8, 2)), [set(placed_on_the_market_or_put_into_service_before_the_application_day, true), set(intended_to_be_used_by_public_authorities, true)]).
fixture_case(placed_before_application_day_no_change, procedure(date(2031, 1, 1)), [set(placed_on_the_market_or_put_into_service_before_the_application_day, true)]).
fixture_case(placed_before_application_day_significant_change, procedure(date(2031, 1, 1)), [set(placed_on_the_market_or_put_into_service_before_the_application_day, true), set(significant_changes_in_design_from_the_application_day, true)]).
fixture_case(missing_annex_iii_point, procedure(date(2031, 1, 1)), [dropped(annex_iii_point)]).
fixture_case(law_enforcement_market_surveillance_authority, notified_body(date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1), set(intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, true)]).
fixture_case(notified_body_of_the_providers_choice_case, notified_body(date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1)]).
fixture_case(notified_body_point_three, notified_body(date(2031, 1, 1)), [set(intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, true)]).
fixture_case(no_previous_assessment, new_assessment(date(2031, 1, 1)), [set(already_subject_to_a_conformity_assessment_procedure, false), set(substantial_modification, true)]).
fixture_case(continuous_learning_pre_determined_change, new_assessment(date(2031, 1, 1)), [set(change_pre_determined_for_a_system_that_continues_to_learn, true), set(substantial_modification, unsure)]).
fixture_case(substantial_modification_made, new_assessment(date(2031, 1, 1)), [set(substantial_modification, true)]).
fixture_case(substantial_modification_not_made, new_assessment(date(2031, 1, 1)), []).
fixture_case(substantial_modification_unsure, new_assessment(date(2031, 1, 1)), [set(substantial_modification, unsure)]).
fixture_case(single_declaration, declaration(date(2031, 1, 1)), [set(other_union_harmonisation_legislation_requires_an_eu_declaration_of_conformity, true)]).
fixture_case(declaration_under_this_regulation_case, declaration(date(2031, 1, 1)), []).
fixture_case(keeping_leap_day_end_day, keeping(date(2028, 2, 29), date(2038, 2, 28)), []).
fixture_case(keeping_leap_day_day_after, keeping(date(2028, 2, 29), date(2038, 3, 1)), []).
fixture_case(keeping_ordinary_end_day, keeping(date(2027, 12, 2), date(2037, 12, 2)), []).
fixture_case(keeping_ordinary_day_after, keeping(date(2027, 12, 2), date(2037, 12, 3)), []).
fixture_case(keeping_assessment_before_placing, keeping(date(2030, 1, 1), date(2029, 12, 31)), []).
fixture_case(digital_marking_required, ce_marking(digital_ce_marking, date(2031, 1, 1)), [set(provided_digitally, true)]).
fixture_case(digital_marking_not_required, ce_marking(digital_ce_marking, date(2031, 1, 1)), []).
fixture_case(marking_affixed_to_the_system, ce_marking(ce_marking_affixed_to_the_system, date(2031, 1, 1)), []).
fixture_case(marking_affixed_to_a_digital_system_not_required, ce_marking(ce_marking_affixed_to_the_system, date(2031, 1, 1)), [set(provided_digitally, true)]).
fixture_case(marking_on_the_packaging, ce_marking(ce_marking_affixed_to_the_packaging_or_accompanying_documentation, date(2031, 1, 1)), [set(affixing_to_the_system_possible_and_warranted, false)]).
fixture_case(marking_on_the_packaging_not_required, ce_marking(ce_marking_affixed_to_the_packaging_or_accompanying_documentation, date(2031, 1, 1)), []).
fixture_case(notified_body_number_required, ce_marking(identification_number_of_the_notified_body, date(2031, 1, 1)), [set(notified_body_involved_in_the_conformity_assessment, true)]).
fixture_case(notified_body_number_not_required, ce_marking(identification_number_of_the_notified_body, date(2031, 1, 1)), []).
fixture_case(other_union_law_indication, ce_marking(indication_of_the_other_union_law, date(2031, 1, 1)), [set(other_union_law_provides_for_affixing_the_ce_marking, true)]).
fixture_case(other_union_law_indication_not_required, ce_marking(indication_of_the_other_union_law, date(2031, 1, 1)), []).
fixture_case(affixing_unsure, ce_marking(ce_marking_affixed_to_the_system, date(2031, 1, 1)), [set(affixing_to_the_system_possible_and_warranted, unsure)]).
fixture_case(registration_before_annex_iii_day, registration(provider, date(2027, 12, 1)), []).
fixture_case(registration_point_two_provider, registration(provider, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_2)]).
fixture_case(registration_point_three_provider, registration(provider, date(2031, 1, 1)), []).
fixture_case(registration_point_one_provider, registration(provider, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1)]).
fixture_case(registration_point_two_concluded_not_high_risk, registration(provider, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_2), set(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true)]).
fixture_case(registration_point_one_concluded_not_high_risk, registration(provider, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_1), set(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true)]).
fixture_case(registration_not_listed, registration(provider, date(2031, 1, 1)), [set(annex_iii_point, not_listed_in_annex_iii)]).
fixture_case(registration_annex_x_concluded_2030_12_30, registration(provider, date(2030, 12, 30)), [set(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true), set(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, true)]).
fixture_case(registration_annex_x_concluded_2030_12_31, registration(provider, date(2030, 12, 31)), [set(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, true), set(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, true)]).
fixture_case(empty_registration_profile, registration(provider, date(2031, 1, 1)), [replaced([])]).
fixture_case(deployer_private, registration(deployer, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_4), set(deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, false)]).
fixture_case(deployer_public_point_four, registration(deployer, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_4)]).
fixture_case(deployer_public_point_six, registration(deployer, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_6)]).
fixture_case(deployer_public_point_two, registration(deployer, date(2031, 1, 1)), [set(annex_iii_point, annex_iii_point_2)]).
fixture_case(duplicate_and_unknown_keys, procedure(date(2031, 1, 1)), [added(attribute(provided_digitally, true)), added(attribute(colour, red))]).
fixture_case(invalid_date_2027_02_30, procedure(date(2027, 2, 30)), []).
fixture_case(wrong_registrant, registration(importer, date(2031, 1, 1)), []).
fixture_case(listed_items_section_b, items(annex_viii_section_b), []).
fixture_case(listed_items_section_b_secure_section, items(annex_viii_section_b_secure_section), []).
fixture_case(listed_items_unknown_list, items(annex_x), []).

conformity_marking_registration_subject(Subject) :-
    fixture_case(Subject, _, _).

conformity_marking_registration_profile_for(Subject, Request) :-
    fixture_case(Subject, QueryKind, ProfileEdits),
    baseline_profile(BaselineProfile),
    edited_profile(ProfileEdits, BaselineProfile, EditedProfile),
    query_request(QueryKind, EditedProfile, Request).

query_request(procedure(AssessmentDate), Profile, conformity_assessment_procedure(Profile, AssessmentDate)).
query_request(notified_body(AssessmentDate), Profile, annex_vii_notified_body(Profile, AssessmentDate)).
query_request(new_assessment(AssessmentDate), Profile, new_conformity_assessment_status(Profile, AssessmentDate)).
query_request(declaration(AssessmentDate), Profile, declaration_of_conformity_status(Profile, AssessmentDate)).
query_request(keeping(PlacingDate, AssessmentDate), _, declaration_keeping_status(PlacingDate, AssessmentDate)).
query_request(ce_marking(Element, AssessmentDate), Profile, ce_marking_status(Profile, Element, AssessmentDate)).
query_request(registration(Registrant, AssessmentDate), Profile, registration_status(Profile, Registrant, AssessmentDate)).
query_request(items(ItemList), _, listed_items(ItemList)).

edited_profile([], Profile, Profile).
edited_profile([ProfileEdit|ProfileEdits], Profile, EditedProfile) :-
    profile_edit(ProfileEdit, Profile, NextProfile),
    edited_profile(ProfileEdits, NextProfile, EditedProfile).

profile_edit(set(AttributeKey, Value), Profile, EditedProfile) :-
    maplist(entry_with_value(AttributeKey, Value), Profile, EditedProfile).
profile_edit(dropped(AttributeKey), Profile, EditedProfile) :-
    entries_without(Profile, AttributeKey, EditedProfile).
profile_edit(added(Entry), Profile, EditedProfile) :-
    append(Profile, [Entry], EditedProfile).
profile_edit(replaced(NewProfile), _, NewProfile).

entry_with_value(AttributeKey, Value, attribute(EntryKey, _), attribute(EntryKey, Value)) :-
    EntryKey == AttributeKey.
entry_with_value(AttributeKey, _, attribute(EntryKey, EntryValue), attribute(EntryKey, EntryValue)) :-
    EntryKey \== AttributeKey.

entries_without([], _, []).
entries_without([attribute(EntryKey, _)|Entries], AttributeKey, KeptEntries) :-
    EntryKey == AttributeKey,
    entries_without(Entries, AttributeKey, KeptEntries).
entries_without([attribute(EntryKey, EntryValue)|Entries], AttributeKey, [attribute(EntryKey, EntryValue)|KeptEntries]) :-
    EntryKey \== AttributeKey,
    entries_without(Entries, AttributeKey, KeptEntries).

conformity_marking_registration_assess(Subject, Result) :-
    conformity_marking_registration_profile_for(Subject, Request),
    decide_conformity_marking_registration(Request, Result).

test(subject_names_are_unique) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    sort(Subjects, DistinctSubjects),
    length(Subjects, SubjectCount),
    length(DistinctSubjects, SubjectCount).
test(every_subject_builds_one_request) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    maplist(one_request, Subjects).
test(the_baseline_has_every_contract_key) :-
    baseline_profile(BaselineProfile),
    length(BaselineProfile, 20).

one_request(Subject) :-
    findall(Request, conformity_marking_registration_profile_for(Subject, Request), Requests),
    length(Requests, 1).
