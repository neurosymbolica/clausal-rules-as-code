% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [decide_espd_articles_59_60/2, espd_articles_59_60_status/2, espd_articles_59_60_checklist/2, espd_articles_59_60_decision_resolvable/1, espd_articles_59_60_status_values/1, espd_item_status/5, espd_verdict/4, espd_checklist/2, supporting_documents_position/5, means_of_proof_status/6, requested_means_permission/5, contained/0, not_contained/0, not_applicable/0, espd_complete/0, espd_incomplete/0, shall_be_required/0, may_be_requested/0, shall_not_be_required/0, shall_be_accepted_as_sufficient/0, acceptable_proof/0, listed_means/0, not_a_means_under_article_60/0, no_rule_in_article_60/0, may_require/0, shall_not_require/0, item_contained/0, item_not_contained/0, article_65_rules_not_set/0, no_reliance_on_other_entities/0, documents_not_obtainable_from_free_national_database/0, espd_not_reused/0, obtainable_from_free_national_database/0, already_possessed_by_awarding_authority/0, may_ask_where_necessary/0, framework_call_off_exception/0, pre_award_duty_for_successful_tenderer/0, purpose_not_covered_by_article_60/0, means_under_article_62/0, listed_in_annex_xii_part_i/0, listed_in_annex_xii_part_ii/0, means_not_listed_for_purpose/0, not_issued_in_country_of_origin_or_establishment/0, register_extract_issued_instead/0, country_documents_cover_the_case/0, declaration_on_oath_available/0, declaration_not_made_before_competent_body/0, no_valid_reason_for_other_document/0, document_not_considered_appropriate/0, sufficient_under_article_60_2/0, declaration_replaces_documents/0, other_document_accepted/0, means_referred_to_in_article_60/0, means_outside_articles_60_and_62/0, no_item/0, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1, row/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_is_list/1]).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

indeterminate([MissingKey]) :-
    atom(MissingKey).

needs_legal_review(open_textured(InputKey, cite(CitationKey)), [inputs_relied_on(Pairs)]) :-
    atom(InputKey),
    atom(CitationKey),
    clausal_is_list(Pairs).

open_textured(InputKey, cite(CitationKey)) :-
    atom(InputKey),
    atom(CitationKey).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([Problem|Problems]) :-
    clausal_is_list([Problem|Problems]).

unknown_key(GivenKey) :-
    nonvar(GivenKey).

wrong_type(Name) :-
    atom(Name).

duplicate_key(ProfileKey) :-
    atom(ProfileKey).

row(ItemName, Result, Basis, Citations) :-
    espd_item(ItemName, _, _, _, _),
    nonvar(Result),
    clausal_is_list(Basis),
    clausal_is_list(Citations).

contained.

not_contained.

not_applicable.

espd_complete.

espd_incomplete.

shall_be_required.

may_be_requested.

shall_not_be_required.

shall_be_accepted_as_sufficient.

acceptable_proof.

listed_means.

not_a_means_under_article_60.

no_rule_in_article_60.

may_require.

shall_not_require.

item_contained.

item_not_contained.

article_65_rules_not_set.

no_reliance_on_other_entities.

documents_not_obtainable_from_free_national_database.

espd_not_reused.

obtainable_from_free_national_database.

already_possessed_by_awarding_authority.

may_ask_where_necessary.

framework_call_off_exception.

pre_award_duty_for_successful_tenderer.

purpose_not_covered_by_article_60.

means_under_article_62.

listed_in_annex_xii_part_i.

listed_in_annex_xii_part_ii.

means_not_listed_for_purpose.

not_issued_in_country_of_origin_or_establishment.

register_extract_issued_instead.

country_documents_cover_the_case.

declaration_on_oath_available.

declaration_not_made_before_competent_body.

no_valid_reason_for_other_document.

document_not_considered_appropriate.

sufficient_under_article_60_2.

declaration_replaces_documents.

other_document_accepted.

means_referred_to_in_article_60.

means_outside_articles_60_and_62.

no_item.

espd_articles_59_60_status_values([espd_complete, espd_incomplete]).

espd_item(updated_self_declaration, espd_is_updated_self_declaration, always, cite(eu_dir_2014_24_art_59_1), [cite(eu_dir_2014_24_art_59_1)]).
espd_item(no_article_57_situation_declared, espd_declares_no_article_57_situation, always, cite(eu_dir_2014_24_art_59_1_a), [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_a), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(selection_criteria_declared, espd_declares_selection_criteria_met, always, cite(eu_dir_2014_24_art_59_1_b), [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_b), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(article_65_rules_declared, espd_declares_article_65_rules_met, applies_when(article_65_rules_set, article_65_rules_not_set), cite(eu_dir_2014_24_art_59_1_c), [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_c), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(relied_on_entity_information, espd_contains_relied_on_entity_information, applies_when(relies_on_capacities_of_other_entities, no_reliance_on_other_entities), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(information_required_by_authority, espd_provides_information_required_by_authority, always, cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(issuing_authority_identified, espd_identifies_issuing_authority_or_third_party, always, cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(availability_statement, espd_contains_availability_statement, always, cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(database_access_information, espd_contains_database_access_information, applies_when(documents_obtainable_from_free_national_database, documents_not_obtainable_from_free_national_database), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), cite(eu_dir_2014_24_art_59_5)]).
espd_item(reuse_confirmed, reused_espd_information_confirmed_correct, applies_when(espd_reused_from_previous_procedure, espd_not_reused), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), [cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
espd_item(standard_form, espd_uses_standard_form, always, cite(eu_dir_2014_24_art_59_2), [cite(eu_dir_2014_24_art_59_2)]).
espd_item(electronic_form, espd_in_electronic_form, always, cite(eu_dir_2014_24_art_59_2), [cite(eu_dir_2014_24_art_59_2)]).

recorded_provision(cite(eu_dir_2014_24_art_59_1)) :-
    implements(eu_dir_2014_24_art_59_1).
recorded_provision(cite(eu_dir_2014_24_art_59_1_a)) :-
    implements(eu_dir_2014_24_art_59_1_a).
recorded_provision(cite(eu_dir_2014_24_art_59_1_b)) :-
    implements(eu_dir_2014_24_art_59_1_b).
recorded_provision(cite(eu_dir_2014_24_art_59_1_c)) :-
    implements(eu_dir_2014_24_art_59_1_c).
recorded_provision(cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)) :-
    implements(eu_dir_2014_24_art_59_1_subparas_2_to_5).
recorded_provision(cite(eu_dir_2014_24_art_59_2)) :-
    implements(eu_dir_2014_24_art_59_2).
recorded_provision(cite(eu_dir_2014_24_art_60_2_a)) :-
    implements(eu_dir_2014_24_art_60_2_a).
recorded_provision(cite(eu_dir_2014_24_art_60_2_b)) :-
    implements(eu_dir_2014_24_art_60_2_b).
recorded_provision(cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)) :-
    implements(eu_dir_2014_24_art_60_2_subparas_2_and_3).
recorded_provision(cite(eu_dir_2014_24_art_60_3)) :-
    implements(eu_dir_2014_24_art_60_3).

purpose_coverage(no_article_57_1_ground, covered).
purpose_coverage(no_article_57_2_or_57_4_b_ground, covered).
purpose_coverage(no_other_article_57_4_ground, not_covered).
purpose_coverage(suitability_to_pursue_professional_activity, not_covered).
purpose_coverage(economic_and_financial_standing, covered).
purpose_coverage(technical_and_professional_ability, covered).

purpose_citations(no_article_57_1_ground, [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_2), cite(eu_dir_2014_24_art_60_2_a), cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)]).
purpose_citations(no_article_57_2_or_57_4_b_ground, [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_2), cite(eu_dir_2014_24_art_60_2_b), cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)]).
purpose_citations(no_other_article_57_4_ground, [cite(eu_dir_2014_24_art_60_1)]).
purpose_citations(suitability_to_pursue_professional_activity, [cite(eu_dir_2014_24_art_60_1)]).
purpose_citations(economic_and_financial_standing, [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]).
purpose_citations(technical_and_professional_ability, [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_4), cite(eu_dir_2014_24_annex_12_part_2)]).

means_kind(extract_from_relevant_register, article_60_candidate).
means_kind(equivalent_document_from_competent_authority, article_60_candidate).
means_kind(certificate_from_competent_authority, article_60_candidate).
means_kind(declaration_on_oath, article_60_candidate).
means_kind(solemn_declaration, article_60_candidate).
means_kind(annex_xii_part_i_reference, article_60_candidate).
means_kind(other_document_considered_appropriate, article_60_candidate).
means_kind(annex_xii_part_ii_means, article_60_candidate).
means_kind(article_62_certificate, article_62).
means_kind(other_means, outside_articles_60_and_62).

means_entry(no_article_57_1_ground, extract_from_relevant_register, [condition(issued_in_country_of_origin_or_establishment, true, not_issued_in_country_of_origin_or_establishment, cite(eu_dir_2014_24_art_60_2_a))], shall_be_accepted_as_sufficient, sufficient_under_article_60_2).
means_entry(no_article_57_1_ground, equivalent_document_from_competent_authority, [condition(issued_in_country_of_origin_or_establishment, true, not_issued_in_country_of_origin_or_establishment, cite(eu_dir_2014_24_art_60_2_a)), condition(register_extract_issued, false, register_extract_issued_instead, cite(eu_dir_2014_24_art_60_2_a))], shall_be_accepted_as_sufficient, sufficient_under_article_60_2).
means_entry(no_article_57_1_ground, declaration_on_oath, [condition(country_documents_cover_case, false, country_documents_cover_the_case, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)), condition(declaration_made_before_competent_body, true, declaration_not_made_before_competent_body, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3))], shall_be_accepted_as_sufficient, declaration_replaces_documents).
means_entry(no_article_57_1_ground, solemn_declaration, [condition(country_documents_cover_case, false, country_documents_cover_the_case, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)), condition(oath_provided_for_in_country, false, declaration_on_oath_available, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)), condition(declaration_made_before_competent_body, true, declaration_not_made_before_competent_body, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3))], shall_be_accepted_as_sufficient, declaration_replaces_documents).
means_entry(no_article_57_2_or_57_4_b_ground, certificate_from_competent_authority, [condition(issued_in_country_of_origin_or_establishment, true, not_issued_in_country_of_origin_or_establishment, cite(eu_dir_2014_24_art_60_2_b))], shall_be_accepted_as_sufficient, sufficient_under_article_60_2).
means_entry(no_article_57_2_or_57_4_b_ground, declaration_on_oath, [condition(country_documents_cover_case, false, country_documents_cover_the_case, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)), condition(declaration_made_before_competent_body, true, declaration_not_made_before_competent_body, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3))], shall_be_accepted_as_sufficient, declaration_replaces_documents).
means_entry(no_article_57_2_or_57_4_b_ground, solemn_declaration, [condition(country_documents_cover_case, false, country_documents_cover_the_case, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)), condition(oath_provided_for_in_country, false, declaration_on_oath_available, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)), condition(declaration_made_before_competent_body, true, declaration_not_made_before_competent_body, cite(eu_dir_2014_24_art_60_2_subparas_2_and_3))], shall_be_accepted_as_sufficient, declaration_replaces_documents).
means_entry(economic_and_financial_standing, annex_xii_part_i_reference, [], listed_means, listed_in_annex_xii_part_i).
means_entry(economic_and_financial_standing, other_document_considered_appropriate, [condition(valid_reason_unable_to_provide_references, true, no_valid_reason_for_other_document, cite(eu_dir_2014_24_art_60_3)), condition(authority_considers_document_appropriate, true, document_not_considered_appropriate, cite(eu_dir_2014_24_art_60_3))], acceptable_proof, other_document_accepted).
means_entry(technical_and_professional_ability, annex_xii_part_ii_means, [], listed_means, listed_in_annex_xii_part_ii).

judgement_key(valid_reason_unable_to_provide_references).
judgement_key(authority_considers_document_appropriate).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, value(Value)) :-
    profile_get(Profile, ProfileKey, Value).

item_atoms(ItemNames) :-
    findall(ItemName, espd_item(ItemName, _, _, _, _), ItemNames).

stage_atoms([during_procedure, before_award]).

purpose_atoms(Purposes) :-
    findall(Purpose, purpose_coverage(Purpose, _), Purposes).

means_atoms(MeansAtoms) :-
    findall(Means, means_kind(Means, _), MeansAtoms).

query_problems(Profile, Arguments, Problems) :-
    espd_articles_59_60_input_problems(Profile, ProfileProblems),
    argument_problems(Arguments, ArgumentProblems),
    append(ProfileProblems, ArgumentProblems, Problems).

argument_problems([], []).
argument_problems([argument(Name, Given, Allowed)|Remaining], Problems) :-
    argument_known_t(Given, Allowed, Known),
    argument_problems(Remaining, LaterProblems),
    add_argument_problem(Known, Name, LaterProblems, Problems).

argument_known_t(Given, _, false) :-
    var(Given).
argument_known_t(Given, Allowed, Known) :-
    nonvar(Given),
    memberd_t(Given, Allowed, Known).

add_argument_problem(true, _, Problems, Problems).
add_argument_problem(false, Name, Problems, [wrong_type(Name)|Problems]).

finish(final(Result, BasisAtom), FinalCitations, Result, [BasisAtom], FinalCitations).
finish(pending(Status), _, Status, [], []).

espd_item_status(Profile, ItemName, Result, Basis, Citations) :-
    item_atoms(ItemNames),
    query_problems(Profile, [argument(item, ItemName, ItemNames)], Problems),
    item_status_from(Problems, Profile, ItemName, Result, Basis, Citations).

item_status_from([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
item_status_from([], Profile, ItemName, Result, Basis, Citations) :-
    item_answer(Profile, ItemName, Result, Basis, Citations).

item_answer(Profile, ItemName, Result, Basis, Citations) :-
    espd_item(ItemName, ContentKey, Applicability, Provision, ItemCitations),
    applicability_state(Profile, Applicability, ApplicabilityState),
    key_state(Profile, ContentKey, ContentState),
    item_outcome(ApplicabilityState, ContentKey, ContentState, Provision, Outcome),
    finish(Outcome, ItemCitations, Result, Basis, Citations).

applicability_state(_, always, holds).
applicability_state(Profile, applies_when(ApplicabilityKey, LapseBasis), State) :-
    key_state(Profile, ApplicabilityKey, KeyState),
    applicability_from(KeyState, ApplicabilityKey, LapseBasis, State).

applicability_from(value(true), _, _, holds).
applicability_from(value(false), _, LapseBasis, lapsed(LapseBasis)).
applicability_from(absent, ApplicabilityKey, _, open(ApplicabilityKey)).

item_outcome(lapsed(LapseBasis), _, _, cite(Provision), final(not_applicable, LapseBasis)) :-
    recorded_provision(cite(Provision)).
item_outcome(open(ApplicabilityKey), _, _, cite(Provision), pending(indeterminate([ApplicabilityKey]))) :-
    recorded_provision(cite(Provision)).
item_outcome(holds, _, value(true), cite(Provision), final(contained, item_contained)) :-
    recorded_provision(cite(Provision)).
item_outcome(holds, _, value(false), cite(Provision), final(not_contained, item_not_contained)) :-
    recorded_provision(cite(Provision)).
item_outcome(holds, ContentKey, absent, cite(Provision), pending(indeterminate([ContentKey]))) :-
    recorded_provision(cite(Provision)).

espd_verdict(Profile, Verdict, Deciding, Citations) :-
    espd_articles_59_60_input_problems(Profile, Problems),
    verdict_from_problems(Problems, Profile, Verdict, Deciding, Citations).

verdict_from_problems([Problem|Problems], _, input_problems([Problem|Problems]), no_item, []).
verdict_from_problems([], Profile, Verdict, Deciding, Citations) :-
    item_atoms(ItemNames),
    maplist(item_classification(Profile), ItemNames, Classified),
    scan_items(Classified, FirstDefinite, FirstSingle, FirstDouble),
    verdict_decision(FirstDefinite, FirstSingle, FirstDouble, Verdict, Deciding, Citations).

item_classification(Profile, ItemName, ItemName - Class) :-
    espd_item(ItemName, ContentKey, Applicability, Provision, _),
    applicability_state(Profile, Applicability, ApplicabilityState),
    key_state(Profile, ContentKey, ContentState),
    item_class(ApplicabilityState, ContentState, ContentKey, Provision, Class).

item_class(holds, value(true), _, cite(Provision), never) :-
    recorded_provision(cite(Provision)).
item_class(holds, value(false), _, cite(Provision), definite) :-
    recorded_provision(cite(Provision)).
item_class(holds, absent, ContentKey, cite(Provision), single(ContentKey)) :-
    recorded_provision(cite(Provision)).
item_class(lapsed(_), _, _, cite(Provision), never) :-
    recorded_provision(cite(Provision)).
item_class(open(_), value(true), _, cite(Provision), never) :-
    recorded_provision(cite(Provision)).
item_class(open(ApplicabilityKey), value(false), _, cite(Provision), single(ApplicabilityKey)) :-
    recorded_provision(cite(Provision)).
item_class(open(ApplicabilityKey), absent, _, cite(Provision), double(ApplicabilityKey)) :-
    recorded_provision(cite(Provision)).

scan_items([], none, none, none).
scan_items([ItemName - Class|Remaining], FirstDefinite, FirstSingle, FirstDouble) :-
    scan_items(Remaining, LaterDefinite, LaterSingle, LaterDouble),
    merge_class(Class, ItemName, LaterDefinite, LaterSingle, LaterDouble, FirstDefinite, FirstSingle, FirstDouble).

merge_class(definite, ItemName, _, LaterSingle, LaterDouble, found(ItemName), LaterSingle, LaterDouble).
merge_class(single(OpenKey), ItemName, LaterDefinite, _, LaterDouble, LaterDefinite, found(ItemName, OpenKey), LaterDouble).
merge_class(double(OpenKey), ItemName, LaterDefinite, LaterSingle, _, LaterDefinite, LaterSingle, found(ItemName, OpenKey)).
merge_class(never, _, LaterDefinite, LaterSingle, LaterDouble, LaterDefinite, LaterSingle, LaterDouble).

verdict_decision(found(ItemName), _, _, espd_incomplete, ItemName, Citations) :-
    implements(eu_dir_2014_24_art_59_1),
    espd_item(ItemName, _, _, _, Citations).
verdict_decision(none, found(ItemName, OpenKey), _, indeterminate([OpenKey]), ItemName, []) :-
    implements(eu_dir_2014_24_art_59_1).
verdict_decision(none, none, found(ItemName, OpenKey), indeterminate([OpenKey]), ItemName, []) :-
    implements(eu_dir_2014_24_art_59_1).
verdict_decision(none, none, none, espd_complete, no_item, []) :-
    implements(eu_dir_2014_24_art_59_1).

espd_checklist(Profile, Rows) :-
    espd_articles_59_60_input_problems(Profile, Problems),
    checklist_from(Problems, Profile, Rows).

checklist_from([Problem|Problems], _, input_problems([Problem|Problems])).
checklist_from([], Profile, Rows) :-
    item_atoms(ItemNames),
    maplist(item_row(Profile), ItemNames, Rows).

item_row(Profile, ItemName, row(ItemName, Result, Basis, Citations)) :-
    item_answer(Profile, ItemName, Result, Basis, Citations).

supporting_documents_position(Profile, Stage, Result, Basis, Citations) :-
    stage_atoms(Stages),
    query_problems(Profile, [argument(stage, Stage, Stages)], Problems),
    documents_from(Problems, Profile, Stage, Result, Basis, Citations).

documents_from([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
documents_from([], Profile, Stage, Result, Basis, Citations) :-
    key_state(Profile, documents_obtainable_from_free_national_database, DatabaseState),
    key_state(Profile, awarding_authority_already_possesses_documents, PossessionState),
    key_state(Profile, operator_is_the_successful_tenderer, TendererState),
    key_state(Profile, call_off_under_framework_article_33_3_or_33_4_a, CallOffState),
    documents_outcome(DatabaseState, PossessionState, Stage, TendererState, CallOffState, Outcome),
    finish(Outcome, [cite(eu_dir_2014_24_art_59_4), cite(eu_dir_2014_24_art_59_5)], Result, Basis, Citations).

documents_outcome(value(true), _, _, _, _, final(shall_not_be_required, obtainable_from_free_national_database)) :-
    implements(eu_dir_2014_24_art_59_5).
documents_outcome(absent, value(true), _, _, _, final(shall_not_be_required, already_possessed_by_awarding_authority)) :-
    implements(eu_dir_2014_24_art_59_5).
documents_outcome(value(false), value(true), _, _, _, final(shall_not_be_required, already_possessed_by_awarding_authority)) :-
    implements(eu_dir_2014_24_art_59_5).
documents_outcome(absent, absent, _, _, _, pending(indeterminate([documents_obtainable_from_free_national_database]))) :-
    implements(eu_dir_2014_24_art_59_5).
documents_outcome(absent, value(false), _, _, _, pending(indeterminate([documents_obtainable_from_free_national_database]))) :-
    implements(eu_dir_2014_24_art_59_5).
documents_outcome(value(false), absent, _, _, _, pending(indeterminate([awarding_authority_already_possesses_documents]))) :-
    implements(eu_dir_2014_24_art_59_5).
documents_outcome(value(false), value(false), Stage, TendererState, CallOffState, Outcome) :-
    stage_outcome(Stage, TendererState, CallOffState, Outcome).

stage_outcome(during_procedure, _, _, final(may_be_requested, may_ask_where_necessary)) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, value(false), _, final(may_be_requested, may_ask_where_necessary)) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, value(true), value(true), final(may_be_requested, framework_call_off_exception)) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, absent, value(true), final(may_be_requested, framework_call_off_exception)) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, absent, absent, pending(indeterminate([operator_is_the_successful_tenderer]))) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, absent, value(false), pending(indeterminate([operator_is_the_successful_tenderer]))) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, value(true), absent, pending(indeterminate([call_off_under_framework_article_33_3_or_33_4_a]))) :-
    implements(eu_dir_2014_24_art_59_4).
stage_outcome(before_award, value(true), value(false), final(shall_be_required, pre_award_duty_for_successful_tenderer)) :-
    implements(eu_dir_2014_24_art_59_4).

means_of_proof_status(Profile, Purpose, Means, Result, Basis, Citations) :-
    purpose_atoms(Purposes),
    means_atoms(MeansAtoms),
    query_problems(Profile, [argument(purpose, Purpose, Purposes), argument(means, Means, MeansAtoms)], Problems),
    means_from(Problems, Profile, Purpose, Means, Result, Basis, Citations).

means_from([Problem|Problems], _, _, _, input_problems([Problem|Problems]), [], []).
means_from([], Profile, Purpose, Means, Result, Basis, Citations) :-
    purpose_coverage(Purpose, Coverage),
    means_route(Coverage, Profile, Purpose, Means, Outcome),
    purpose_citations(Purpose, PurposeCitations),
    finish(Outcome, PurposeCitations, Result, Basis, Citations).

means_route(not_covered, _, _, _, final(no_rule_in_article_60, purpose_not_covered_by_article_60)) :-
    implements(eu_dir_2014_24_art_60_1).
means_route(covered, Profile, Purpose, Means, Outcome) :-
    means_kind(Means, Kind),
    covered_means_route(Kind, Profile, Purpose, Means, Outcome).

covered_means_route(article_62, _, _, _, final(no_rule_in_article_60, means_under_article_62)) :-
    implements(eu_dir_2014_24_art_60_1).
covered_means_route(article_60_candidate, Profile, Purpose, Means, Outcome) :-
    pair_listed_t(Purpose, Means, Listed),
    listed_means_route(Listed, Profile, Purpose, Means, Outcome).
covered_means_route(outside_articles_60_and_62, Profile, Purpose, Means, Outcome) :-
    pair_listed_t(Purpose, Means, Listed),
    listed_means_route(Listed, Profile, Purpose, Means, Outcome).

pair_listed_t(Purpose, Means, Listed) :-
    findall(TablePurpose - TableMeans, means_entry(TablePurpose, TableMeans, _, _, _), TablePairs),
    memberd_t(Purpose - Means, TablePairs, Listed).

listed_means_route(false, _, _, _, final(not_a_means_under_article_60, means_not_listed_for_purpose)) :-
    implements(eu_dir_2014_24_art_60_1).
listed_means_route(true, Profile, Purpose, Means, Outcome) :-
    implements(eu_dir_2014_24_art_60_1),
    means_entry(Purpose, Means, Conditions, TableResult, TableBasis),
    scan_conditions(Conditions, Profile, FirstFailing, FirstNeeded, FirstUnsure),
    conditions_decision(FirstFailing, FirstNeeded, FirstUnsure, Profile, Conditions, TableResult, TableBasis, Outcome).

scan_conditions([], _, none, none, none).
scan_conditions([Condition|Remaining], Profile, FirstFailing, FirstNeeded, FirstUnsure) :-
    condition_evaluation(Condition, Profile, State),
    scan_conditions(Remaining, Profile, LaterFailing, LaterNeeded, LaterUnsure),
    merge_condition(State, LaterFailing, LaterNeeded, LaterUnsure, FirstFailing, FirstNeeded, FirstUnsure).

condition_evaluation(condition(ConditionKey, RequiredValue, FailBasis, Provision), Profile, State) :-
    key_state(Profile, ConditionKey, KeyState),
    condition_state(KeyState, ConditionKey, RequiredValue, FailBasis, Provision, State).

condition_state(absent, ConditionKey, _, _, cite(Provision), needs(ConditionKey)) :-
    recorded_provision(cite(Provision)).
condition_state(value(RequiredValue), _, RequiredValue, _, cite(Provision), holds) :-
    recorded_provision(cite(Provision)).
condition_state(value(unsure), ConditionKey, _, _, cite(Provision), unsure(ConditionKey)) :-
    recorded_provision(cite(Provision)).
condition_state(value(Value), _, RequiredValue, FailBasis, cite(Provision), fails(FailBasis)) :-
    recorded_provision(cite(Provision)),
    dif(Value, RequiredValue),
    dif(Value, unsure).

merge_condition(holds, LaterFailing, LaterNeeded, LaterUnsure, LaterFailing, LaterNeeded, LaterUnsure).
merge_condition(fails(FailBasis), _, LaterNeeded, LaterUnsure, found(FailBasis), LaterNeeded, LaterUnsure).
merge_condition(needs(ConditionKey), LaterFailing, _, LaterUnsure, LaterFailing, found(ConditionKey), LaterUnsure).
merge_condition(unsure(ConditionKey), LaterFailing, LaterNeeded, _, LaterFailing, LaterNeeded, found(ConditionKey)).

conditions_decision(found(FailBasis), _, _, _, _, _, _, final(not_a_means_under_article_60, FailBasis)) :-
    implements(eu_dir_2014_24_art_60_1).
conditions_decision(none, found(ConditionKey), _, _, _, _, _, pending(indeterminate([ConditionKey]))) :-
    implements(eu_dir_2014_24_art_60_1).
conditions_decision(none, none, found(ConditionKey), Profile, Conditions, _, _, pending(needs_legal_review(open_textured(ConditionKey, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on(Pairs)]))) :-
    implements(eu_dir_2014_24_art_60_3),
    conditions_keys(Conditions, ConditionKeys),
    include(judgement_key, ConditionKeys, JudgementKeys),
    present_pairs(JudgementKeys, Profile, Pairs).
conditions_decision(none, none, none, _, _, TableResult, TableBasis, final(TableResult, TableBasis)) :-
    implements(eu_dir_2014_24_art_60_1).

conditions_keys([], []).
conditions_keys([condition(ConditionKey, _, _, _)|Remaining], [ConditionKey|RemainingKeys]) :-
    conditions_keys(Remaining, RemainingKeys).

present_pairs([], _, []).
present_pairs([JudgementName|Remaining], Profile, Pairs) :-
    key_state(Profile, JudgementName, KeyState),
    present_pairs(Remaining, Profile, LaterPairs),
    add_pair(KeyState, JudgementName, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(value(Value), JudgementName, Pairs, [JudgementName - Value|Pairs]).

requested_means_permission(Purpose, Means, Result, Basis, Citations) :-
    purpose_atoms(Purposes),
    means_atoms(MeansAtoms),
    argument_problems([argument(purpose, Purpose, Purposes), argument(means, Means, MeansAtoms)], Problems),
    permission_from(Problems, Purpose, Means, Result, Basis, Citations).

permission_from([Problem|Problems], _, _, input_problems([Problem|Problems]), [], []).
permission_from([], Purpose, Means, Result, Basis, Citations) :-
    purpose_coverage(Purpose, Coverage),
    permission_route(Coverage, Purpose, Means, Outcome),
    purpose_citations(Purpose, PurposeCitations),
    finish(Outcome, PurposeCitations, Result, Basis, Citations).

permission_route(not_covered, _, _, final(no_rule_in_article_60, purpose_not_covered_by_article_60)) :-
    implements(eu_dir_2014_24_art_60_1).
permission_route(covered, Purpose, Means, Outcome) :-
    means_kind(Means, Kind),
    covered_permission_route(Kind, Purpose, Means, Outcome).

covered_permission_route(article_62, _, _, final(no_rule_in_article_60, means_under_article_62)) :-
    implements(eu_dir_2014_24_art_60_1).
covered_permission_route(article_60_candidate, Purpose, Means, Outcome) :-
    pair_listed_t(Purpose, Means, Listed),
    referred_permission(Listed, Outcome).
covered_permission_route(outside_articles_60_and_62, _, _, final(shall_not_require, means_outside_articles_60_and_62)) :-
    implements(eu_dir_2014_24_art_60_1).

referred_permission(true, final(may_require, means_referred_to_in_article_60)) :-
    implements(eu_dir_2014_24_art_60_1).
referred_permission(false, final(shall_not_require, means_not_listed_for_purpose)) :-
    implements(eu_dir_2014_24_art_60_1).

decide_espd_articles_59_60(Profile, espd_articles_59_60_verdict(Status, Citations)) :-
    espd_verdict(Profile, Status, _, Citations).

espd_articles_59_60_status(Profile, Status) :-
    decide_espd_articles_59_60(Profile, espd_articles_59_60_verdict(Status, _)).

espd_articles_59_60_checklist(Profile, Items) :-
    espd_checklist(Profile, Rows),
    checklist_items(Rows, Items).

checklist_items(input_problems(Problems), [item(input_check, input_problems(Problems), [])]).
checklist_items(Rows, Items) :-
    clausal_is_list(Rows),
    maplist(row_item, Rows, Items).

row_item(row(ItemName, Result, _, Citations), item(ItemName, Result, Citations)).

espd_articles_59_60_decision_resolvable(Profile) :-
    decide_espd_articles_59_60(Profile, espd_articles_59_60_verdict(Status, _)),
    espd_articles_59_60_status_values(StatusValues),
    member(Status, StatusValues).

test_profile(complete, [attribute(espd_is_updated_self_declaration, true), attribute(espd_declares_no_article_57_situation, true), attribute(espd_declares_selection_criteria_met, true), attribute(article_65_rules_set, false), attribute(relies_on_capacities_of_other_entities, false), attribute(espd_provides_information_required_by_authority, true), attribute(espd_identifies_issuing_authority_or_third_party, true), attribute(espd_contains_availability_statement, true), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false), attribute(espd_uses_standard_form, true), attribute(espd_in_electronic_form, true)]).
test_profile(article_65_open_and_standard_form_open, [attribute(espd_is_updated_self_declaration, true), attribute(espd_declares_no_article_57_situation, true), attribute(espd_declares_selection_criteria_met, true), attribute(relies_on_capacities_of_other_entities, false), attribute(espd_provides_information_required_by_authority, true), attribute(espd_identifies_issuing_authority_or_third_party, true), attribute(espd_contains_availability_statement, true), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false), attribute(espd_in_electronic_form, true)]).
test_profile(article_65_open_only, [attribute(espd_is_updated_self_declaration, true), attribute(espd_declares_no_article_57_situation, true), attribute(espd_declares_selection_criteria_met, true), attribute(relies_on_capacities_of_other_entities, false), attribute(espd_provides_information_required_by_authority, true), attribute(espd_identifies_issuing_authority_or_third_party, true), attribute(espd_contains_availability_statement, true), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false), attribute(espd_uses_standard_form, true), attribute(espd_in_electronic_form, true)]).
test_profile(two_items_missing, [attribute(espd_declares_selection_criteria_met, false), attribute(espd_in_electronic_form, false)]).
test_profile(successful_tenderer, [attribute(documents_obtainable_from_free_national_database, false), attribute(awarding_authority_already_possesses_documents, false), attribute(operator_is_the_successful_tenderer, true), attribute(call_off_under_framework_article_33_3_or_33_4_a, false)]).

test(complete_profile_is_complete) :-
    test_profile(complete, Profile),
    findall(Verdict - Deciding - Citations, espd_verdict(Profile, Verdict, Deciding, Citations), Answers),
    Answers == [espd_complete - no_item - []].
test(empty_profile_asks_for_the_first_item) :-
    espd_verdict([], indeterminate([espd_is_updated_self_declaration]), updated_self_declaration, []).
test(a_later_sole_key_comes_before_a_double_open_item) :-
    test_profile(article_65_open_and_standard_form_open, Profile),
    findall(Verdict - Deciding, espd_verdict(Profile, Verdict, Deciding, _), Answers),
    Answers == [indeterminate([espd_uses_standard_form]) - standard_form].
test(a_double_open_item_alone_asks_its_applicability_key) :-
    test_profile(article_65_open_only, Profile),
    espd_verdict(Profile, indeterminate([article_65_rules_set]), article_65_rules_declared, []).
test(first_missing_item_decides_an_incomplete_espd) :-
    test_profile(two_items_missing, Profile),
    espd_verdict(Profile, espd_incomplete, selection_criteria_declared, Citations),
    Citations == [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_b), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)].
test(item_not_applicable_without_article_65_rules) :-
    test_profile(complete, Profile),
    findall(Result - Basis, espd_item_status(Profile, article_65_rules_declared, Result, Basis, _), Answers),
    Answers == [not_applicable - [article_65_rules_not_set]].
test(item_status_asks_applicability_key_even_when_contained) :-
    espd_item_status([attribute(espd_declares_article_65_rules_met, true)], article_65_rules_declared, indeterminate([article_65_rules_set]), [], []).
test(unknown_item_is_an_input_problem) :-
    espd_item_status([], bogus_item, input_problems([wrong_type(item)]), [], []).
test(bad_profile_value_and_unknown_key) :-
    espd_verdict([attribute(espd_uses_standard_form, maybe), attribute(other_fact, true)], input_problems([wrong_type(espd_uses_standard_form), unknown_key(other_fact)]), no_item, []).
test(checklist_has_twelve_rows_in_order) :-
    test_profile(complete, Profile),
    espd_checklist(Profile, Rows),
    length(Rows, 12),
    Rows = [row(updated_self_declaration, contained, [item_contained], [cite(eu_dir_2014_24_art_59_1)])|_],
    last(Rows, row(electronic_form, contained, [item_contained], [cite(eu_dir_2014_24_art_59_2)])).
test(pre_award_duty_for_the_successful_tenderer) :-
    test_profile(successful_tenderer, Profile),
    findall(Result - Basis, supporting_documents_position(Profile, before_award, Result, Basis, _), Answers),
    Answers == [shall_be_required - [pre_award_duty_for_successful_tenderer]].
test(during_procedure_documents_may_be_requested) :-
    test_profile(successful_tenderer, Profile),
    supporting_documents_position(Profile, during_procedure, may_be_requested, [may_ask_where_necessary], [cite(eu_dir_2014_24_art_59_4), cite(eu_dir_2014_24_art_59_5)]).
test(database_fact_is_asked_first) :-
    supporting_documents_position([], during_procedure, indeterminate([documents_obtainable_from_free_national_database]), [], []).
test(call_off_settles_before_the_tenderer_fact) :-
    supporting_documents_position([attribute(documents_obtainable_from_free_national_database, false), attribute(awarding_authority_already_possesses_documents, false), attribute(call_off_under_framework_article_33_3_or_33_4_a, true)], before_award, may_be_requested, [framework_call_off_exception], _).
test(solemn_declaration_fails_where_oath_is_provided) :-
    means_of_proof_status([attribute(country_documents_cover_case, false), attribute(oath_provided_for_in_country, true)], no_article_57_1_ground, solemn_declaration, not_a_means_under_article_60, [declaration_on_oath_available], _).
test(unsure_valid_reason_is_referred) :-
    findall(Result, means_of_proof_status([attribute(valid_reason_unable_to_provide_references, unsure), attribute(authority_considers_document_appropriate, true)], economic_and_financial_standing, other_document_considered_appropriate, Result, [], []), Results),
    Results == [needs_legal_review(open_textured(valid_reason_unable_to_provide_references, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on([valid_reason_unable_to_provide_references - unsure, authority_considers_document_appropriate - true])])].
test(unsure_judgement_with_missing_key_asks_for_the_key) :-
    means_of_proof_status([attribute(valid_reason_unable_to_provide_references, unsure)], economic_and_financial_standing, other_document_considered_appropriate, indeterminate([authority_considers_document_appropriate]), [], []).
test(annex_xii_part_ii_means_is_listed) :-
    means_of_proof_status([], technical_and_professional_ability, annex_xii_part_ii_means, listed_means, [listed_in_annex_xii_part_ii], _).
test(suitability_has_no_rule) :-
    means_of_proof_status([], suitability_to_pursue_professional_activity, other_means, no_rule_in_article_60, [purpose_not_covered_by_article_60], [cite(eu_dir_2014_24_art_60_1)]).
test(certificate_is_not_required_for_standing) :-
    requested_means_permission(economic_and_financial_standing, certificate_from_competent_authority, shall_not_require, [means_not_listed_for_purpose], [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]).
test(register_extract_may_be_required) :-
    findall(Result - Basis, requested_means_permission(no_article_57_1_ground, extract_from_relevant_register, Result, Basis, _), Answers),
    Answers == [may_require - [means_referred_to_in_article_60]].
test(other_means_shall_not_be_required) :-
    requested_means_permission(technical_and_professional_ability, other_means, shall_not_require, [means_outside_articles_60_and_62], _).
test(bad_purpose_and_means_are_problems) :-
    requested_means_permission(bogus_purpose, bogus_means, input_problems([wrong_type(purpose), wrong_type(means)]), [], []).
test(facade_status_projects_the_verdict) :-
    test_profile(complete, Profile),
    espd_articles_59_60_status(Profile, espd_complete),
    espd_articles_59_60_decision_resolvable(Profile).
test(result_constructors_recognise_their_answer_form) :-
    indeterminate([espd_uses_standard_form]),
    input_problems([wrong_type(item)]),
    row(standard_form, contained, [item_contained], [cite(eu_dir_2014_24_art_59_2)]).

test(complete_profile_is_not_incomplete, fail) :-
    test_profile(complete, Profile),
    espd_verdict(Profile, espd_incomplete, _, _).
test(successful_tenderer_during_procedure_is_not_required, fail) :-
    test_profile(successful_tenderer, Profile),
    supporting_documents_position(Profile, during_procedure, shall_be_required, _, _).
