% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [decide_dora_ctpp_designation/2, dora_ctpp_designation_status/2, dora_ctpp_designation_checklist/2, dora_ctpp_designation_decision_resolvable/1, dora_ctpp_designation_status_values/1, ctpp_designation_criteria_status/3, ctpp_step_1_indicators/3, ctpp_lead_overseer/3, ctpp_designated_provider_duties/3, not_an_ict_third_party_service_provider/0, step_1_sub_criteria_not_fulfilled/0, step_1_sub_criteria_fulfilled/0, sub_criterion_2_1/0, sub_criterion_2_2/0, not_designated_as_critical/0, designation_not_applicable/1, step_1_indicators/1, sub_criteria_1_1_and_1_2/1, sub_criterion_4_1/1, sub_criterion_4_2/1, lead_overseer/1, lead_overseer_tied/1, required/1, indeterminate/1, input_problems/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(m__eu_dora_ctpp_designation_citations, [implements/1]).

statutory_figure(share_threshold_multiplier, cite(eu_reg_2024_1502_art_2_4)).
statutory_figure(share_threshold_multiplier, cite(eu_reg_2024_1502_art_5_4)).
statutory_figure(minimum_global_systemically_important_institutions, cite(eu_reg_2024_1502_art_3_2)).
statutory_figure(minimum_other_systemically_important_institutions, cite(eu_reg_2024_1502_art_3_2)).
statutory_figure(other_systemically_important_score_floor, cite(eu_reg_2024_1502_art_3_2)).
statutory_figure(minimum_systemic_infrastructure_entities, cite(eu_reg_2024_1502_art_3_3)).
statutory_figure(minimum_systemic_other_entities, cite(eu_reg_2024_1502_art_3_3)).

financial_entity_category(credit_institution, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(payment_institution, main(exempted_payment_institution), cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(exempted_payment_institution, synonym(payment_institution), cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(account_information_service_provider, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(electronic_money_institution, main(exempted_electronic_money_institution), cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(exempted_electronic_money_institution, synonym(electronic_money_institution), cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(investment_firm, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(crypto_asset_service_provider, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(issuer_of_asset_referenced_tokens, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(central_securities_depository, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(central_counterparty, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(trading_venue, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(trade_repository, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(manager_of_alternative_investment_funds, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(management_company, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(data_reporting_service_provider, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(insurance_undertaking, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(reinsurance_undertaking, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(insurance_intermediary, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(reinsurance_intermediary, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(ancillary_insurance_intermediary, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(institution_for_occupational_retirement_provision, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(credit_rating_agency, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(administrator_of_critical_benchmarks, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(crowdfunding_service_provider, plain, cite(eu_reg_2022_2554_art_2_1)).
financial_entity_category(securitisation_repository, plain, cite(eu_reg_2022_2554_art_2_1)).

criteria_figure_keys([provider_provides_ict_services_solely_in_one_member_state, financial_entities_served_are_active_only_in_that_member_state, systemic_impact_figures, g_sii_served_count, o_sii_scores_of_o_siis_served, systemic_infrastructure_entities_served_count, systemic_other_entities_served_count, substitutability_figures]).

indicator_keys([systemic_impact_figures, g_sii_served_count, o_sii_scores_of_o_siis_served, systemic_infrastructure_entities_served_count, systemic_other_entities_served_count, substitutability_figures]).

dora_ctpp_designation_status_values([designation_not_applicable, not_an_ict_third_party_service_provider, step_1_sub_criteria_not_fulfilled, step_1_sub_criteria_fulfilled, indeterminate, input_problems]).

not_an_ict_third_party_service_provider.

step_1_sub_criteria_not_fulfilled.

step_1_sub_criteria_fulfilled.

sub_criterion_2_1.

sub_criterion_2_2.

not_designated_as_critical.

designation_not_applicable(Ground) :-
    designation_ground(Ground).

designation_ground(financial_entity).
designation_ground(article_127_2_tfeu_oversight_framework).
designation_ground(ict_intra_group_service_provider).
designation_ground(single_member_state_provider).

step_1_indicators(Met) :-
    clausal_is_list(Met).

sub_criteria_1_1_and_1_2(Categories) :-
    clausal_is_list(Categories).

sub_criterion_4_1(Categories) :-
    clausal_is_list(Categories).

sub_criterion_4_2(Categories) :-
    clausal_is_list(Categories).

lead_overseer(Authority) :-
    supervisory_authority(Authority).

supervisory_authority(eba).
supervisory_authority(eiopa).
supervisory_authority(esma).

lead_overseer_tied(Authorities) :-
    clausal_is_list(Authorities).

required(Duties) :-
    clausal_is_list(Duties).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

input_problems(Problems) :-
    clausal_is_list(Problems).

key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_value(Profile, Key, present(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

all_true([], true).
all_true([Truth|Truths], Result) :-
    all_true(Truths, RestTruth),
    truth_and(Truth, RestTruth, Result).

truth_status(true, holds).
truth_status(false, fails).

status_or(holds, _, holds).
status_or(fails, Status, Status).
status_or(open, holds, holds).
status_or(open, fails, open).
status_or(open, open, open).

status_and(fails, _, fails).
status_and(holds, Status, Status).
status_and(open, fails, fails).
status_and(open, holds, open).
status_and(open, open, open).

is_holds_t(holds, true).
is_holds_t(fails, false).
is_holds_t(open, false).

is_fails_t(fails, true).
is_fails_t(holds, false).
is_fails_t(open, false).

not_holds_t(holds, false).
not_holds_t(fails, true).
not_holds_t(open, true).

not_fails_t(fails, false).
not_fails_t(holds, true).
not_fails_t(open, true).

determined_t(holds, true).
determined_t(fails, true).
determined_t(open, false).

crisp_status(absent, open).
crisp_status(present(true), holds).
crisp_status(present(false), fails).

entity_type_class(EntityType, financial_entity) :-
    implements(eu_reg_2022_2554_art_2_2),
    implements(eu_reg_2022_2554_art_2_4),
    implements(eu_reg_2022_2554_art_3_32),
    financial_entity_category(EntityType, _, _).
entity_type_class(ict_third_party_service_provider, ict_third_party_service_provider) :-
    implements(eu_reg_2022_2554_art_3_19).
entity_type_class(none_of_the_listed_types, not_an_ict_third_party_service_provider) :-
    implements(eu_reg_2022_2554_art_3_19).

pooled_categories(Records, Entries) :-
    implements(eu_reg_2022_2554_art_2_1),
    findall(Atom - Role, financial_entity_category(Atom, Role, _), Rows),
    maplist(category_entry(Records), Rows, EntryLists),
    append(EntryLists, Entries).

category_entry(Records, Atom - plain, Entries) :-
    implements(eu_reg_2022_2554_art_2_1),
    record_lookup(Atom, Records, Found),
    single_record_entry(Found, Atom, Entries).
category_entry(Records, Atom - main(Synonym), Entries) :-
    implements(eu_reg_2022_2554_art_2_1),
    record_lookup(Atom, Records, MainFound),
    record_lookup(Synonym, Records, SynonymFound),
    main_category_entry(MainFound, SynonymFound, Atom, Entries).
category_entry(Records, Atom - synonym(Main), Entries) :-
    implements(eu_reg_2022_2554_art_2_1),
    record_lookup(Main, Records, MainFound),
    record_lookup(Atom, Records, SynonymFound),
    synonym_category_entry(MainFound, SynonymFound, Atom, Entries).

single_record_entry(none, _, []).
single_record_entry(some(Record), Atom, [Atom - Figures]) :-
    record_figures(Record, Figures).

main_category_entry(none, _, _, []).
main_category_entry(some(Record), none, Atom, [Atom - Figures]) :-
    record_figures(Record, Figures).
main_category_entry(some(MainRecord), some(SynonymRecord), Atom, [Atom - Figures]) :-
    implements(eu_reg_2022_2554_art_2_1),
    record_figures(MainRecord, MainFigures),
    record_figures(SynonymRecord, SynonymFigures),
    maplist(add_figure, MainFigures, SynonymFigures, Figures).

synonym_category_entry(some(_), _, _, []).
synonym_category_entry(none, Found, Atom, Entries) :-
    single_record_entry(Found, Atom, Entries).

add_figure(FirstFigure, SecondFigure, PooledFigure) :-
    PooledFigure #= FirstFigure + SecondFigure.

record_figures(Record, Figures) :-
    Record =.. [_Functor, _Category|Figures].

record_lookup(_, [], none).
record_lookup(Atom, [Record|Records], Found) :-
    arg(1, Record, Category),
    record_match(Category, Atom, Record, Records, Found).

record_match(Category, Atom, Record, _, some(Record)) :-
    Category == Atom.
record_match(Category, Atom, _, Records, Found) :-
    Category \== Atom,
    record_lookup(Atom, Records, Found).

meeting_categories([], _, []).
meeting_categories([Name - Figures|Entries], Test, Names) :-
    call(Test, Figures, Truth),
    keep_category(Truth, Name, RestNames, Names),
    meeting_categories(Entries, Test, RestNames).

keep_category(true, Name, RestNames, [Name|RestNames]).
keep_category(false, _, RestNames, RestNames).

categories_status([], fails).
categories_status([_|_], holds).

at_least_ten_percent_t(Numerator, Denominator, true) :-
    implements(eu_reg_2024_1502_art_2_4),
    Numerator * 10 #>= Denominator.
at_least_ten_percent_t(Numerator, Denominator, false) :-
    implements(eu_reg_2024_1502_art_2_4),
    Numerator * 10 #< Denominator.

both_shares_t([EntitiesServed, EntitiesTotal, AssetsServed, AssetsTotal], Truth) :-
    implements(eu_reg_2024_1502_art_2_4),
    share_of_entities_t(EntitiesServed, EntitiesTotal, EntitiesTruth),
    share_of_assets_t(AssetsServed, AssetsTotal, AssetsTruth),
    truth_and(EntitiesTruth, AssetsTruth, Truth).

share_of_entities_t(EntitiesServed, EntitiesTotal, Truth) :-
    implements(eu_reg_2024_1502_art_2_2),
    at_least_ten_percent_t(EntitiesServed, EntitiesTotal, Truth).

share_of_assets_t(AssetsServed, AssetsTotal, Truth) :-
    implements(eu_reg_2024_1502_art_2_3),
    at_least_ten_percent_t(AssetsServed, AssetsTotal, Truth).

impact_categories(Records, Categories) :-
    implements(eu_reg_2024_1502_art_2_4),
    pooled_categories(Records, Entries),
    meeting_categories(Entries, both_shares_t, Categories).

impact_status(absent, open).
impact_status(present(Records), Status) :-
    implements(eu_reg_2024_1502_art_2_1),
    impact_categories(Records, Categories),
    categories_status(Categories, Status).

without_alternative_t([EntitiesWithoutAlternative, _, EntitiesTotal], Truth) :-
    implements(eu_reg_2024_1502_art_5_2),
    at_least_ten_percent_t(EntitiesWithoutAlternative, EntitiesTotal, Truth).

difficult_migration_t([_, EntitiesHighlyDifficultToMigrate, EntitiesTotal], Truth) :-
    implements(eu_reg_2024_1502_art_5_3),
    at_least_ten_percent_t(EntitiesHighlyDifficultToMigrate, EntitiesTotal, Truth).

without_alternative_categories(Records, Categories) :-
    implements(eu_reg_2024_1502_art_5_1),
    pooled_categories(Records, Entries),
    meeting_categories(Entries, without_alternative_t, Categories).

difficult_migration_categories(Records, Categories) :-
    implements(eu_reg_2024_1502_art_5_1),
    pooled_categories(Records, Entries),
    meeting_categories(Entries, difficult_migration_t, Categories).

substitutability_status(absent, open).
substitutability_status(present(Records), Status) :-
    implements(eu_reg_2024_1502_art_5_4),
    without_alternative_categories(Records, WithoutAlternativeCategories),
    difficult_migration_categories(Records, DifficultMigrationCategories),
    append(WithoutAlternativeCategories, DifficultMigrationCategories, MeetingCategories),
    categories_status(MeetingCategories, Status).

global_systemically_important_status(absent, open).
global_systemically_important_status(present(GlobalCount), holds) :-
    implements(eu_reg_2024_1502_art_3_2),
    GlobalCount #>= 1.
global_systemically_important_status(present(GlobalCount), fails) :-
    implements(eu_reg_2024_1502_art_3_2),
    GlobalCount #< 1.

other_systemically_important_status(absent, open).
other_systemically_important_status(present(Scores), Status) :-
    implements(eu_reg_2024_1502_art_3_2),
    length(Scores, InstitutionCount),
    other_institution_count_t(InstitutionCount, CountTruth),
    score_above_floor_t(Scores, ScoreTruth),
    truth_or(CountTruth, ScoreTruth, Truth),
    truth_status(Truth, Status).

other_institution_count_t(InstitutionCount, true) :-
    implements(eu_reg_2024_1502_art_3_2),
    InstitutionCount #>= 3.
other_institution_count_t(InstitutionCount, false) :-
    implements(eu_reg_2024_1502_art_3_2),
    InstitutionCount #< 3.

score_above_floor_t([], false).
score_above_floor_t([Score|Scores], Truth) :-
    score_over_floor_t(Score, ScoreTruth),
    remaining_scores_t(ScoreTruth, Scores, Truth).

remaining_scores_t(true, _, true).
remaining_scores_t(false, Scores, Truth) :-
    score_above_floor_t(Scores, Truth).

score_over_floor_t(Score, true) :-
    implements(eu_reg_2024_1502_art_3_2),
    Score #> 3000.
score_over_floor_t(Score, false) :-
    implements(eu_reg_2024_1502_art_3_2),
    Score #< 3001.

sub_criterion_2_1_status(GlobalStatus, OtherInstitutionStatus, Status) :-
    implements(eu_reg_2024_1502_art_3_2),
    status_or(GlobalStatus, OtherInstitutionStatus, Status).

infrastructure_entity_status(absent, open).
infrastructure_entity_status(present(EntityCount), holds) :-
    implements(eu_reg_2024_1502_art_3_3),
    EntityCount #>= 1.
infrastructure_entity_status(present(EntityCount), fails) :-
    implements(eu_reg_2024_1502_art_3_3),
    EntityCount #< 1.

other_systemic_entity_status(absent, open).
other_systemic_entity_status(present(EntityCount), holds) :-
    implements(eu_reg_2024_1502_art_3_3),
    EntityCount #>= 3.
other_systemic_entity_status(present(EntityCount), fails) :-
    implements(eu_reg_2024_1502_art_3_3),
    EntityCount #< 3.

sub_criterion_2_2_status(InfrastructureStatus, OtherEntityStatus, Status) :-
    implements(eu_reg_2024_1502_art_3_3),
    status_or(InfrastructureStatus, OtherEntityStatus, Status).

step_1_status(ImpactStatus, TwoOneStatus, TwoTwoStatus, SubstitutabilityStatus, StepOneStatus) :-
    implements(eu_reg_2024_1502_art_1_1),
    implements(eu_reg_2022_2554_art_31_7),
    status_and(ImpactStatus, TwoOneStatus, ImpactAndTwoOne),
    status_and(ImpactAndTwoOne, TwoTwoStatus, ImpactToTwoTwo),
    status_and(ImpactToTwoTwo, SubstitutabilityStatus, StepOneStatus).

figure_components([ImpactValue, GlobalValue, OtherInstitutionValue, InfrastructureValue, OtherEntityValue, SubstitutabilityValue], figure_statuses(ImpactStatus, GlobalStatus, OtherInstitutionStatus, TwoOneStatus, InfrastructureStatus, OtherEntityStatus, TwoTwoStatus, SubstitutabilityStatus, StepOneStatus)) :-
    implements(eu_reg_2022_2554_art_31_3),
    impact_status(ImpactValue, ImpactStatus),
    global_systemically_important_status(GlobalValue, GlobalStatus),
    other_systemically_important_status(OtherInstitutionValue, OtherInstitutionStatus),
    sub_criterion_2_1_status(GlobalStatus, OtherInstitutionStatus, TwoOneStatus),
    infrastructure_entity_status(InfrastructureValue, InfrastructureStatus),
    other_systemic_entity_status(OtherEntityValue, OtherEntityStatus),
    sub_criterion_2_2_status(InfrastructureStatus, OtherEntityStatus, TwoTwoStatus),
    substitutability_status(SubstitutabilityValue, SubstitutabilityStatus),
    step_1_status(ImpactStatus, TwoOneStatus, TwoTwoStatus, SubstitutabilityStatus, StepOneStatus).

single_member_state_status(SolelyStatus, ActiveOnlyStatus, Status) :-
    implements(eu_reg_2022_2554_art_31_8_iv),
    status_and(SolelyStatus, ActiveOnlyStatus, Status).

criteria_components([SolelyValue, ActiveOnlyValue|FigureValues], criteria_components(SolelyStatus, ActiveOnlyStatus, SingleStateStatus, Figures)) :-
    crisp_status(SolelyValue, SolelyStatus),
    crisp_status(ActiveOnlyValue, ActiveOnlyStatus),
    single_member_state_status(SolelyStatus, ActiveOnlyStatus, SingleStateStatus),
    figure_components(FigureValues, Figures).

missing_key_named(Context, Keys, Values, Key) :-
    key_candidates(Keys, Values, Context, Candidates),
    changing_keys(Candidates, Changers),
    deciding_changing_keys(Candidates, Deciders),
    first_named_key(Deciders, Changers, Key).

key_candidates([], [], _, []).
key_candidates([_|Keys], [present(_)|Values], Context, Candidates) :-
    key_candidates(Keys, Values, Context, Candidates).
key_candidates([Key|Keys], [absent|Values], Context, [candidate(Key, Changer, Decides)|Candidates]) :-
    key_flags(Context, Key, Changer, Decides),
    key_candidates(Keys, Values, Context, Candidates).

key_flags(criteria(Components), Key, Changer, Decides) :-
    criteria_key_flags(Key, Components, Changer, Decides).
key_flags(indicators(Figures), Key, Changer, Decides) :-
    indicators_key_flags(Key, Figures, Changer, Decides).

changing_keys([], []).
changing_keys([candidate(Key, true, _)|Candidates], [Key|Keys]) :-
    changing_keys(Candidates, Keys).
changing_keys([candidate(_, false, _)|Candidates], Keys) :-
    changing_keys(Candidates, Keys).

deciding_changing_keys([], []).
deciding_changing_keys([candidate(Key, true, true)|Candidates], [Key|Keys]) :-
    deciding_changing_keys(Candidates, Keys).
deciding_changing_keys([candidate(_, true, false)|Candidates], Keys) :-
    deciding_changing_keys(Candidates, Keys).
deciding_changing_keys([candidate(_, false, _)|Candidates], Keys) :-
    deciding_changing_keys(Candidates, Keys).

first_named_key([Key|_], _, Key).
first_named_key([], [Key|_], Key).

criteria_key_flags(provider_provides_ict_services_solely_in_one_member_state, criteria_components(_, ActiveOnlyStatus, _, Figures), Changer, Decides) :-
    fact_key_flags(ActiveOnlyStatus, Figures, Changer, Decides).
criteria_key_flags(financial_entities_served_are_active_only_in_that_member_state, criteria_components(SolelyStatus, _, _, Figures), Changer, Decides) :-
    fact_key_flags(SolelyStatus, Figures, Changer, Decides).
criteria_key_flags(systemic_impact_figures, criteria_components(_, _, SingleStateStatus, figure_statuses(_, _, _, TwoOneStatus, _, _, TwoTwoStatus, SubstitutabilityStatus, _)), Changer, Decides) :-
    list_key_flags(SingleStateStatus, [TwoOneStatus, TwoTwoStatus, SubstitutabilityStatus], Changer, Decides).
criteria_key_flags(g_sii_served_count, criteria_components(_, _, SingleStateStatus, figure_statuses(ImpactStatus, _, OtherInstitutionStatus, _, _, _, TwoTwoStatus, SubstitutabilityStatus, _)), Changer, Decides) :-
    partner_key_flags(SingleStateStatus, OtherInstitutionStatus, [ImpactStatus, TwoTwoStatus, SubstitutabilityStatus], Changer, Decides).
criteria_key_flags(o_sii_scores_of_o_siis_served, criteria_components(_, _, SingleStateStatus, figure_statuses(ImpactStatus, GlobalStatus, _, _, _, _, TwoTwoStatus, SubstitutabilityStatus, _)), Changer, Decides) :-
    partner_key_flags(SingleStateStatus, GlobalStatus, [ImpactStatus, TwoTwoStatus, SubstitutabilityStatus], Changer, Decides).
criteria_key_flags(systemic_infrastructure_entities_served_count, criteria_components(_, _, SingleStateStatus, figure_statuses(ImpactStatus, _, _, TwoOneStatus, _, OtherEntityStatus, _, SubstitutabilityStatus, _)), Changer, Decides) :-
    partner_key_flags(SingleStateStatus, OtherEntityStatus, [ImpactStatus, TwoOneStatus, SubstitutabilityStatus], Changer, Decides).
criteria_key_flags(systemic_other_entities_served_count, criteria_components(_, _, SingleStateStatus, figure_statuses(ImpactStatus, _, _, TwoOneStatus, InfrastructureStatus, _, _, SubstitutabilityStatus, _)), Changer, Decides) :-
    partner_key_flags(SingleStateStatus, InfrastructureStatus, [ImpactStatus, TwoOneStatus, SubstitutabilityStatus], Changer, Decides).
criteria_key_flags(substitutability_figures, criteria_components(_, _, SingleStateStatus, figure_statuses(ImpactStatus, _, _, TwoOneStatus, _, _, TwoTwoStatus, _, _)), Changer, Decides) :-
    list_key_flags(SingleStateStatus, [ImpactStatus, TwoOneStatus, TwoTwoStatus], Changer, Decides).

fact_key_flags(OtherFactStatus, figure_statuses(_, _, _, _, _, _, _, _, StepOneStatus), Changer, Decides) :-
    not_fails_t(OtherFactStatus, Changer),
    is_holds_t(OtherFactStatus, OtherFactHolds),
    determined_t(StepOneStatus, StepOneDetermined),
    truth_or(OtherFactHolds, StepOneDetermined, Decides).

list_key_flags(SingleStateStatus, OtherParts, Changer, Decides) :-
    not_holds_t(SingleStateStatus, StateCanFail),
    maplist(not_fails_t, OtherParts, OthersCanHold),
    all_true([StateCanFail|OthersCanHold], Changer),
    is_fails_t(SingleStateStatus, Decides).

partner_key_flags(SingleStateStatus, PartnerStatus, OtherParts, Changer, Decides) :-
    not_holds_t(SingleStateStatus, StateCanFail),
    not_holds_t(PartnerStatus, PartnerCanFail),
    maplist(not_fails_t, OtherParts, OthersCanHold),
    all_true([StateCanFail, PartnerCanFail|OthersCanHold], Changer),
    is_fails_t(SingleStateStatus, StateFails),
    is_fails_t(PartnerStatus, PartnerFails),
    maplist(is_holds_t, OtherParts, OthersHold),
    all_true(OthersHold, AllOthersHold),
    truth_or(PartnerFails, AllOthersHold, ValueSettles),
    truth_and(StateFails, ValueSettles, Decides).

indicators_key_flags(systemic_impact_figures, figure_statuses(_, _, _, TwoOneStatus, _, _, TwoTwoStatus, SubstitutabilityStatus, _), true, Decides) :-
    others_determined([TwoOneStatus, TwoTwoStatus, SubstitutabilityStatus], Decides).
indicators_key_flags(g_sii_served_count, figure_statuses(ImpactStatus, _, OtherInstitutionStatus, _, _, _, TwoTwoStatus, SubstitutabilityStatus, _), Changer, Decides) :-
    not_holds_t(OtherInstitutionStatus, Changer),
    others_determined([ImpactStatus, TwoTwoStatus, SubstitutabilityStatus], Decides).
indicators_key_flags(o_sii_scores_of_o_siis_served, figure_statuses(ImpactStatus, GlobalStatus, _, _, _, _, TwoTwoStatus, SubstitutabilityStatus, _), Changer, Decides) :-
    not_holds_t(GlobalStatus, Changer),
    others_determined([ImpactStatus, TwoTwoStatus, SubstitutabilityStatus], Decides).
indicators_key_flags(systemic_infrastructure_entities_served_count, figure_statuses(ImpactStatus, _, _, TwoOneStatus, _, OtherEntityStatus, _, SubstitutabilityStatus, _), Changer, Decides) :-
    not_holds_t(OtherEntityStatus, Changer),
    others_determined([ImpactStatus, TwoOneStatus, SubstitutabilityStatus], Decides).
indicators_key_flags(systemic_other_entities_served_count, figure_statuses(ImpactStatus, _, _, TwoOneStatus, InfrastructureStatus, _, _, SubstitutabilityStatus, _), Changer, Decides) :-
    not_holds_t(InfrastructureStatus, Changer),
    others_determined([ImpactStatus, TwoOneStatus, SubstitutabilityStatus], Decides).
indicators_key_flags(substitutability_figures, figure_statuses(ImpactStatus, _, _, TwoOneStatus, _, _, TwoTwoStatus, _, _), true, Decides) :-
    others_determined([ImpactStatus, TwoOneStatus, TwoTwoStatus], Decides).

others_determined(OtherParts, Truth) :-
    maplist(determined_t, OtherParts, Determined),
    all_true(Determined, Truth).

ctpp_designation_criteria_status(Profile, Result, Citations) :-
    dora_ctpp_designation_input_problems(Profile, Problems),
    criteria_status_given(Problems, Profile, Result, Citations).

criteria_status_given([Problem|Problems], _, input_problems([Problem|Problems]), []).
criteria_status_given([], Profile, Result, Citations) :-
    key_value(Profile, dora_entity_type, TypeValue),
    criteria_status_by_type(TypeValue, Profile, Result, Citations).

criteria_status_by_type(absent, _, indeterminate([dora_entity_type]), []).
criteria_status_by_type(present(EntityType), Profile, Result, Citations) :-
    entity_type_class(EntityType, TypeClass),
    criteria_status_by_class(TypeClass, Profile, Result, Citations).

criteria_status_by_class(financial_entity, _, designation_not_applicable(financial_entity), [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_i)]) :-
    implements(eu_reg_2022_2554_art_31_8_i).
criteria_status_by_class(not_an_ict_third_party_service_provider, _, not_an_ict_third_party_service_provider, [cite(eu_reg_2022_2554_art_31_1_a)]) :-
    implements(eu_reg_2022_2554_art_31_1_a).
criteria_status_by_class(ict_third_party_service_provider, Profile, Result, Citations) :-
    key_value(Profile, provider_subject_to_article_127_2_tfeu_oversight_framework, OversightValue),
    oversight_framework_step(OversightValue, Profile, Result, Citations).

oversight_framework_step(present(true), _, designation_not_applicable(article_127_2_tfeu_oversight_framework), [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_ii)]) :-
    implements(eu_reg_2022_2554_art_31_8_ii).
oversight_framework_step(absent, _, indeterminate([provider_subject_to_article_127_2_tfeu_oversight_framework]), []).
oversight_framework_step(present(false), Profile, Result, Citations) :-
    key_value(Profile, provider_is_ict_intra_group_service_provider, IntraGroupValue),
    intra_group_step(IntraGroupValue, Profile, Result, Citations).

intra_group_step(present(true), _, designation_not_applicable(ict_intra_group_service_provider), [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_iii)]) :-
    implements(eu_reg_2022_2554_art_3_20).
intra_group_step(absent, _, indeterminate([provider_is_ict_intra_group_service_provider]), []).
intra_group_step(present(false), Profile, Result, Citations) :-
    criteria_last_step(Profile, Result, Citations).

criteria_last_step(Profile, Result, Citations) :-
    criteria_figure_keys(Keys),
    maplist(key_value(Profile), Keys, Values),
    criteria_components(Values, Components),
    Components = criteria_components(_, _, SingleStateStatus, figure_statuses(_, _, _, _, _, _, _, _, StepOneStatus)),
    criteria_last_outcome(SingleStateStatus, StepOneStatus, Keys, Values, Components, Result, Citations).

criteria_last_outcome(holds, _, _, _, _, designation_not_applicable(single_member_state_provider), [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_iv)]) :-
    implements(eu_reg_2022_2554_art_31_8_iv).
criteria_last_outcome(fails, holds, _, _, _, step_1_sub_criteria_fulfilled, [cite(eu_reg_2022_2554_art_31_1_a), cite(eu_reg_2022_2554_art_31_2), cite(eu_reg_2022_2554_art_31_3), cite(eu_reg_2024_1502_art_1_1), cite(eu_reg_2024_1502_art_1_2), cite(eu_reg_2024_1502_art_2_1), cite(eu_reg_2024_1502_art_2_4), cite(eu_reg_2024_1502_art_3_1), cite(eu_reg_2024_1502_art_3_2), cite(eu_reg_2024_1502_art_3_3), cite(eu_reg_2024_1502_art_5_1), cite(eu_reg_2024_1502_art_5_4)]) :-
    implements(eu_reg_2024_1502_art_1_2).
criteria_last_outcome(fails, fails, _, _, _, step_1_sub_criteria_not_fulfilled, [cite(eu_reg_2022_2554_art_31_1_a), cite(eu_reg_2022_2554_art_31_2), cite(eu_reg_2022_2554_art_31_3), cite(eu_reg_2024_1502_art_1_1), cite(eu_reg_2024_1502_art_1_2), cite(eu_reg_2024_1502_art_2_1), cite(eu_reg_2024_1502_art_2_4), cite(eu_reg_2024_1502_art_3_1), cite(eu_reg_2024_1502_art_3_2), cite(eu_reg_2024_1502_art_3_3), cite(eu_reg_2024_1502_art_5_1), cite(eu_reg_2024_1502_art_5_4)]) :-
    implements(eu_reg_2024_1502_art_1_2).
criteria_last_outcome(fails, open, Keys, Values, Components, indeterminate([Key]), []) :-
    missing_key_named(criteria(Components), Keys, Values, Key).
criteria_last_outcome(open, _, Keys, Values, Components, indeterminate([Key]), []) :-
    missing_key_named(criteria(Components), Keys, Values, Key).

ctpp_step_1_indicators(Profile, Result, Citations) :-
    dora_ctpp_designation_input_problems(Profile, Problems),
    indicators_given(Problems, Profile, Result, Citations).

indicators_given([Problem|Problems], _, input_problems([Problem|Problems]), []).
indicators_given([], Profile, Result, Citations) :-
    indicator_keys(Keys),
    maplist(key_value(Profile), Keys, Values),
    figure_components(Values, Figures),
    Figures = figure_statuses(ImpactStatus, _, _, TwoOneStatus, _, _, TwoTwoStatus, SubstitutabilityStatus, _),
    others_determined([ImpactStatus, TwoOneStatus, TwoTwoStatus, SubstitutabilityStatus], Settled),
    indicators_outcome(Settled, Keys, Values, Figures, Result, Citations).

indicators_outcome(true, _, [present(ImpactRecords), _, _, _, _, present(SubstitutabilityRecords)], figure_statuses(_, _, _, TwoOneStatus, _, _, TwoTwoStatus, _, _), step_1_indicators(Met), [cite(eu_reg_2022_2554_art_31_2), cite(eu_reg_2022_2554_art_31_3), cite(eu_reg_2024_1502_art_1_1), cite(eu_reg_2024_1502_art_2_1), cite(eu_reg_2024_1502_art_2_2), cite(eu_reg_2024_1502_art_2_3), cite(eu_reg_2024_1502_art_2_4), cite(eu_reg_2024_1502_art_3_1), cite(eu_reg_2024_1502_art_3_2), cite(eu_reg_2024_1502_art_3_3), cite(eu_reg_2024_1502_art_5_1), cite(eu_reg_2024_1502_art_5_2), cite(eu_reg_2024_1502_art_5_3), cite(eu_reg_2024_1502_art_5_4)]) :-
    implements(eu_reg_2024_1502_art_1_1),
    impact_categories(ImpactRecords, ImpactCategories),
    categories_item(ImpactCategories, sub_criteria_1_1_and_1_2, ImpactItems),
    status_item(TwoOneStatus, sub_criterion_2_1, TwoOneItems),
    status_item(TwoTwoStatus, sub_criterion_2_2, TwoTwoItems),
    without_alternative_categories(SubstitutabilityRecords, WithoutAlternativeCategories),
    categories_item(WithoutAlternativeCategories, sub_criterion_4_1, WithoutAlternativeItems),
    difficult_migration_categories(SubstitutabilityRecords, DifficultMigrationCategories),
    categories_item(DifficultMigrationCategories, sub_criterion_4_2, DifficultMigrationItems),
    append([ImpactItems, TwoOneItems, TwoTwoItems, WithoutAlternativeItems, DifficultMigrationItems], Met).
indicators_outcome(false, Keys, Values, Figures, indeterminate([Key]), []) :-
    missing_key_named(indicators(Figures), Keys, Values, Key).

categories_item([], _, []).
categories_item([Category|Categories], Functor, [Item]) :-
    Item =.. [Functor, [Category|Categories]].

status_item(holds, Item, [Item]).
status_item(fails, _, []).

ctpp_lead_overseer(Profile, Result, Citations) :-
    dora_ctpp_designation_input_problems(Profile, Problems),
    lead_overseer_given(Problems, Profile, Result, Citations).

lead_overseer_given([Problem|Problems], _, input_problems([Problem|Problems]), []).
lead_overseer_given([], Profile, Result, Citations) :-
    key_value(Profile, total_assets_of_users_within_eba_responsibility, BankingValue),
    key_value(Profile, total_assets_of_users_within_eiopa_responsibility, InsuranceValue),
    key_value(Profile, total_assets_of_users_within_esma_responsibility, MarketsValue),
    lead_overseer_step(BankingValue, InsuranceValue, MarketsValue, Result, Citations).

lead_overseer_step(absent, _, _, indeterminate([total_assets_of_users_within_eba_responsibility]), []).
lead_overseer_step(present(_), absent, _, indeterminate([total_assets_of_users_within_eiopa_responsibility]), []).
lead_overseer_step(present(_), present(_), absent, indeterminate([total_assets_of_users_within_esma_responsibility]), []).
lead_overseer_step(present(BankingAssets), present(InsuranceAssets), present(MarketsAssets), Result, [cite(eu_reg_2022_2554_art_31_1_b)]) :-
    implements(eu_reg_2022_2554_art_31_1_b),
    LargestAssets #= max(BankingAssets, max(InsuranceAssets, MarketsAssets)),
    largest_share_authorities([eba - BankingAssets, eiopa - InsuranceAssets, esma - MarketsAssets], LargestAssets, Authorities),
    lead_overseer_result(Authorities, Result).

largest_share_authorities([], _, []).
largest_share_authorities([Authority - Assets|Pairs], LargestAssets, Authorities) :-
    equal_assets_t(Assets, LargestAssets, Truth),
    keep_category(Truth, Authority, RestAuthorities, Authorities),
    largest_share_authorities(Pairs, LargestAssets, RestAuthorities).

equal_assets_t(Assets, LargestAssets, true) :-
    Assets #= LargestAssets.
equal_assets_t(Assets, LargestAssets, false) :-
    Assets #\= LargestAssets.

lead_overseer_result([Authority], lead_overseer(Authority)).
lead_overseer_result([FirstAuthority, SecondAuthority|Authorities], lead_overseer_tied([FirstAuthority, SecondAuthority|Authorities])).

ctpp_designated_provider_duties(Profile, Result, Citations) :-
    dora_ctpp_designation_input_problems(Profile, Problems),
    duties_given(Problems, Profile, Result, Citations).

duties_given([Problem|Problems], _, input_problems([Problem|Problems]), []).
duties_given([], Profile, Result, Citations) :-
    key_value(Profile, provider_designated_as_critical, DesignatedValue),
    designation_step(DesignatedValue, Profile, Result, Citations).

designation_step(present(false), _, not_designated_as_critical, [cite(eu_reg_2022_2554_art_31_1_a)]) :-
    implements(eu_reg_2022_2554_art_31_1_a).
designation_step(absent, _, indeterminate([provider_designated_as_critical]), []).
designation_step(present(true), Profile, Result, Citations) :-
    key_value(Profile, provider_is_part_of_a_group, GroupValue),
    key_value(Profile, provider_established_in_third_country, ThirdCountryValue),
    duties_step(GroupValue, ThirdCountryValue, Result, Citations).

duties_step(absent, _, indeterminate([provider_is_part_of_a_group]), []).
duties_step(present(_), absent, indeterminate([provider_established_in_third_country]), []).
duties_step(present(PartOfGroup), present(ThirdCountry), required(Duties), Citations) :-
    coordination_point_duty(PartOfGroup, CoordinationDuties, CoordinationCitations),
    notification_duty(NotificationDuties, NotificationCitations),
    subsidiary_management_duty(ThirdCountry, SubsidiaryDuties, SubsidiaryCitations),
    append([CoordinationDuties, NotificationDuties, SubsidiaryDuties], Duties),
    append([CoordinationCitations, NotificationCitations, SubsidiaryCitations], Citations).

coordination_point_duty(true, [designate_coordination_point], [cite(eu_reg_2022_2554_art_31_4)]) :-
    implements(eu_reg_2022_2554_art_31_4).
coordination_point_duty(false, [], []).

notification_duty([notify_financial_entities_of_designation], [cite(eu_reg_2022_2554_art_31_5)]) :-
    implements(eu_reg_2022_2554_art_31_5).

subsidiary_management_duty(true, [notify_lead_overseer_of_subsidiary_management_changes], [cite(eu_reg_2022_2554_art_31_13)]) :-
    implements(eu_reg_2022_2554_art_31_13),
    implements(eu_reg_2022_2554_art_31_12).
subsidiary_management_duty(false, [], []).

decide_dora_ctpp_designation(Profile, dora_ctpp_designation_verdict(Result, Citations)) :-
    ctpp_designation_criteria_status(Profile, Result, Citations).

dora_ctpp_designation_status(Profile, Status) :-
    decide_dora_ctpp_designation(Profile, dora_ctpp_designation_verdict(Result, _Citations)),
    functor(Result, Status, _Arity).

dora_ctpp_designation_decision_resolvable(Profile) :-
    decide_dora_ctpp_designation(Profile, _Verdict).

dora_ctpp_designation_checklist(Profile, Items) :-
    dora_ctpp_designation_input_problems(Profile, Problems),
    checklist_given(Problems, Profile, Items).

checklist_given([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2022_2554_art_31_2))]).
checklist_given([], Profile, [item(provider_type, TypeItemStatus, cite(eu_reg_2022_2554_art_31_8_i)), item(no_article_127_2_tfeu_oversight_framework, OversightItemStatus, cite(eu_reg_2022_2554_art_31_8_ii)), item(not_ict_intra_group_service_provider, IntraGroupItemStatus, cite(eu_reg_2022_2554_art_31_8_iii)), item(not_single_member_state_provider, SingleStateItemStatus, cite(eu_reg_2022_2554_art_31_8_iv)), item(systemic_impact, ImpactItemStatus, cite(eu_reg_2024_1502_art_2_4)), item(sub_criterion_2_1, TwoOneItemStatus, cite(eu_reg_2024_1502_art_3_2)), item(sub_criterion_2_2, TwoTwoItemStatus, cite(eu_reg_2024_1502_art_3_3)), item(substitutability, SubstitutabilityItemStatus, cite(eu_reg_2024_1502_art_5_4))]) :-
    key_value(Profile, dora_entity_type, TypeValue),
    type_item_status(TypeValue, TypeItemStatus),
    key_value(Profile, provider_subject_to_article_127_2_tfeu_oversight_framework, OversightValue),
    exclusion_item_status(provider_subject_to_article_127_2_tfeu_oversight_framework, OversightValue, article_127_2_tfeu_oversight_framework, OversightItemStatus),
    key_value(Profile, provider_is_ict_intra_group_service_provider, IntraGroupValue),
    exclusion_item_status(provider_is_ict_intra_group_service_provider, IntraGroupValue, ict_intra_group_service_provider, IntraGroupItemStatus),
    criteria_figure_keys(Keys),
    maplist(key_value(Profile), Keys, Values),
    criteria_components(Values, criteria_components(_, _, SingleStateStatus, figure_statuses(ImpactStatus, _, _, TwoOneStatus, _, _, TwoTwoStatus, SubstitutabilityStatus, _))),
    Keys = [SolelyKey, ActiveOnlyKey, ImpactKey, GlobalKey, OtherInstitutionKey, InfrastructureKey, OtherEntityKey, SubstitutabilityKey],
    Values = [SolelyValue, ActiveOnlyValue, ImpactValue, GlobalValue, OtherInstitutionValue, InfrastructureValue, OtherEntityValue, SubstitutabilityValue],
    absent_keys([SolelyKey, ActiveOnlyKey], [SolelyValue, ActiveOnlyValue], SingleStateAbsent),
    excluded_part_item_status(SingleStateStatus, single_member_state_provider, SingleStateAbsent, SingleStateItemStatus),
    absent_keys([ImpactKey], [ImpactValue], ImpactAbsent),
    part_item_status(ImpactStatus, no_category_meets_both_shares, ImpactAbsent, ImpactItemStatus),
    absent_keys([GlobalKey, OtherInstitutionKey], [GlobalValue, OtherInstitutionValue], TwoOneAbsent),
    part_item_status(TwoOneStatus, sub_criterion_2_1_not_fulfilled, TwoOneAbsent, TwoOneItemStatus),
    absent_keys([InfrastructureKey, OtherEntityKey], [InfrastructureValue, OtherEntityValue], TwoTwoAbsent),
    part_item_status(TwoTwoStatus, sub_criterion_2_2_not_fulfilled, TwoTwoAbsent, TwoTwoItemStatus),
    absent_keys([SubstitutabilityKey], [SubstitutabilityValue], SubstitutabilityAbsent),
    part_item_status(SubstitutabilityStatus, no_category_meets_share_4_1_or_4_2, SubstitutabilityAbsent, SubstitutabilityItemStatus).

type_item_status(absent, unknown([dora_entity_type])).
type_item_status(present(EntityType), ItemStatus) :-
    entity_type_class(EntityType, TypeClass),
    class_item_status(TypeClass, ItemStatus).

class_item_status(ict_third_party_service_provider, met).
class_item_status(financial_entity, unmet(financial_entity)).
class_item_status(not_an_ict_third_party_service_provider, unmet(not_an_ict_third_party_service_provider)).

exclusion_item_status(Key, Value, Reason, ItemStatus) :-
    crisp_status(Value, Status),
    absent_keys([Key], [Value], AbsentKeys),
    excluded_part_item_status(Status, Reason, AbsentKeys, ItemStatus).

excluded_part_item_status(holds, Reason, _, unmet(Reason)).
excluded_part_item_status(fails, _, _, met).
excluded_part_item_status(open, _, AbsentKeys, unknown(AbsentKeys)).

part_item_status(holds, _, _, met).
part_item_status(fails, Reason, _, unmet(Reason)).
part_item_status(open, _, AbsentKeys, unknown(AbsentKeys)).

absent_keys([], [], []).
absent_keys([Key|Keys], [absent|Values], [Key|AbsentKeys]) :-
    absent_keys(Keys, Values, AbsentKeys).
absent_keys([_|Keys], [present(_)|Values], AbsentKeys) :-
    absent_keys(Keys, Values, AbsentKeys).

fulfilling_profile([attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false), attribute(provider_provides_ict_services_solely_in_one_member_state, false), attribute(systemic_impact_figures, [category_share_figures(credit_institution, 2, 20, 3000, 30000)]), attribute(g_sii_served_count, 1), attribute(o_sii_scores_of_o_siis_served, []), attribute(systemic_infrastructure_entities_served_count, 1), attribute(systemic_other_entities_served_count, 0), attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 2, 0, 20)])]).

failing_systemic_importance_profile([attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false), attribute(provider_provides_ict_services_solely_in_one_member_state, false), attribute(systemic_impact_figures, [category_share_figures(credit_institution, 2, 20, 3000, 30000)]), attribute(g_sii_served_count, 0), attribute(o_sii_scores_of_o_siis_served, [3000]), attribute(systemic_infrastructure_entities_served_count, 1), attribute(systemic_other_entities_served_count, 0), attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 2, 0, 20)])]).

test(a_credit_institution_is_excluded_as_a_financial_entity) :-
    findall(Result, ctpp_designation_criteria_status([attribute(dora_entity_type, credit_institution)], Result, _), Results),
    Results == [designation_not_applicable(financial_entity)].
test(an_absent_type_is_asked_first) :-
    ctpp_designation_criteria_status([], Result, Citations),
    Result == indeterminate([dora_entity_type]),
    Citations == [].
test(an_undertaking_of_no_listed_type_is_not_a_provider) :-
    ctpp_designation_criteria_status([attribute(dora_entity_type, none_of_the_listed_types)], Result, _),
    Result == not_an_ict_third_party_service_provider.
test(a_provider_meeting_every_step_1_sub_criterion) :-
    fulfilling_profile(Profile),
    findall(Result, ctpp_designation_criteria_status(Profile, Result, _), Results),
    Results == [step_1_sub_criteria_fulfilled].
test(a_score_of_exactly_3000_does_not_fulfil_sub_criterion_2_1) :-
    failing_systemic_importance_profile(Profile),
    ctpp_designation_criteria_status(Profile, Result, _),
    Result == step_1_sub_criteria_not_fulfilled.
test(the_first_fact_of_point_iv_is_asked_first) :-
    ctpp_designation_criteria_status([attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false)], Result, _),
    Result == indeterminate([provider_provides_ict_services_solely_in_one_member_state]).
test(an_empty_impact_list_settles_not_fulfilled) :-
    ctpp_designation_criteria_status([attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false), attribute(provider_provides_ict_services_solely_in_one_member_state, false), attribute(systemic_impact_figures, [])], Result, _),
    Result == step_1_sub_criteria_not_fulfilled.
test(the_global_institution_count_is_named_when_it_decides_alone) :-
    ctpp_designation_criteria_status([attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false), attribute(provider_provides_ict_services_solely_in_one_member_state, false), attribute(systemic_impact_figures, [category_share_figures(credit_institution, 2, 20, 3000, 30000)]), attribute(systemic_infrastructure_entities_served_count, 1), attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 2, 0, 20)])], Result, _),
    Result == indeterminate([g_sii_served_count]).
test(a_main_atom_and_its_synonym_are_pooled) :-
    ctpp_step_1_indicators([attribute(systemic_impact_figures, [category_share_figures(payment_institution, 1, 15, 100, 1500), category_share_figures(exempted_payment_institution, 1, 5, 100, 500)]), attribute(g_sii_served_count, 0), attribute(o_sii_scores_of_o_siis_served, []), attribute(systemic_infrastructure_entities_served_count, 0), attribute(systemic_other_entities_served_count, 0), attribute(substitutability_figures, [])], Result, _),
    Result == step_1_indicators([sub_criteria_1_1_and_1_2([payment_institution])]).
test(equal_largest_sums_are_tied) :-
    ctpp_lead_overseer([attribute(total_assets_of_users_within_eba_responsibility, 10), attribute(total_assets_of_users_within_eiopa_responsibility, 10), attribute(total_assets_of_users_within_esma_responsibility, 5)], Result, Citations),
    Result == lead_overseer_tied([eba, eiopa]),
    Citations == [cite(eu_reg_2022_2554_art_31_1_b)].
test(a_strictly_largest_sum_appoints_its_authority) :-
    ctpp_lead_overseer([attribute(total_assets_of_users_within_eba_responsibility, 10), attribute(total_assets_of_users_within_eiopa_responsibility, 3), attribute(total_assets_of_users_within_esma_responsibility, 11)], Result, _),
    Result == lead_overseer(esma).
test(a_designated_third_country_provider_has_two_duties) :-
    ctpp_designated_provider_duties([attribute(provider_designated_as_critical, true), attribute(provider_is_part_of_a_group, false), attribute(provider_established_in_third_country, true)], Result, _),
    Result == required([notify_financial_entities_of_designation, notify_lead_overseer_of_subsidiary_management_changes]).
test(a_float_count_is_a_wrong_type) :-
    FloatCount is float(1),
    ctpp_designation_criteria_status([attribute(g_sii_served_count, FloatCount)], Result, Citations),
    Result == input_problems([wrong_type(g_sii_served_count)]),
    Citations == [].

test(a_score_of_exactly_3000_is_not_fulfilled, fail) :-
    failing_systemic_importance_profile(Profile),
    ctpp_designation_criteria_status(Profile, step_1_sub_criteria_fulfilled, _).
