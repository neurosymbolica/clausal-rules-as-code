% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [decide_dsa_arts_25_26_interface_and_ads_order/2, dsa_arts_25_26_interface_and_ads_order_status/2, dsa_arts_25_26_interface_and_ads_order_checklist/2, dsa_arts_25_26_interface_and_ads_order_decision_resolvable/1, dsa_arts_25_26_interface_and_ads_order_status_values/1, section_3_application_status/4, art_25_interface_design_status/4, art_26_1_advertisement_transparency_status/4, art_26_2_commercial_communications_status/4, art_26_3_profiling_advertising_status/4, section_3_applies/0, section_3_not_applicable/0, art_25_1_interface_design_prohibited/0, art_25_1_interface_design_not_prohibited/0, art_26_1_transparency_compliant/0, art_26_1_transparency_not_compliant/0, art_26_1_transparency_not_required/0, art_26_2_declaration_duties_compliant/0, art_26_2_declaration_duties_not_compliant/0, art_26_2_declaration_duties_not_required/0, art_26_3_presentation_prohibited/0, art_26_3_presentation_not_prohibited/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(clausal_lists_extra, [min_list/2]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_kernel, [dsa_arts_25_26_interface_and_ads_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_citations, [implements/1]).

section_3_applies.

section_3_not_applicable.

art_25_1_interface_design_prohibited.

art_25_1_interface_design_not_prohibited.

art_26_1_transparency_compliant.

art_26_1_transparency_not_compliant.

art_26_1_transparency_not_required.

art_26_2_declaration_duties_compliant.

art_26_2_declaration_duties_not_compliant.

art_26_2_declaration_duties_not_required.

art_26_3_presentation_prohibited.

art_26_3_presentation_not_prohibited.

final_citations(section_3_applies, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
final_citations(section_3_not_applicable, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
final_citations(art_25_1_interface_design_prohibited, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2)]).
final_citations(art_25_1_interface_design_not_prohibited, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2)]).
final_citations(art_26_1_transparency_compliant, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d)]).
final_citations(art_26_1_transparency_not_compliant, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d)]).
final_citations(art_26_1_transparency_not_required, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_1), cite(eu_reg_2022_2065_art_26_1_a), cite(eu_reg_2022_2065_art_26_1_b), cite(eu_reg_2022_2065_art_26_1_c), cite(eu_reg_2022_2065_art_26_1_d)]).
final_citations(art_26_2_declaration_duties_compliant, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_2)]).
final_citations(art_26_2_declaration_duties_not_compliant, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_2)]).
final_citations(art_26_2_declaration_duties_not_required, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_2)]).
final_citations(art_26_3_presentation_prohibited, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_3)]).
final_citations(art_26_3_presentation_not_prohibited, [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_3)]).

result_class(section_3_applies, final).
result_class(section_3_not_applicable, final_with_outside_fact).
result_class(art_25_1_interface_design_prohibited, final).
result_class(art_25_1_interface_design_not_prohibited, final).
result_class(art_26_1_transparency_compliant, final).
result_class(art_26_1_transparency_not_compliant, final).
result_class(art_26_1_transparency_not_required, final).
result_class(art_26_2_declaration_duties_compliant, final).
result_class(art_26_2_declaration_duties_not_compliant, final).
result_class(art_26_2_declaration_duties_not_required, final).
result_class(art_26_3_presentation_prohibited, final).
result_class(art_26_3_presentation_not_prohibited, final).
result_class(indeterminate(_), not_final).
result_class(needs_legal_review(_, _), not_final).
result_class(input_problems(_), not_final).

judgement_citation(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, cite(eu_reg_2022_2065_art_25_1)).
judgement_citation(practice_covered_by_directive_2005_29_or_regulation_2016_679, cite(eu_reg_2022_2065_art_25_2)).
judgement_citation(recipients_can_identify_that_information_is_advertisement, cite(eu_reg_2022_2065_art_26_1_a)).
judgement_citation(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, cite(eu_reg_2022_2065_art_26_1_b)).
judgement_citation(recipients_can_access_meaningful_information_on_main_parameters, cite(eu_reg_2022_2065_art_26_1_d)).
judgement_citation(recipients_can_identify_person_who_paid_for_advertisement, cite(eu_reg_2022_2065_art_26_1_c)).
judgement_citation(advertisements_based_on_profiling_using_special_categories_of_personal_data, cite(eu_reg_2022_2065_art_26_3)).
judgement_citation(other_recipients_can_identify_declared_commercial_communications, cite(eu_reg_2022_2065_art_26_2)).

outside_fact_row(designated_as_very_large_online_platform, cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)).

profile_value(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
profile_value(Profile, ProfileKey, Value) :-
    profile_has(Profile, ProfileKey),
    profile_get(Profile, ProfileKey, Value).

designation_state(Profile, absent, absent) :-
    profile_lacks(Profile, designated_as_very_large_online_platform).
designation_state(Profile, Value, Statement) :-
    profile_has(Profile, designated_as_very_large_online_platform),
    profile_get(Profile, designated_as_very_large_online_platform, Statement),
    Statement = attested(Value, _Attestation).

present_pair(_, absent, []).
present_pair(ProfileKey, Value, [ProfileKey - Value]) :-
    member(Value, [true, false, unsure]).

unsure_entry(ProfileKey, unsure, [ProfileKey]).
unsure_entry(_, Value, []) :-
    member(Value, [true, false, absent]).

absent_entry(ProfileKey, absent, [ProfileKey]).
absent_entry(_, Value, []) :-
    member(Value, [true, false, unsure]).

first_ranked(Candidates, Result) :-
    sort(Candidates, Sorted),
    pairs_keys(Sorted, StepRanks),
    min_list(StepRanks, LowestRank),
    member(LowestRank - Result, Sorted).

section_kind(section_3_applies, applies).
section_kind(section_3_not_applicable, not_applicable).
section_kind(indeterminate(_), missing).
section_kind(needs_legal_review(_, _), referral).

designation_referral(Pairs, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)])) :-
    outside_fact_row(designated_as_very_large_online_platform, Citation, Target).

open_textured_review(InputKey, Citation, Pairs, needs_legal_review(open_textured(InputKey, Citation), [inputs_relied_on(Pairs)])).

answer_basis(Result, Statement, [outside_fact(designated_as_very_large_online_platform, Statement)]) :-
    result_class(Result, final_with_outside_fact).
answer_basis(Result, _, []) :-
    result_class(Result, final).
answer_basis(Result, _, []) :-
    result_class(Result, not_final).

answer_citations(Result, Citations) :-
    result_class(Result, final),
    final_citations(Result, Citations).
answer_citations(Result, Citations) :-
    result_class(Result, final_with_outside_fact),
    final_citations(Result, Citations).
answer_citations(Result, []) :-
    result_class(Result, not_final).

status_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
status_answer([], Profile, Decide, Result, Basis, Citations) :-
    call(Decide, Profile, Result),
    designation_state(Profile, _, Statement),
    answer_basis(Result, Statement, Basis),
    answer_citations(Result, Citations).

section_3_application_status(Profile, Result, Basis, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems),
    status_answer(Problems, Profile, section_3_result, Result, Basis, Citations).

art_25_interface_design_status(Profile, Result, Basis, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems),
    status_answer(Problems, Profile, art_25_result, Result, Basis, Citations).

art_26_1_advertisement_transparency_status(Profile, Result, Basis, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems),
    status_answer(Problems, Profile, art_26_1_result, Result, Basis, Citations).

art_26_2_commercial_communications_status(Profile, Result, Basis, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems),
    status_answer(Problems, Profile, art_26_2_result, Result, Basis, Citations).

art_26_3_profiling_advertising_status(Profile, Result, Basis, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems),
    status_answer(Problems, Profile, art_26_3_result, Result, Basis, Citations).

section_3_result(Profile, Result) :-
    implements(eu_reg_2022_2065_chapter_3_section_3),
    profile_value(Profile, provider_qualifies_as_micro_or_small_enterprise, Qualifies),
    profile_value(Profile, provider_within_12_months_after_losing_micro_or_small_status, WithinPeriod),
    designation_state(Profile, Designation, _),
    exemption_status(Qualifies, WithinPeriod, Exemption),
    section_3_step(Exemption, Designation, Qualifies, WithinPeriod, Result).

exemption_status(true, _, exempt) :-
    implements(eu_reg_2022_2065_art_19_1).
exemption_status(Qualifies, true, exempt) :-
    implements(eu_reg_2022_2065_art_19_1),
    member(Qualifies, [false, absent]).
exemption_status(false, false, not_exempt) :-
    implements(eu_reg_2022_2065_art_19_1).
exemption_status(absent, WithinPeriod, open) :-
    implements(eu_reg_2022_2065_art_19_1),
    member(WithinPeriod, [false, absent]).
exemption_status(false, absent, open) :-
    implements(eu_reg_2022_2065_art_19_1).

section_3_step(not_exempt, _, _, _, section_3_applies) :-
    implements(eu_reg_2022_2065_art_19_1).
section_3_step(exempt, true, _, _, section_3_applies) :-
    implements(eu_reg_2022_2065_art_19_2).
section_3_step(open, true, _, _, section_3_applies) :-
    implements(eu_reg_2022_2065_art_19_2).
section_3_step(exempt, false, _, _, section_3_not_applicable) :-
    implements(eu_reg_2022_2065_art_19_1).
section_3_step(exempt, absent, _, _, Result) :-
    implements(eu_reg_2022_2065_art_19_2),
    designation_referral([designated_as_very_large_online_platform - absent], Result).
section_3_step(open, Designation, Qualifies, WithinPeriod, indeterminate([MissingKey])) :-
    implements(eu_reg_2022_2065_art_19_1),
    member(Designation, [false, absent]),
    first_open_enterprise_key(Qualifies, WithinPeriod, MissingKey).

first_open_enterprise_key(absent, _, provider_qualifies_as_micro_or_small_enterprise).
first_open_enterprise_key(false, absent, provider_within_12_months_after_losing_micro_or_small_status).

art_25_result(Profile, Result) :-
    profile_value(Profile, interface_deceives_manipulates_or_impairs_free_and_informed_decisions, Deceives),
    profile_value(Profile, practice_covered_by_directive_2005_29_or_regulation_2016_679, Covered),
    section_3_result(Profile, Section),
    findall(StepRank - Candidate, art_25_step(Deceives, Covered, Section, StepRank, Candidate), Candidates),
    first_ranked(Candidates, Result).

art_25_step(false, _, _, 6, art_25_1_interface_design_not_prohibited) :-
    implements(eu_reg_2022_2065_art_25_1).
art_25_step(_, true, _, 6, art_25_1_interface_design_not_prohibited) :-
    implements(eu_reg_2022_2065_art_25_2).
art_25_step(_, _, Section, 7, art_25_1_interface_design_not_prohibited) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, not_applicable).
art_25_step(true, false, Section, 8, art_25_1_interface_design_prohibited) :-
    implements(eu_reg_2022_2065_art_25_1),
    section_kind(Section, applies).
art_25_step(absent, _, _, 9, indeterminate([interface_deceives_manipulates_or_impairs_free_and_informed_decisions])) :-
    implements(eu_reg_2022_2065_art_25_1).
art_25_step(Deceives, absent, _, 9, indeterminate([practice_covered_by_directive_2005_29_or_regulation_2016_679])) :-
    implements(eu_reg_2022_2065_art_25_2),
    member(Deceives, [true, false, unsure]).
art_25_step(_, _, Section, 10, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, missing).
art_25_step(Deceives, Covered, Section, 11, Result) :-
    implements(eu_reg_2022_2065_art_19_2),
    section_kind(Section, referral),
    designation_referral([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - Deceives, practice_covered_by_directive_2005_29_or_regulation_2016_679 - Covered, designated_as_very_large_online_platform - absent], Result).
art_25_step(Deceives, Covered, Section, 12, Result) :-
    implements(eu_reg_2022_2065_art_25_1),
    section_kind(Section, applies),
    unsure_entry(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, Deceives, DeceivesUnsure),
    unsure_entry(practice_covered_by_directive_2005_29_or_regulation_2016_679, Covered, CoveredUnsure),
    append(DeceivesUnsure, CoveredUnsure, [UnsureKey|_]),
    judgement_citation(UnsureKey, Citation),
    open_textured_review(UnsureKey, Citation, [interface_deceives_manipulates_or_impairs_free_and_informed_decisions - Deceives, practice_covered_by_directive_2005_29_or_regulation_2016_679 - Covered], Result).

art_26_1_result(Profile, Result) :-
    profile_value(Profile, advertisements_presented_to_recipient_on_interface, Presented),
    profile_value(Profile, recipients_can_identify_that_information_is_advertisement, IdentifiesAdvertisement),
    profile_value(Profile, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, IdentifiesBehalf),
    profile_value(Profile, recipients_can_access_meaningful_information_on_main_parameters, AccessesParameters),
    profile_value(Profile, person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, PayerDiffers),
    profile_value(Profile, recipients_can_identify_person_who_paid_for_advertisement, IdentifiesPayer),
    designation_state(Profile, Designation, _),
    section_3_result(Profile, Section),
    payer_identity_read(PayerDiffers, IdentifiesPayer, PayerRead),
    transparency_items(IdentifiesAdvertisement, IdentifiesBehalf, AccessesParameters, PayerDiffers, IdentifiesPayer, ItemsStatus),
    transparency_missing(IdentifiesAdvertisement, IdentifiesBehalf, AccessesParameters, PayerDiffers, IdentifiesPayer, Missing),
    present_pair(recipients_can_identify_that_information_is_advertisement, IdentifiesAdvertisement, AdvertisementPair),
    present_pair(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, IdentifiesBehalf, BehalfPair),
    present_pair(recipients_can_access_meaningful_information_on_main_parameters, AccessesParameters, ParametersPair),
    present_pair(recipients_can_identify_person_who_paid_for_advertisement, PayerRead, PayerPair),
    append([AdvertisementPair, BehalfPair, ParametersPair, PayerPair], Pairs),
    unsure_entry(recipients_can_identify_that_information_is_advertisement, IdentifiesAdvertisement, AdvertisementUnsure),
    unsure_entry(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, IdentifiesBehalf, BehalfUnsure),
    unsure_entry(recipients_can_access_meaningful_information_on_main_parameters, AccessesParameters, ParametersUnsure),
    unsure_entry(recipients_can_identify_person_who_paid_for_advertisement, PayerRead, PayerUnsure),
    append([AdvertisementUnsure, BehalfUnsure, ParametersUnsure, PayerUnsure], UnsureKeys),
    findall(StepRank - Candidate, transparency_step(transparency(Presented, ItemsStatus, Missing, Designation, Section, Pairs, UnsureKeys), StepRank, Candidate), Candidates),
    first_ranked(Candidates, Result).

payer_identity_read(false, _, absent).
payer_identity_read(PayerDiffers, IdentifiesPayer, IdentifiesPayer) :-
    member(PayerDiffers, [true, absent]).

transparency_items(IdentifiesAdvertisement, IdentifiesBehalf, AccessesParameters, PayerDiffers, IdentifiesPayer, ItemsStatus) :-
    implements(eu_reg_2022_2065_art_26_1),
    judgement_item(IdentifiesAdvertisement, AdvertisementStatus),
    judgement_item(IdentifiesBehalf, BehalfStatus),
    judgement_item(AccessesParameters, ParametersStatus),
    payer_item(PayerDiffers, IdentifiesPayer, PayerStatus),
    combine_items(AdvertisementStatus, BehalfStatus, FirstStatus),
    combine_items(FirstStatus, ParametersStatus, SecondStatus),
    combine_items(SecondStatus, PayerStatus, ItemsStatus).

judgement_item(true, met).
judgement_item(false, failed).
judgement_item(unsure, open).
judgement_item(absent, open).

payer_item(false, _, met) :-
    implements(eu_reg_2022_2065_art_26_1_c).
payer_item(PayerDiffers, true, met) :-
    implements(eu_reg_2022_2065_art_26_1_c),
    member(PayerDiffers, [true, absent]).
payer_item(true, false, failed) :-
    implements(eu_reg_2022_2065_art_26_1_c).
payer_item(true, IdentifiesPayer, open) :-
    implements(eu_reg_2022_2065_art_26_1_c),
    member(IdentifiesPayer, [unsure, absent]).
payer_item(absent, IdentifiesPayer, open) :-
    implements(eu_reg_2022_2065_art_26_1_c),
    member(IdentifiesPayer, [false, unsure, absent]).

combine_items(failed, _, failed).
combine_items(met, Status, Status).
combine_items(open, failed, failed).
combine_items(open, met, open).
combine_items(open, open, open).

transparency_missing(IdentifiesAdvertisement, IdentifiesBehalf, AccessesParameters, PayerDiffers, IdentifiesPayer, Missing) :-
    implements(eu_reg_2022_2065_art_26_1),
    absent_entry(recipients_can_identify_that_information_is_advertisement, IdentifiesAdvertisement, AdvertisementMissing),
    absent_entry(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, IdentifiesBehalf, BehalfMissing),
    absent_entry(recipients_can_access_meaningful_information_on_main_parameters, AccessesParameters, ParametersMissing),
    conditional_missing(PayerDiffers, IdentifiesPayer, person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, recipients_can_identify_person_who_paid_for_advertisement, PayerMissing),
    append([AdvertisementMissing, BehalfMissing, ParametersMissing, PayerMissing], Missing).

conditional_missing(absent, Judgement, ConditionKey, _, [ConditionKey]) :-
    member(Judgement, [false, unsure, absent]).
conditional_missing(absent, true, _, _, []).
conditional_missing(true, absent, _, JudgementKey, [JudgementKey]).
conditional_missing(true, Judgement, _, _, []) :-
    member(Judgement, [true, false, unsure]).
conditional_missing(false, _, _, _, []).

transparency_step(transparency(false, _, _, _, _, _, _), 13, art_26_1_transparency_not_required) :-
    implements(eu_reg_2022_2065_art_26_1).
transparency_step(transparency(_, _, _, _, Section, _, _), 14, art_26_1_transparency_not_required) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, not_applicable).
transparency_step(transparency(true, failed, _, _, Section, _, _), 15, art_26_1_transparency_not_compliant) :-
    implements(eu_reg_2022_2065_art_26_1),
    section_kind(Section, applies).
transparency_step(transparency(true, met, _, _, Section, _, _), 16, art_26_1_transparency_compliant) :-
    implements(eu_reg_2022_2065_art_26_1),
    section_kind(Section, applies).
transparency_step(transparency(absent, _, _, _, _, _, _), 17, indeterminate([advertisements_presented_to_recipient_on_interface])) :-
    implements(eu_reg_2022_2065_art_26_1).
transparency_step(transparency(_, _, _, false, Section, _, _), 18, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, missing).
transparency_step(transparency(_, open, [MissingKey|_], _, _, _, _), 19, indeterminate([MissingKey])) :-
    implements(eu_reg_2022_2065_art_26_1).
transparency_step(transparency(_, _, _, _, Section, _, _), 20, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, missing).
transparency_step(transparency(_, _, _, _, Section, Pairs, _), 21, Result) :-
    implements(eu_reg_2022_2065_art_19_2),
    section_kind(Section, referral),
    append(Pairs, [designated_as_very_large_online_platform - absent], ReferralPairs),
    designation_referral(ReferralPairs, Result).
transparency_step(transparency(true, _, _, _, Section, Pairs, [UnsureKey|_]), 22, Result) :-
    implements(eu_reg_2022_2065_art_26_1),
    section_kind(Section, applies),
    judgement_citation(UnsureKey, Citation),
    open_textured_review(UnsureKey, Citation, Pairs, Result).

art_26_2_result(Profile, Result) :-
    profile_value(Profile, commercial_communications_declaration_functionality_provided, Functionality),
    profile_value(Profile, recipient_declared_content_contains_commercial_communications, Declared),
    profile_value(Profile, other_recipients_can_identify_declared_commercial_communications, Identifies),
    designation_state(Profile, Designation, _),
    section_3_result(Profile, Section),
    declaration_identity_read(Declared, Identifies, IdentifiesRead),
    declaration_duties(Functionality, Declared, Identifies, DutiesStatus),
    declaration_missing(Functionality, Declared, Identifies, Missing),
    present_pair(other_recipients_can_identify_declared_commercial_communications, IdentifiesRead, Pairs),
    findall(StepRank - Candidate, declaration_step(declaration(Functionality, Declared, Identifies, DutiesStatus, Missing, Designation, Section, Pairs), StepRank, Candidate), Candidates),
    first_ranked(Candidates, Result).

declaration_identity_read(false, _, absent).
declaration_identity_read(Declared, Identifies, Identifies) :-
    member(Declared, [true, absent]).

declaration_duties(Functionality, Declared, Identifies, DutiesStatus) :-
    implements(eu_reg_2022_2065_art_26_2),
    functionality_item(Functionality, FunctionalityStatus),
    declaration_item(Declared, Identifies, DeclarationStatus),
    combine_items(FunctionalityStatus, DeclarationStatus, DutiesStatus).

functionality_item(true, met) :-
    implements(eu_reg_2022_2065_art_26_2).
functionality_item(false, failed) :-
    implements(eu_reg_2022_2065_art_26_2).
functionality_item(absent, open) :-
    implements(eu_reg_2022_2065_art_26_2).

declaration_item(false, _, met) :-
    implements(eu_reg_2022_2065_art_26_2).
declaration_item(Declared, true, met) :-
    implements(eu_reg_2022_2065_art_26_2),
    member(Declared, [true, absent]).
declaration_item(true, false, failed) :-
    implements(eu_reg_2022_2065_art_26_2).
declaration_item(true, Identifies, open) :-
    implements(eu_reg_2022_2065_art_26_2),
    member(Identifies, [unsure, absent]).
declaration_item(absent, Identifies, open) :-
    implements(eu_reg_2022_2065_art_26_2),
    member(Identifies, [false, unsure, absent]).

declaration_missing(Functionality, Declared, Identifies, Missing) :-
    implements(eu_reg_2022_2065_art_26_2),
    absent_entry(commercial_communications_declaration_functionality_provided, Functionality, FunctionalityMissing),
    conditional_missing(Declared, Identifies, recipient_declared_content_contains_commercial_communications, other_recipients_can_identify_declared_commercial_communications, DeclarationMissing),
    append(FunctionalityMissing, DeclarationMissing, Missing).

declaration_step(declaration(_, _, _, _, _, _, Section, _), 23, art_26_2_declaration_duties_not_required) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, not_applicable).
declaration_step(declaration(_, _, _, failed, _, _, Section, _), 24, art_26_2_declaration_duties_not_compliant) :-
    implements(eu_reg_2022_2065_art_26_2),
    section_kind(Section, applies).
declaration_step(declaration(_, _, _, met, _, _, Section, _), 25, art_26_2_declaration_duties_compliant) :-
    implements(eu_reg_2022_2065_art_26_2),
    section_kind(Section, applies).
declaration_step(declaration(_, _, _, _, _, false, Section, _), 26, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, missing).
declaration_step(declaration(_, _, _, open, [MissingKey|_], _, _, _), 27, indeterminate([MissingKey])) :-
    implements(eu_reg_2022_2065_art_26_2).
declaration_step(declaration(_, _, _, _, _, _, Section, _), 28, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, missing).
declaration_step(declaration(_, _, _, _, _, _, Section, Pairs), 29, Result) :-
    implements(eu_reg_2022_2065_art_19_2),
    section_kind(Section, referral),
    append(Pairs, [designated_as_very_large_online_platform - absent], ReferralPairs),
    designation_referral(ReferralPairs, Result).
declaration_step(declaration(true, true, unsure, _, _, _, Section, _), 30, Result) :-
    implements(eu_reg_2022_2065_art_26_2),
    section_kind(Section, applies),
    judgement_citation(other_recipients_can_identify_declared_commercial_communications, Citation),
    open_textured_review(other_recipients_can_identify_declared_commercial_communications, Citation, [other_recipients_can_identify_declared_commercial_communications - unsure], Result).

art_26_3_result(Profile, Result) :-
    profile_value(Profile, advertisements_presented_to_recipient_on_interface, Presented),
    profile_value(Profile, advertisements_based_on_profiling_using_special_categories_of_personal_data, Profiling),
    section_3_result(Profile, Section),
    findall(StepRank - Candidate, profiling_step(Presented, Profiling, Section, StepRank, Candidate), Candidates),
    first_ranked(Candidates, Result).

profiling_step(false, _, _, 31, art_26_3_presentation_not_prohibited) :-
    implements(eu_reg_2022_2065_art_26_3).
profiling_step(_, false, _, 31, art_26_3_presentation_not_prohibited) :-
    implements(eu_reg_2022_2065_art_26_3).
profiling_step(_, _, Section, 32, art_26_3_presentation_not_prohibited) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, not_applicable).
profiling_step(true, true, Section, 33, art_26_3_presentation_prohibited) :-
    implements(eu_reg_2022_2065_art_26_3),
    section_kind(Section, applies).
profiling_step(absent, _, _, 34, indeterminate([advertisements_presented_to_recipient_on_interface])) :-
    implements(eu_reg_2022_2065_art_26_3).
profiling_step(Presented, absent, _, 34, indeterminate([advertisements_based_on_profiling_using_special_categories_of_personal_data])) :-
    implements(eu_reg_2022_2065_art_26_3),
    member(Presented, [true, false]).
profiling_step(_, _, Section, 35, Section) :-
    implements(eu_reg_2022_2065_art_19_1),
    section_kind(Section, missing).
profiling_step(_, Profiling, Section, 36, Result) :-
    implements(eu_reg_2022_2065_art_19_2),
    section_kind(Section, referral),
    present_pair(advertisements_based_on_profiling_using_special_categories_of_personal_data, Profiling, Pairs),
    append(Pairs, [designated_as_very_large_online_platform - absent], ReferralPairs),
    designation_referral(ReferralPairs, Result).
profiling_step(true, unsure, Section, 37, Result) :-
    implements(eu_reg_2022_2065_art_26_3),
    section_kind(Section, applies),
    judgement_citation(advertisements_based_on_profiling_using_special_categories_of_personal_data, Citation),
    open_textured_review(advertisements_based_on_profiling_using_special_categories_of_personal_data, Citation, [advertisements_based_on_profiling_using_special_categories_of_personal_data - unsure], Result).

dsa_arts_25_26_interface_and_ads_order_status_values([compliant, not_compliant, not_applicable, unresolved]).

checklist_rows([row(section_3_application, section_3_application_status, section_3_applies), row(article_25_interface_design, art_25_interface_design_status, art_25_1_interface_design_prohibited), row(article_26_1_advertisement_transparency, art_26_1_advertisement_transparency_status, art_26_1_transparency_compliant), row(article_26_2_commercial_communications, art_26_2_commercial_communications_status, art_26_2_declaration_duties_compliant), row(article_26_3_profiling_advertising, art_26_3_profiling_advertising_status, art_26_3_presentation_prohibited)]).

result_item_status(section_3_applies, applicable).
result_item_status(section_3_not_applicable, inapplicable).
result_item_status(art_25_1_interface_design_not_prohibited, met).
result_item_status(art_25_1_interface_design_prohibited, unmet(art_25_1_interface_design_prohibited)).
result_item_status(art_26_1_transparency_compliant, met).
result_item_status(art_26_1_transparency_not_compliant, unmet(art_26_1_transparency_not_compliant)).
result_item_status(art_26_1_transparency_not_required, inapplicable).
result_item_status(art_26_2_declaration_duties_compliant, met).
result_item_status(art_26_2_declaration_duties_not_compliant, unmet(art_26_2_declaration_duties_not_compliant)).
result_item_status(art_26_2_declaration_duties_not_required, inapplicable).
result_item_status(art_26_3_presentation_not_prohibited, met).
result_item_status(art_26_3_presentation_prohibited, unmet(art_26_3_presentation_prohibited)).
result_item_status(indeterminate(MissingKeys), unknown(indeterminate(MissingKeys))).
result_item_status(needs_legal_review(Reason, Context), unknown(needs_legal_review(Reason, Context))).
result_item_status(input_problems(Problems), unknown(input_problems(Problems))).

checklist_item(Profile, row(RowIdentifier, Query, Representative), item(RowIdentifier, Status, Citations)) :-
    call(Query, Profile, Result, _, _),
    result_item_status(Result, Status),
    final_citations(Representative, Citations).

dsa_arts_25_26_interface_and_ads_order_checklist(Profile, Items) :-
    checklist_rows(Rows),
    maplist(checklist_item(Profile), Rows, Items).

facade_citations(Profile, Citations) :-
    checklist_rows(Rows),
    findall(Citation, (member(row(_, Query, _), Rows), call(Query, Profile, _, _, QueryCitations), member(Citation, QueryCitations)), AllCitations),
    sort(AllCitations, Citations).

facade_summary(Profile, Status, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_checklist(Profile, [item(_, SectionStatus, _)|Obligations]),
    findall(unmet, member(item(_, unmet(_), _), Obligations), UnmetFlags),
    findall(unknown, member(item(_, unknown(_), _), Obligations), UnknownFlags),
    summary_status(SectionStatus, UnmetFlags, UnknownFlags, Status),
    facade_citations(Profile, Citations).

summary_status(inapplicable, _, _, not_applicable).
summary_status(unknown(_), _, _, unresolved).
summary_status(applicable, [_|_], _, not_compliant).
summary_status(applicable, [], [], compliant).
summary_status(applicable, [], [_|_], unresolved).

decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(compliant, Citations)) :-
    facade_summary(Profile, compliant, Citations).
decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(not_compliant, Citations)) :-
    facade_summary(Profile, not_compliant, Citations).
decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(not_applicable, Citations)) :-
    facade_summary(Profile, not_applicable, Citations).
decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(unresolved, Citations)) :-
    facade_summary(Profile, unresolved, Citations).

dsa_arts_25_26_interface_and_ads_order_status(Profile, Status) :-
    decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(Status, _Citations)).

dsa_arts_25_26_interface_and_ads_order_decision_resolvable(Profile) :-
    decide_dsa_arts_25_26_interface_and_ads_order(Profile, _Verdict).

test(section_3_applies_to_a_medium_enterprise) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], section_3_applies, [], Citations),
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)].
test(section_3_not_applicable_names_the_statement) :-
    Statement = attested(false, attestation(host_user, at_time, commission_list_checked, none)),
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, Statement)], section_3_not_applicable, Basis, _),
    Basis == [outside_fact(designated_as_very_large_online_platform, Statement)].
test(section_3_designation_overrides_with_empty_basis) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, attested(true, attestation(host_user, at_time, commission_list_checked, none)))], section_3_applies, [], _).
test(section_3_absent_designation_is_referred) :-
    section_3_application_status([attribute(provider_within_12_months_after_losing_micro_or_small_status, true)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]).
test(section_3_names_the_first_missing_enterprise_key) :-
    section_3_application_status([], indeterminate([provider_qualifies_as_micro_or_small_enterprise]), [], []).
test(article_25_prohibits_a_deceptive_design) :-
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_25_1_interface_design_prohibited, [], _).
test(article_25_carve_out_decides_before_section_3) :-
    art_25_interface_design_status([attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, true)], art_25_1_interface_design_not_prohibited, [], Citations),
    Citations == [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_25_1), cite(eu_reg_2022_2065_art_25_2)].
test(article_25_missing_judgement_comes_before_section_keys) :-
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, unsure)], indeterminate([practice_covered_by_directive_2005_29_or_regulation_2016_679]), [], []).
test(article_25_unsure_carve_out_goes_to_a_lawyer) :-
    art_25_interface_design_status([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, true), attribute(practice_covered_by_directive_2005_29_or_regulation_2016_679, unsure), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], Result, [], []),
    Result == needs_legal_review(open_textured(practice_covered_by_directive_2005_29_or_regulation_2016_679, cite(eu_reg_2022_2065_art_25_2)), [inputs_relied_on([interface_deceives_manipulates_or_impairs_free_and_informed_decisions - true, practice_covered_by_directive_2005_29_or_regulation_2016_679 - unsure])]).
test(article_26_1_unidentified_payer_is_not_compliant) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_identify_person_who_paid_for_advertisement, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_26_1_transparency_not_compliant, [], _).
test(article_26_1_same_payer_is_compliant) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(recipients_can_identify_that_information_is_advertisement, true), attribute(recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, true), attribute(recipients_can_access_meaningful_information_on_main_parameters, true), attribute(person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_26_1_transparency_compliant, [], _).
test(article_26_1_enterprise_key_first_when_not_designated) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(designated_as_very_large_online_platform, attested(false, attestation(host_user, at_time, commission_list_checked, none)))], indeterminate([provider_qualifies_as_micro_or_small_enterprise]), [], []).
test(article_26_1_item_key_first_otherwise) :-
    art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, true)], indeterminate([recipients_can_identify_that_information_is_advertisement]), [], []).
test(article_26_2_no_functionality_is_not_compliant) :-
    art_26_2_commercial_communications_status([attribute(commercial_communications_declaration_functionality_provided, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_26_2_declaration_duties_not_compliant, [], _).
test(article_26_3_profiling_with_special_data_is_prohibited) :-
    art_26_3_profiling_advertising_status([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, true), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_26_3_presentation_prohibited, [], _).
test(article_26_3_referral_carries_the_judgement) :-
    art_26_3_profiling_advertising_status([attribute(advertisements_presented_to_recipient_on_interface, true), attribute(advertisements_based_on_profiling_using_special_categories_of_personal_data, unsure), attribute(provider_qualifies_as_micro_or_small_enterprise, true)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([advertisements_based_on_profiling_using_special_categories_of_personal_data - unsure, designated_as_very_large_online_platform - absent])]).
test(input_problems_answer_every_query) :-
    art_25_interface_design_status([attribute(advertisements_presented_to_recipient_on_interface, unsure), attribute(made_up_key, true)], input_problems([wrong_type(advertisements_presented_to_recipient_on_interface), unknown_key(made_up_key)]), [], []).
test(a_non_list_profile_is_wrong_type) :-
    section_3_application_status(not_a_profile, input_problems([wrong_type(profile)]), [], []).
test(every_query_answers_once) :-
    findall(Result, art_26_1_advertisement_transparency_status([attribute(advertisements_presented_to_recipient_on_interface, false)], Result, _, _), Results),
    Results == [art_26_1_transparency_not_required].
test(facade_not_applicable_for_an_excluded_small_platform) :-
    decide_dsa_arts_25_26_interface_and_ads_order([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, attested(false, attestation(host_user, at_time, commission_list_checked, none)))], dsa_arts_25_26_interface_and_ads_order_verdict(not_applicable, _)).
test(facade_unresolved_on_input_problems) :-
    decide_dsa_arts_25_26_interface_and_ads_order(not_a_profile, dsa_arts_25_26_interface_and_ads_order_verdict(unresolved, [])).

test(section_3_medium_enterprise_is_not_excluded, fail) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], section_3_not_applicable, _, _).
test(article_26_2_no_functionality_is_not_compliant_only, fail) :-
    art_26_2_commercial_communications_status([attribute(commercial_communications_declaration_functionality_provided, false), attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], art_26_2_declaration_duties_compliant, _, _).
