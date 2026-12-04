% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_processing_permitted/2, processing_permitted_status/2, processing_permitted_checklist/2, processing_permitted_decision_resolvable/1, processing_permitted_status_values/1, decide_special_category_processing/2, processing_permitted/2, special_category_scope/2, special_category_outside_facts/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

processing_permitted_status_values([eligible, ineligible]).

scope_category_order([racial_or_ethnic_origin, political_opinions, religious_or_philosophical_beliefs, trade_union_membership, genetic_data, biometric_data, health_data, sex_life_or_sexual_orientation]).

scope_category(racial_or_ethnic_origin, judgement(reveals_racial_or_ethnic_origin), cite(eu_reg_2016_679_art_9_1)).
scope_category(political_opinions, judgement(reveals_political_opinions), cite(eu_reg_2016_679_art_9_1)).
scope_category(religious_or_philosophical_beliefs, judgement(reveals_religious_or_philosophical_beliefs), cite(eu_reg_2016_679_art_9_1)).
scope_category(trade_union_membership, judgement(reveals_trade_union_membership), cite(eu_reg_2016_679_art_9_1)).
scope_category(genetic_data, crisp(genetic_data_present), cite(eu_reg_2016_679_art_4_13)).
scope_category(biometric_data, biometric(biometric_data_present, biometric_used_for_unique_identification), cite(eu_reg_2016_679_art_4_14)).
scope_category(health_data, judgement(concerns_health), cite(eu_reg_2016_679_art_4_15)).
scope_category(sex_life_or_sexual_orientation, judgement(concerns_sex_life_or_sexual_orientation), cite(eu_reg_2016_679_art_9_1)).

exception_row(art9_2_a, [explicit_consent, specified_purposes, consent_definition, no_legal_bar], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a)]).
exception_row(art9_2_b, [necessity, employment_social_security_field, authorising_law, appropriate_safeguards], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_b)]).
exception_row(art9_2_c, [necessity, vital_interest, incapacity], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_c)]).
exception_row(art9_2_d, [not_for_profit_body, legitimate_activities, members_only, no_external_disclosure, appropriate_safeguards], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_d)]).
exception_row(art9_2_e, [manifestly_made_public], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_e)]).
exception_row(art9_2_f, [necessity, legal_claims_purpose], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_f)]).
exception_row(art9_2_g, [necessity, substantial_public_interest, authorising_law, proportionate_law, suitable_measures], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_g)]).
exception_row(art9_2_h, [necessity, health_care_purpose, law_or_contract, professional_secrecy], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_3)]).
exception_row(art9_2_i, [necessity, public_health_interest, authorising_law, suitable_measures], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_i)]).
exception_row(art9_2_j, [necessity, archiving_research_statistics_purpose, article_89_1, authorising_law, proportionate_law, suitable_measures], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_j)]).

condition_source(art9_2_a, explicit_consent, crisp(explicit_consent_given), cite(eu_reg_2016_679_art_9_2_a)).
condition_source(art9_2_a, specified_purposes, crisp(consent_purposes_specified), cite(eu_reg_2016_679_art_9_2_a)).
condition_source(art9_2_a, consent_definition, judgement(consent_satisfies_definition), cite(eu_reg_2016_679_art_4_11)).
condition_source(art9_2_a, no_legal_bar, blocking_fact(prohibition_lifting_barred_by_law), cite(eu_reg_2016_679_art_9_2_a)).
condition_source(art9_2_b, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_b)).
condition_source(art9_2_b, employment_social_security_field, crisp(employment_social_security_or_social_protection_field), cite(eu_reg_2016_679_art_9_2_b)).
condition_source(art9_2_b, authorising_law, enabling_fact(employment_law_or_collective_agreement_authorises), cite(eu_reg_2016_679_art_9_2_b)).
condition_source(art9_2_b, appropriate_safeguards, judgement(appropriate_safeguards), cite(eu_reg_2016_679_art_9_2_b)).
condition_source(art9_2_c, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_c)).
condition_source(art9_2_c, vital_interest, crisp(vital_interest_at_stake), cite(eu_reg_2016_679_art_9_2_c)).
condition_source(art9_2_c, incapacity, crisp(data_subject_incapable_of_giving_consent), cite(eu_reg_2016_679_art_9_2_c)).
condition_source(art9_2_d, not_for_profit_body, crisp(not_for_profit_body_with_specified_aim), cite(eu_reg_2016_679_art_9_2_d)).
condition_source(art9_2_d, legitimate_activities, crisp(processing_in_course_of_legitimate_activities), cite(eu_reg_2016_679_art_9_2_d)).
condition_source(art9_2_d, members_only, crisp(processing_relates_solely_to_members_or_regular_contacts), cite(eu_reg_2016_679_art_9_2_d)).
condition_source(art9_2_d, no_external_disclosure, crisp(data_not_disclosed_outside_body_without_consent), cite(eu_reg_2016_679_art_9_2_d)).
condition_source(art9_2_d, appropriate_safeguards, judgement(appropriate_safeguards), cite(eu_reg_2016_679_art_9_2_d)).
condition_source(art9_2_e, manifestly_made_public, judgement(manifestly_made_public_by_data_subject), cite(eu_reg_2016_679_art_9_2_e)).
condition_source(art9_2_f, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_f)).
condition_source(art9_2_f, legal_claims_purpose, crisp(purpose_is_legal_claims_or_judicial_capacity), cite(eu_reg_2016_679_art_9_2_f)).
condition_source(art9_2_g, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_g)).
condition_source(art9_2_g, substantial_public_interest, judgement(substantial_public_interest), cite(eu_reg_2016_679_art_9_2_g)).
condition_source(art9_2_g, authorising_law, enabling_fact(substantial_public_interest_law_exists), cite(eu_reg_2016_679_art_9_2_g)).
condition_source(art9_2_g, proportionate_law, judgement(authorising_law_proportionate_and_respects_essence), cite(eu_reg_2016_679_art_9_2_g)).
condition_source(art9_2_g, suitable_measures, judgement(suitable_and_specific_measures), cite(eu_reg_2016_679_art_9_2_g)).
condition_source(art9_2_h, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_h)).
condition_source(art9_2_h, health_care_purpose, crisp(purpose_is_health_or_social_care), cite(eu_reg_2016_679_art_9_2_h)).
condition_source(art9_2_h, law_or_contract, law_or_contract(health_care_law_basis_exists, pursuant_to_contract_with_health_professional), cite(eu_reg_2016_679_art_9_2_h)).
condition_source(art9_2_h, professional_secrecy, crisp(processed_under_professional_secrecy), cite(eu_reg_2016_679_art_9_3)).
condition_source(art9_2_i, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_i)).
condition_source(art9_2_i, public_health_interest, judgement(public_health_public_interest), cite(eu_reg_2016_679_art_9_2_i)).
condition_source(art9_2_i, authorising_law, enabling_fact(public_health_law_basis_exists), cite(eu_reg_2016_679_art_9_2_i)).
condition_source(art9_2_i, suitable_measures, judgement(suitable_and_specific_measures), cite(eu_reg_2016_679_art_9_2_i)).
condition_source(art9_2_j, necessity, judgement(processing_necessary), cite(eu_reg_2016_679_art_9_2_j)).
condition_source(art9_2_j, archiving_research_statistics_purpose, crisp(purpose_is_archiving_research_or_statistics), cite(eu_reg_2016_679_art_9_2_j)).
condition_source(art9_2_j, article_89_1, judgement(accordance_with_article_89_1), cite(eu_reg_2016_679_art_9_2_j)).
condition_source(art9_2_j, authorising_law, enabling_fact(research_archiving_statistics_law_basis_exists), cite(eu_reg_2016_679_art_9_2_j)).
condition_source(art9_2_j, proportionate_law, judgement(authorising_law_proportionate_and_respects_essence), cite(eu_reg_2016_679_art_9_2_j)).
condition_source(art9_2_j, suitable_measures, judgement(suitable_and_specific_measures), cite(eu_reg_2016_679_art_9_2_j)).

article_10_route(route_official_authority, art10_official_authority, [official_authority], cite(eu_reg_2016_679_art_10)).
article_10_route(route_authorising_law, art10_authorised_by_law, [authorising_law, appropriate_safeguards], cite(eu_reg_2016_679_art_10)).

outside_fact_order([prohibition_lifting_barred_by_law, employment_law_or_collective_agreement_authorises, substantial_public_interest_law_exists, health_care_law_basis_exists, public_health_law_basis_exists, research_archiving_statistics_law_basis_exists, criminal_data_authorising_law_exists, member_state_further_conditions_exist]).

judgement_row(scope, reveals_racial_or_ethnic_origin, scope_reveals_racial_or_ethnic_origin, cite(eu_reg_2016_679_art_9_1), [concerns_health, concerns_sex_life_or_sexual_orientation, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership]).
judgement_row(scope, reveals_political_opinions, scope_reveals_political_opinions, cite(eu_reg_2016_679_art_9_1), [concerns_health, concerns_sex_life_or_sexual_orientation, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership]).
judgement_row(scope, reveals_religious_or_philosophical_beliefs, scope_reveals_religious_or_philosophical_beliefs, cite(eu_reg_2016_679_art_9_1), [concerns_health, concerns_sex_life_or_sexual_orientation, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership]).
judgement_row(scope, reveals_trade_union_membership, scope_reveals_trade_union_membership, cite(eu_reg_2016_679_art_9_1), [concerns_health, concerns_sex_life_or_sexual_orientation, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership]).
judgement_row(scope, concerns_health, scope_concerns_health, cite(eu_reg_2016_679_art_4_15), [concerns_health, concerns_sex_life_or_sexual_orientation, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership]).
judgement_row(scope, concerns_sex_life_or_sexual_orientation, scope_concerns_sex_life_or_sexual_orientation, cite(eu_reg_2016_679_art_9_1), [concerns_health, concerns_sex_life_or_sexual_orientation, reveals_political_opinions, reveals_racial_or_ethnic_origin, reveals_religious_or_philosophical_beliefs, reveals_trade_union_membership]).
judgement_row(art9_2_a, consent_satisfies_definition, exception_a_consent_satisfies_definition, cite(eu_reg_2016_679_art_4_11), [consent_satisfies_definition]).
judgement_row(art9_2_b, appropriate_safeguards, exception_b_appropriate_safeguards, cite(eu_reg_2016_679_art_9_2_b), [appropriate_safeguards, processing_necessary]).
judgement_row(art9_2_b, processing_necessary, exception_b_processing_necessary, cite(eu_reg_2016_679_art_9_2_b), [appropriate_safeguards, processing_necessary]).
judgement_row(art9_2_c, processing_necessary, exception_c_processing_necessary, cite(eu_reg_2016_679_art_9_2_c), [processing_necessary]).
judgement_row(art9_2_d, appropriate_safeguards, exception_d_appropriate_safeguards, cite(eu_reg_2016_679_art_9_2_d), [appropriate_safeguards]).
judgement_row(art9_2_e, manifestly_made_public_by_data_subject, exception_e_manifestly_made_public_by_data_subject, cite(eu_reg_2016_679_art_9_2_e), [manifestly_made_public_by_data_subject]).
judgement_row(art9_2_f, processing_necessary, exception_f_processing_necessary, cite(eu_reg_2016_679_art_9_2_f), [processing_necessary]).
judgement_row(art9_2_g, authorising_law_proportionate_and_respects_essence, exception_g_authorising_law_proportionate_and_respects_essence, cite(eu_reg_2016_679_art_9_2_g), [authorising_law_proportionate_and_respects_essence, processing_necessary, substantial_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_g, processing_necessary, exception_g_processing_necessary, cite(eu_reg_2016_679_art_9_2_g), [authorising_law_proportionate_and_respects_essence, processing_necessary, substantial_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_g, substantial_public_interest, exception_g_substantial_public_interest, cite(eu_reg_2016_679_art_9_2_g), [authorising_law_proportionate_and_respects_essence, processing_necessary, substantial_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_g, suitable_and_specific_measures, exception_g_suitable_and_specific_measures, cite(eu_reg_2016_679_art_9_2_g), [authorising_law_proportionate_and_respects_essence, processing_necessary, substantial_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_h, processing_necessary, exception_h_processing_necessary, cite(eu_reg_2016_679_art_9_2_h), [processing_necessary]).
judgement_row(art9_2_i, processing_necessary, exception_i_processing_necessary, cite(eu_reg_2016_679_art_9_2_i), [processing_necessary, public_health_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_i, public_health_public_interest, exception_i_public_health_public_interest, cite(eu_reg_2016_679_art_9_2_i), [processing_necessary, public_health_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_i, suitable_and_specific_measures, exception_i_suitable_and_specific_measures, cite(eu_reg_2016_679_art_9_2_i), [processing_necessary, public_health_public_interest, suitable_and_specific_measures]).
judgement_row(art9_2_j, accordance_with_article_89_1, exception_j_accordance_with_article_89_1, cite(eu_reg_2016_679_art_9_2_j), [accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, processing_necessary, suitable_and_specific_measures]).
judgement_row(art9_2_j, authorising_law_proportionate_and_respects_essence, exception_j_authorising_law_proportionate_and_respects_essence, cite(eu_reg_2016_679_art_9_2_j), [accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, processing_necessary, suitable_and_specific_measures]).
judgement_row(art9_2_j, processing_necessary, exception_j_processing_necessary, cite(eu_reg_2016_679_art_9_2_j), [accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, processing_necessary, suitable_and_specific_measures]).
judgement_row(art9_2_j, suitable_and_specific_measures, exception_j_suitable_and_specific_measures, cite(eu_reg_2016_679_art_9_2_j), [accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, processing_necessary, suitable_and_specific_measures]).
judgement_row(article_10, criminal_data_law_safeguards_appropriate, art_10_safeguards, cite(eu_reg_2016_679_art_10), [criminal_data_law_safeguards_appropriate]).
judgement_row(article_9_4, concerns_health, art_9_4_applicability_health_unsure, cite(eu_reg_2016_679_art_4_15), [concerns_health]).

cross_row(art9_2_b, employment_law_or_collective_agreement_authorises, exception_b_employment_law_or_collective_agreement_authorises_absent, cite(eu_reg_2016_679_art_9_2_b), cite(eu_reg_2016_679_art_9_2_b), not_attempted, [appropriate_safeguards, processing_necessary]).
cross_row(art9_2_g, substantial_public_interest_law_exists, exception_g_substantial_public_interest_law_exists_absent, cite(eu_reg_2016_679_art_9_2_g), cite(eu_reg_2016_679_art_9_2_g), not_attempted, [authorising_law_proportionate_and_respects_essence, processing_necessary, substantial_public_interest, suitable_and_specific_measures]).
cross_row(art9_2_h, health_care_law_basis_exists, exception_h_health_care_law_basis_exists_absent, cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_2_h), not_attempted, [processing_necessary]).
cross_row(art9_2_i, public_health_law_basis_exists, exception_i_public_health_law_basis_exists_absent, cite(eu_reg_2016_679_art_9_2_i), cite(eu_reg_2016_679_art_9_2_i), not_attempted, [processing_necessary, public_health_public_interest, suitable_and_specific_measures]).
cross_row(art9_2_j, research_archiving_statistics_law_basis_exists, exception_j_research_archiving_statistics_law_basis_exists_absent, cite(eu_reg_2016_679_art_9_2_j), cite(eu_reg_2016_679_art_9_2_j), not_attempted, [accordance_with_article_89_1, authorising_law_proportionate_and_respects_essence, processing_necessary, suitable_and_specific_measures]).
cross_row(article_10, criminal_data_authorising_law_exists, art_10_authorising_law_absent, cite(eu_reg_2016_679_art_10), cite(eu_reg_2016_679_art_10), not_attempted, [criminal_data_law_safeguards_appropriate]).
cross_row(article_9_4, member_state_further_conditions_exist, art_9_4_further_conditions_attested_true, cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_4), attested_not_modelled, [concerns_health]).

key_reading(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_reading(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

crisp_outcome(Profile, Key, Outcome) :-
    key_reading(Profile, Key, Value),
    crisp_value_outcome(Value, Key, Outcome).

crisp_value_outcome(true, _, met).
crisp_value_outcome(false, _, unmet).
crisp_value_outcome(absent, Key, absent([Key])).

judgement_outcome(Profile, Key, Outcome) :-
    key_reading(Profile, Key, Value),
    judgement_value_outcome(Value, Key, Outcome).

judgement_value_outcome(true, _, met).
judgement_value_outcome(false, _, unmet).
judgement_value_outcome(unsure, Key, unsure(Key)).
judgement_value_outcome(absent, Key, absent([Key])).

fact_reading(Profile, Key, Reading) :-
    key_reading(Profile, Key, Value),
    attested_reading(Value, Reading).

attested_reading(absent, absent).
attested_reading(attested(Value, _), Value).

enabling_value_outcome(true, _, met).
enabling_value_outcome(false, _, unmet).
enabling_value_outcome(absent, Key, cross(Key)).

blocking_value_outcome(false, met).
blocking_value_outcome(absent, met).
blocking_value_outcome(true, unmet).

cut_only_value_outcome(false, unmet).
cut_only_value_outcome(true, met).
cut_only_value_outcome(absent, met).

outcome_tally(Outcomes, Tally) :-
    tally_outcomes(Outcomes, tally(false, false, [], [], []), Tally).

tally_outcomes([], Tally, Tally).
tally_outcomes([Outcome|Outcomes], TallyIn, TallyOut) :-
    tally_step(Outcome, TallyIn, TallyNext),
    tally_outcomes(Outcomes, TallyNext, TallyOut).

tally_step(met, tally(SawUnmet, _, Absent, Cross, Unsure), tally(SawUnmet, true, Absent, Cross, Unsure)).
tally_step(unmet, tally(_, SawMet, Absent, Cross, Unsure), tally(true, SawMet, Absent, Cross, Unsure)).
tally_step(absent(Keys), tally(SawUnmet, SawMet, Absent, Cross, Unsure), tally(SawUnmet, SawMet, AbsentOut, Cross, Unsure)) :-
    append(Absent, Keys, AbsentOut).
tally_step(cross(Fact), tally(SawUnmet, SawMet, Absent, Cross, Unsure), tally(SawUnmet, SawMet, Absent, CrossOut, Unsure)) :-
    append(Cross, [Fact], CrossOut).
tally_step(unsure(Key), tally(SawUnmet, SawMet, Absent, Cross, Unsure), tally(SawUnmet, SawMet, Absent, Cross, UnsureOut)) :-
    append(Unsure, [Key], UnsureOut).
tally_step(open(OpenAbsent, OpenCross, OpenUnsure), tally(SawUnmet, SawMet, Absent, Cross, Unsure), tally(SawUnmet, SawMet, AbsentOut, CrossOut, UnsureOut)) :-
    append(Absent, OpenAbsent, AbsentOut),
    append(Cross, OpenCross, CrossOut),
    append(Unsure, OpenUnsure, UnsureOut).

conjunction_outcome(Outcomes, Outcome) :-
    outcome_tally(Outcomes, Tally),
    conjunction_finish(Tally, Outcome).

conjunction_finish(tally(true, _, _, _, _), unmet).
conjunction_finish(tally(false, _, Absent, Cross, Unsure), Outcome) :-
    payload_result(Absent, Cross, Unsure, met, Outcome).

disjunction_outcome(Outcomes, Outcome) :-
    outcome_tally(Outcomes, Tally),
    disjunction_finish(Tally, Outcome).

disjunction_finish(tally(_, true, _, _, _), met).
disjunction_finish(tally(_, false, Absent, Cross, Unsure), Outcome) :-
    payload_result(Absent, Cross, Unsure, unmet, Outcome).

payload_result([], [], [], Settled, Settled).
payload_result(Absent, Cross, Unsure, _, open(SortedAbsent, Cross, SortedUnsure)) :-
    append([Absent, Cross, Unsure], Everything),
    Everything = [_|_],
    sort(Absent, SortedAbsent),
    sort(Unsure, SortedUnsure).

source_outcome(crisp(Key), Profile, Outcome) :-
    crisp_outcome(Profile, Key, Outcome).
source_outcome(judgement(Key), Profile, Outcome) :-
    judgement_outcome(Profile, Key, Outcome).
source_outcome(enabling_fact(Key), Profile, Outcome) :-
    fact_reading(Profile, Key, Reading),
    enabling_value_outcome(Reading, Key, Outcome).
source_outcome(blocking_fact(Key), Profile, Outcome) :-
    implements(eu_reg_2016_679_art_9_2_a),
    fact_reading(Profile, Key, Reading),
    blocking_value_outcome(Reading, Outcome).
source_outcome(law_or_contract(LawKey, ContractKey), Profile, Outcome) :-
    implements(eu_reg_2016_679_art_9_2_h),
    fact_reading(Profile, LawKey, LawReading),
    enabling_value_outcome(LawReading, LawKey, LawOutcome),
    crisp_outcome(Profile, ContractKey, ContractOutcome),
    disjunction_outcome([LawOutcome, ContractOutcome], Outcome).
source_outcome(biometric(PresentKey, IdentificationKey), Profile, Outcome) :-
    implements(eu_reg_2016_679_art_4_14),
    crisp_outcome(Profile, PresentKey, PresentOutcome),
    crisp_outcome(Profile, IdentificationKey, IdentificationOutcome),
    conjunction_outcome([PresentOutcome, IdentificationOutcome], Outcome).

scope_determination(Profile, Scope) :-
    implements(eu_reg_2016_679_art_9_1),
    scope_category_order(Categories),
    maplist(category_outcome(Profile), Categories, Outcomes),
    true_categories(Categories, Outcomes, Present),
    scope_from(Present, Outcomes, Scope).

category_outcome(Profile, Category, Outcome) :-
    implements(eu_reg_2016_679_art_9_1),
    scope_category(Category, Source, _),
    source_outcome(Source, Profile, Outcome).

true_categories([], [], []).
true_categories([Category|Categories], [met|Outcomes], [Category|Present]) :-
    true_categories(Categories, Outcomes, Present).
true_categories([_|Categories], [Outcome|Outcomes], Present) :-
    dif(Outcome, met),
    true_categories(Categories, Outcomes, Present).

scope_from([First|Others], _, in_scope([First|Others])).
scope_from([], Outcomes, Scope) :-
    disjunction_outcome(Outcomes, Outcome),
    scope_from_disjunction(Outcome, Scope).

scope_from_disjunction(unmet, out_of_scope).
scope_from_disjunction(open(Absent, _, Unsure), scope_open(Absent, Unsure)).

scope_answer(in_scope(Categories), _, Categories).
scope_answer(out_of_scope, _, []).
scope_answer(scope_open([Key|Keys], _), _, indeterminate([Key|Keys])).
scope_answer(scope_open([], Unsure), Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    sort(Unsure, [Key|_]),
    judgement_row(scope, Key, _, Citation, Inputs),
    referral_pairs(Profile, Inputs, [], Pairs).

limb_outcome(Profile, Exception, Outcome) :-
    implements(eu_reg_2016_679_art_9_2),
    exception_row(Exception, Conditions, _),
    maplist(condition_outcome(Profile, Exception), Conditions, ConditionOutcomes),
    exception_cut_tests(Profile, Exception, CutOutcomes),
    append(ConditionOutcomes, CutOutcomes, Outcomes),
    conjunction_outcome(Outcomes, Outcome).

condition_outcome(Profile, Exception, Condition, Outcome) :-
    implements(eu_reg_2016_679_art_9_2),
    condition_source(Exception, Condition, Source, _),
    source_outcome(Source, Profile, Outcome).

exception_cut_tests(Profile, art9_2_e, [Outcome]) :-
    implements(eu_reg_2016_679_art_9_2_e),
    key_reading(Profile, processing_limited_to_data_made_public_by_the_data_subject, Value),
    cut_only_value_outcome(Value, Outcome).
exception_cut_tests(_, Exception, []) :-
    implements(eu_reg_2016_679_art_9_2),
    dif(Exception, art9_2_e).

article_9_parts(Profile, NinePart, FourthPart) :-
    scope_determination(Profile, Scope),
    key_reading(Profile, exception_claimed, Claim),
    article_9_parts_for(Scope, Claim, Profile, NinePart, FourthPart).

article_9_parts_for(out_of_scope, _, _, not_applicable, not_applicable) :-
    implements(eu_reg_2016_679_art_9_1).
article_9_parts_for(in_scope(_), absent, _, unmet([cite(eu_reg_2016_679_art_9_1)]), not_applicable) :-
    implements(eu_reg_2016_679_art_9_2).
article_9_parts_for(in_scope(_), Claim, Profile, NinePart, FourthPart) :-
    implements(eu_reg_2016_679_art_9_2),
    dif(Claim, absent),
    limb_outcome(Profile, Claim, Limb),
    article_9_limb_parts(Limb, Claim, Profile, NinePart, FourthPart).
article_9_parts_for(scope_open(Absent, Unsure), absent, _, open(Absent, [], Tagged), not_applicable) :-
    implements(eu_reg_2016_679_art_9_1),
    tag_items(scope, Unsure, Tagged).
article_9_parts_for(scope_open(Absent, Unsure), Claim, Profile, NinePart, not_applicable) :-
    implements(eu_reg_2016_679_art_9_1),
    dif(Claim, absent),
    limb_outcome(Profile, Claim, Limb),
    scope_open_part(Limb, Claim, Absent, Unsure, NinePart).

scope_open_part(met, _, Absent, Unsure, open(Absent, [], Tagged)) :-
    tag_items(scope, Unsure, Tagged).
scope_open_part(unmet, _, Absent, Unsure, open(Absent, [], Tagged)) :-
    tag_items(scope, Unsure, Tagged).
scope_open_part(open(LimbAbsent, LimbCross, LimbUnsure), Claim, Absent, Unsure, open(AllAbsent, TaggedCross, TaggedUnsure)) :-
    append(Absent, LimbAbsent, Combined),
    sort(Combined, AllAbsent),
    tag_items(Claim, LimbCross, TaggedCross),
    tag_items(scope, Unsure, ScopeTagged),
    tag_items(Claim, LimbUnsure, LimbTagged),
    append(ScopeTagged, LimbTagged, TaggedUnsure).

article_9_limb_parts(unmet, _, _, unmet([cite(eu_reg_2016_679_art_9_1)]), not_applicable).
article_9_limb_parts(open(Absent, Cross, Unsure), Claim, _, open(Absent, TaggedCross, TaggedUnsure), not_applicable) :-
    tag_items(Claim, Cross, TaggedCross),
    tag_items(Claim, Unsure, TaggedUnsure).
article_9_limb_parts(met, Claim, Profile, NinePart, FourthPart) :-
    implements(eu_reg_2016_679_art_9_4),
    exception_row(Claim, Conditions, Citations),
    article_9_4_effect(Profile, Effect),
    article_9_met_parts(Effect, Claim, Conditions, Citations, NinePart, FourthPart).

article_9_met_parts(stands, Claim, Conditions, Citations, met([Claim], Conditions, Citations), not_applicable).
article_9_met_parts(with_condition, Claim, Conditions, Citations, met([Claim], ConditionsOut, CitationsOut), not_applicable) :-
    append(Conditions, [no_further_conditions], ConditionsOut),
    append(Citations, [cite(eu_reg_2016_679_art_9_4)], CitationsOut).
article_9_met_parts(open(Absent, Cross, Unsure), Claim, Conditions, Citations, met([Claim], Conditions, Citations), open(Absent, Cross, Unsure)).

article_9_4_effect(Profile, Effect) :-
    fact_reading(Profile, member_state_further_conditions_exist, Reading),
    article_9_4_effect_for(Reading, Profile, Effect).

article_9_4_effect_for(absent, _, stands) :-
    implements(eu_reg_2016_679_art_9_4).
article_9_4_effect_for(Reading, Profile, Effect) :-
    implements(eu_reg_2016_679_art_9_4),
    dif(Reading, absent),
    source_outcome(crisp(genetic_data_present), Profile, GeneticOutcome),
    source_outcome(crisp(biometric_data_present), Profile, BiometricOutcome),
    source_outcome(judgement(concerns_health), Profile, HealthOutcome),
    disjunction_outcome([GeneticOutcome, BiometricOutcome, HealthOutcome], Applicability),
    article_9_4_applied(Applicability, Reading, Effect).

article_9_4_applied(met, false, with_condition).
article_9_4_applied(met, true, open([], [article_9_4 - member_state_further_conditions_exist], [])).
article_9_4_applied(unmet, _, stands).
article_9_4_applied(open([Key|Keys], _, _), _, open([Key|Keys], [], [])).
article_9_4_applied(open([], _, Unsure), _, open([], [], Tagged)) :-
    tag_items(article_9_4, Unsure, Tagged).

article_10_part(Profile, Part) :-
    crisp_outcome(Profile, criminal_offence_data_present, Scope),
    article_10_part_for(Scope, Profile, Part).

article_10_part_for(unmet, _, not_applicable) :-
    implements(eu_reg_2016_679_art_10).
article_10_part_for(met, Profile, Part) :-
    implements(eu_reg_2016_679_art_10),
    article_10_limb(Profile, Limb),
    article_10_limb_part(Limb, Part).
article_10_part_for(absent(ScopeKeys), Profile, Part) :-
    implements(eu_reg_2016_679_art_10),
    article_10_limb(Profile, Limb),
    article_10_scope_absent_part(Limb, ScopeKeys, Part).

article_10_limb_part(met(Route), met([Base], Conditions, [Citation])) :-
    article_10_route(Route, Base, Conditions, Citation).
article_10_limb_part(unmet, unmet([cite(eu_reg_2016_679_art_10)])).
article_10_limb_part(open(Absent, Cross, Unsure), open(Absent, TaggedCross, TaggedUnsure)) :-
    tag_items(article_10, Cross, TaggedCross),
    tag_items(article_10, Unsure, TaggedUnsure).

article_10_scope_absent_part(met(_), ScopeKeys, open(ScopeKeys, [], [])).
article_10_scope_absent_part(unmet, ScopeKeys, open(ScopeKeys, [], [])).
article_10_scope_absent_part(open(Absent, Cross, Unsure), ScopeKeys, open(AllAbsent, TaggedCross, TaggedUnsure)) :-
    append(ScopeKeys, Absent, Combined),
    sort(Combined, AllAbsent),
    tag_items(article_10, Cross, TaggedCross),
    tag_items(article_10, Unsure, TaggedUnsure).

article_10_limb(Profile, Limb) :-
    implements(eu_reg_2016_679_art_10),
    crisp_outcome(Profile, processing_under_official_authority_control, RouteOfficial),
    article_10_authorising_law_route(Profile, RouteLaw),
    article_10_limb_from(RouteOfficial, RouteLaw, Limb).

article_10_authorising_law_route(Profile, unmet) :-
    implements(eu_reg_2016_679_art_10),
    key_reading(Profile, comprehensive_register_of_criminal_convictions, true).
article_10_authorising_law_route(Profile, RouteLaw) :-
    implements(eu_reg_2016_679_art_10),
    key_reading(Profile, comprehensive_register_of_criminal_convictions, Register),
    dif(Register, true),
    fact_reading(Profile, criminal_data_authorising_law_exists, LawReading),
    enabling_value_outcome(LawReading, criminal_data_authorising_law_exists, LawOutcome),
    judgement_outcome(Profile, criminal_data_law_safeguards_appropriate, SafeguardsOutcome),
    conjunction_outcome([LawOutcome, SafeguardsOutcome], RouteLaw).

article_10_limb_from(met, _, met(route_official_authority)).
article_10_limb_from(RouteOfficial, met, met(route_authorising_law)) :-
    dif(RouteOfficial, met).
article_10_limb_from(RouteOfficial, RouteLaw, Limb) :-
    dif(RouteOfficial, met),
    dif(RouteLaw, met),
    disjunction_outcome([RouteOfficial, RouteLaw], Limb).

tag_items(Origin, Items, Tagged) :-
    maplist(tag_item(Origin), Items, Tagged).

tag_item(Origin, Item, Origin - Item).

swap_origin(Origin - Key, Key - Origin).

origin_value(_ - Value, Value).

part_payload(open(Absent, Cross, Unsure), Absent, Cross, Unsure).
part_payload(not_applicable, [], [], []).
part_payload(met(_, _, _), [], [], []).
part_payload(unmet(_), [], [], []).

part_rank(not_applicable, not_applicable).
part_rank(met(_, _, _), met).
part_rank(unmet(_), unmet).
part_rank(open(Absent, Cross, _), Rank) :-
    open_rank(Absent, Cross, Rank).

open_rank([_|_], _, absence).
open_rank([], [_|_], cross_reference).
open_rank([], [], judgement).

combined_class(Ranks, Class) :-
    memberd_t(unmet, Ranks, HasUnmet),
    memberd_t(absence, Ranks, HasAbsence),
    memberd_t(cross_reference, Ranks, HasCross),
    memberd_t(judgement, Ranks, HasJudgement),
    class_from_flags(HasUnmet, HasAbsence, HasCross, HasJudgement, Class).

class_from_flags(true, _, _, _, barred).
class_from_flags(false, true, _, _, incomplete).
class_from_flags(false, false, true, _, referred_cross_reference).
class_from_flags(false, false, false, true, referred_judgement).
class_from_flags(false, false, false, false, permitted).

unmet_citations(unmet(Citations), Citations).
unmet_citations(not_applicable, []).
unmet_citations(met(_, _, _), []).
unmet_citations(open(_, _, _), []).

verdict_for_class(barred, _, NinePart, TenPart, _, special_category_verdict(ineligible, [], [], Citations)) :-
    implements(eu_reg_2016_679_art_9_1),
    unmet_citations(NinePart, NineCitations),
    unmet_citations(TenPart, TenCitations),
    append(NineCitations, TenCitations, Citations).
verdict_for_class(incomplete, _, NinePart, TenPart, FourthPart, special_category_verdict(indeterminate(MissingKeys), [], [], [])) :-
    part_payload(NinePart, NineAbsent, _, _),
    part_payload(TenPart, TenAbsent, _, _),
    part_payload(FourthPart, FourthAbsent, _, _),
    append([NineAbsent, TenAbsent, FourthAbsent], AllAbsent),
    sort(AllAbsent, MissingKeys).
verdict_for_class(referred_cross_reference, Profile, NinePart, TenPart, FourthPart, special_category_verdict(needs_legal_review(Reason, Context), [], [], [])) :-
    part_payload(NinePart, _, NineCross, _),
    part_payload(TenPart, _, TenCross, _),
    part_payload(FourthPart, _, FourthCross, _),
    append([NineCross, TenCross, FourthCross], [Origin - Fact|_]),
    cross_referral(Profile, Origin, Fact, Reason, Context).
verdict_for_class(referred_judgement, Profile, NinePart, TenPart, FourthPart, special_category_verdict(needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), [], [], [])) :-
    part_payload(NinePart, _, _, NineUnsure),
    part_payload(TenPart, _, _, TenUnsure),
    part_payload(FourthPart, _, _, FourthUnsure),
    append([NineUnsure, TenUnsure, FourthUnsure], Tagged),
    maplist(swap_origin, Tagged, Swapped),
    sort(Swapped, [Key - Origin|_]),
    judgement_row(Origin, Key, _, Citation, Inputs),
    referral_pairs(Profile, Inputs, [], Pairs).
verdict_for_class(permitted, _, NinePart, TenPart, _, special_category_verdict(eligible, Bases, Conditions, Citations)) :-
    eligible_parts(NinePart, TenPart, Bases, Conditions, Citations).

eligible_parts(not_applicable, not_applicable, [not_special_category_data], [], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_10)]) :-
    implements(eu_reg_2016_679_art_9_1).
eligible_parts(met(Bases, Conditions, Citations), not_applicable, Bases, Conditions, Citations).
eligible_parts(not_applicable, met(Bases, Conditions, Citations), Bases, Conditions, Citations).
eligible_parts(met(NineBases, NineConditions, NineCitations), met(TenBases, TenConditions, TenCitations), Bases, Conditions, Citations) :-
    append(NineBases, TenBases, Bases),
    append(NineConditions, TenConditions, Conditions),
    append(NineCitations, TenCitations, Citations).

cross_referral(Profile, Origin, Fact, cross_reference_unresolved(Citation, Target), [resolution(Target, Resolution), inputs_relied_on(Pairs)]) :-
    cross_row(Origin, Fact, _, Citation, Target, Resolution, Inputs),
    resolution_absent_pairs(Resolution, Fact, AbsentPairs),
    referral_pairs(Profile, Inputs, AbsentPairs, Pairs).

resolution_absent_pairs(not_attempted, Fact, [Fact - absent]).
resolution_absent_pairs(attested_not_modelled, _, []).

referral_pairs(Profile, Inputs, AbsentPairs, [exception_claimed - Claim|Rest]) :-
    key_reading(Profile, exception_claimed, Claim),
    present_pairs(Profile, Inputs, Present),
    append(Present, AbsentPairs, Unsorted),
    sort(Unsorted, Rest).

present_pairs(_, [], []).
present_pairs(Profile, [Key|Keys], Pairs) :-
    profile_lacks(Profile, Key),
    present_pairs(Profile, Keys, Pairs).
present_pairs(Profile, [Key|Keys], [Key - Value|Pairs]) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    present_pairs(Profile, Keys, Pairs).

decide_special_category_processing(Profile, special_category_verdict(input_problems([Problem|Problems]), [], [], [])) :-
    gdpr_special_categories_input_problems(Profile, [Problem|Problems]).
decide_special_category_processing(Profile, Verdict) :-
    implements(eu_reg_2016_679_art_9_1),
    gdpr_special_categories_input_problems(Profile, []),
    article_9_parts(Profile, NinePart, FourthPart),
    article_10_part(Profile, TenPart),
    part_rank(NinePart, NineRank),
    part_rank(TenPart, TenRank),
    part_rank(FourthPart, FourthRank),
    combined_class([NineRank, TenRank, FourthRank], Class),
    verdict_for_class(Class, Profile, NinePart, TenPart, FourthPart, Verdict).

processing_permitted(Profile, Status) :-
    decide_special_category_processing(Profile, special_category_verdict(Status, _, _, _)).

special_category_scope(Profile, input_problems([Problem|Problems])) :-
    gdpr_special_categories_input_problems(Profile, [Problem|Problems]).
special_category_scope(Profile, Scope) :-
    implements(eu_reg_2016_679_art_9_1),
    gdpr_special_categories_input_problems(Profile, []),
    scope_determination(Profile, Determination),
    scope_answer(Determination, Profile, Scope).

special_category_outside_facts(Profile, input_problems([Problem|Problems])) :-
    gdpr_special_categories_input_problems(Profile, [Problem|Problems]).
special_category_outside_facts(Profile, OutsideFacts) :-
    gdpr_special_categories_input_problems(Profile, []),
    outside_fact_order(Keys),
    maplist(outside_fact_item(Profile), Keys, OutsideFacts).

outside_fact_item(Profile, Key, outside_fact(Key, Value)) :-
    key_reading(Profile, Key, Value).

decide_processing_permitted(Profile, processing_permitted_verdict(Status, Citations)) :-
    decide_special_category_processing(Profile, special_category_verdict(Status, _, _, Citations)).

processing_permitted_status(Profile, Status) :-
    decide_processing_permitted(Profile, processing_permitted_verdict(Status, _Citations)).

processing_permitted_checklist(Profile, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2016_679_art_9_1))]) :-
    gdpr_special_categories_input_problems(Profile, [Problem|Problems]).
processing_permitted_checklist(Profile, [item(article_9, NineStatus, cite(eu_reg_2016_679_art_9_1)), item(article_9_4, FourthStatus, cite(eu_reg_2016_679_art_9_4)), item(article_10, TenStatus, cite(eu_reg_2016_679_art_10))]) :-
    implements(eu_reg_2016_679_art_9_1),
    gdpr_special_categories_input_problems(Profile, []),
    article_9_parts(Profile, NinePart, FourthPart),
    article_10_part(Profile, TenPart),
    part_item_status(NinePart, NineStatus),
    part_item_status(FourthPart, FourthStatus),
    part_item_status(TenPart, TenStatus).

part_item_status(not_applicable, met).
part_item_status(met(_, _, _), met).
part_item_status(unmet(_), unmet(no_lawful_route)).
part_item_status(open(Absent, Cross, Unsure), unknown(Keys)) :-
    maplist(origin_value, Cross, CrossKeys),
    maplist(origin_value, Unsure, UnsureKeys),
    append([Absent, CrossKeys, UnsureKeys], AllKeys),
    sort(AllKeys, Keys).

processing_permitted_decision_resolvable(Profile) :-
    decide_processing_permitted(Profile, _Verdict).

neutral_items([attribute(reveals_racial_or_ethnic_origin, false), attribute(reveals_political_opinions, false), attribute(reveals_religious_or_philosophical_beliefs, false), attribute(reveals_trade_union_membership, false), attribute(concerns_sex_life_or_sexual_orientation, false), attribute(genetic_data_present, false), attribute(biometric_data_present, false)]).

consent_profile(Extra, Profile) :-
    neutral_items(Neutral),
    append(Extra, [attribute(concerns_health, true), attribute(criminal_offence_data_present, false), attribute(exception_claimed, art9_2_a), attribute(explicit_consent_given, true), attribute(consent_purposes_specified, true), attribute(consent_satisfies_definition, true)|Neutral], Profile).

criminal_profile(Extra, Profile) :-
    neutral_items(Neutral),
    append(Extra, [attribute(concerns_health, false), attribute(criminal_offence_data_present, true)|Neutral], Profile).

test(no_special_category_data_is_eligible) :-
    neutral_items(Neutral),
    decide_special_category_processing([attribute(concerns_health, false), attribute(criminal_offence_data_present, false)|Neutral], special_category_verdict(eligible, [not_special_category_data], [], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_10)])).
test(health_data_without_a_claim_is_ineligible) :-
    neutral_items(Neutral),
    decide_special_category_processing([attribute(concerns_health, true), attribute(criminal_offence_data_present, false)|Neutral], special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
test(explicit_consent_lifts_the_prohibition) :-
    consent_profile([], Profile),
    decide_special_category_processing(Profile, special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a)])).
test(no_further_conditions_attested_false_is_appended) :-
    consent_profile([attribute(member_state_further_conditions_exist, attested(false, attestation(host, now, checked, none)))], Profile),
    decide_special_category_processing(Profile, special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar, no_further_conditions], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a), cite(eu_reg_2016_679_art_9_4)])).
test(further_conditions_attested_true_are_referred) :-
    consent_profile([attribute(member_state_further_conditions_exist, attested(true, attestation(host, now, statute, none)))], Profile),
    decide_special_category_processing(Profile, special_category_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_4)), [resolution(cite(eu_reg_2016_679_art_9_4), attested_not_modelled), inputs_relied_on([exception_claimed - art9_2_a, concerns_health - true])]), [], [], [])).
test(a_barred_lifting_defeats_consent) :-
    consent_profile([attribute(prohibition_lifting_barred_by_law, attested(true, attestation(host, now, statute, none)))], Profile),
    decide_special_category_processing(Profile, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
test(data_not_limited_to_public_data_cuts_point_e) :-
    neutral_items(Neutral),
    decide_special_category_processing([attribute(concerns_health, true), attribute(criminal_offence_data_present, false), attribute(exception_claimed, art9_2_e), attribute(processing_limited_to_data_made_public_by_the_data_subject, false), attribute(manifestly_made_public_by_data_subject, unsure)|Neutral], special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)])).
test(an_unsure_publication_is_referred) :-
    neutral_items(Neutral),
    decide_special_category_processing([attribute(concerns_health, true), attribute(criminal_offence_data_present, false), attribute(exception_claimed, art9_2_e), attribute(manifestly_made_public_by_data_subject, unsure)|Neutral], special_category_verdict(needs_legal_review(open_textured(manifestly_made_public_by_data_subject, cite(eu_reg_2016_679_art_9_2_e)), [inputs_relied_on([exception_claimed - art9_2_e, manifestly_made_public_by_data_subject - unsure])]), [], [], [])).
test(an_absent_health_law_is_a_cross_reference) :-
    neutral_items(Neutral),
    decide_special_category_processing([attribute(concerns_health, true), attribute(criminal_offence_data_present, false), attribute(exception_claimed, art9_2_h), attribute(processing_necessary, true), attribute(purpose_is_health_or_social_care, true), attribute(pursuant_to_contract_with_health_professional, false), attribute(processed_under_professional_secrecy, true)|Neutral], special_category_verdict(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_2_h)), [resolution(cite(eu_reg_2016_679_art_9_2_h), not_attempted), inputs_relied_on([exception_claimed - art9_2_h, health_care_law_basis_exists - absent, processing_necessary - true])]), [], [], [])).
test(the_order_scope_example_refers_on_the_first_unsure_key) :-
    decide_special_category_processing([attribute(genetic_data_present, false), attribute(biometric_data_present, false), attribute(criminal_offence_data_present, false), attribute(concerns_health, false), attribute(concerns_sex_life_or_sexual_orientation, unsure), attribute(reveals_political_opinions, false), attribute(reveals_racial_or_ethnic_origin, false), attribute(reveals_religious_or_philosophical_beliefs, unsure), attribute(reveals_trade_union_membership, unsure)], special_category_verdict(needs_legal_review(open_textured(concerns_sex_life_or_sexual_orientation, cite(eu_reg_2016_679_art_9_1)), [inputs_relied_on([exception_claimed - absent, concerns_health - false, concerns_sex_life_or_sexual_orientation - unsure, reveals_political_opinions - false, reveals_racial_or_ethnic_origin - false, reveals_religious_or_philosophical_beliefs - unsure, reveals_trade_union_membership - unsure])]), [], [], [])).
test(the_order_scope_example_has_exactly_one_answer) :-
    findall(Verdict, decide_special_category_processing([attribute(genetic_data_present, false), attribute(biometric_data_present, false), attribute(criminal_offence_data_present, false), attribute(concerns_health, false), attribute(concerns_sex_life_or_sexual_orientation, unsure), attribute(reveals_political_opinions, false), attribute(reveals_racial_or_ethnic_origin, false), attribute(reveals_religious_or_philosophical_beliefs, unsure), attribute(reveals_trade_union_membership, unsure)], Verdict), Verdicts),
    length(Verdicts, 1).
test(article_10_authorising_law_route_is_eligible) :-
    criminal_profile([attribute(processing_under_official_authority_control, false), attribute(criminal_data_authorising_law_exists, attested(true, attestation(host, now, statute, none))), attribute(criminal_data_law_safeguards_appropriate, true)], Profile),
    decide_special_category_processing(Profile, special_category_verdict(eligible, [art10_authorised_by_law], [authorising_law, appropriate_safeguards], [cite(eu_reg_2016_679_art_10)])).
test(a_comprehensive_register_defeats_the_law_route) :-
    criminal_profile([attribute(processing_under_official_authority_control, false), attribute(comprehensive_register_of_criminal_convictions, true), attribute(criminal_data_authorising_law_exists, attested(true, attestation(host, now, statute, none))), attribute(criminal_data_law_safeguards_appropriate, true)], Profile),
    decide_special_category_processing(Profile, special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_10)])).
test(a_decided_route_names_no_key) :-
    criminal_profile([attribute(criminal_data_authorising_law_exists, attested(false, attestation(host, now, checked, none)))], Profile),
    decide_special_category_processing(Profile, special_category_verdict(indeterminate([processing_under_official_authority_control]), [], [], [])).
test(the_status_projection) :-
    consent_profile([], Profile),
    processing_permitted(Profile, eligible).
test(the_scope_alone) :-
    consent_profile([], Profile),
    special_category_scope(Profile, [health_data]).
test(outside_facts_of_an_empty_profile) :-
    special_category_outside_facts([], [outside_fact(prohibition_lifting_barred_by_law, absent), outside_fact(employment_law_or_collective_agreement_authorises, absent), outside_fact(substantial_public_interest_law_exists, absent), outside_fact(health_care_law_basis_exists, absent), outside_fact(public_health_law_basis_exists, absent), outside_fact(research_archiving_statistics_law_basis_exists, absent), outside_fact(criminal_data_authorising_law_exists, absent), outside_fact(member_state_further_conditions_exist, absent)]).
test(input_problems_come_first) :-
    decide_special_category_processing([attribute(colour, red)], special_category_verdict(input_problems([unknown_key(colour)]), [], [], [])).

test(explicit_consent_is_not_ineligible, fail) :-
    consent_profile([], Profile),
    decide_special_category_processing(Profile, special_category_verdict(ineligible, _, _, _)).
test(input_problems_give_no_eligible_answer, fail) :-
    decide_special_category_processing([attribute(colour, red)], special_category_verdict(eligible, _, _, _)).
