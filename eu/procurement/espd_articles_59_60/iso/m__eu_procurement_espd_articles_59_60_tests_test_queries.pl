% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_queries, [espd_articles_59_60_profile_keys/1, espd_articles_59_60_what_if/4, unsure/0, standard_form/0, during_procedure/0, before_award/0, economic_and_financial_standing/0, other_means/0, espd_in_electronic_form/0]).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [espd_articles_59_60_status/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    espd_articles_59_60_profile_keys(ProfileKeys),
    ProfileKeys == [espd_is_updated_self_declaration, espd_declares_no_article_57_situation, espd_declares_selection_criteria_met, article_65_rules_set, espd_declares_article_65_rules_met, relies_on_capacities_of_other_entities, espd_contains_relied_on_entity_information, espd_provides_information_required_by_authority, espd_identifies_issuing_authority_or_third_party, espd_contains_availability_statement, documents_obtainable_from_free_national_database, espd_contains_database_access_information, espd_reused_from_previous_procedure, reused_espd_information_confirmed_correct, espd_uses_standard_form, espd_in_electronic_form, awarding_authority_already_possesses_documents, operator_is_the_successful_tenderer, call_off_under_framework_article_33_3_or_33_4_a, issued_in_country_of_origin_or_establishment, register_extract_issued, country_documents_cover_case, oath_provided_for_in_country, declaration_made_before_competent_body, valid_reason_unable_to_provide_references, authority_considers_document_appropriate].
test(every_schema_key_is_accepted_by_the_input_check) :-
    espd_articles_59_60_profile_keys(ProfileKeys),
    maplist(true_attribute, ProfileKeys, Profile),
    espd_articles_59_60_input_problems(Profile, []).
test(what_if_turns_a_complete_espd_incomplete) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    findall(NewStatus, espd_articles_59_60_what_if(Profile, espd_in_electronic_form, false, NewStatus), Statuses),
    Statuses == [espd_incomplete].
test(what_if_leaves_the_original_profile_unchanged) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    espd_articles_59_60_what_if(Profile, espd_in_electronic_form, false, espd_incomplete),
    espd_articles_59_60_status(Profile, espd_complete).
test(what_if_repairs_an_incomplete_espd) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    espd_articles_59_60_what_if(Profile, espd_in_electronic_form, true, espd_complete).
test(root_export_atoms_are_served) :-
    unsure,
    standard_form,
    during_procedure,
    before_award,
    economic_and_financial_standing,
    other_means,
    espd_in_electronic_form.

true_attribute(ProfileKey, attribute(ProfileKey, true)).

test(what_if_repaired_espd_is_not_incomplete, fail) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    espd_articles_59_60_what_if(Profile, espd_in_electronic_form, true, espd_incomplete).

cp_test_names([profile_keys_are_the_contract_keys, every_schema_key_is_accepted_by_the_input_check, what_if_turns_a_complete_espd_incomplete, what_if_leaves_the_original_profile_unchanged, what_if_repairs_an_incomplete_espd, root_export_atoms_are_served]).
cp_test_fail_names([what_if_repaired_espd_is_not_incomplete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
