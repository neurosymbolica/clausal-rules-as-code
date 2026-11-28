% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_ctpp_designation_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [dora_entity_type, provider_subject_to_article_127_2_tfeu_oversight_framework, provider_is_ict_intra_group_service_provider, provider_provides_ict_services_solely_in_one_member_state, financial_entities_served_are_active_only_in_that_member_state, systemic_impact_figures, g_sii_served_count, o_sii_scores_of_o_siis_served, systemic_infrastructure_entities_served_count, systemic_other_entities_served_count, substitutability_figures, total_assets_of_users_within_eba_responsibility, total_assets_of_users_within_eiopa_responsibility, total_assets_of_users_within_esma_responsibility, provider_designated_as_critical, provider_is_part_of_a_group, provider_established_in_third_country],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(dora_entity_type, entity_type).
key_type(provider_subject_to_article_127_2_tfeu_oversight_framework, boolean).
key_type(provider_is_ict_intra_group_service_provider, boolean).
key_type(provider_provides_ict_services_solely_in_one_member_state, boolean).
key_type(financial_entities_served_are_active_only_in_that_member_state, boolean).
key_type(systemic_impact_figures, records_list(category_share_figures)).
key_type(g_sii_served_count, non_negative_integer).
key_type(o_sii_scores_of_o_siis_served, list(non_negative_integer)).
key_type(systemic_infrastructure_entities_served_count, non_negative_integer).
key_type(systemic_other_entities_served_count, non_negative_integer).
key_type(substitutability_figures, records_list(category_substitutability_figures)).
key_type(total_assets_of_users_within_eba_responsibility, non_negative_integer).
key_type(total_assets_of_users_within_eiopa_responsibility, non_negative_integer).
key_type(total_assets_of_users_within_esma_responsibility, non_negative_integer).
key_type(provider_designated_as_critical, boolean).
key_type(provider_is_part_of_a_group, boolean).
key_type(provider_established_in_third_country, boolean).

financial_entity_atoms([credit_institution, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository]).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(entity_type, Value, T) :-
    in_type_t(enum([credit_institution, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types]), Value, T).
in_type_t(category_share_figures, Value, T) :-
    share_record_t(Value, T).
in_type_t(category_substitutability_figures, Value, T) :-
    substitutability_record_t(Value, T).
in_type_t(records_list(RecordType), Value, T) :-
    list_in_type_t(Value, RecordType, ElementsInType),
    distinct_categories_t(ElementsInType, Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(list(Type), Value, T) :-
    list_in_type_t(Value, Type, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).

share_record_t(Value, false) :-
    Value \= category_share_figures(_, _, _, _, _).
share_record_t(category_share_figures(Category, EntitiesServed, EntitiesTotal, AssetsServed, AssetsTotal), T) :-
    financial_entity_atoms(FinancialEntityAtoms),
    memberd_t(Category, FinancialEntityAtoms, CategoryInType),
    non_negative_integers_t([EntitiesServed, EntitiesTotal, AssetsServed, AssetsTotal], FiguresInType),
    truth_and(CategoryInType, FiguresInType, ShapeInType),
    share_bounds_t(ShapeInType, EntitiesServed, EntitiesTotal, AssetsServed, AssetsTotal, T).

share_bounds_t(false, _, _, _, _, false).
share_bounds_t(true, EntitiesServed, EntitiesTotal, AssetsServed, AssetsTotal, T) :-
    at_least_t(EntitiesTotal, 1, EntitiesTotalPositive),
    at_least_t(AssetsTotal, 1, AssetsTotalPositive),
    at_most_t(EntitiesServed, EntitiesTotal, EntitiesWithinTotal),
    at_most_t(AssetsServed, AssetsTotal, AssetsWithinTotal),
    truth_and(EntitiesTotalPositive, AssetsTotalPositive, TotalsPositive),
    truth_and(EntitiesWithinTotal, AssetsWithinTotal, NumeratorsWithinTotals),
    truth_and(TotalsPositive, NumeratorsWithinTotals, T).

substitutability_record_t(Value, false) :-
    Value \= category_substitutability_figures(_, _, _, _).
substitutability_record_t(category_substitutability_figures(Category, EntitiesWithoutAlternative, EntitiesHighlyDifficultToMigrate, EntitiesTotal), T) :-
    financial_entity_atoms(FinancialEntityAtoms),
    memberd_t(Category, FinancialEntityAtoms, CategoryInType),
    non_negative_integers_t([EntitiesWithoutAlternative, EntitiesHighlyDifficultToMigrate, EntitiesTotal], FiguresInType),
    truth_and(CategoryInType, FiguresInType, ShapeInType),
    substitutability_bounds_t(ShapeInType, EntitiesWithoutAlternative, EntitiesHighlyDifficultToMigrate, EntitiesTotal, T).

substitutability_bounds_t(false, _, _, _, false).
substitutability_bounds_t(true, EntitiesWithoutAlternative, EntitiesHighlyDifficultToMigrate, EntitiesTotal, T) :-
    at_least_t(EntitiesTotal, 1, TotalPositive),
    at_most_t(EntitiesWithoutAlternative, EntitiesTotal, WithoutAlternativeWithinTotal),
    at_most_t(EntitiesHighlyDifficultToMigrate, EntitiesTotal, DifficultWithinTotal),
    truth_and(WithoutAlternativeWithinTotal, DifficultWithinTotal, NumeratorsWithinTotal),
    truth_and(TotalPositive, NumeratorsWithinTotal, T).

distinct_categories_t(false, _, false).
distinct_categories_t(true, Records, T) :-
    maplist(arg(1), Records, Categories),
    sort(Categories, DistinctCategories),
    length(Categories, CategoryCount),
    length(DistinctCategories, DistinctCount),
    equal_count_t(CategoryCount, DistinctCount, T).

equal_count_t(FirstCount, SecondCount, true) :-
    FirstCount =:= SecondCount.
equal_count_t(FirstCount, SecondCount, false) :-
    FirstCount =\= SecondCount.

at_least_t(Value, Minimum, true) :-
    Value >= Minimum.
at_least_t(Value, Minimum, false) :-
    Value < Minimum.

at_most_t(Value, Maximum, true) :-
    Value =< Maximum.
at_most_t(Value, Maximum, false) :-
    Value > Maximum.

non_negative_integers_t([], true).
non_negative_integers_t([Value|Values], T) :-
    non_negative_integer_t(Value, ValueInType),
    non_negative_integers_t(Values, ValuesInType),
    truth_and(ValueInType, ValuesInType, T).

truth_and(true, T, T).
truth_and(false, _, false).

list_in_type_t(Value, _, true) :-
    Value == [].
list_in_type_t([Element|Elements], Type, T) :-
    in_type_t(Type, Element, ElementInType),
    list_in_type_t(Elements, Type, ElementsInType),
    truth_and(ElementInType, ElementsInType, T).
list_in_type_t(Value, _, false) :-
    Value \== [],
    Value \= [_|_].

integer_t(Value, T) :-
    findall(true, integer(Value), Found),
    found_truth(Found, T).

found_truth([], false).
found_truth([true], true).

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.
