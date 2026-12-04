% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_queries, [gdpr_special_categories_profile_keys/1, gdpr_special_categories_what_if/4, special_category_verdict/4, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, provenance/2, outside_fact/2, attested/2, attestation/4, url/2, document/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_special_category_processing/2, processing_permitted/2, processing_permitted_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [permitted_bases_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_profile_for/2]).

item_cited(item(_, _, cite(_))).

test(profile_keys_are_the_contract_keys) :-
    gdpr_special_categories_profile_keys(ProfileKeys),
    ProfileKeys == [accordance_with_article_89_1, appropriate_safeguards, authorising_law_proportionate_and_respects_essence, biometric_data_present, biometric_used_for_unique_identification, comprehensive_register_of_criminal_convictions, concerns_health, concerns_sex_life_or_sexual_orientation, consent_purposes_specified, consent_satisfies_definition, criminal_data_authorising_law_exists, criminal_data_law_safeguards_appropriate, criminal_offence_data_present, data_not_disclosed_outside_body_without_consent, data_subject_incapable_of_giving_consent, employment_law_or_collective_agreement_authorises, employment_social_security_or_social_protection_field, exception_claimed, explicit_consent_given, genetic_data_present, health_care_law_basis_exists, manifestly_made_public_by_data_subject, member_state_further_conditions_exist, not_for_profit_body_with_specified_aim, processed_under_professional_secrecy, processing_in_course_of_legitimate_activities, processing_limited_to_data_made_public_by_the_data_subject, processing_necessary, processing_relates_solely_to_members_or_regular_contacts, processing_under_official_authority_control, prohibition_lifting_barred_by_law, public_health_law_basis_exists, public_health_public_interest, purpose_is_archiving_research_or_statistics, purpose_is_health_or_social_care, purpose_is_legal_claims_or_judicial_capacity, pursuant_to_contract_with_health_professional, research_archiving_statistics_law_basis_exists, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership, substantial_public_interest, substantial_public_interest_law_exists, suitable_and_specific_measures, vital_interest_at_stake].
test(the_re_exported_input_check_names_an_unknown_key) :-
    gdpr_special_categories_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_status_determination_gives_the_whole_verdict) :-
    gdpr_special_categories_profile_for(criminal_official_authority_eligible, Profile),
    decide_special_category_processing(Profile, special_category_verdict(eligible, [art10_official_authority], [official_authority], [cite(eu_reg_2016_679_art_10)])).
test(the_proposed_processing_is_allowed) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    processing_permitted(Profile, eligible).
test(the_checklist_of_an_eligible_profile) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    processing_permitted_checklist(Profile, [item(article_9, met, cite(eu_reg_2016_679_art_9_1)), item(article_9_4, met, cite(eu_reg_2016_679_art_9_4)), item(article_10, met, cite(eu_reg_2016_679_art_10))]).
test(the_checklist_names_the_unsure_judgement) :-
    gdpr_special_categories_profile_for(health_consent_unsure_referral, Profile),
    processing_permitted_checklist(Profile, Items),
    member(item(article_9, unknown([consent_satisfies_definition]), cite(eu_reg_2016_679_art_9_1)), Items).
test(the_checklist_marks_the_failed_part) :-
    gdpr_special_categories_profile_for(health_consent_barred_by_law_ineligible, Profile),
    processing_permitted_checklist(Profile, Items),
    member(item(article_9, unmet(no_lawful_route), cite(eu_reg_2016_679_art_9_1)), Items).
test(the_checklist_of_a_malformed_profile) :-
    gdpr_special_categories_profile_for(duplicate_and_unknown_key_problems, Profile),
    processing_permitted_checklist(Profile, [item(input_check, unmet(input_problems([duplicate_key(concerns_health), unknown_key(colour)])), cite(eu_reg_2016_679_art_9_1))]).
test(every_base_checklist_item_is_cited) :-
    gdpr_special_categories_profile_for(criminal_authorised_by_law_eligible, Profile),
    permitted_bases_checklist(Profile, Items),
    length(Items, 13),
    maplist(item_cited, Items),
    member(item(art10_authorised_by_law, met, cite(eu_reg_2016_679_art_10)), Items).
test(what_if_explicit_consent_were_withdrawn_from_the_facts) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    gdpr_special_categories_what_if(Profile, explicit_consent_given, false, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
test(what_if_adds_a_key_the_profile_lacked) :-
    gdpr_special_categories_profile_for(political_made_public_eligible, Profile),
    gdpr_special_categories_what_if(Profile, processing_limited_to_data_made_public_by_the_data_subject, false, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
test(what_if_official_authority_were_true) :-
    gdpr_special_categories_profile_for(health_consent_without_official_authority_indeterminate, Profile),
    gdpr_special_categories_what_if(Profile, processing_under_official_authority_control, true, special_category_verdict(eligible, [art9_2_a, art10_official_authority], _, _)).
test(what_if_answers_once) :-
    gdpr_special_categories_profile_for(criminal_no_route_ineligible, Profile),
    findall(NewVerdict, gdpr_special_categories_what_if(Profile, processing_under_official_authority_control, true, NewVerdict), NewVerdicts),
    NewVerdicts == [special_category_verdict(eligible, [art10_official_authority], [official_authority], [cite(eu_reg_2016_679_art_10)])].
test(what_if_with_a_malformed_value_reports_it) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    gdpr_special_categories_what_if(Profile, explicit_consent_given, unsure, special_category_verdict(input_problems([wrong_type(explicit_consent_given)]), [], [], [])).
test(what_if_on_an_empty_profile_with_an_unknown_key) :-
    gdpr_special_categories_what_if([], colour, red, special_category_verdict(input_problems([unknown_key(colour)]), [], [], [])).
test(the_result_constructors_recognise_their_terms) :-
    special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)]),
    input_problems([unknown_key(colour)]),
    wrong_type(profile),
    duplicate_key(concerns_health),
    indeterminate([genetic_data_present]),
    needs_legal_review(open_textured(concerns_health, cite(eu_reg_2016_679_art_4_15)), [inputs_relied_on([])]),
    open_textured(concerns_health, cite(eu_reg_2016_679_art_4_15)),
    cross_reference_unresolved(cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_4)),
    resolution(cite(eu_reg_2016_679_art_9_4), attested_not_modelled),
    inputs_relied_on([exception_claimed - absent]),
    provenance(scope, [cite(eu_reg_2016_679_art_9_1)]),
    outside_fact(prohibition_lifting_barred_by_law, absent),
    attested(true, attestation(decision_layer, attested_2026_11_30, statute_checked, none)),
    attestation(decision_layer, attested_2026_11_30, statute_checked, none),
    url(eur_lex, retrieved_2026_11_30),
    document(upload_one, content_hash).

test(the_barred_processing_is_not_allowed, fail) :-
    gdpr_special_categories_profile_for(health_consent_barred_by_law_ineligible, Profile),
    processing_permitted(Profile, eligible).
test(what_if_explicit_consent_were_false_is_not_eligible, fail) :-
    gdpr_special_categories_profile_for(health_explicit_consent_eligible, Profile),
    gdpr_special_categories_what_if(Profile, explicit_consent_given, false, special_category_verdict(eligible, _, _, _)).
test(the_problem_list_constructor_rejects_a_non_list, fail) :-
    input_problems(not_a_list).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_names_an_unknown_key, the_status_determination_gives_the_whole_verdict, the_proposed_processing_is_allowed, the_checklist_of_an_eligible_profile, the_checklist_names_the_unsure_judgement, the_checklist_marks_the_failed_part, the_checklist_of_a_malformed_profile, every_base_checklist_item_is_cited, what_if_explicit_consent_were_withdrawn_from_the_facts, what_if_adds_a_key_the_profile_lacked, what_if_official_authority_were_true, what_if_answers_once, what_if_with_a_malformed_value_reports_it, what_if_on_an_empty_profile_with_an_unknown_key, the_result_constructors_recognise_their_terms]).
cp_test_fail_names([the_barred_processing_is_not_allowed, what_if_explicit_consent_were_false_is_not_eligible, the_problem_list_constructor_rejects_a_non_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
