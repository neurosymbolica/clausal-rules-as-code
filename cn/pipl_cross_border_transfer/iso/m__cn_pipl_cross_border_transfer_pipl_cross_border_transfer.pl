% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2, pipl_cross_border_transfer_status/2, pipl_cross_border_transfer_checklist/2, pipl_cross_border_transfer_decision_resolvable/1, pipl_cross_border_transfer_status_values/1, pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3, pinned_text_not_applicable/0, out_of_scope/0, in_scope/0, condition_met/0, security_assessment_required/0, no_condition_met/0, store_in_china/0, not_required/0, requirement_not_met/0, requirement_met/0, approval_not_required/0, approval_obtained/0, provision_prohibited/0, listed_recipient/0, not_listed/0, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, min_list/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__cn_pipl_cross_border_transfer_kernel, [pipl_cross_border_transfer_input_problems/2, key_absent/2, key_true/2, key_false/2, key_unsure/2, key_not_true/2, key_not_false/2, relied_pairs/3]).
:- use_module(m__cn_pipl_cross_border_transfer_citations, [implements/1, citation_vocabulary/2]).

contract_keys([pinned_text_in_force_at_provision, decides_purposes_and_means, processing_in_china, personal_information_of_individuals_in_china, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china, other_case_prescribed_by_law, collected_or_generated_in_china, critical_information_infrastructure_operator, reaches_prescribed_quantity, security_assessment_passed, security_assessment_dispensed_with, protection_certification_obtained, standard_contract_concluded, other_prescribed_condition_met, treaty_conditions_followed, individuals_informed_of_transfer_matters, separate_consent_obtained, necessary_measures_taken, recipient_is_foreign_judicial_or_enforcement_body, stored_in_china, competent_authority_approved, recipient_on_restriction_list]).

indeterminate([MissingKey]) :-
    atom(MissingKey).

needs_legal_review(open_textured(Input, Citation), [inputs_relied_on(Pairs)]) :-
    open_textured(Input, Citation),
    inputs_relied_on(Pairs).

open_textured(Input, cite(CitationKey)) :-
    atom(Input),
    atom(CitationKey),
    citation_vocabulary(CitationKey, _).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs),
    maplist(relied_pair, Pairs).

relied_pair(Key - _Value) :-
    atom(Key).

input_problems([Problem|Problems]) :-
    nonvar(Problem),
    clausal_is_list(Problems).

unknown_key(Key) :-
    contract_keys(ContractKeys),
    outside_contract_keys(Key, ContractKeys).

outside_contract_keys(_, []).
outside_contract_keys(Key, [ContractKey|ContractKeys]) :-
    ContractKey \== Key,
    outside_contract_keys(Key, ContractKeys).

wrong_type(profile).
wrong_type(Key) :-
    atom(Key),
    contract_keys(ContractKeys),
    memberd_t(Key, ContractKeys, true).

duplicate_key(Key) :-
    atom(Key),
    contract_keys(ContractKeys),
    memberd_t(Key, ContractKeys, true).

pinned_text_not_applicable.

out_of_scope.

in_scope.

condition_met.

security_assessment_required.

no_condition_met.

store_in_china.

not_required.

requirement_not_met.

requirement_met.

approval_not_required.

approval_obtained.

provision_prohibited.

listed_recipient.

not_listed.

provenance(_Source, Detail) :-
    detail_free_t(Detail, IsFree),
    provenance_detail(IsFree, Detail).

detail_free_t(Detail, true) :-
    var(Detail).
detail_free_t(Detail, false) :-
    nonvar(Detail).

provenance_detail(true, caller_statement).
provenance_detail(false, _GivenDetail).

answer_citations(pipl_cross_border_scope, out_of_scope, [cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]).
answer_citations(pipl_cross_border_scope, in_scope, [cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]).
answer_citations(transfer_condition, condition_met, [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]).
answer_citations(transfer_condition, security_assessment_required, [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_40_p1)]).
answer_citations(transfer_condition, no_condition_met, [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2)]).
answer_citations(localisation_duty, store_in_china, [cite(cn_pipl_art_40_p1)]).
answer_citations(localisation_duty, not_required, [cite(cn_pipl_art_40_p1)]).
answer_citations(notice_and_separate_consent, requirement_not_met, [cite(cn_pipl_art_39_p1)]).
answer_citations(notice_and_separate_consent, requirement_met, [cite(cn_pipl_art_39_p1)]).
answer_citations(recipient_protection_measures, requirement_not_met, [cite(cn_pipl_art_38_p3)]).
answer_citations(recipient_protection_measures, requirement_met, [cite(cn_pipl_art_38_p3)]).
answer_citations(foreign_authority_provision, approval_not_required, [cite(cn_pipl_art_41_p1)]).
answer_citations(foreign_authority_provision, approval_obtained, [cite(cn_pipl_art_41_p1)]).
answer_citations(foreign_authority_provision, provision_prohibited, [cite(cn_pipl_art_41_p1)]).
answer_citations(restriction_list_status, listed_recipient, [cite(cn_pipl_art_42_p1)]).
answer_citations(restriction_list_status, not_listed, [cite(cn_pipl_art_42_p1)]).

referral_inputs(pipl_cross_border_scope, [decides_purposes_and_means, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china]).
referral_inputs(notice_and_separate_consent, [individuals_informed_of_transfer_matters, separate_consent_obtained]).
referral_inputs(recipient_protection_measures, [necessary_measures_taken]).

pipl_cross_border_transfer_status_values([input_invalid, pinned_text_not_applicable, out_of_scope, eligible, ineligible, undetermined]).

query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
query_answer([], Profile, StepPredicate, Result, Citations) :-
    findall(Step - StepResult - StepCitations, call(StepPredicate, Profile, Step, StepResult, StepCitations), Candidates),
    first_step(Candidates, Result, Citations).

first_step(Candidates, Result, Citations) :-
    sort(Candidates, UniqueCandidates),
    findall(Step, member(Step - _ - _, UniqueCandidates), Steps),
    min_list(Steps, FirstStep),
    member(FirstStep - Result - Citations, UniqueCandidates).

query_pairs(Query, Profile, Pairs) :-
    referral_inputs(Query, Keys),
    relied_pairs(Keys, Profile, Pairs).

territorial_test_met(Profile) :-
    implements(cn_pipl_art_3_p1),
    key_true(Profile, processing_in_china).
territorial_test_met(Profile) :-
    implements(cn_pipl_art_3_p2_i1),
    key_true(Profile, personal_information_of_individuals_in_china),
    extraterritorial_case_true(Profile).

extraterritorial_case_true(Profile) :-
    implements(cn_pipl_art_3_p2_i1),
    key_true(Profile, offers_products_or_services_to_individuals_in_china).
extraterritorial_case_true(Profile) :-
    implements(cn_pipl_art_3_p2_i2),
    key_true(Profile, analyses_or_evaluates_individuals_in_china).
extraterritorial_case_true(Profile) :-
    implements(cn_pipl_art_3_p2_i3),
    key_true(Profile, other_case_prescribed_by_law).

territorial_test_fails(Profile) :-
    implements(cn_pipl_art_3_p1),
    key_false(Profile, processing_in_china),
    key_false(Profile, personal_information_of_individuals_in_china).
territorial_test_fails(Profile) :-
    implements(cn_pipl_art_3_p1),
    key_false(Profile, processing_in_china),
    extraterritorial_cases_all_false(Profile).

extraterritorial_cases_all_false(Profile) :-
    implements(cn_pipl_art_3_p2_i3),
    key_false(Profile, offers_products_or_services_to_individuals_in_china),
    key_false(Profile, analyses_or_evaluates_individuals_in_china),
    key_false(Profile, other_case_prescribed_by_law).

extraterritorial_way_not_met(Profile) :-
    implements(cn_pipl_art_3_p2_i1),
    key_not_true(Profile, personal_information_of_individuals_in_china).
extraterritorial_way_not_met(Profile) :-
    implements(cn_pipl_art_3_p2_i1),
    key_not_true(Profile, offers_products_or_services_to_individuals_in_china),
    key_not_true(Profile, analyses_or_evaluates_individuals_in_china),
    key_not_true(Profile, other_case_prescribed_by_law).

article_40_case_holds(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_true(Profile, collected_or_generated_in_china),
    key_true(Profile, critical_information_infrastructure_operator).
article_40_case_holds(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_true(Profile, collected_or_generated_in_china),
    key_true(Profile, reaches_prescribed_quantity).

article_40_case_fails(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_false(Profile, collected_or_generated_in_china).
article_40_case_fails(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_false(Profile, critical_information_infrastructure_operator),
    key_false(Profile, reaches_prescribed_quantity).

article_38_route_met(Profile) :-
    implements(cn_pipl_art_38_p1_i2),
    key_true(Profile, protection_certification_obtained).
article_38_route_met(Profile) :-
    implements(cn_pipl_art_38_p1_i3),
    key_true(Profile, standard_contract_concluded).
article_38_route_met(Profile) :-
    implements(cn_pipl_art_38_p1_i4),
    key_true(Profile, other_prescribed_condition_met).
article_38_route_met(Profile) :-
    implements(cn_pipl_art_38_p2),
    key_true(Profile, treaty_conditions_followed).

no_article_38_route_met(Profile) :-
    implements(cn_pipl_art_38_p1),
    key_false(Profile, protection_certification_obtained),
    key_false(Profile, standard_contract_concluded),
    key_false(Profile, other_prescribed_condition_met),
    key_false(Profile, treaty_conditions_followed).

route_alone_settles(Profile) :-
    implements(cn_pipl_art_40_p1),
    article_40_case_fails(Profile).
route_alone_settles(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_true(Profile, security_assessment_dispensed_with).

operator_status_not_false(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_not_false(Profile, critical_information_infrastructure_operator).
operator_status_not_false(Profile) :-
    implements(cn_pipl_art_40_p1),
    key_not_false(Profile, reaches_prescribed_quantity).

pipl_cross_border_scope(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, scope_step, Result, Citations).

scope_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_3_p1),
    key_absent(Profile, pinned_text_in_force_at_provision).
scope_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_3_p1),
    key_false(Profile, pinned_text_in_force_at_provision).
scope_step(Profile, 3, out_of_scope, Citations) :-
    implements(cn_pipl_art_73_p1_i1),
    key_false(Profile, decides_purposes_and_means),
    answer_citations(pipl_cross_border_scope, out_of_scope, Citations).
scope_step(Profile, 4, out_of_scope, Citations) :-
    implements(cn_pipl_art_3_p1),
    territorial_test_fails(Profile),
    answer_citations(pipl_cross_border_scope, out_of_scope, Citations).
scope_step(Profile, 5, indeterminate([decides_purposes_and_means]), []) :-
    implements(cn_pipl_art_73_p1_i1),
    key_absent(Profile, decides_purposes_and_means).
scope_step(Profile, 6, indeterminate([processing_in_china]), []) :-
    implements(cn_pipl_art_3_p1),
    key_absent(Profile, processing_in_china),
    extraterritorial_way_not_met(Profile).
scope_step(Profile, 7, indeterminate([personal_information_of_individuals_in_china]), []) :-
    implements(cn_pipl_art_3_p2_i1),
    key_false(Profile, processing_in_china),
    key_absent(Profile, personal_information_of_individuals_in_china).
scope_step(Profile, 8, indeterminate([offers_products_or_services_to_individuals_in_china]), []) :-
    implements(cn_pipl_art_3_p2_i1),
    key_false(Profile, processing_in_china),
    key_true(Profile, personal_information_of_individuals_in_china),
    key_absent(Profile, offers_products_or_services_to_individuals_in_china),
    key_not_true(Profile, analyses_or_evaluates_individuals_in_china),
    key_not_true(Profile, other_case_prescribed_by_law).
scope_step(Profile, 9, indeterminate([analyses_or_evaluates_individuals_in_china]), []) :-
    implements(cn_pipl_art_3_p2_i2),
    key_false(Profile, processing_in_china),
    key_true(Profile, personal_information_of_individuals_in_china),
    key_absent(Profile, analyses_or_evaluates_individuals_in_china),
    key_not_true(Profile, offers_products_or_services_to_individuals_in_china),
    key_not_true(Profile, other_case_prescribed_by_law).
scope_step(Profile, 10, indeterminate([other_case_prescribed_by_law]), []) :-
    implements(cn_pipl_art_3_p2_i3),
    key_false(Profile, processing_in_china),
    key_true(Profile, personal_information_of_individuals_in_china),
    key_absent(Profile, other_case_prescribed_by_law),
    key_not_true(Profile, offers_products_or_services_to_individuals_in_china),
    key_not_true(Profile, analyses_or_evaluates_individuals_in_china).
scope_step(Profile, 11, needs_legal_review(open_textured(decides_purposes_and_means, cite(cn_pipl_art_73_p1_i1)), [inputs_relied_on(Pairs)]), []) :-
    implements(cn_pipl_art_73_p1_i1),
    key_unsure(Profile, decides_purposes_and_means),
    query_pairs(pipl_cross_border_scope, Profile, Pairs).
scope_step(Profile, 12, needs_legal_review(open_textured(offers_products_or_services_to_individuals_in_china, cite(cn_pipl_art_3_p2_i1)), [inputs_relied_on(Pairs)]), []) :-
    implements(cn_pipl_art_3_p2_i1),
    key_false(Profile, processing_in_china),
    key_true(Profile, personal_information_of_individuals_in_china),
    key_unsure(Profile, offers_products_or_services_to_individuals_in_china),
    key_not_true(Profile, analyses_or_evaluates_individuals_in_china),
    key_false(Profile, other_case_prescribed_by_law),
    query_pairs(pipl_cross_border_scope, Profile, Pairs).
scope_step(Profile, 13, needs_legal_review(open_textured(analyses_or_evaluates_individuals_in_china, cite(cn_pipl_art_3_p2_i2)), [inputs_relied_on(Pairs)]), []) :-
    implements(cn_pipl_art_3_p2_i2),
    key_false(Profile, processing_in_china),
    key_true(Profile, personal_information_of_individuals_in_china),
    key_unsure(Profile, analyses_or_evaluates_individuals_in_china),
    key_false(Profile, offers_products_or_services_to_individuals_in_china),
    key_false(Profile, other_case_prescribed_by_law),
    query_pairs(pipl_cross_border_scope, Profile, Pairs).
scope_step(Profile, 14, in_scope, Citations) :-
    implements(cn_pipl_art_73_p1_i1),
    key_true(Profile, decides_purposes_and_means),
    territorial_test_met(Profile),
    answer_citations(pipl_cross_border_scope, in_scope, Citations).

transfer_condition(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, transfer_step, Result, Citations).

transfer_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_38_p1),
    key_absent(Profile, pinned_text_in_force_at_provision).
transfer_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_38_p1),
    key_false(Profile, pinned_text_in_force_at_provision).
transfer_step(Profile, 3, condition_met, Citations) :-
    implements(cn_pipl_art_38_p1_i1),
    key_true(Profile, security_assessment_passed),
    answer_citations(transfer_condition, condition_met, Citations).
transfer_step(Profile, 4, condition_met, Citations) :-
    implements(cn_pipl_art_40_p1),
    article_40_case_holds(Profile),
    key_true(Profile, security_assessment_dispensed_with),
    answer_citations(transfer_condition, condition_met, Citations).
transfer_step(Profile, 5, condition_met, Citations) :-
    implements(cn_pipl_art_38_p1),
    article_40_case_fails(Profile),
    article_38_route_met(Profile),
    answer_citations(transfer_condition, condition_met, Citations).
transfer_step(Profile, 6, condition_met, Citations) :-
    implements(cn_pipl_art_38_p1),
    key_true(Profile, security_assessment_dispensed_with),
    article_38_route_met(Profile),
    answer_citations(transfer_condition, condition_met, Citations).
transfer_step(Profile, 7, security_assessment_required, Citations) :-
    implements(cn_pipl_art_40_p1),
    article_40_case_holds(Profile),
    key_false(Profile, security_assessment_passed),
    key_false(Profile, security_assessment_dispensed_with),
    answer_citations(transfer_condition, security_assessment_required, Citations).
transfer_step(Profile, 8, no_condition_met, Citations) :-
    implements(cn_pipl_art_38_p1),
    article_40_case_fails(Profile),
    key_false(Profile, security_assessment_passed),
    no_article_38_route_met(Profile),
    answer_citations(transfer_condition, no_condition_met, Citations).
transfer_step(Profile, 9, indeterminate([security_assessment_passed]), []) :-
    implements(cn_pipl_art_38_p1_i1),
    key_absent(Profile, security_assessment_passed).
transfer_step(Profile, 10, indeterminate([protection_certification_obtained]), []) :-
    implements(cn_pipl_art_38_p1_i2),
    route_alone_settles(Profile),
    key_absent(Profile, protection_certification_obtained),
    key_not_true(Profile, standard_contract_concluded),
    key_not_true(Profile, other_prescribed_condition_met),
    key_not_true(Profile, treaty_conditions_followed).
transfer_step(Profile, 11, indeterminate([standard_contract_concluded]), []) :-
    implements(cn_pipl_art_38_p1_i3),
    route_alone_settles(Profile),
    key_absent(Profile, standard_contract_concluded),
    key_not_true(Profile, protection_certification_obtained),
    key_not_true(Profile, other_prescribed_condition_met),
    key_not_true(Profile, treaty_conditions_followed).
transfer_step(Profile, 12, indeterminate([other_prescribed_condition_met]), []) :-
    implements(cn_pipl_art_38_p1_i4),
    route_alone_settles(Profile),
    key_absent(Profile, other_prescribed_condition_met),
    key_not_true(Profile, protection_certification_obtained),
    key_not_true(Profile, standard_contract_concluded),
    key_not_true(Profile, treaty_conditions_followed).
transfer_step(Profile, 13, indeterminate([treaty_conditions_followed]), []) :-
    implements(cn_pipl_art_38_p2),
    route_alone_settles(Profile),
    key_absent(Profile, treaty_conditions_followed),
    key_not_true(Profile, protection_certification_obtained),
    key_not_true(Profile, standard_contract_concluded),
    key_not_true(Profile, other_prescribed_condition_met).
transfer_step(Profile, 14, indeterminate([security_assessment_dispensed_with]), []) :-
    implements(cn_pipl_art_40_p1),
    article_38_route_met(Profile),
    key_absent(Profile, security_assessment_dispensed_with).
transfer_step(Profile, 15, indeterminate([collected_or_generated_in_china]), []) :-
    implements(cn_pipl_art_40_p1),
    key_absent(Profile, collected_or_generated_in_china),
    operator_status_not_false(Profile).
transfer_step(Profile, 16, indeterminate([critical_information_infrastructure_operator]), []) :-
    implements(cn_pipl_art_40_p1),
    key_not_false(Profile, collected_or_generated_in_china),
    key_absent(Profile, critical_information_infrastructure_operator),
    key_not_true(Profile, reaches_prescribed_quantity).
transfer_step(Profile, 17, indeterminate([reaches_prescribed_quantity]), []) :-
    implements(cn_pipl_art_40_p1),
    key_not_false(Profile, collected_or_generated_in_china),
    key_absent(Profile, reaches_prescribed_quantity),
    key_not_true(Profile, critical_information_infrastructure_operator).
transfer_step(Profile, 18, indeterminate([security_assessment_dispensed_with]), []) :-
    implements(cn_pipl_art_40_p1),
    article_40_case_holds(Profile),
    key_absent(Profile, security_assessment_dispensed_with).

localisation_duty(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, localisation_step, Result, Citations).

localisation_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_40_p1),
    key_absent(Profile, pinned_text_in_force_at_provision).
localisation_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_40_p1),
    key_false(Profile, pinned_text_in_force_at_provision).
localisation_step(Profile, 3, store_in_china, Citations) :-
    implements(cn_pipl_art_40_p1),
    article_40_case_holds(Profile),
    answer_citations(localisation_duty, store_in_china, Citations).
localisation_step(Profile, 4, not_required, Citations) :-
    implements(cn_pipl_art_40_p1),
    article_40_case_fails(Profile),
    answer_citations(localisation_duty, not_required, Citations).
localisation_step(Profile, 5, indeterminate([collected_or_generated_in_china]), []) :-
    implements(cn_pipl_art_40_p1),
    key_absent(Profile, collected_or_generated_in_china).
localisation_step(Profile, 6, indeterminate([critical_information_infrastructure_operator]), []) :-
    implements(cn_pipl_art_40_p1),
    key_absent(Profile, critical_information_infrastructure_operator),
    key_not_true(Profile, reaches_prescribed_quantity).
localisation_step(Profile, 7, indeterminate([reaches_prescribed_quantity]), []) :-
    implements(cn_pipl_art_40_p1),
    key_absent(Profile, reaches_prescribed_quantity),
    key_not_true(Profile, critical_information_infrastructure_operator).

notice_and_separate_consent(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, notice_step, Result, Citations).

notice_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_39_p1),
    key_absent(Profile, pinned_text_in_force_at_provision).
notice_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_39_p1),
    key_false(Profile, pinned_text_in_force_at_provision).
notice_step(Profile, 3, requirement_not_met, Citations) :-
    implements(cn_pipl_art_39_p1),
    key_false(Profile, individuals_informed_of_transfer_matters),
    answer_citations(notice_and_separate_consent, requirement_not_met, Citations).
notice_step(Profile, 4, requirement_not_met, Citations) :-
    implements(cn_pipl_art_39_p1),
    key_false(Profile, separate_consent_obtained),
    answer_citations(notice_and_separate_consent, requirement_not_met, Citations).
notice_step(Profile, 5, indeterminate([individuals_informed_of_transfer_matters]), []) :-
    implements(cn_pipl_art_39_p1),
    key_absent(Profile, individuals_informed_of_transfer_matters).
notice_step(Profile, 6, indeterminate([separate_consent_obtained]), []) :-
    implements(cn_pipl_art_39_p1),
    key_absent(Profile, separate_consent_obtained).
notice_step(Profile, 7, needs_legal_review(open_textured(individuals_informed_of_transfer_matters, cite(cn_pipl_art_39_p1)), [inputs_relied_on(Pairs)]), []) :-
    implements(cn_pipl_art_39_p1),
    key_unsure(Profile, individuals_informed_of_transfer_matters),
    query_pairs(notice_and_separate_consent, Profile, Pairs).
notice_step(Profile, 8, needs_legal_review(open_textured(separate_consent_obtained, cite(cn_pipl_art_39_p1)), [inputs_relied_on(Pairs)]), []) :-
    implements(cn_pipl_art_39_p1),
    key_unsure(Profile, separate_consent_obtained),
    query_pairs(notice_and_separate_consent, Profile, Pairs).
notice_step(Profile, 9, requirement_met, Citations) :-
    implements(cn_pipl_art_39_p1),
    key_true(Profile, individuals_informed_of_transfer_matters),
    key_true(Profile, separate_consent_obtained),
    answer_citations(notice_and_separate_consent, requirement_met, Citations).

recipient_protection_measures(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, recipient_step, Result, Citations).

recipient_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_38_p3),
    key_absent(Profile, pinned_text_in_force_at_provision).
recipient_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_38_p3),
    key_false(Profile, pinned_text_in_force_at_provision).
recipient_step(Profile, 3, requirement_not_met, Citations) :-
    implements(cn_pipl_art_38_p3),
    key_false(Profile, necessary_measures_taken),
    answer_citations(recipient_protection_measures, requirement_not_met, Citations).
recipient_step(Profile, 4, indeterminate([necessary_measures_taken]), []) :-
    implements(cn_pipl_art_38_p3),
    key_absent(Profile, necessary_measures_taken).
recipient_step(Profile, 5, needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on(Pairs)]), []) :-
    implements(cn_pipl_art_38_p3),
    key_unsure(Profile, necessary_measures_taken),
    query_pairs(recipient_protection_measures, Profile, Pairs).
recipient_step(Profile, 6, requirement_met, Citations) :-
    implements(cn_pipl_art_38_p3),
    key_true(Profile, necessary_measures_taken),
    answer_citations(recipient_protection_measures, requirement_met, Citations).

foreign_authority_provision(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, foreign_step, Result, Citations).

foreign_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_41_p1),
    key_absent(Profile, pinned_text_in_force_at_provision).
foreign_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_41_p1),
    key_false(Profile, pinned_text_in_force_at_provision).
foreign_step(Profile, 3, approval_not_required, Citations) :-
    implements(cn_pipl_art_41_p1),
    key_false(Profile, recipient_is_foreign_judicial_or_enforcement_body),
    answer_citations(foreign_authority_provision, approval_not_required, Citations).
foreign_step(Profile, 4, approval_not_required, Citations) :-
    implements(cn_pipl_art_41_p1),
    key_false(Profile, stored_in_china),
    answer_citations(foreign_authority_provision, approval_not_required, Citations).
foreign_step(Profile, 5, indeterminate([recipient_is_foreign_judicial_or_enforcement_body]), []) :-
    implements(cn_pipl_art_41_p1),
    key_absent(Profile, recipient_is_foreign_judicial_or_enforcement_body).
foreign_step(Profile, 6, indeterminate([stored_in_china]), []) :-
    implements(cn_pipl_art_41_p1),
    key_absent(Profile, stored_in_china).
foreign_step(Profile, 7, indeterminate([competent_authority_approved]), []) :-
    implements(cn_pipl_art_41_p1),
    key_absent(Profile, competent_authority_approved).
foreign_step(Profile, 8, approval_obtained, Citations) :-
    implements(cn_pipl_art_41_p1),
    key_true(Profile, competent_authority_approved),
    answer_citations(foreign_authority_provision, approval_obtained, Citations).
foreign_step(Profile, 9, provision_prohibited, Citations) :-
    implements(cn_pipl_art_41_p1),
    key_false(Profile, competent_authority_approved),
    answer_citations(foreign_authority_provision, provision_prohibited, Citations).

restriction_list_status(Profile, Result, Citations) :-
    pipl_cross_border_transfer_input_problems(Profile, Problems),
    query_answer(Problems, Profile, restriction_step, Result, Citations).

restriction_step(Profile, 1, indeterminate([pinned_text_in_force_at_provision]), []) :-
    implements(cn_pipl_art_42_p1),
    key_absent(Profile, pinned_text_in_force_at_provision).
restriction_step(Profile, 2, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_42_p1),
    key_false(Profile, pinned_text_in_force_at_provision).
restriction_step(Profile, 3, indeterminate([recipient_on_restriction_list]), []) :-
    implements(cn_pipl_art_42_p1),
    key_absent(Profile, recipient_on_restriction_list).
restriction_step(Profile, 4, listed_recipient, Citations) :-
    implements(cn_pipl_art_42_p1),
    key_true(Profile, recipient_on_restriction_list),
    answer_citations(restriction_list_status, listed_recipient, Citations).
restriction_step(Profile, 5, not_listed, Citations) :-
    implements(cn_pipl_art_42_p1),
    key_false(Profile, recipient_on_restriction_list),
    answer_citations(restriction_list_status, not_listed, Citations).

checklist_item_ids([scope_and_handler, provision_condition, storage_within_territory, notice_and_consent, recipient_standard, foreign_authority_approval, restriction_list]).

item_query(scope_and_handler, pipl_cross_border_scope).
item_query(provision_condition, transfer_condition).
item_query(storage_within_territory, localisation_duty).
item_query(notice_and_consent, notice_and_separate_consent).
item_query(recipient_standard, recipient_protection_measures).
item_query(foreign_authority_approval, foreign_authority_provision).
item_query(restriction_list, restriction_list_status).

item_citations(scope_and_handler, [cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]).
item_citations(provision_condition, [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]).
item_citations(storage_within_territory, [cite(cn_pipl_art_40_p1)]).
item_citations(notice_and_consent, [cite(cn_pipl_art_39_p1)]).
item_citations(recipient_standard, [cite(cn_pipl_art_38_p3)]).
item_citations(foreign_authority_approval, [cite(cn_pipl_art_41_p1)]).
item_citations(restriction_list, [cite(cn_pipl_art_42_p1)]).

result_item_status(in_scope, met).
result_item_status(out_of_scope, unmet(out_of_scope)).
result_item_status(condition_met, met).
result_item_status(security_assessment_required, unmet(security_assessment_required)).
result_item_status(no_condition_met, unmet(no_condition_met)).
result_item_status(store_in_china, applies(store_in_china)).
result_item_status(not_required, met).
result_item_status(requirement_met, met).
result_item_status(requirement_not_met, unmet(requirement_not_met)).
result_item_status(approval_not_required, met).
result_item_status(approval_obtained, met).
result_item_status(provision_prohibited, unmet(provision_prohibited)).
result_item_status(listed_recipient, unmet(listed_recipient)).
result_item_status(not_listed, met).
result_item_status(pinned_text_not_applicable, not_applicable).
result_item_status(indeterminate(MissingKeys), unknown(indeterminate(MissingKeys))).
result_item_status(needs_legal_review(Reason, Context), unknown(needs_legal_review(Reason, Context))).
result_item_status(input_problems(Problems), unknown(input_problems(Problems))).

status_class(met, clear).
status_class(applies(_), clear).
status_class(not_applicable, clear).
status_class(unmet(_), blocking).
status_class(unknown(_), open).

item_class(item(_, Status, _), Class) :-
    status_class(Status, Class).

pipl_cross_border_transfer_checklist(Profile, Checklist) :-
    checklist_item_ids(ItemIds),
    maplist(checklist_item(Profile), ItemIds, Checklist).

checklist_item(Profile, ItemId, item(ItemId, Status, Citations)) :-
    item_query(ItemId, Query),
    item_citations(ItemId, Citations),
    call(Query, Profile, Result, _),
    result_item_status(Result, Status).

scope_verdict_class(input_problems(_), input_invalid).
scope_verdict_class(pinned_text_not_applicable, pinned_text_not_applicable).
scope_verdict_class(out_of_scope, out_of_scope).
scope_verdict_class(in_scope, assess).
scope_verdict_class(indeterminate(_), assess).
scope_verdict_class(needs_legal_review(_, _), assess).

decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(input_invalid, Checklist)) :-
    pipl_cross_border_scope(Profile, ScopeResult, _),
    scope_verdict_class(ScopeResult, input_invalid),
    pipl_cross_border_transfer_checklist(Profile, Checklist).
decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(pinned_text_not_applicable, Checklist)) :-
    implements(cn_pipl_art_3_p1),
    pipl_cross_border_scope(Profile, ScopeResult, _),
    scope_verdict_class(ScopeResult, pinned_text_not_applicable),
    pipl_cross_border_transfer_checklist(Profile, Checklist).
decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(out_of_scope, Checklist)) :-
    implements(cn_pipl_art_3_p1),
    pipl_cross_border_scope(Profile, ScopeResult, _),
    scope_verdict_class(ScopeResult, out_of_scope),
    pipl_cross_border_transfer_checklist(Profile, Checklist).
decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(ineligible, Checklist)) :-
    implements(cn_pipl_art_38_p1),
    pipl_cross_border_scope(Profile, ScopeResult, _),
    scope_verdict_class(ScopeResult, assess),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    maplist(item_class, Checklist, Classes),
    memberd_t(blocking, Classes, true).
decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(undetermined, Checklist)) :-
    implements(cn_pipl_art_38_p1),
    pipl_cross_border_scope(Profile, ScopeResult, _),
    scope_verdict_class(ScopeResult, assess),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    maplist(item_class, Checklist, Classes),
    memberd_t(blocking, Classes, false),
    memberd_t(open, Classes, true).
decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(eligible, Checklist)) :-
    implements(cn_pipl_art_38_p1),
    pipl_cross_border_scope(Profile, ScopeResult, _),
    scope_verdict_class(ScopeResult, assess),
    pipl_cross_border_transfer_checklist(Profile, Checklist),
    maplist(item_class, Checklist, Classes),
    memberd_t(blocking, Classes, false),
    memberd_t(open, Classes, false).

pipl_cross_border_transfer_status(Profile, Status) :-
    decide_pipl_cross_border_transfer(Profile, pipl_cross_border_transfer_verdict(Status, _Checklist)).

pipl_cross_border_transfer_decision_resolvable(Profile) :-
    decide_pipl_cross_border_transfer(Profile, _Verdict).

test(the_indeterminate_constructor_holds_for_one_key) :-
    findall(found, indeterminate([stored_in_china]), Solutions),
    Solutions == [found].
test(the_referral_constructor_holds_for_a_recorded_citation) :-
    findall(found, needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on([necessary_measures_taken - unsure])]), Solutions),
    Solutions == [found].
test(the_open_textured_constructor_holds_for_a_recorded_citation) :-
    findall(found, open_textured(separate_consent_obtained, cite(cn_pipl_art_39_p1)), Solutions),
    Solutions == [found].
test(the_inputs_relied_on_constructor_holds_for_pairs) :-
    findall(found, inputs_relied_on([separate_consent_obtained - unsure]), Solutions),
    Solutions == [found].
test(the_input_problems_constructor_holds_for_a_problem_list) :-
    findall(found, input_problems([wrong_type(stored_in_china)]), Solutions),
    Solutions == [found].
test(the_unknown_key_constructor_holds_outside_the_contract) :-
    findall(found, unknown_key(recipient_country), Solutions),
    Solutions == [found].
test(the_wrong_type_constructor_holds_for_a_contract_key) :-
    findall(found, wrong_type(stored_in_china), Solutions),
    Solutions == [found].
test(the_wrong_type_constructor_holds_for_the_profile) :-
    findall(found, wrong_type(profile), Solutions),
    Solutions == [found].
test(the_duplicate_key_constructor_holds_for_a_contract_key) :-
    findall(found, duplicate_key(security_assessment_passed), Solutions),
    Solutions == [found].
test(an_empty_profile_names_the_pinned_text_in_every_query) :-
    pipl_cross_border_scope([], ScopeResult, ScopeCitations),
    transfer_condition([], TransferResult, TransferCitations),
    localisation_duty([], StorageResult, StorageCitations),
    notice_and_separate_consent([], NoticeResult, NoticeCitations),
    recipient_protection_measures([], RecipientResult, RecipientCitations),
    foreign_authority_provision([], ForeignResult, ForeignCitations),
    restriction_list_status([], RestrictionResult, RestrictionCitations),
    ScopeResult == indeterminate([pinned_text_in_force_at_provision]),
    TransferResult == indeterminate([pinned_text_in_force_at_provision]),
    StorageResult == indeterminate([pinned_text_in_force_at_provision]),
    NoticeResult == indeterminate([pinned_text_in_force_at_provision]),
    RecipientResult == indeterminate([pinned_text_in_force_at_provision]),
    ForeignResult == indeterminate([pinned_text_in_force_at_provision]),
    RestrictionResult == indeterminate([pinned_text_in_force_at_provision]),
    ScopeCitations == [],
    TransferCitations == [],
    StorageCitations == [],
    NoticeCitations == [],
    RecipientCitations == [],
    ForeignCitations == [],
    RestrictionCitations == [].
test(a_free_provenance_detail_is_bound_once) :-
    findall(Detail, provenance(pinned_text, Detail), Details),
    Details == [caller_statement].
test(a_given_provenance_detail_is_kept) :-
    findall(found, provenance(pinned_text, npc_page), Solutions),
    Solutions == [found].
test(a_false_pinned_text_is_not_applicable) :-
    findall(Result - Citations, transfer_condition([attribute(pinned_text_in_force_at_provision, false), attribute(security_assessment_passed, true)], Result, Citations), Answers),
    Answers == [pinned_text_not_applicable - []].
test(input_problems_come_first) :-
    findall(Result - Citations, restriction_list_status([attribute(stored_in_china, unsure)], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(stored_in_china)]) - []].
test(a_handler_processing_in_china_is_in_scope) :-
    findall(Result - Citations, pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, true)], Result, Citations), Answers),
    Answers == [in_scope - [cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]].
test(a_failed_territorial_test_answers_once) :-
    findall(Result, pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, false), attribute(offers_products_or_services_to_individuals_in_china, false), attribute(analyses_or_evaluates_individuals_in_china, false), attribute(other_case_prescribed_by_law, false)], Result, _), Results),
    Results == [out_of_scope].
test(an_unsure_handler_goes_to_a_lawyer) :-
    findall(Result, pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, unsure), attribute(processing_in_china, true)], Result, _), Results),
    Results == [needs_legal_review(open_textured(decides_purposes_and_means, cite(cn_pipl_art_73_p1_i1)), [inputs_relied_on([decides_purposes_and_means - unsure])])].
test(an_unsure_handler_with_a_missing_territorial_key_names_it_first) :-
    pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, unsure)], Result, []),
    Result == indeterminate([processing_in_china]).
test(an_unsure_products_purpose_goes_to_a_lawyer) :-
    pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, false), attribute(personal_information_of_individuals_in_china, true), attribute(offers_products_or_services_to_individuals_in_china, unsure), attribute(analyses_or_evaluates_individuals_in_china, false), attribute(other_case_prescribed_by_law, false)], Result, Citations),
    Result == needs_legal_review(open_textured(offers_products_or_services_to_individuals_in_china, cite(cn_pipl_art_3_p2_i1)), [inputs_relied_on([decides_purposes_and_means - true, offers_products_or_services_to_individuals_in_china - unsure, analyses_or_evaluates_individuals_in_china - false])]),
    Citations == [].
test(the_article_40_case_needs_the_assessment) :-
    findall(Result, transfer_condition([attribute(pinned_text_in_force_at_provision, true), attribute(security_assessment_passed, false), attribute(security_assessment_dispensed_with, false), attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, true), attribute(standard_contract_concluded, true)], Result, _), Results),
    Results == [security_assessment_required].
test(outside_the_article_40_case_a_standard_contract_meets_the_condition) :-
    findall(Result - Citations, transfer_condition([attribute(pinned_text_in_force_at_provision, true), attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, false), attribute(standard_contract_concluded, true), attribute(protection_certification_obtained, true)], Result, Citations), Answers),
    Answers == [condition_met - [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]].
test(a_dispensation_and_a_route_meet_the_condition_while_the_case_is_open) :-
    transfer_condition([attribute(pinned_text_in_force_at_provision, true), attribute(security_assessment_passed, false), attribute(security_assessment_dispensed_with, true), attribute(protection_certification_obtained, true)], Result, _),
    Result == condition_met.
test(an_open_article_40_case_names_the_collection_key) :-
    transfer_condition([attribute(pinned_text_in_force_at_provision, true), attribute(security_assessment_passed, false)], Result, []),
    Result == indeterminate([collected_or_generated_in_china]).
test(no_route_outside_the_article_40_case) :-
    transfer_condition([attribute(pinned_text_in_force_at_provision, true), attribute(security_assessment_passed, false), attribute(collected_or_generated_in_china, false), attribute(protection_certification_obtained, false), attribute(standard_contract_concluded, false), attribute(other_prescribed_condition_met, false), attribute(treaty_conditions_followed, false)], no_condition_met, Citations),
    length(Citations, 6).
test(the_article_40_case_stores_in_china) :-
    findall(Result, localisation_duty([attribute(pinned_text_in_force_at_provision, true), attribute(collected_or_generated_in_china, true), attribute(reaches_prescribed_quantity, true)], Result, _), Results),
    Results == [store_in_china].
test(an_ordinary_handler_need_not_store_in_china) :-
    localisation_duty([attribute(pinned_text_in_force_at_provision, true), attribute(critical_information_infrastructure_operator, false), attribute(reaches_prescribed_quantity, false)], not_required, [cite(cn_pipl_art_40_p1)]).
test(an_unsure_notice_with_absent_consent_names_the_consent) :-
    notice_and_separate_consent([attribute(pinned_text_in_force_at_provision, true), attribute(individuals_informed_of_transfer_matters, unsure)], Result, []),
    Result == indeterminate([separate_consent_obtained]).
test(an_unsure_notice_goes_to_a_lawyer) :-
    findall(Result, notice_and_separate_consent([attribute(pinned_text_in_force_at_provision, true), attribute(individuals_informed_of_transfer_matters, unsure), attribute(separate_consent_obtained, true)], Result, _), Results),
    Results == [needs_legal_review(open_textured(individuals_informed_of_transfer_matters, cite(cn_pipl_art_39_p1)), [inputs_relied_on([individuals_informed_of_transfer_matters - unsure, separate_consent_obtained - true])])].
test(a_refused_consent_settles_requirement_not_met) :-
    notice_and_separate_consent([attribute(pinned_text_in_force_at_provision, true), attribute(separate_consent_obtained, false)], requirement_not_met, [cite(cn_pipl_art_39_p1)]).
test(unsure_measures_go_to_a_lawyer) :-
    recipient_protection_measures([attribute(pinned_text_in_force_at_provision, true), attribute(necessary_measures_taken, unsure)], Result, []),
    Result == needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on([necessary_measures_taken - unsure])]).
test(provision_to_a_foreign_court_without_approval_is_prohibited) :-
    findall(Result, foreign_authority_provision([attribute(pinned_text_in_force_at_provision, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, true), attribute(stored_in_china, true), attribute(competent_authority_approved, false)], Result, _), Results),
    Results == [provision_prohibited].
test(a_private_recipient_needs_no_approval) :-
    foreign_authority_provision([attribute(pinned_text_in_force_at_provision, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, false)], approval_not_required, [cite(cn_pipl_art_41_p1)]).
test(a_listed_recipient) :-
    restriction_list_status([attribute(pinned_text_in_force_at_provision, true), attribute(recipient_on_restriction_list, true)], listed_recipient, [cite(cn_pipl_art_42_p1)]).
test(a_compliant_provision_is_eligible) :-
    findall(Status, pipl_cross_border_transfer_status([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, true), attribute(collected_or_generated_in_china, false), attribute(security_assessment_passed, true), attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, true), attribute(necessary_measures_taken, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, false), attribute(recipient_on_restriction_list, false)], Status), Statuses),
    Statuses == [eligible].
test(a_refused_consent_is_ineligible) :-
    pipl_cross_border_transfer_status([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, true), attribute(collected_or_generated_in_china, false), attribute(security_assessment_passed, true), attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, false), attribute(necessary_measures_taken, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, false), attribute(recipient_on_restriction_list, false)], ineligible).
test(an_empty_profile_is_undetermined_with_a_cited_checklist) :-
    decide_pipl_cross_border_transfer([], pipl_cross_border_transfer_verdict(Status, Checklist)),
    Status == undetermined,
    length(Checklist, 7),
    member(item(storage_within_territory, unknown(indeterminate([pinned_text_in_force_at_provision])), [cite(cn_pipl_art_40_p1)]), Checklist).
test(a_badly_formed_profile_is_input_invalid) :-
    findall(Status, pipl_cross_border_transfer_status(not_a_profile, Status), Statuses),
    Statuses == [input_invalid].
test(a_non_handler_is_out_of_scope_overall) :-
    pipl_cross_border_transfer_status([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, false)], out_of_scope).
test(every_verdict_status_is_in_the_vocabulary) :-
    pipl_cross_border_transfer_status([], Status),
    pipl_cross_border_transfer_status_values(Values),
    member(Status, Values).

test(the_indeterminate_constructor_refuses_an_empty_list, fail) :-
    indeterminate([]).
test(the_referral_constructor_refuses_a_non_atom_input, fail) :-
    needs_legal_review(open_textured(42, cite(cn_pipl_art_38_p3)), [inputs_relied_on([])]).
test(the_open_textured_constructor_refuses_an_unrecorded_citation, fail) :-
    UnrecordedCitation =.. [cite, cn_pipl_art_99_p1],
    open_textured(separate_consent_obtained, UnrecordedCitation).
test(the_inputs_relied_on_constructor_refuses_a_non_list, fail) :-
    inputs_relied_on(separate_consent_obtained).
test(the_input_problems_constructor_refuses_an_empty_list, fail) :-
    input_problems([]).
test(the_unknown_key_constructor_refuses_a_contract_key, fail) :-
    unknown_key(stored_in_china).
test(the_wrong_type_constructor_refuses_a_foreign_key, fail) :-
    wrong_type(recipient_country).
test(the_duplicate_key_constructor_refuses_a_foreign_key, fail) :-
    duplicate_key(recipient_country).
test(a_handler_processing_in_china_is_not_out_of_scope, fail) :-
    pipl_cross_border_scope([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, true)], out_of_scope, _).
test(the_article_40_case_is_not_met_by_a_standard_contract, fail) :-
    transfer_condition([attribute(pinned_text_in_force_at_provision, true), attribute(security_assessment_passed, false), attribute(security_assessment_dispensed_with, false), attribute(collected_or_generated_in_china, true), attribute(critical_information_infrastructure_operator, true), attribute(standard_contract_concluded, true)], condition_met, _).
test(a_listed_recipient_is_not_unlisted, fail) :-
    restriction_list_status([attribute(pinned_text_in_force_at_provision, true), attribute(recipient_on_restriction_list, true)], not_listed, _).
test(a_refused_consent_is_not_eligible, fail) :-
    pipl_cross_border_transfer_status([attribute(pinned_text_in_force_at_provision, true), attribute(decides_purposes_and_means, true), attribute(processing_in_china, true), attribute(collected_or_generated_in_china, false), attribute(security_assessment_passed, true), attribute(individuals_informed_of_transfer_matters, true), attribute(separate_consent_obtained, false), attribute(necessary_measures_taken, true), attribute(recipient_is_foreign_judicial_or_enforcement_body, false), attribute(recipient_on_restriction_list, false)], eligible).
