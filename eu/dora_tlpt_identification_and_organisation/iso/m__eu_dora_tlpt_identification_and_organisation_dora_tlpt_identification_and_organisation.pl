% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [tlpt_identification_status/3, tlpt_organisation_duties_required/3, tlpt_organisation_duties_complete/3, tlpt_organisation_duties_outstanding/3, tlpt_provider_selection_status/3, tlpt_authority_reference/3, decide_dora_tlpt_identification_and_organisation/2, dora_tlpt_identification_and_organisation_status/2, dora_tlpt_identification_and_organisation_checklist/2, dora_tlpt_identification_and_organisation_decision_resolvable/1, dora_tlpt_identification_and_organisation_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_citations, [implements/1]).

dora_tlpt_identification_and_organisation_status_values([shall_be_required_to_perform_tlpt, tlpt_not_justified_on_assessment, individual_requirement_not_relevant, individual_requirement_awaits_decision, left_to_assessment_under_article_2_1]).

reading(Profile, KeyAtom, Reading) :-
    findall(Value, profile_get(Profile, KeyAtom, Value), Values),
    values_reading(Values, Reading).

values_reading([], absent).
values_reading([Value], present(Value)).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

truth_not(true, false).
truth_not(false, true).

nonempty_t([], false).
nonempty_t([_|_], true).

differ_t(true, true, false).
differ_t(false, false, false).
differ_t(true, false, true).
differ_t(false, true, true).

assigned(Assignment, KeyAtom, Value) :-
    member(KeyAtom - Value, Assignment).

replace_value([Current - _|Remainder], KeyAtom, NewValue, [Current - NewValue|Remainder]) :-
    Current == KeyAtom.
replace_value([Current - Value|Remainder], KeyAtom, NewValue, [Current - Value|Replaced]) :-
    Current \== KeyAtom,
    replace_value(Remainder, KeyAtom, NewValue, Replaced).

assignment([], _, []).
assignment([slot(KeyAtom, Values, _)|Slots], Fixes, [KeyAtom - Value|Remainder]) :-
    findall(Fixed, member(KeyAtom - Fixed, Fixes), FixedValues),
    slot_choice(FixedValues, Values, Value),
    assignment(Slots, Fixes, Remainder).

slot_choice([], Values, Value) :-
    member(Value, Values).
slot_choice([Fixed], _, Fixed).

slot_values(Domains, KeyAtom, Values) :-
    member(slot(KeyAtom, Values, _), Domains).

relied_pairs(_, [], []).
relied_pairs(Profile, [KeyAtom|KeyAtoms], Pairs) :-
    reading(Profile, KeyAtom, Reading),
    relied_pairs(Profile, KeyAtoms, LaterPairs),
    add_pair(Reading, KeyAtom, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(present(Value), KeyAtom, LaterPairs, [KeyAtom - Value|LaterPairs]).

choose_first_choice(key(KeyAtom), _, KeyAtom).
choose_first_choice(none, [KeyAtom|_], KeyAtom).

choose_first([KeyAtom|_], _, KeyAtom).
choose_first([], [KeyAtom|_], KeyAtom).

first_referral([KeyAtom - Referral|_], KeyAtom, Referral).

type_point(credit_institution, point_a, cite(eu_reg_2025_1190_art_2_2_a)).
type_point(payment_institution, point_b, cite(eu_reg_2025_1190_art_2_2_b)).
type_point(electronic_money_institution, point_c, cite(eu_reg_2025_1190_art_2_2_c)).
type_point(central_securities_depository, point_d, cite(eu_reg_2025_1190_art_2_2_d)).
type_point(central_counterparty, point_e, cite(eu_reg_2025_1190_art_2_2_e)).
type_point(trading_venue, point_f, cite(eu_reg_2025_1190_art_2_2_f)).
type_point(insurance_undertaking, point_g, cite(eu_reg_2025_1190_art_2_2_g)).
type_point(reinsurance_undertaking, point_g, cite(eu_reg_2025_1190_art_2_2_g)).

point_keys(credit_institution, [credit_institution_is_or_is_part_of_g_sii_or_o_sii]).
point_keys(payment_institution, [payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year]).
point_keys(electronic_money_institution, [payment_transactions_total_value_eur_first_preceding_calendar_year, payment_transactions_total_value_eur_second_preceding_calendar_year, outstanding_electronic_money_eur_first_preceding_calendar_year, outstanding_electronic_money_eur_second_preceding_calendar_year]).
point_keys(central_securities_depository, []).
point_keys(central_counterparty, []).
point_keys(trading_venue, [trading_venue_has_electronic_trading_system, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years]).
point_keys(insurance_undertaking, [insurance_undertaking_activities, gross_written_premium_eur, technical_provisions_eur, total_assets_eur, member_state_insurance_sector_total_assets_eur]).
point_keys(reinsurance_undertaking, [gross_written_premium_eur, technical_provisions_eur, total_assets_eur, member_state_insurance_sector_total_assets_eur]).

statutory_limit(payment_transactions, LimitEur, cite(eu_reg_2025_1190_art_2_2_b)) :-
    LimitEur #= 150000000000.
statutory_limit(outstanding_electronic_money, LimitEur, cite(eu_reg_2025_1190_art_2_2_c)) :-
    LimitEur #= 40000000000.
statutory_limit(subset_gross_written_premium, LimitEur, cite(eu_reg_2025_1190_art_2_2_g)) :-
    LimitEur #= 1500000000.
statutory_limit(subset_technical_provisions, LimitEur, cite(eu_reg_2025_1190_art_2_2_g)) :-
    LimitEur #= 10000000000.
statutory_limit(second_list_gross_written_premium, LimitEur, cite(eu_reg_2025_1190_art_2_2_g)) :-
    LimitEur #= 3000000000.
statutory_limit(second_list_technical_provisions, LimitEur, cite(eu_reg_2025_1190_art_2_2_g)) :-
    LimitEur #= 30000000000.

exceeds_limit_t(LimitName, Value, Truth) :-
    statutory_limit(LimitName, LimitEur, _),
    exceeds_t(Value, LimitEur, Truth).

exceeds_t(Value, LimitEur, true) :-
    implements(eu_reg_2025_1190_art_2_2),
    Value #> LimitEur.
exceeds_t(Value, LimitEur, false) :-
    implements(eu_reg_2025_1190_art_2_2),
    Value #=< LimitEur.

above_limit(LimitName, AboveEur) :-
    statutory_limit(LimitName, LimitEur, _),
    AboveEur #= LimitEur + 1.

subset_asset_share_t(TotalAssets, SectorAssets, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    TotalAssets * 1000 #> SectorAssets * 35.
subset_asset_share_t(TotalAssets, SectorAssets, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    TotalAssets * 1000 #=< SectorAssets * 35.

second_list_asset_share_t(TotalAssets, SectorAssets, true) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    TotalAssets * 10 #> SectorAssets * 1.
second_list_asset_share_t(TotalAssets, SectorAssets, false) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    TotalAssets * 10 #=< SectorAssets * 1.

activities_share_t(non_life_only, _, _, true) :-
    implements(eu_reg_2025_1190_art_2_2_g).
activities_share_t(life_only, TotalAssets, SectorAssets, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    subset_asset_share_t(TotalAssets, SectorAssets, Truth).
activities_share_t(life_and_non_life, TotalAssets, SectorAssets, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    subset_asset_share_t(TotalAssets, SectorAssets, Truth).

subset_figures_t(Premium, Provisions, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    exceeds_limit_t(subset_gross_written_premium, Premium, PremiumOver),
    exceeds_limit_t(subset_technical_provisions, Provisions, ProvisionsOver),
    truth_and(PremiumOver, ProvisionsOver, Truth).

second_list_t(Premium, Provisions, TotalAssets, SectorAssets, Truth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    exceeds_limit_t(second_list_gross_written_premium, Premium, PremiumOver),
    exceeds_limit_t(second_list_technical_provisions, Provisions, ProvisionsOver),
    second_list_asset_share_t(TotalAssets, SectorAssets, ShareOver),
    truth_or(PremiumOver, ProvisionsOver, FiguresOver),
    truth_or(FiguresOver, ShareOver, Truth).

point_met_t(credit_institution, Assignment, MetTruth) :-
    implements(eu_reg_2025_1190_art_2_2_a),
    assigned(Assignment, credit_institution_is_or_is_part_of_g_sii_or_o_sii, MetTruth).
point_met_t(payment_institution, Assignment, MetTruth) :-
    implements(eu_reg_2025_1190_art_2_2_b),
    assigned(Assignment, payment_transactions_total_value_eur_first_preceding_calendar_year, FirstPayment),
    assigned(Assignment, payment_transactions_total_value_eur_second_preceding_calendar_year, SecondPayment),
    exceeds_limit_t(payment_transactions, FirstPayment, FirstOver),
    exceeds_limit_t(payment_transactions, SecondPayment, SecondOver),
    truth_and(FirstOver, SecondOver, MetTruth).
point_met_t(electronic_money_institution, Assignment, MetTruth) :-
    implements(eu_reg_2025_1190_art_2_2_c),
    assigned(Assignment, payment_transactions_total_value_eur_first_preceding_calendar_year, FirstPayment),
    assigned(Assignment, payment_transactions_total_value_eur_second_preceding_calendar_year, SecondPayment),
    assigned(Assignment, outstanding_electronic_money_eur_first_preceding_calendar_year, FirstMoney),
    assigned(Assignment, outstanding_electronic_money_eur_second_preceding_calendar_year, SecondMoney),
    exceeds_limit_t(payment_transactions, FirstPayment, FirstPaymentOver),
    exceeds_limit_t(outstanding_electronic_money, FirstMoney, FirstMoneyOver),
    exceeds_limit_t(payment_transactions, SecondPayment, SecondPaymentOver),
    exceeds_limit_t(outstanding_electronic_money, SecondMoney, SecondMoneyOver),
    truth_or(FirstPaymentOver, FirstMoneyOver, FirstYearMet),
    truth_or(SecondPaymentOver, SecondMoneyOver, SecondYearMet),
    truth_and(FirstYearMet, SecondYearMet, MetTruth).
point_met_t(central_securities_depository, _, true) :-
    implements(eu_reg_2025_1190_art_2_2_d).
point_met_t(central_counterparty, _, true) :-
    implements(eu_reg_2025_1190_art_2_2_e).
point_met_t(trading_venue, Assignment, MetTruth) :-
    implements(eu_reg_2025_1190_art_2_2_f),
    assigned(Assignment, trading_venue_has_electronic_trading_system, Electronic),
    assigned(Assignment, trading_venue_has_highest_national_turnover_share_in_both_preceding_years, National),
    assigned(Assignment, trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, Union),
    truth_or(National, Union, ShareMet),
    truth_and(Electronic, ShareMet, MetTruth).
point_met_t(insurance_undertaking, Assignment, MetTruth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    assigned(Assignment, insurance_undertaking_activities, Activities),
    assigned(Assignment, gross_written_premium_eur, Premium),
    assigned(Assignment, technical_provisions_eur, Provisions),
    assigned(Assignment, total_assets_eur, TotalAssets),
    assigned(Assignment, member_state_insurance_sector_total_assets_eur, SectorAssets),
    subset_figures_t(Premium, Provisions, FiguresMet),
    activities_share_t(Activities, TotalAssets, SectorAssets, ActivitiesMet),
    truth_and(FiguresMet, ActivitiesMet, InSubset),
    second_list_t(Premium, Provisions, TotalAssets, SectorAssets, OnSecondList),
    truth_and(InSubset, OnSecondList, MetTruth).
point_met_t(reinsurance_undertaking, Assignment, MetTruth) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    assigned(Assignment, gross_written_premium_eur, Premium),
    assigned(Assignment, technical_provisions_eur, Provisions),
    assigned(Assignment, total_assets_eur, TotalAssets),
    assigned(Assignment, member_state_insurance_sector_total_assets_eur, SectorAssets),
    subset_figures_t(Premium, Provisions, InSubset),
    second_list_t(Premium, Provisions, TotalAssets, SectorAssets, OnSecondList),
    truth_and(InSubset, OnSecondList, MetTruth).

absent_values(credit_institution_is_or_is_part_of_g_sii_or_o_sii, _, _, [true, false]).
absent_values(trading_venue_has_electronic_trading_system, _, _, [true, false]).
absent_values(trading_venue_has_highest_national_turnover_share_in_both_preceding_years, _, _, [true, false]).
absent_values(trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years, _, _, [true, false]).
absent_values(insurance_undertaking_activities, _, _, [life_only, life_and_non_life, non_life_only]).
absent_values(payment_transactions_total_value_eur_first_preceding_calendar_year, _, _, [0, AboveEur]) :-
    above_limit(payment_transactions, AboveEur).
absent_values(payment_transactions_total_value_eur_second_preceding_calendar_year, _, _, [0, AboveEur]) :-
    above_limit(payment_transactions, AboveEur).
absent_values(outstanding_electronic_money_eur_first_preceding_calendar_year, _, _, [0, AboveEur]) :-
    above_limit(outstanding_electronic_money, AboveEur).
absent_values(outstanding_electronic_money_eur_second_preceding_calendar_year, _, _, [0, AboveEur]) :-
    above_limit(outstanding_electronic_money, AboveEur).
absent_values(gross_written_premium_eur, _, _, [0, SubsetAbove, SecondAbove]) :-
    above_limit(subset_gross_written_premium, SubsetAbove),
    above_limit(second_list_gross_written_premium, SecondAbove).
absent_values(technical_provisions_eur, _, _, [0, SubsetAbove, SecondAbove]) :-
    above_limit(subset_technical_provisions, SubsetAbove),
    above_limit(second_list_technical_provisions, SecondAbove).
absent_values(total_assets_eur, _, absent, [0, 1, 3, 1000]).
absent_values(total_assets_eur, _, present(SectorAssets), Values) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    OnlySubsetShare #= SectorAssets * 35 // 1000 + 1,
    BothShares #= SectorAssets * 1 // 10 + 1,
    sort([0, OnlySubsetShare, BothShares], Values).
absent_values(member_state_insurance_sector_total_assets_eur, absent, _, [0, 20, 40]).
absent_values(member_state_insurance_sector_total_assets_eur, present(TotalAssets), _, Values) :-
    implements(eu_reg_2025_1190_art_2_2_g),
    OnlySubsetShare #= TotalAssets * 10 // 1,
    NeitherShare #= TotalAssets * 1000 // 35 + 1,
    sort([0, OnlySubsetShare, NeitherShare], Values).

point_domains(EntityType, Profile, Domains) :-
    point_keys(EntityType, KeyAtoms),
    reading(Profile, total_assets_eur, TotalReading),
    reading(Profile, member_state_insurance_sector_total_assets_eur, SectorReading),
    keys_slots(KeyAtoms, Profile, TotalReading, SectorReading, Domains).

keys_slots([], _, _, _, []).
keys_slots([KeyAtom|KeyAtoms], Profile, TotalReading, SectorReading, [SlotTerm|SlotTerms]) :-
    reading(Profile, KeyAtom, Reading),
    reading_slot(Reading, KeyAtom, TotalReading, SectorReading, SlotTerm),
    keys_slots(KeyAtoms, Profile, TotalReading, SectorReading, SlotTerms).

reading_slot(present(Value), KeyAtom, _, _, slot(KeyAtom, [Value], present)).
reading_slot(absent, KeyAtom, TotalReading, SectorReading, slot(KeyAtom, Values, absent)) :-
    absent_values(KeyAtom, TotalReading, SectorReading, RawValues),
    sort(RawValues, Values).

point_outcome(EntityType, Domains, Outcome) :-
    findall(MetTruth, (assignment(Domains, [], Assignment), point_met_t(EntityType, Assignment, MetTruth)), Outcomes),
    sort(Outcomes, Distinct),
    outcome_from(Distinct, EntityType, Domains, Outcome).

outcome_from([true], _, _, met).
outcome_from([false], _, _, not_met).
outcome_from([false, true], EntityType, Domains, unsettled(KeyAtom)) :-
    findall(Candidate, (member(slot(Candidate, _, absent), Domains), can_change_t(EntityType, Domains, Candidate, [], true)), Candidates),
    first_leading(Candidates, Candidates, EntityType, Domains, Choice),
    choose_first_choice(Choice, Candidates, KeyAtom).

can_change_t(EntityType, Domains, KeyAtom, Fixes, Truth) :-
    findall(Assignment, assignment(Domains, Fixes, Assignment), Assignments),
    slot_values(Domains, KeyAtom, Values),
    any_assignment_changes_t(Assignments, EntityType, KeyAtom, Values, Truth).

any_assignment_changes_t([], _, _, _, false).
any_assignment_changes_t([Assignment|Assignments], EntityType, KeyAtom, Values, Truth) :-
    point_met_t(EntityType, Assignment, MetTruth),
    any_value_changes_t(Values, EntityType, Assignment, KeyAtom, MetTruth, HereTruth),
    continue_assignment_changes(HereTruth, Assignments, EntityType, KeyAtom, Values, Truth).

continue_assignment_changes(true, _, _, _, _, true).
continue_assignment_changes(false, Assignments, EntityType, KeyAtom, Values, Truth) :-
    any_assignment_changes_t(Assignments, EntityType, KeyAtom, Values, Truth).

any_value_changes_t([], _, _, _, _, false).
any_value_changes_t([Value|Values], EntityType, Assignment, KeyAtom, MetTruth, Truth) :-
    replace_value(Assignment, KeyAtom, Value, Varied),
    point_met_t(EntityType, Varied, VariedTruth),
    differ_t(MetTruth, VariedTruth, HereTruth),
    continue_value_changes(HereTruth, Values, EntityType, Assignment, KeyAtom, MetTruth, Truth).

continue_value_changes(true, _, _, _, _, _, true).
continue_value_changes(false, Values, EntityType, Assignment, KeyAtom, MetTruth, Truth) :-
    any_value_changes_t(Values, EntityType, Assignment, KeyAtom, MetTruth, Truth).

behind_t(EntityType, Domains, KeyAtom, Other, Truth) :-
    slot_values(Domains, Other, OtherValues),
    some_value_quiet_t(OtherValues, EntityType, Domains, KeyAtom, Other, Quiet),
    behind_second_t(Quiet, EntityType, Domains, KeyAtom, Other, Truth).

behind_second_t(false, _, _, _, _, false).
behind_second_t(true, EntityType, Domains, KeyAtom, Other, Truth) :-
    slot_values(Domains, KeyAtom, KeyValues),
    every_value_lets_change_t(KeyValues, EntityType, Domains, KeyAtom, Other, Truth).

some_value_quiet_t([], _, _, _, _, false).
some_value_quiet_t([OtherValue|OtherValues], EntityType, Domains, KeyAtom, Other, Truth) :-
    can_change_t(EntityType, Domains, KeyAtom, [Other - OtherValue], Changes),
    truth_not(Changes, Quiet),
    continue_quiet(Quiet, OtherValues, EntityType, Domains, KeyAtom, Other, Truth).

continue_quiet(true, _, _, _, _, _, true).
continue_quiet(false, OtherValues, EntityType, Domains, KeyAtom, Other, Truth) :-
    some_value_quiet_t(OtherValues, EntityType, Domains, KeyAtom, Other, Truth).

every_value_lets_change_t([], _, _, _, _, true).
every_value_lets_change_t([KeyValue|KeyValues], EntityType, Domains, KeyAtom, Other, Truth) :-
    can_change_t(EntityType, Domains, Other, [KeyAtom - KeyValue], Changes),
    continue_every(Changes, KeyValues, EntityType, Domains, KeyAtom, Other, Truth).

continue_every(false, _, _, _, _, _, false).
continue_every(true, KeyValues, EntityType, Domains, KeyAtom, Other, Truth) :-
    every_value_lets_change_t(KeyValues, EntityType, Domains, KeyAtom, Other, Truth).

behind_some_t([], _, _, _, false).
behind_some_t([Other|Others], EntityType, Domains, KeyAtom, Truth) :-
    behind_other_t(Other, EntityType, Domains, KeyAtom, HereTruth),
    continue_behind(HereTruth, Others, EntityType, Domains, KeyAtom, Truth).

behind_other_t(Other, _, _, KeyAtom, false) :-
    Other == KeyAtom.
behind_other_t(Other, EntityType, Domains, KeyAtom, Truth) :-
    Other \== KeyAtom,
    behind_t(EntityType, Domains, KeyAtom, Other, Truth).

continue_behind(true, _, _, _, _, true).
continue_behind(false, Others, EntityType, Domains, KeyAtom, Truth) :-
    behind_some_t(Others, EntityType, Domains, KeyAtom, Truth).

first_leading([], _, _, _, none).
first_leading([KeyAtom|KeyAtoms], Candidates, EntityType, Domains, Choice) :-
    behind_some_t(Candidates, EntityType, Domains, KeyAtom, Behind),
    leading_choice(Behind, KeyAtom, KeyAtoms, Candidates, EntityType, Domains, Choice).

leading_choice(false, KeyAtom, _, _, _, _, key(KeyAtom)).
leading_choice(true, _, KeyAtoms, Candidates, EntityType, Domains, Choice) :-
    first_leading(KeyAtoms, Candidates, EntityType, Domains, Choice).

tlpt_identification_status(Profile, Result, Citations) :-
    dora_tlpt_identification_and_organisation_input_problems(Profile, Problems),
    identification_answer(Problems, Profile, Result, Citations).

identification_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
identification_answer([], Profile, Result, Citations) :-
    reading(Profile, dora_entity_type, TypeReading),
    identification_by_type(TypeReading, Profile, Result, Citations).

identification_by_type(absent, _, indeterminate([dora_entity_type]), []).
identification_by_type(present(EntityType), Profile, Result, Citations) :-
    findall(PointAtom - PointCitation, type_point(EntityType, PointAtom, PointCitation), PointRows),
    identification_by_point(PointRows, EntityType, Profile, Result, Citations).

identification_by_point([], _, _, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]) :-
    implements(eu_reg_2025_1190_art_2_1).
identification_by_point([PointAtom - PointCitation], EntityType, Profile, Result, Citations) :-
    implements(eu_reg_2025_1190_art_2_2),
    point_domains(EntityType, Profile, Domains),
    point_outcome(EntityType, Domains, Outcome),
    identification_by_outcome(Outcome, PointAtom, PointCitation, Profile, Result, Citations).

identification_by_outcome(not_met, _, _, _, left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]) :-
    implements(eu_reg_2025_1190_art_2_1).
identification_by_outcome(unsettled(KeyAtom), _, _, _, indeterminate([KeyAtom]), []).
identification_by_outcome(met, PointAtom, PointCitation, Profile, Result, Citations) :-
    implements(eu_reg_2025_1190_art_2_2),
    reading(Profile, tlpt_authority_assessment_indicates_tlpt_not_justified, AssessmentReading),
    reading(Profile, tlpt_authorities_decision_on_individual_requirement, DecisionReading),
    reading(Profile, several_group_entities_meet_article_2_2_criteria, SeveralReading),
    after_point(AssessmentReading, DecisionReading, SeveralReading, PointAtom, PointCitation, Result, Citations).

after_point(present(true), _, _, _, _, tlpt_not_justified_on_assessment, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]) :-
    implements(eu_reg_2025_1190_art_2_2).
after_point(absent, _, _, _, _, indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified]), []).
after_point(present(false), DecisionReading, SeveralReading, PointAtom, PointCitation, Result, Citations) :-
    group_route(DecisionReading, SeveralReading, PointAtom, PointCitation, Result, Citations).

group_route(present(individual_requirement_relevant), _, PointAtom, PointCitation, shall_be_required_to_perform_tlpt(PointAtom), [cite(eu_reg_2025_1190_art_2_2), PointCitation]) :-
    implements(eu_reg_2025_1190_art_2_3).
group_route(DecisionReading, present(false), PointAtom, PointCitation, shall_be_required_to_perform_tlpt(PointAtom), [cite(eu_reg_2025_1190_art_2_2), PointCitation]) :-
    implements(eu_reg_2025_1190_art_2_2),
    dif(DecisionReading, present(individual_requirement_relevant)).
group_route(DecisionReading, absent, _, _, indeterminate([several_group_entities_meet_article_2_2_criteria]), []) :-
    dif(DecisionReading, present(individual_requirement_relevant)).
group_route(absent, present(true), _, _, indeterminate([tlpt_authorities_decision_on_individual_requirement]), []).
group_route(present(individual_requirement_not_relevant), present(true), _, _, individual_requirement_not_relevant, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_3)]) :-
    implements(eu_reg_2025_1190_art_2_3).
group_route(present(not_yet_decided), present(true), _, _, individual_requirement_awaits_decision, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_3)]) :-
    implements(eu_reg_2025_1190_art_2_3).

duty_row(control_team_lead_appointment, control_team_lead_appointed, always, [cite(eu_reg_2025_1190_art_4_1)], cite(eu_reg_2025_1190_art_4_1)).
duty_row(need_to_know_access_limitation, measures_ensure_access_to_tlpt_information_limited_on_need_to_know_basis, always, [cite(eu_reg_2025_1190_art_4_2_a), cite(eu_reg_2025_1190_art_4_2)], cite(eu_reg_2025_1190_art_4_2_a)).
duty_row(consultation_of_test_managers_before_involving_blue_team, measures_ensure_control_team_consults_test_managers_before_involving_blue_team, always, [cite(eu_reg_2025_1190_art_4_2_b), cite(eu_reg_2025_1190_art_4_2)], cite(eu_reg_2025_1190_art_4_2_b)).
duty_row(detection_information_and_escalation_containment, measures_ensure_control_team_informed_of_detection_and_contains_escalation, always, [cite(eu_reg_2025_1190_art_4_2_c), cite(eu_reg_2025_1190_art_4_2)], cite(eu_reg_2025_1190_art_4_2_c)).
duty_row(secrecy_arrangements, measures_ensure_secrecy_arrangements_in_place, always, [cite(eu_reg_2025_1190_art_4_2_d), cite(eu_reg_2025_1190_art_4_2)], cite(eu_reg_2025_1190_art_4_2_d)).
duty_row(information_to_test_managers_on_request, measures_ensure_control_team_provides_information_to_test_managers_on_request, always, [cite(eu_reg_2025_1190_art_4_2_e), cite(eu_reg_2025_1190_art_4_2)], cite(eu_reg_2025_1190_art_4_2_e)).
duty_row(code_name_use, measures_ensure_tlpt_referred_to_by_code_name_where_possible, always, [cite(eu_reg_2025_1190_art_4_2_f), cite(eu_reg_2025_1190_art_4_2)], cite(eu_reg_2025_1190_art_4_2_f)).
duty_row(assessment_of_risks_of_testing_live_production_systems, risks_of_testing_live_production_systems_assessed, always, [cite(eu_reg_2025_1190_art_5_1)], cite(eu_reg_2025_1190_art_5_1)).
duty_row(review_of_potential_impacts_throughout_testing, potential_impacts_reviewed_throughout_testing, always, [cite(eu_reg_2025_1190_art_5_1)], cite(eu_reg_2025_1190_art_5_1)).
duty_row(risk_type_access_to_sensitive_information, risk_type_taken_into_account_access_to_sensitive_information, always, [cite(eu_reg_2025_1190_art_5_2_a), cite(eu_reg_2025_1190_art_5_2)], cite(eu_reg_2025_1190_art_5_2_a)).
duty_row(risk_type_non_compliance_resulting_in_lack_of_attestation, risk_type_taken_into_account_non_compliance_resulting_in_lack_of_attestation, always, [cite(eu_reg_2025_1190_art_5_2_b), cite(eu_reg_2025_1190_art_5_2)], cite(eu_reg_2025_1190_art_5_2_b)).
duty_row(risk_type_crisis_and_incident_escalation, risk_type_taken_into_account_crisis_and_incident_escalation, always, [cite(eu_reg_2025_1190_art_5_2_c), cite(eu_reg_2025_1190_art_5_2)], cite(eu_reg_2025_1190_art_5_2_c)).
duty_row(risk_type_active_red_team_phase, risk_type_taken_into_account_active_red_team_phase, always, [cite(eu_reg_2025_1190_art_5_2_d), cite(eu_reg_2025_1190_art_5_2)], cite(eu_reg_2025_1190_art_5_2_d)).
duty_row(risk_type_blue_team_activity, risk_type_taken_into_account_blue_team_activity, always, [cite(eu_reg_2025_1190_art_5_2_e), cite(eu_reg_2025_1190_art_5_2)], cite(eu_reg_2025_1190_art_5_2_e)).
duty_row(risk_type_incomplete_restoration_of_systems, risk_type_taken_into_account_incomplete_restoration_of_systems, always, [cite(eu_reg_2025_1190_art_5_2_f), cite(eu_reg_2025_1190_art_5_2)], cite(eu_reg_2025_1190_art_5_2_f)).
duty_row(own_risk_assessment, own_risk_assessment_conducted, pooled_or_joint, [cite(eu_reg_2025_1190_art_6_1)], cite(eu_reg_2025_1190_art_6_1)).
duty_row(own_risk_management_measures, own_risk_management_measures_established, pooled_or_joint, [cite(eu_reg_2025_1190_art_6_1)], cite(eu_reg_2025_1190_art_6_1)).
duty_row(assessment_of_risks_of_involving_multiple_financial_entities, risks_of_involving_multiple_financial_entities_assessed, designated_entity, [cite(eu_reg_2025_1190_art_6_2)], cite(eu_reg_2025_1190_art_6_2)).
duty_row(cooperation_with_control_team_of_designated_financial_entity, control_team_cooperates_with_control_team_of_designated_financial_entity, other_involved_entity, [cite(eu_reg_2025_1190_art_6_2)], cite(eu_reg_2025_1190_art_6_2)).
duty_row(management_of_tlpt_risks, measures_taken_to_manage_tlpt_risks, always, [cite(eu_reg_2025_1190_art_7_1)], cite(eu_reg_2025_1190_art_7_1)).
duty_row(restoration_procedures_by_testers_and_threat_intelligence_provider, restoration_procedures_by_testers_and_threat_intelligence_provider_ensured, always, [cite(eu_reg_2025_1190_art_7_1_g), cite(eu_reg_2025_1190_art_7_1)], cite(eu_reg_2025_1190_art_7_1_g)).
duty_row(additional_restoration_procedures_by_testers, additional_restoration_procedures_by_testers_ensured, always, [cite(eu_reg_2025_1190_art_7_1_h), cite(eu_reg_2025_1190_art_7_1)], cite(eu_reg_2025_1190_art_7_1_h)).
duty_row(prohibited_activities_not_performed, prohibited_activities_not_performed_ensured, always, [cite(eu_reg_2025_1190_art_7_1_i), cite(eu_reg_2025_1190_art_7_1)], cite(eu_reg_2025_1190_art_7_1_i)).
duty_row(record_of_provider_documentation, record_of_provider_documentation_kept, always, [cite(eu_reg_2025_1190_art_7_2)], cite(eu_reg_2025_1190_art_7_2)).
duty_row(following_each_step_of_articles_9_to_15, each_step_of_articles_9_to_15_followed, following_steps, [cite(eu_reg_2025_1190_art_8_1)], cite(eu_reg_2025_1190_art_8_1)).

fixed_duty_citations([cite(eu_reg_2025_1190_art_4_1), cite(eu_reg_2025_1190_art_4_2), cite(eu_reg_2025_1190_art_5_1), cite(eu_reg_2025_1190_art_5_2), cite(eu_reg_2025_1190_art_6_1), cite(eu_reg_2025_1190_art_6_2), cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2), cite(eu_reg_2025_1190_art_8_1)]).

trigger_keys([tlpt_form, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, lead_tlpt_authority_decided_otherwise_on_following_each_step]).

trigger_values(tlpt_form, [individual, pooled, joint]).
trigger_values(financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, [true, false]).
trigger_values(lead_tlpt_authority_decided_otherwise_on_following_each_step, [true, false]).

trigger_domains(Profile, Domains) :-
    trigger_keys(KeyAtoms),
    maplist(trigger_slot(Profile), KeyAtoms, Domains).

trigger_slot(Profile, KeyAtom, SlotTerm) :-
    reading(Profile, KeyAtom, Reading),
    trigger_reading_slot(Reading, KeyAtom, SlotTerm).

trigger_reading_slot(present(Value), KeyAtom, slot(KeyAtom, [Value], present)).
trigger_reading_slot(absent, KeyAtom, slot(KeyAtom, Values, absent)) :-
    trigger_values(KeyAtom, Values).

duty_states(Profile, States) :-
    implements(eu_reg_2025_1190_art_1_2),
    implements(eu_reg_2025_1190_art_1_3),
    implements(eu_reg_2025_1190_art_1_9),
    implements(eu_reg_2025_1190_art_1_15),
    findall(duty_state(DutyAtom, KeyAtom, Condition, Reading), (duty_row(DutyAtom, KeyAtom, Condition, _, _), reading(Profile, KeyAtom, Reading)), States).

form_shared_t(individual, false).
form_shared_t(pooled, true) :-
    implements(eu_reg_2025_1190_art_1_16).
form_shared_t(joint, true) :-
    implements(eu_reg_2025_1190_art_1_18).

applies_t(always, _, true) :-
    implements(eu_reg_2025_1190_art_1_1).
applies_t(pooled_or_joint, Completion, Truth) :-
    implements(eu_reg_2025_1190_art_6_1),
    assigned(Completion, tlpt_form, TlptForm),
    form_shared_t(TlptForm, Truth).
applies_t(designated_entity, Completion, Truth) :-
    implements(eu_reg_2025_1190_art_6_2),
    assigned(Completion, tlpt_form, TlptForm),
    form_shared_t(TlptForm, Shared),
    assigned(Completion, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, Designated),
    truth_and(Shared, Designated, Truth).
applies_t(other_involved_entity, Completion, Truth) :-
    implements(eu_reg_2025_1190_art_6_2),
    assigned(Completion, tlpt_form, TlptForm),
    form_shared_t(TlptForm, Shared),
    assigned(Completion, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, Designated),
    truth_not(Designated, NotDesignated),
    truth_and(Shared, NotDesignated, Truth).
applies_t(following_steps, Completion, Truth) :-
    implements(eu_reg_2025_1190_art_8_1),
    assigned(Completion, tlpt_form, TlptForm),
    form_shared_t(TlptForm, Shared),
    assigned(Completion, lead_tlpt_authority_decided_otherwise_on_following_each_step, Decided),
    truth_not(Decided, NotDecided),
    truth_and(Shared, NotDecided, Truth).

applying_duties(Completion, Duties, Citations) :-
    findall(DutyAtom - DutyCitations, (duty_row(DutyAtom, _, Condition, DutyCitations, _), applies_t(Condition, Completion, true)), DutyRows),
    pairs_keys_values(DutyRows, Duties, CitationLists),
    append(CitationLists, AllCitations),
    sort(AllCitations, Citations).

duty_query_keys(KeyAtoms) :-
    trigger_keys(TriggerKeys),
    findall(DutyKey, duty_row(_, DutyKey, _, _, _), DutyKeys),
    append(TriggerKeys, DutyKeys, KeyAtoms).

duty_pairs(Profile, Pairs) :-
    duty_query_keys(KeyAtoms),
    relied_pairs(Profile, KeyAtoms, Pairs).

tlpt_organisation_duties_required(Profile, Result, Citations) :-
    dora_tlpt_identification_and_organisation_input_problems(Profile, Problems),
    required_answer(Problems, Profile, Result, Citations).

required_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_answer([], Profile, Result, Citations) :-
    reading(Profile, tlpt_form, FormReading),
    reading(Profile, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt, DesignatedReading),
    reading(Profile, lead_tlpt_authority_decided_otherwise_on_following_each_step, DecidedReading),
    required_route(FormReading, DesignatedReading, DecidedReading, Result, Citations).

required_route(absent, _, _, indeterminate([tlpt_form]), []).
required_route(present(individual), _, _, required(Duties), Citations) :-
    implements(eu_reg_2025_1190_art_4_1),
    applying_duties([tlpt_form - individual, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt - false, lead_tlpt_authority_decided_otherwise_on_following_each_step - false], Duties, Citations).
required_route(present(TlptForm), absent, _, indeterminate([financial_entity_is_designated_entity_for_pooled_or_joint_tlpt]), []) :-
    form_shared_t(TlptForm, true).
required_route(present(TlptForm), present(_), absent, indeterminate([lead_tlpt_authority_decided_otherwise_on_following_each_step]), []) :-
    form_shared_t(TlptForm, true).
required_route(present(TlptForm), present(Designated), present(Decided), required(Duties), Citations) :-
    implements(eu_reg_2025_1190_art_6_1),
    form_shared_t(TlptForm, true),
    applying_duties([tlpt_form - TlptForm, financial_entity_is_designated_entity_for_pooled_or_joint_tlpt - Designated, lead_tlpt_authority_decided_otherwise_on_following_each_step - Decided], Duties, Citations).

reading_true_t(present(true), true).
reading_true_t(present(false), false).
reading_true_t(present(unsure), false).
reading_true_t(absent, false).

all_true_t([], true).
all_true_t([Reading|Readings], Truth) :-
    reading_true_t(Reading, HereTruth),
    all_true_rest(HereTruth, Readings, Truth).

all_true_rest(false, _, false).
all_true_rest(true, Readings, Truth) :-
    all_true_t(Readings, Truth).

completion_class(States, Completion, classified(Completion, Class)) :-
    findall(Reading, (member(duty_state(_, _, Condition, Reading), States), applies_t(Condition, Completion, true)), Readings),
    memberd_t(present(false), Readings, HasFalse),
    class_from(HasFalse, Readings, Class).

class_from(true, _, dead).
class_from(false, Readings, Class) :-
    all_true_t(Readings, AllTrue),
    clear_or_open(AllTrue, Class).

clear_or_open(true, clear).
clear_or_open(false, open).

class_set_kind([dead], all_dead).
class_set_kind([clear], all_clear).
class_set_kind([open], mixed).
class_set_kind([clear, dead], mixed).
class_set_kind([clear, open], mixed).
class_set_kind([dead, open], mixed).
class_set_kind([clear, dead, open], mixed).

duty_applies_in_one(First, Second, States) :-
    member(duty_state(_, _, Condition, Reading), States),
    reading_true_t(Reading, false),
    applies_t(Condition, First, FirstApplies),
    applies_t(Condition, Second, SecondApplies),
    FirstApplies \== SecondApplies.

applies_some_t(Condition, Completions, Truth) :-
    findall(Completion, (member(Completion, Completions), applies_t(Condition, Completion, true)), Witnesses),
    nonempty_t(Witnesses, Truth).

applies_live_t(Condition, Classified, Truth) :-
    findall(Completion, (member(classified(Completion, Class), Classified), Class \== dead, applies_t(Condition, Completion, true)), Witnesses),
    nonempty_t(Witnesses, Truth).

tlpt_organisation_duties_complete(Profile, Result, Citations) :-
    dora_tlpt_identification_and_organisation_input_problems(Profile, Problems),
    complete_answer(Problems, Profile, Result, Citations).

complete_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_answer([], Profile, Result, Citations) :-
    trigger_domains(Profile, Domains),
    findall(Completion, assignment(Domains, [], Completion), Completions),
    duty_states(Profile, States),
    maplist(completion_class(States), Completions, Classified),
    findall(Class, member(classified(_, Class), Classified), Classes),
    sort(Classes, DistinctClasses),
    class_set_kind(DistinctClasses, ClassKind),
    complete_route(ClassKind, Profile, Domains, States, Classified, Result, Citations).

complete_route(all_dead, _, _, _, _, incomplete, Citations) :-
    implements(eu_reg_2025_1190_art_4_1),
    fixed_duty_citations(Citations).
complete_route(all_clear, _, _, _, _, complete, Citations) :-
    implements(eu_reg_2025_1190_art_4_1),
    fixed_duty_citations(Citations).
complete_route(mixed, Profile, Domains, States, Classified, Result, Citations) :-
    findall(TriggerKey, (member(slot(TriggerKey, _, absent), Domains), trigger_changes_complete_t(TriggerKey, Domains, States, Classified, true)), TriggerChangers),
    findall(DutyKey, (member(duty_state(_, DutyKey, Condition, absent), States), applies_live_t(Condition, Classified, true)), DutyChangers),
    append(TriggerChangers, DutyChangers, Changers),
    findall(Changer, (member(Changer, Changers), decisive_key_t(Changer, Domains, States, Classified, true)), Decisive),
    complete_mixed_route(Changers, Decisive, Profile, States, Classified, Result, Citations).

trigger_changes_complete_t(TriggerKey, Domains, States, Classified, Truth) :-
    slot_values(Domains, TriggerKey, Values),
    findall(changed, (member(classified(First, FirstClass), Classified), member(Value, Values), assigned(First, TriggerKey, FirstValue), Value \== FirstValue, replace_value(First, TriggerKey, Value, Second), member(classified(Second, SecondClass), Classified), pair_differs_complete(FirstClass, SecondClass, First, Second, States)), Witnesses),
    nonempty_t(Witnesses, Truth).

pair_differs_complete(FirstClass, SecondClass, _, _, _) :-
    FirstClass \== SecondClass.
pair_differs_complete(open, open, First, Second, States) :-
    duty_applies_in_one(First, Second, States).

decisive_key_t(KeyAtom, Domains, States, Classified, Truth) :-
    findall(Condition, member(duty_state(_, KeyAtom, Condition, _), States), Conditions),
    decisive_by_kind(Conditions, KeyAtom, Domains, Classified, Truth).

decisive_by_kind([], KeyAtom, Domains, Classified, Truth) :-
    slot_values(Domains, KeyAtom, Values),
    findall(Value, (member(Value, Values), value_all_dead_t(KeyAtom, Value, Classified, true)), DeadValues),
    nonempty_t(DeadValues, Truth).
decisive_by_kind([Condition], _, _, Classified, Truth) :-
    findall(Completion, (member(classified(Completion, _), Classified), applies_t(Condition, Completion, false)), NotApplying),
    nonempty_t(NotApplying, SomeNotApplying),
    truth_not(SomeNotApplying, Truth).

value_all_dead_t(KeyAtom, Value, Classified, Truth) :-
    findall(Class, (member(classified(Completion, Class), Classified), assigned(Completion, KeyAtom, Value)), Classes),
    sort(Classes, Distinct),
    all_dead_set_t(Distinct, Truth).

all_dead_set_t(Distinct, true) :-
    Distinct == [dead].
all_dead_set_t(Distinct, false) :-
    Distinct \== [dead].

complete_mixed_route([Changer|Changers], Decisive, _, _, _, indeterminate([KeyAtom]), []) :-
    choose_first(Decisive, [Changer|Changers], KeyAtom).
complete_mixed_route([], _, Profile, States, Classified, needs_legal_review(open_textured(KeyAtom, Referral), [inputs_relied_on(Pairs)]), []) :-
    findall(UnsureKey - UnsureReferral, (member(duty_state(DutyAtom, UnsureKey, Condition, present(unsure)), States), applies_live_t(Condition, Classified, true), duty_row(DutyAtom, _, _, _, UnsureReferral)), Unsure),
    first_referral(Unsure, KeyAtom, Referral),
    duty_pairs(Profile, Pairs).

tlpt_organisation_duties_outstanding(Profile, Result, Citations) :-
    dora_tlpt_identification_and_organisation_input_problems(Profile, Problems),
    outstanding_answer(Problems, Profile, Result, Citations).

outstanding_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_answer([], Profile, Result, Citations) :-
    trigger_domains(Profile, Domains),
    findall(Completion, assignment(Domains, [], Completion), Completions),
    duty_states(Profile, States),
    findall(TriggerKey, (member(slot(TriggerKey, _, absent), Domains), trigger_changes_list_t(TriggerKey, Domains, States, Completions, true)), TriggerChangers),
    findall(DutyKey, (member(duty_state(_, DutyKey, Condition, absent), States), applies_some_t(Condition, Completions, true)), DutyChangers),
    append(TriggerChangers, DutyChangers, Changers),
    findall(UnsureKey - UnsureReferral, (member(duty_state(DutyAtom, UnsureKey, Condition, present(unsure)), States), applies_some_t(Condition, Completions, true), duty_row(DutyAtom, _, _, _, UnsureReferral)), Unsure),
    outstanding_route(Changers, Unsure, Profile, States, Completions, Result, Citations).

trigger_changes_list_t(TriggerKey, Domains, States, Completions, Truth) :-
    slot_values(Domains, TriggerKey, Values),
    findall(changed, (member(First, Completions), member(Value, Values), assigned(First, TriggerKey, FirstValue), Value \== FirstValue, replace_value(First, TriggerKey, Value, Second), duty_applies_in_one(First, Second, States)), Witnesses),
    nonempty_t(Witnesses, Truth).

outstanding_route([KeyAtom|_], _, _, _, _, indeterminate([KeyAtom]), []).
outstanding_route([], Unsure, Profile, _, _, needs_legal_review(open_textured(KeyAtom, Referral), [inputs_relied_on(Pairs)]), []) :-
    first_referral(Unsure, KeyAtom, Referral),
    duty_pairs(Profile, Pairs).
outstanding_route([], [], _, States, [Completion|_], Result, Citations) :-
    implements(eu_reg_2025_1190_art_4_1),
    findall(DutyAtom - DutyCitations, (member(duty_state(DutyAtom, _, Condition, present(false)), States), applies_t(Condition, Completion, true), duty_row(DutyAtom, _, _, DutyCitations, _)), DutyRows),
    outstanding_final(DutyRows, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    fixed_duty_citations(Citations).
outstanding_final([DutyRow|DutyRows], outstanding(Duties), Citations) :-
    pairs_keys_values([DutyRow|DutyRows], Duties, CitationLists),
    append(CitationLists, AllCitations),
    sort(AllCitations, Citations).

selection_row(selection_point_a_threat_intelligence_provider, always, [check(threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, judgement)], cite(eu_reg_2025_1190_art_7_1_a)).
selection_row(selection_point_a_external_testers, external_testers, [check(external_testers_provided_curriculum_vitae_and_appropriate_certifications, judgement)], cite(eu_reg_2025_1190_art_7_1_a)).
selection_row(selection_point_b_threat_intelligence_provider, always, [check(threat_intelligence_provider_covered_by_professional_indemnity_insurance, judgement)], cite(eu_reg_2025_1190_art_7_1_b)).
selection_row(selection_point_b_external_testers, external_testers, [check(external_testers_covered_by_professional_indemnity_insurance, judgement)], cite(eu_reg_2025_1190_art_7_1_b)).
selection_row(selection_point_c, always, [check(threat_intelligence_provider_references_number, at_least(3))], cite(eu_reg_2025_1190_art_7_1_c)).
selection_row(selection_point_d, external_testers, [check(external_testers_references_number, at_least(5))], cite(eu_reg_2025_1190_art_7_1_d)).
selection_row(selection_point_e_i, always, [check(threat_intelligence_manager_experience_years, at_least(5)), check(threat_intelligence_additional_members_with_at_least_two_years_experience_number, at_least(1))], cite(eu_reg_2025_1190_art_7_1_e)).
selection_row(selection_point_e_ii, always, [check(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, judgement)], cite(eu_reg_2025_1190_art_7_1_e)).
selection_row(selection_point_e_iii, always, [check(threat_intelligence_staff_combined_previous_assignments_number, at_least(3))], cite(eu_reg_2025_1190_art_7_1_e)).
selection_row(selection_point_e_iv, always, [check(threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, judgement)], cite(eu_reg_2025_1190_art_7_1_e)).
selection_row(selection_point_e_v, always, [check(threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, judgement)], cite(eu_reg_2025_1190_art_7_1_e)).
selection_row(selection_point_f_i, external_testers, [check(red_team_manager_experience_years, at_least(5)), check(red_team_additional_testers_with_at_least_two_years_experience_number, at_least(2))], cite(eu_reg_2025_1190_art_7_1_f)).
selection_row(selection_point_f_ii, external_testers, [check(red_team_displays_appropriate_knowledge_and_skills, judgement)], cite(eu_reg_2025_1190_art_7_1_f)).
selection_row(selection_point_f_iii, external_testers, [check(red_team_combined_previous_assignments_number, at_least(5))], cite(eu_reg_2025_1190_art_7_1_f)).
selection_row(selection_point_f_iv, external_testers, [check(red_team_not_employed_by_or_serving_threat_intelligence_provider_performing_blue_team_tasks, judgement)], cite(eu_reg_2025_1190_art_7_1_f)).
selection_row(selection_point_f_v, external_testers, [check(red_team_separated_from_threat_intelligence_staff_of_same_provider, judgement)], cite(eu_reg_2025_1190_art_7_1_f)).

check_status(Profile, check(KeyAtom, Test), key_status(KeyAtom, Status)) :-
    reading(Profile, KeyAtom, Reading),
    test_status(Test, Reading, Status).

test_status(_, absent, missing).
test_status(judgement, present(true), pass) :-
    implements(eu_reg_2025_1190_art_7_1).
test_status(judgement, present(false), fail) :-
    implements(eu_reg_2025_1190_art_7_1).
test_status(judgement, present(unsure), unsure).
test_status(at_least(Minimum), present(Count), pass) :-
    implements(eu_reg_2025_1190_art_7_1),
    Count #>= Minimum.
test_status(at_least(Minimum), present(Count), fail) :-
    implements(eu_reg_2025_1190_art_7_1),
    Count #< Minimum.

selection_records(Profile, Records) :-
    implements(eu_reg_2025_1190_art_1_4),
    implements(eu_reg_2025_1190_art_1_5),
    implements(eu_reg_2025_1190_art_1_10),
    implements(eu_reg_2025_1190_art_1_11),
    findall(record(Requirement, Applies, KeyStatuses, Status), (selection_row(Requirement, Applies, Checks, _), maplist(check_status(Profile), Checks, KeyStatuses), requirement_status(KeyStatuses, Status)), Records).

requirement_status(KeyStatuses, Status) :-
    findall(KeyStatus, member(key_status(_, KeyStatus), KeyStatuses), Statuses),
    memberd_t(fail, Statuses, HasFail),
    requirement_status_from(HasFail, Statuses, Status).

requirement_status_from(true, _, unmet).
requirement_status_from(false, Statuses, Status) :-
    sort(Statuses, Distinct),
    met_or_unknown(Distinct, Status).

met_or_unknown(Distinct, met) :-
    Distinct == [pass].
met_or_unknown(Distinct, unknown) :-
    Distinct \== [pass].

all_met_t(Statuses, Truth) :-
    sort(Statuses, Distinct),
    all_met_from(Distinct, Truth).

all_met_from(Distinct, true) :-
    Distinct == [met].
all_met_from(Distinct, false) :-
    Distinct \== [met].

always_records(Records, Applying) :-
    findall(record(Requirement, always, KeyStatuses, Status), member(record(Requirement, always, KeyStatuses, Status), Records), Applying).

selection_query_keys(KeyAtoms) :-
    findall(CheckKey, (selection_row(_, _, Checks, _), member(check(CheckKey, _), Checks)), CheckKeys),
    append([external_testers_used|CheckKeys], [exceptional_circumstances_for_contracting, appropriate_risk_mitigation_measures_adopted, risk_mitigation_measures_recorded], KeyAtoms).

selection_pairs(Profile, Pairs) :-
    selection_query_keys(KeyAtoms),
    relied_pairs(Profile, KeyAtoms, Pairs).

tlpt_provider_selection_status(Profile, Result, Citations) :-
    dora_tlpt_identification_and_organisation_input_problems(Profile, Problems),
    selection_answer(Problems, Profile, Result, Citations).

selection_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
selection_answer([], Profile, Result, Citations) :-
    reading(Profile, external_testers_used, ExternalReading),
    selection_records(Profile, Records),
    findall(Status, member(record(_, external_testers, _, Status), Records), ExternalStatuses),
    all_met_t(ExternalStatuses, ExternalAllMet),
    selection_first_step(ExternalReading, ExternalAllMet, Records, Profile, Result, Citations).

selection_first_step(absent, false, _, _, indeterminate([external_testers_used]), []) :-
    implements(eu_reg_2025_1190_art_7_1_f).
selection_first_step(absent, true, Records, Profile, Result, Citations) :-
    always_records(Records, Applying),
    selection_steps(Applying, Profile, Result, Citations).
selection_first_step(present(true), _, Records, Profile, Result, Citations) :-
    implements(eu_reg_2025_1190_art_7_1_f),
    selection_steps(Records, Profile, Result, Citations).
selection_first_step(present(false), _, Records, Profile, Result, Citations) :-
    implements(eu_reg_2025_1190_art_7_1_e),
    always_records(Records, Applying),
    selection_steps(Applying, Profile, Result, Citations).

selection_steps(Applying, Profile, Result, Citations) :-
    findall(KeyAtom, (member(record(_, _, KeyStatuses, Status), Applying), Status \== unmet, member(key_status(KeyAtom, missing), KeyStatuses)), Missing),
    selection_after_missing(Missing, Applying, Profile, Result, Citations).

selection_after_missing([KeyAtom|_], _, _, indeterminate([KeyAtom]), []).
selection_after_missing([], Applying, Profile, Result, Citations) :-
    findall(Status, member(record(_, _, _, Status), Applying), Statuses),
    all_met_t(Statuses, AllMet),
    selection_after_met(AllMet, Applying, Profile, Result, Citations).

selection_after_met(true, _, _, selection_requirements_met, [cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2)]) :-
    implements(eu_reg_2025_1190_art_7_1).
selection_after_met(false, Applying, Profile, Result, Citations) :-
    reading(Profile, exceptional_circumstances_for_contracting, Exceptional),
    reading(Profile, appropriate_risk_mitigation_measures_adopted, Appropriate),
    reading(Profile, risk_mitigation_measures_recorded, Recorded),
    ExceptionReadings = [exceptional_circumstances_for_contracting - Exceptional, appropriate_risk_mitigation_measures_adopted - Appropriate, risk_mitigation_measures_recorded - Recorded],
    memberd_t(present(false), [Exceptional, Appropriate, Recorded], AnyFalse),
    findall(AbsentKey, member(AbsentKey - absent, ExceptionReadings), AbsentExceptionKeys),
    findall(UnsureKey, member(UnsureKey - present(unsure), ExceptionReadings), UnsureExceptionKeys),
    findall(UnsureKey, (member(record(_, _, KeyStatuses, _), Applying), member(key_status(UnsureKey, unsure), KeyStatuses)), UnsureRequirementKeys),
    findall(Requirement, member(record(Requirement, _, _, unmet), Applying), Unmet),
    exception_steps(AnyFalse, AbsentExceptionKeys, UnsureRequirementKeys, UnsureExceptionKeys, Unmet, Profile, Result, Citations).

exception_steps(false, [KeyAtom|_], _, _, _, _, indeterminate([KeyAtom]), []) :-
    implements(eu_reg_2025_1190_art_7_2).
exception_steps(true, _, [KeyAtom|_], _, _, Profile, needs_legal_review(open_textured(KeyAtom, cite(eu_reg_2025_1190_art_7_1)), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2025_1190_art_7_1),
    selection_pairs(Profile, Pairs).
exception_steps(false, [], [KeyAtom|_], _, _, Profile, needs_legal_review(open_textured(KeyAtom, cite(eu_reg_2025_1190_art_7_1)), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2025_1190_art_7_1),
    selection_pairs(Profile, Pairs).
exception_steps(false, [], [], [KeyAtom|_], _, Profile, needs_legal_review(open_textured(KeyAtom, cite(eu_reg_2025_1190_art_7_2)), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2025_1190_art_7_2),
    selection_pairs(Profile, Pairs).
exception_steps(false, [], [], [], Unmet, _, contracting_permitted_by_exception(Unmet), [cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2)]) :-
    implements(eu_reg_2025_1190_art_7_2).
exception_steps(true, _, [], _, Unmet, _, selection_requirements_not_met(Unmet), [cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2)]) :-
    implements(eu_reg_2025_1190_art_7_1).

tlpt_authority_reference(Profile, Result, Citations) :-
    dora_tlpt_identification_and_organisation_input_problems(Profile, Problems),
    authority_answer(Problems, Profile, Result, Citations).

authority_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
authority_answer([], Profile, Result, Citations) :-
    implements(eu_reg_2025_1190_art_1_7),
    reading(Profile, tlpt_form, FormReading),
    reading(Profile, several_tlpt_authorities_involved, SeveralReading),
    authority_route(FormReading, SeveralReading, Result, Citations).

authority_route(_, present(false), tlpt_authority_of_the_financial_entity, [cite(eu_reg_2025_1190_art_8_2)]) :-
    implements(eu_reg_2025_1190_art_8_2).
authority_route(present(individual), SeveralReading, tlpt_authority_of_the_financial_entity, [cite(eu_reg_2025_1190_art_8_2)]) :-
    implements(eu_reg_2025_1190_art_8_2),
    dif(SeveralReading, present(false)).
authority_route(absent, SeveralReading, indeterminate([tlpt_form]), []) :-
    dif(SeveralReading, present(false)).
authority_route(present(TlptForm), absent, indeterminate([several_tlpt_authorities_involved]), []) :-
    form_shared_t(TlptForm, true).
authority_route(present(TlptForm), present(true), lead_tlpt_authority, [cite(eu_reg_2025_1190_art_8_2)]) :-
    implements(eu_reg_2025_1190_art_8_2),
    form_shared_t(TlptForm, true).

decide_dora_tlpt_identification_and_organisation(Profile, dora_tlpt_identification_and_organisation_verdict(Result, Citations)) :-
    tlpt_identification_status(Profile, Result, Citations).

dora_tlpt_identification_and_organisation_status(Profile, Status) :-
    decide_dora_tlpt_identification_and_organisation(Profile, dora_tlpt_identification_and_organisation_verdict(Status, _)).

dora_tlpt_identification_and_organisation_checklist(Profile, [item(tlpt_identification, IdentificationResult, IdentificationCitations), item(tlpt_organisation_duties, DutiesResult, DutiesCitations), item(tlpt_provider_selection, SelectionResult, SelectionCitations), item(tlpt_authority_reference, AuthorityResult, AuthorityCitations)]) :-
    tlpt_identification_status(Profile, IdentificationResult, IdentificationCitations),
    tlpt_organisation_duties_complete(Profile, DutiesResult, DutiesCitations),
    tlpt_provider_selection_status(Profile, SelectionResult, SelectionCitations),
    tlpt_authority_reference(Profile, AuthorityResult, AuthorityCitations).

dora_tlpt_identification_and_organisation_decision_resolvable(Profile) :-
    decide_dora_tlpt_identification_and_organisation(Profile, _).

test_duty_value(KeyAtom, OverrideKey, OverrideValue, OverrideValue) :-
    KeyAtom == OverrideKey.
test_duty_value(KeyAtom, OverrideKey, _, true) :-
    KeyAtom \== OverrideKey.

test_individual_profile(OverrideKey, OverrideValue, [attribute(tlpt_form, individual)|Attributes]) :-
    findall(attribute(KeyAtom, Value), (duty_row(_, KeyAtom, always, _, _), test_duty_value(KeyAtom, OverrideKey, OverrideValue, Value)), Attributes).

test(credit_institution_is_required) :-
    findall(Result - Citations, tlpt_identification_status([attribute(dora_entity_type, credit_institution), attribute(credit_institution_is_or_is_part_of_g_sii_or_o_sii, true), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, false)], Result, Citations), Answers),
    Answers == [shall_be_required_to_perform_tlpt(point_a) - [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_a)]].
test(absent_type_is_asked_first) :-
    tlpt_identification_status([], indeterminate([dora_entity_type]), []).
test(investment_firm_is_left_to_assessment) :-
    tlpt_identification_status([attribute(dora_entity_type, investment_firm)], left_to_assessment_under_article_2_1, [cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)]).
test(payment_institution_second_year_is_asked) :-
    tlpt_identification_status([attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 200000000000)], indeterminate([payment_transactions_total_value_eur_second_preceding_calendar_year]), []).
test(payment_institution_at_the_limit_is_not_on_the_list) :-
    tlpt_identification_status([attribute(dora_entity_type, payment_institution), attribute(payment_transactions_total_value_eur_first_preceding_calendar_year, 150000000000)], left_to_assessment_under_article_2_1, _).
test(life_insurer_meets_point_g) :-
    tlpt_identification_status([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, life_only), attribute(gross_written_premium_eur, 4000000000), attribute(technical_provisions_eur, 20000000000), attribute(total_assets_eur, 100), attribute(member_state_insurance_sector_total_assets_eur, 1000), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, false)], shall_be_required_to_perform_tlpt(point_g), _).
test(life_insurer_sector_total_is_asked) :-
    tlpt_identification_status([attribute(dora_entity_type, insurance_undertaking), attribute(insurance_undertaking_activities, life_only), attribute(gross_written_premium_eur, 2000000000), attribute(technical_provisions_eur, 20000000000), attribute(total_assets_eur, 100)], indeterminate([member_state_insurance_sector_total_assets_eur]), []).
test(small_reinsurer_is_left_to_assessment) :-
    tlpt_identification_status([attribute(dora_entity_type, reinsurance_undertaking), attribute(gross_written_premium_eur, 1000000000), attribute(technical_provisions_eur, 20000000000), attribute(total_assets_eur, 1), attribute(member_state_insurance_sector_total_assets_eur, 1)], left_to_assessment_under_article_2_1, _).
test(group_decision_not_relevant) :-
    tlpt_identification_status([attribute(dora_entity_type, central_counterparty), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, true), attribute(tlpt_authorities_decision_on_individual_requirement, individual_requirement_not_relevant)], individual_requirement_not_relevant, [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_3)]).
test(assessment_outcome_is_asked) :-
    tlpt_identification_status([attribute(dora_entity_type, central_securities_depository)], indeterminate([tlpt_authority_assessment_indicates_tlpt_not_justified]), []).
test(individual_test_has_twenty_duties) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, individual)], required(Duties), _),
    length(Duties, 20).
test(pooled_test_asks_for_designation) :-
    tlpt_organisation_duties_required([attribute(tlpt_form, pooled)], indeterminate([financial_entity_is_designated_entity_for_pooled_or_joint_tlpt]), []).
test(all_duties_performed_are_complete) :-
    test_individual_profile(none, true, Profile),
    findall(Result, tlpt_organisation_duties_complete(Profile, Result, _), Results),
    Results == [complete].
test(one_duty_not_performed_is_incomplete) :-
    test_individual_profile(control_team_lead_appointed, false, Profile),
    tlpt_organisation_duties_complete(Profile, incomplete, _).
test(one_duty_not_performed_is_outstanding) :-
    test_individual_profile(control_team_lead_appointed, false, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding([control_team_lead_appointment]), [cite(eu_reg_2025_1190_art_4_1)]).
test(unsure_duty_is_referred) :-
    test_individual_profile(control_team_lead_appointed, unsure, Profile),
    tlpt_organisation_duties_complete(Profile, needs_legal_review(open_textured(control_team_lead_appointed, cite(eu_reg_2025_1190_art_4_1)), [inputs_relied_on([tlpt_form - individual, control_team_lead_appointed - unsure|_])]), []).
test(threat_intelligence_only_selection_is_met) :-
    tlpt_provider_selection_status([attribute(external_testers_used, false), attribute(threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, true), attribute(threat_intelligence_provider_covered_by_professional_indemnity_insurance, true), attribute(threat_intelligence_provider_references_number, 3), attribute(threat_intelligence_manager_experience_years, 5), attribute(threat_intelligence_additional_members_with_at_least_two_years_experience_number, 1), attribute(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, true), attribute(threat_intelligence_staff_combined_previous_assignments_number, 3), attribute(threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, true), attribute(threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, true)], selection_requirements_met, [cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2)]).
test(too_few_references_without_exception_is_not_met) :-
    tlpt_provider_selection_status([attribute(external_testers_used, false), attribute(threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications, true), attribute(threat_intelligence_provider_covered_by_professional_indemnity_insurance, true), attribute(threat_intelligence_provider_references_number, 2), attribute(threat_intelligence_manager_experience_years, 5), attribute(threat_intelligence_additional_members_with_at_least_two_years_experience_number, 1), attribute(threat_intelligence_staff_displays_appropriate_knowledge_and_skills, true), attribute(threat_intelligence_staff_combined_previous_assignments_number, 3), attribute(threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services, true), attribute(threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff, true), attribute(exceptional_circumstances_for_contracting, false)], selection_requirements_not_met([selection_point_c]), _).
test(external_testers_use_is_asked) :-
    tlpt_provider_selection_status([], indeterminate([external_testers_used]), []).
test(single_authority_keeps_its_meaning) :-
    tlpt_authority_reference([attribute(several_tlpt_authorities_involved, false)], tlpt_authority_of_the_financial_entity, [cite(eu_reg_2025_1190_art_8_2)]).
test(pooled_with_several_authorities_means_the_lead) :-
    tlpt_authority_reference([attribute(tlpt_form, pooled), attribute(several_tlpt_authorities_involved, true)], lead_tlpt_authority, [cite(eu_reg_2025_1190_art_8_2)]).
test(unknown_key_is_an_input_problem) :-
    tlpt_authority_reference([attribute(financial_entity_is_microenterprise, true)], input_problems([unknown_key(financial_entity_is_microenterprise)]), []).

test(credit_institution_is_not_left_to_assessment, fail) :-
    tlpt_identification_status([attribute(dora_entity_type, credit_institution), attribute(credit_institution_is_or_is_part_of_g_sii_or_o_sii, true), attribute(tlpt_authority_assessment_indicates_tlpt_not_justified, false), attribute(several_group_entities_meet_article_2_2_criteria, false)], left_to_assessment_under_article_2_1, _).
