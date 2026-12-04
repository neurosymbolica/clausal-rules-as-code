% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [fine_starting_amount/3, fine_legal_maximum_check/3, fine_adjustment_factor/4, decide_gdpr_fine_calculation/2, gdpr_fine_calculation_status/2, gdpr_fine_calculation_checklist/2, gdpr_fine_calculation_decision_resolvable/1, gdpr_fine_calculation_status_values/1, separate_fine_for_each_infringement/0, single_infringement/0, gravest_of_several_infringements/0, lower_maximum_tier/0, higher_maximum_tier/0, fixed_amount/0, percentage_of_turnover/0, fixed_amount_for_non_undertaking/0, low_seriousness/0, medium_seriousness/0, high_seriousness/0, no_turnover_adjustment_above_500_million_euros/0, no_turnover_adjustment_stated_for_non_undertaking/0, may_be_mitigating/0, mitigating/0, may_be_aggravating/0, likely_aggravating_or_neutral/0, neutral/0, not_mitigating/0, may_be_aggravating_or_separate_infringement/0, no_effect_stated/0, circumstance_does_not_arise/0, requirement_met/0, further_adjustment_necessary/0, increase_may_be_considered/0, reduction_may_be_considered/0, no_reduction_for_inability_to_pay/0, starting_amount/3, legal_maximum/4, seriousness_range/3, turnover_adjustment_range/2, amount_within_legal_maximum/1, amount_exceeds_legal_maximum/1, indeterminate/1, needs_legal_review/2, open_textured/2, not_governed_here/1, inputs_relied_on/1, input_problems/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_citations, [implements/1]).

provision_point(article_8, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_11, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_25, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_26, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_27, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_28, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_29, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_30, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_31, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_32, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_33, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_34, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_35, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_36, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_37, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_38, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_39, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_42, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_43, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_a)).
provision_point(article_42, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_b)).
provision_point(article_43, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_b)).
provision_point(article_41_paragraph_4, lower_maximum_tier, cite(eu_reg_2016_679_art_83_4_c)).
provision_point(article_5, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_a)).
provision_point(article_6, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_a)).
provision_point(article_7, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_a)).
provision_point(article_9, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_a)).
provision_point(article_12, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_13, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_14, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_15, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_16, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_17, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_18, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_19, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_20, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_21, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_22, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_b)).
provision_point(article_44, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_c)).
provision_point(article_45, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_c)).
provision_point(article_46, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_c)).
provision_point(article_47, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_c)).
provision_point(article_48, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_c)).
provision_point(article_49, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_c)).
provision_point(member_state_law_adopted_under_chapter_ix, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_d)).
provision_point(non_compliance_with_supervisory_authority_order, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_e)).
provision_point(failure_to_provide_access_to_supervisory_authority, higher_maximum_tier, cite(eu_reg_2016_679_art_83_5_e)).

referral_citation(infringements_concern_same_or_linked_processing_operations, cite(eu_reg_2016_679_art_83_3)).
referral_citation(infringements_intentional_or_negligent, cite(eu_reg_2016_679_art_83_3)).
referral_citation(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)).
referral_citation(infringement_seriousness_level, cite(edpb_gl_04_2022_para_60)).
referral_citation(appropriate_measures_taken_to_mitigate_damage, cite(eu_reg_2016_679_art_83_2_c)).
referral_citation(controller_or_processor_went_above_and_beyond_its_obligations, cite(eu_reg_2016_679_art_83_2_d)).
referral_citation(relevant_previous_infringements_established, cite(eu_reg_2016_679_art_83_2_e)).
referral_citation(cooperation_limited_or_avoided_negative_consequences, cite(eu_reg_2016_679_art_83_2_f)).
referral_citation(infringement_notified_of_own_motion_before_authority_knew, cite(eu_reg_2016_679_art_83_2_h)).
referral_citation(notification_required_by_specific_notification_obligation, cite(eu_reg_2016_679_art_83_2_h)).
referral_citation(measures_previously_ordered_on_same_subject_matter, cite(eu_reg_2016_679_art_83_2_i)).
referral_citation(previously_ordered_measures_complied_with, cite(eu_reg_2016_679_art_83_2_i)).
referral_citation(reinforced_commitment_beyond_measures_ordered, cite(eu_reg_2016_679_art_83_2_i)).
referral_citation(adheres_to_approved_code_of_conduct_or_certification_mechanism, cite(eu_reg_2016_679_art_83_2_j)).
referral_citation(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, cite(eu_reg_2016_679_art_83_2_j)).
referral_citation(financial_benefit_gained_from_infringement, cite(eu_reg_2016_679_art_83_2_k)).
referral_citation(calculated_amount_is_effective, cite(eu_reg_2016_679_art_83_1)).
referral_citation(calculated_amount_is_proportionate, cite(eu_reg_2016_679_art_83_1)).
referral_citation(calculated_amount_is_dissuasive, cite(eu_reg_2016_679_art_83_1)).
referral_citation(inability_to_pay_criteria_met, cite(edpb_gl_04_2022_para_140)).

profile_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
profile_state(Profile, ProfileKey, present(Value)) :-
    profile_get(Profile, ProfileKey, Value).

present_pairs([], []).
present_pairs([_ - absent|Remaining], Pairs) :-
    present_pairs(Remaining, Pairs).
present_pairs([PairKey - present(Value)|Remaining], [PairKey - Value|Pairs]) :-
    present_pairs(Remaining, Pairs).

judgement_referral(ReferralKey, KeyStates, decided(needs_legal_review(open_textured(ReferralKey, Citation), [inputs_relied_on(Pairs)]), [])) :-
    referral_citation(ReferralKey, Citation),
    present_pairs(KeyStates, Pairs).

continue_after(decided(Result, Citations), _, _, decided(Result, Citations)).
continue_after(continue, NextStage, Context, Outcome) :-
    call(NextStage, Context, Outcome).

fine_starting_amount(Profile, Result, Citations) :-
    gdpr_fine_calculation_input_problems(Profile, Problems),
    maximum_query_answer(Problems, Profile, starting_amount_query, Result, Citations).

fine_legal_maximum_check(Profile, Result, Citations) :-
    gdpr_fine_calculation_input_problems(Profile, Problems),
    maximum_query_answer(Problems, Profile, legal_maximum_check_query, Result, Citations).

maximum_query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
maximum_query_answer([], Profile, Query, Result, Citations) :-
    maximum_stage(Profile, Query, decided(Result, Citations)).

query_last_key(starting_amount_query, infringement_seriousness_level).
query_last_key(legal_maximum_check_query, proposed_fine_amount_in_euro_cents).

maximum_stage(Profile, Query, Outcome) :-
    profile_state(Profile, infringed_provisions, ProvisionsState),
    provisions_stage(ProvisionsState, Profile, Query, Outcome).

provisions_stage(absent, _, _, decided(indeterminate([infringed_provisions]), [])).
provisions_stage(present(ProvisionList), Profile, Query, Outcome) :-
    sort(ProvisionList, Distinct),
    length(Distinct, DistinctCount),
    provision_multiplicity(DistinctCount, Multiplicity),
    query_last_key(Query, LastKey),
    profile_state(Profile, infringements_concern_same_or_linked_processing_operations, SameState),
    profile_state(Profile, infringements_intentional_or_negligent, FaultState),
    profile_state(Profile, infringer_is_undertaking, UndertakingState),
    profile_state(Profile, total_worldwide_annual_turnover_in_euros, TurnoverState),
    profile_state(Profile, LastKey, LastState),
    stage_separate(context(Query, ProvisionList, Distinct, Multiplicity, SameState, FaultState, UndertakingState, TurnoverState, LastKey, LastState), Outcome).

provision_multiplicity(DistinctCount, single) :-
    DistinctCount #= 1.
provision_multiplicity(DistinctCount, several) :-
    DistinctCount #>= 2.

stage_separate(Context, Outcome) :-
    Context = context(_, _, _, Multiplicity, SameState, FaultState, _, _, _, _),
    separate_step(Multiplicity, SameState, FaultState, StepOutcome),
    continue_after(StepOutcome, stage_article_83_3_missing, Context, Outcome).

separate_step(single, _, _, continue).
separate_step(several, SameState, FaultState, StepOutcome) :-
    implements(eu_reg_2016_679_art_83_3),
    false_state_t(SameState, SameIsFalse),
    false_state_t(FaultState, FaultIsFalse),
    truth_either(SameIsFalse, FaultIsFalse, EitherIsFalse),
    separate_outcome(EitherIsFalse, StepOutcome).

false_state_t(absent, false).
false_state_t(present(false), true).
false_state_t(present(true), false).
false_state_t(present(unsure), false).

truth_either(true, _, true).
truth_either(false, Truth, Truth).

separate_outcome(true, decided(separate_fine_for_each_infringement, [cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_45)])) :-
    implements(edpb_gl_04_2022_para_45).
separate_outcome(false, continue).

stage_article_83_3_missing(Context, Outcome) :-
    Context = context(_, _, _, Multiplicity, SameState, FaultState, _, _, _, _),
    article_83_3_missing_step(Multiplicity, SameState, FaultState, StepOutcome),
    continue_after(StepOutcome, stage_undertaking_missing, Context, Outcome).

article_83_3_missing_step(single, _, _, continue).
article_83_3_missing_step(several, absent, _, decided(indeterminate([infringements_concern_same_or_linked_processing_operations]), [])).
article_83_3_missing_step(several, present(_), absent, decided(indeterminate([infringements_intentional_or_negligent]), [])).
article_83_3_missing_step(several, present(_), present(_), continue).

stage_undertaking_missing(Context, Outcome) :-
    Context = context(_, _, _, _, _, _, UndertakingState, _, _, _),
    undertaking_missing_step(UndertakingState, StepOutcome),
    continue_after(StepOutcome, stage_turnover_missing, Context, Outcome).

undertaking_missing_step(absent, decided(indeterminate([infringer_is_undertaking]), [])).
undertaking_missing_step(present(_), continue).

stage_turnover_missing(Context, Outcome) :-
    Context = context(_, _, _, _, _, _, UndertakingState, TurnoverState, _, _),
    turnover_missing_step(UndertakingState, TurnoverState, StepOutcome),
    continue_after(StepOutcome, stage_last_missing, Context, Outcome).

turnover_missing_step(present(false), _, continue).
turnover_missing_step(present(true), absent, decided(indeterminate([total_worldwide_annual_turnover_in_euros]), [])).
turnover_missing_step(present(unsure), absent, decided(indeterminate([total_worldwide_annual_turnover_in_euros]), [])).
turnover_missing_step(present(true), present(_), continue).
turnover_missing_step(present(unsure), present(_), continue).

stage_last_missing(Context, Outcome) :-
    Context = context(_, _, _, _, _, _, _, _, LastKey, LastState),
    last_missing_step(LastKey, LastState, StepOutcome),
    continue_after(StepOutcome, stage_unlisted, Context, Outcome).

last_missing_step(LastKey, absent, decided(indeterminate([LastKey]), [])).
last_missing_step(_, present(_), continue).

stage_unlisted(Context, Outcome) :-
    Context = context(_, ProvisionList, Distinct, _, _, _, _, _, _, _),
    listed_provisions(ListedProvisions),
    all_listed_t(Distinct, ListedProvisions, AllListed),
    unlisted_step(AllListed, ProvisionList, StepOutcome),
    continue_after(StepOutcome, stage_unsure, Context, Outcome).

listed_provisions(ListedProvisions) :-
    implements(eu_reg_2016_679_art_83_4),
    findall(Provision, provision_point(Provision, _, _), Provisions),
    sort(Provisions, ListedProvisions).

all_listed_t([], _, true).
all_listed_t([Provision|Provisions], ListedProvisions, Truth) :-
    memberd_t(Provision, ListedProvisions, IsListed),
    remaining_listed_t(IsListed, Provisions, ListedProvisions, Truth).

remaining_listed_t(false, _, _, false).
remaining_listed_t(true, Provisions, ListedProvisions, Truth) :-
    all_listed_t(Provisions, ListedProvisions, Truth).

unlisted_step(true, _, continue).
unlisted_step(false, ProvisionList, decided(needs_legal_review(not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]), [inputs_relied_on([infringed_provisions - ProvisionList])]), [])) :-
    implements(eu_reg_2016_679_art_83_4).

stage_unsure(Context, Outcome) :-
    Context = context(Query, _, _, Multiplicity, SameState, FaultState, UndertakingState, _, _, LastState),
    query_level_states(Query, LastState, LevelStates),
    judgement_states(Multiplicity, SameState, FaultState, UndertakingState, LevelStates, KeyStates),
    first_unsure(KeyStates, Found),
    unsure_step(Found, KeyStates, StepOutcome),
    continue_after(StepOutcome, stage_final, Context, Outcome).

query_level_states(starting_amount_query, LevelState, [infringement_seriousness_level - LevelState]).
query_level_states(legal_maximum_check_query, _, []).

judgement_states(single, _, _, UndertakingState, LevelStates, [infringer_is_undertaking - UndertakingState|LevelStates]).
judgement_states(several, SameState, FaultState, UndertakingState, LevelStates, [infringements_concern_same_or_linked_processing_operations - SameState, infringements_intentional_or_negligent - FaultState, infringer_is_undertaking - UndertakingState|LevelStates]).

first_unsure([], none).
first_unsure([UnsureKey - present(unsure)|_], found(UnsureKey)).
first_unsure([_ - present(Value)|Remaining], Found) :-
    dif(Value, unsure),
    first_unsure(Remaining, Found).
first_unsure([_ - absent|Remaining], Found) :-
    first_unsure(Remaining, Found).

unsure_step(none, _, continue).
unsure_step(found(ReferralKey), KeyStates, StepOutcome) :-
    judgement_referral(ReferralKey, KeyStates, StepOutcome).

stage_final(Context, Outcome) :-
    Context = context(Query, _, Distinct, Multiplicity, _, _, UndertakingState, TurnoverState, _, LastState),
    legal_maximum_of(Distinct, Multiplicity, UndertakingState, TurnoverState, Maximum, MaximumCitations),
    query_final(Query, Maximum, TurnoverState, LastState, MaximumCitations, Outcome).

legal_maximum_of(Distinct, Multiplicity, UndertakingState, TurnoverState, legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents), Citations) :-
    implements(eu_reg_2016_679_art_83_4),
    multiplicity_mode(Multiplicity, MaximumMode, ModeCitations),
    deciding_tier(Distinct, MaximumTier),
    tier_figures(MaximumTier, FixedEurCents, RatePercentage, _),
    maximum_basis(UndertakingState, TurnoverState, RatePercentage, FixedEurCents, Basis, CapInEuroCents),
    tier_citations(MaximumTier, Distinct, TierCitations),
    point_citations(Distinct, MaximumTier, PointCitations),
    append([TierCitations, PointCitations, ModeCitations], Citations).

multiplicity_mode(single, single_infringement, []).
multiplicity_mode(several, gravest_of_several_infringements, [cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_39), cite(edpb_gl_04_2022_para_43)]) :-
    implements(eu_reg_2016_679_art_83_3).

deciding_tier(Distinct, MaximumTier) :-
    implements(eu_reg_2016_679_art_83_5),
    findall(ProvisionTier, (member(Provision, Distinct), provision_point(Provision, ProvisionTier, _)), ProvisionTiers),
    memberd_t(higher_maximum_tier, ProvisionTiers, HasHigher),
    tier_from_higher(HasHigher, MaximumTier).

tier_from_higher(true, higher_maximum_tier).
tier_from_higher(false, lower_maximum_tier).

tier_figures(lower_maximum_tier, FixedEurCents, RatePercentage, cite(eu_reg_2016_679_art_83_4)) :-
    implements(eu_reg_2016_679_art_83_4),
    FixedEurCents #= 1000000000,
    RatePercentage #= 2.
tier_figures(higher_maximum_tier, FixedEurCents, RatePercentage, cite(eu_reg_2016_679_art_83_5)) :-
    implements(eu_reg_2016_679_art_83_5),
    FixedEurCents #= 2000000000,
    RatePercentage #= 4.

maximum_basis(present(false), _, _, FixedEurCents, fixed_amount_for_non_undertaking, FixedEurCents) :-
    implements(eu_reg_2016_679_art_83_4).
maximum_basis(present(true), present(TurnoverEuros), RatePercentage, FixedEurCents, Basis, CapInEuroCents) :-
    implements(eu_reg_2016_679_art_83_4),
    PercentageEurCents #= TurnoverEuros * RatePercentage,
    undertaking_maximum(PercentageEurCents, FixedEurCents, Basis, CapInEuroCents).

undertaking_maximum(PercentageEurCents, FixedEurCents, percentage_of_turnover, PercentageEurCents) :-
    implements(eu_reg_2016_679_art_83_4),
    PercentageEurCents #> FixedEurCents.
undertaking_maximum(PercentageEurCents, FixedEurCents, fixed_amount, FixedEurCents) :-
    implements(eu_reg_2016_679_art_83_4),
    PercentageEurCents #=< FixedEurCents.

tier_citations(lower_maximum_tier, _, [cite(eu_reg_2016_679_art_83_4)]) :-
    implements(eu_reg_2016_679_art_83_4).
tier_citations(higher_maximum_tier, Distinct, [cite(eu_reg_2016_679_art_83_5)|OrderCitations]) :-
    implements(eu_reg_2016_679_art_83_5),
    memberd_t(non_compliance_with_supervisory_authority_order, Distinct, HasOrder),
    order_citations(HasOrder, OrderCitations).

order_citations(true, [cite(eu_reg_2016_679_art_83_6)]) :-
    implements(eu_reg_2016_679_art_83_6).
order_citations(false, []).

point_citations(Distinct, MaximumTier, PointCitations) :-
    implements(eu_reg_2016_679_art_83_4),
    findall(PointCitation, (member(Provision, Distinct), provision_point(Provision, MaximumTier, PointCitation)), PointCitations).

query_final(starting_amount_query, Maximum, TurnoverState, present(Level), MaximumCitations, decided(starting_amount(Maximum, Seriousness, Adjustment), Citations)) :-
    implements(edpb_gl_04_2022_para_60),
    Maximum = legal_maximum(_, _, Basis, CapInEuroCents),
    seriousness_range_of(Level, CapInEuroCents, Seriousness, BulletCitation),
    Seriousness = seriousness_range(_, LowerEurCents, UpperEurCents),
    starting_adjustment(Basis, TurnoverState, LowerEurCents, UpperEurCents, Adjustment, AdjustmentCitations),
    append([MaximumCitations, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_a), cite(eu_reg_2016_679_art_83_2_b), cite(eu_reg_2016_679_art_83_2_g), cite(edpb_gl_04_2022_para_60), BulletCitation], AdjustmentCitations], AllCitations),
    sort(AllCitations, Citations).
query_final(legal_maximum_check_query, Maximum, _, present(ProposedEurCents), MaximumCitations, decided(Result, Citations)) :-
    implements(edpb_gl_04_2022_para_113),
    Maximum = legal_maximum(_, _, _, CapInEuroCents),
    maximum_check_result(ProposedEurCents, CapInEuroCents, Maximum, Result),
    append(MaximumCitations, [cite(edpb_gl_04_2022_para_113)], AllCitations),
    sort(AllCitations, Citations).

maximum_check_result(ProposedEurCents, CapInEuroCents, Maximum, amount_within_legal_maximum(Maximum)) :-
    implements(edpb_gl_04_2022_para_113),
    ProposedEurCents #=< CapInEuroCents.
maximum_check_result(ProposedEurCents, CapInEuroCents, Maximum, amount_exceeds_legal_maximum(Maximum)) :-
    implements(edpb_gl_04_2022_para_113),
    ProposedEurCents #> CapInEuroCents.

seriousness_percentages(low_seriousness, LowerPercentage, UpperPercentage, cite(edpb_gl_04_2022_para_60_bullet1)) :-
    implements(edpb_gl_04_2022_para_60_bullet1),
    LowerPercentage #= 0,
    UpperPercentage #= 10.
seriousness_percentages(medium_seriousness, LowerPercentage, UpperPercentage, cite(edpb_gl_04_2022_para_60_bullet2)) :-
    implements(edpb_gl_04_2022_para_60_bullet2),
    LowerPercentage #= 10,
    UpperPercentage #= 20.
seriousness_percentages(high_seriousness, LowerPercentage, UpperPercentage, cite(edpb_gl_04_2022_para_60_bullet3)) :-
    implements(edpb_gl_04_2022_para_60_bullet3),
    LowerPercentage #= 20,
    UpperPercentage #= 100.

seriousness_range_of(Level, CapInEuroCents, seriousness_range(Level, LowerEurCents, UpperEurCents), BulletCitation) :-
    implements(edpb_gl_04_2022_para_60),
    seriousness_percentages(Level, LowerPercentage, UpperPercentage, BulletCitation),
    Denominator #= 100,
    LowerEurCents #= (LowerPercentage * CapInEuroCents + Denominator - 1) // Denominator,
    UpperEurCents #= UpperPercentage * CapInEuroCents // Denominator.

starting_adjustment(fixed_amount_for_non_undertaking, _, _, _, no_turnover_adjustment_stated_for_non_undertaking, []).
starting_adjustment(percentage_of_turnover, _, _, _, no_turnover_adjustment_above_500_million_euros, [cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet4)]) :-
    implements(edpb_gl_04_2022_para_66_bullet4).
starting_adjustment(fixed_amount, present(TurnoverEuros), LowerEurCents, UpperEurCents, turnover_adjustment_range(AdjustedLowerEurCents, AdjustedUpperEurCents), [ParagraphCitation, BulletCitation]) :-
    implements(edpb_gl_04_2022_para_65),
    turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, ParagraphCitation, BulletCitation),
    Denominator #= 10000,
    AdjustedLowerEurCents #= LowerEurCents * MinimumHundredths // Denominator,
    AdjustedUpperEurCents #= UpperEurCents * MaximumHundredths // Denominator.

turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, cite(edpb_gl_04_2022_para_65), cite(edpb_gl_04_2022_para_65_bullet1)) :-
    implements(edpb_gl_04_2022_para_65_bullet1),
    TurnoverEuros #< 2000001,
    MinimumHundredths #= 20,
    MaximumHundredths #= 40.
turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, cite(edpb_gl_04_2022_para_65), cite(edpb_gl_04_2022_para_65_bullet2)) :-
    implements(edpb_gl_04_2022_para_65_bullet2),
    TurnoverEuros #> 2000000,
    TurnoverEuros #< 10000001,
    MinimumHundredths #= 30,
    MaximumHundredths #= 200.
turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, cite(edpb_gl_04_2022_para_65), cite(edpb_gl_04_2022_para_65_bullet3)) :-
    implements(edpb_gl_04_2022_para_65_bullet3),
    TurnoverEuros #> 10000000,
    TurnoverEuros #< 50000001,
    MinimumHundredths #= 150,
    MaximumHundredths #= 1000.
turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet1)) :-
    implements(edpb_gl_04_2022_para_66_bullet1),
    TurnoverEuros #> 50000000,
    TurnoverEuros #< 100000001,
    MinimumHundredths #= 800,
    MaximumHundredths #= 2000.
turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet2)) :-
    implements(edpb_gl_04_2022_para_66_bullet2),
    TurnoverEuros #> 100000000,
    TurnoverEuros #< 250000001,
    MinimumHundredths #= 1500,
    MaximumHundredths #= 5000.
turnover_band(TurnoverEuros, MinimumHundredths, MaximumHundredths, cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet3)) :-
    implements(edpb_gl_04_2022_para_66_bullet3),
    TurnoverEuros #> 250000000,
    TurnoverEuros #< 500000001,
    MinimumHundredths #= 4000,
    MaximumHundredths #= 10000.

factor_atoms([action_to_mitigate_damage, degree_of_responsibility, previous_infringements, cooperation_with_supervisory_authority, manner_infringement_became_known, compliance_with_measures_previously_ordered, adherence_to_codes_of_conduct_or_certification, financial_benefit_from_infringement, effectiveness, proportionality, dissuasiveness, inability_to_pay]).

fine_adjustment_factor(Profile, Factor, Result, Citations) :-
    gdpr_fine_calculation_input_problems(Profile, ProfileProblems),
    factor_atom_t(Factor, IsFactor),
    factor_argument_problems(IsFactor, FactorProblems),
    append(ProfileProblems, FactorProblems, Problems),
    factor_query_answer(Problems, Profile, Factor, Result, Citations).

factor_atom_t(Factor, false) :-
    var(Factor).
factor_atom_t(Factor, Truth) :-
    nonvar(Factor),
    factor_atoms(Factors),
    memberd_t(Factor, Factors, Truth).

factor_argument_problems(true, []).
factor_argument_problems(false, [wrong_type(factor)]).

factor_query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
factor_query_answer([], Profile, Factor, Result, Citations) :-
    factor_ladder(Factor, Profile, decided(Result, Citations)).

factor_citations(action_to_mitigate_damage, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_c), cite(edpb_gl_04_2022_para_75)]).
factor_citations(degree_of_responsibility, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_d), cite(edpb_gl_04_2022_para_81)]).
factor_citations(previous_infringements, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_e), cite(edpb_gl_04_2022_para_94)]).
factor_citations(cooperation_with_supervisory_authority, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_f), cite(edpb_gl_04_2022_para_96), cite(edpb_gl_04_2022_para_97)]).
factor_citations(manner_infringement_became_known, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_h), cite(edpb_gl_04_2022_para_98), cite(edpb_gl_04_2022_para_99)]).
factor_citations(compliance_with_measures_previously_ordered, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_i), cite(edpb_gl_04_2022_para_102), cite(edpb_gl_04_2022_para_103)]).
factor_citations(adherence_to_codes_of_conduct_or_certification, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_j), cite(edpb_gl_04_2022_para_105), cite(edpb_gl_04_2022_para_106)]).
factor_citations(financial_benefit_from_infringement, [cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_k), cite(edpb_gl_04_2022_para_110)]).
factor_citations(effectiveness, [cite(eu_reg_2016_679_art_83_1), cite(edpb_gl_04_2022_para_132), cite(edpb_gl_04_2022_para_135)]).
factor_citations(proportionality, [cite(eu_reg_2016_679_art_83_1), cite(edpb_gl_04_2022_para_132), cite(edpb_gl_04_2022_para_139)]).
factor_citations(dissuasiveness, [cite(eu_reg_2016_679_art_83_1), cite(edpb_gl_04_2022_para_132), cite(edpb_gl_04_2022_para_134), cite(edpb_gl_04_2022_para_144)]).
factor_citations(inability_to_pay, [cite(eu_reg_2016_679_art_83_1), cite(edpb_gl_04_2022_para_140), cite(edpb_gl_04_2022_para_141)]).

one_key_factor(action_to_mitigate_damage, appropriate_measures_taken_to_mitigate_damage).
one_key_factor(degree_of_responsibility, controller_or_processor_went_above_and_beyond_its_obligations).
one_key_factor(previous_infringements, relevant_previous_infringements_established).
one_key_factor(cooperation_with_supervisory_authority, cooperation_limited_or_avoided_negative_consequences).
one_key_factor(financial_benefit_from_infringement, financial_benefit_gained_from_infringement).
one_key_factor(effectiveness, calculated_amount_is_effective).
one_key_factor(proportionality, calculated_amount_is_proportionate).
one_key_factor(dissuasiveness, calculated_amount_is_dissuasive).
one_key_factor(inability_to_pay, inability_to_pay_criteria_met).

factor_effect(action_to_mitigate_damage, true, may_be_mitigating) :-
    implements(edpb_gl_04_2022_para_75).
factor_effect(action_to_mitigate_damage, false, no_effect_stated) :-
    implements(edpb_gl_04_2022_para_75).
factor_effect(degree_of_responsibility, true, mitigating) :-
    implements(edpb_gl_04_2022_para_81).
factor_effect(degree_of_responsibility, false, likely_aggravating_or_neutral) :-
    implements(edpb_gl_04_2022_para_81).
factor_effect(previous_infringements, true, may_be_aggravating) :-
    implements(edpb_gl_04_2022_para_94).
factor_effect(previous_infringements, false, neutral) :-
    implements(edpb_gl_04_2022_para_94).
factor_effect(cooperation_with_supervisory_authority, true, may_be_mitigating) :-
    implements(edpb_gl_04_2022_para_97).
factor_effect(cooperation_with_supervisory_authority, false, neutral) :-
    implements(edpb_gl_04_2022_para_96).
factor_effect(financial_benefit_from_infringement, true, may_be_aggravating) :-
    implements(edpb_gl_04_2022_para_110).
factor_effect(financial_benefit_from_infringement, false, no_effect_stated) :-
    implements(edpb_gl_04_2022_para_110).
factor_effect(effectiveness, true, requirement_met) :-
    implements(edpb_gl_04_2022_para_135).
factor_effect(effectiveness, false, further_adjustment_necessary) :-
    implements(edpb_gl_04_2022_para_132).
factor_effect(proportionality, true, requirement_met) :-
    implements(edpb_gl_04_2022_para_139).
factor_effect(proportionality, false, further_adjustment_necessary) :-
    implements(edpb_gl_04_2022_para_132).
factor_effect(dissuasiveness, true, requirement_met) :-
    implements(edpb_gl_04_2022_para_132).
factor_effect(dissuasiveness, false, increase_may_be_considered) :-
    implements(edpb_gl_04_2022_para_144).
factor_effect(inability_to_pay, true, reduction_may_be_considered) :-
    implements(edpb_gl_04_2022_para_141).
factor_effect(inability_to_pay, false, no_reduction_for_inability_to_pay) :-
    implements(edpb_gl_04_2022_para_141).

factor_ladder(Factor, Profile, Outcome) :-
    one_key_factor(Factor, FactorKey),
    profile_state(Profile, FactorKey, FactorState),
    one_key_step(FactorState, Factor, FactorKey, Outcome).
factor_ladder(manner_infringement_became_known, Profile, Outcome) :-
    profile_state(Profile, infringement_notified_of_own_motion_before_authority_knew, NotifiedState),
    profile_state(Profile, notification_required_by_specific_notification_obligation, ObligationState),
    manner_step(NotifiedState, ObligationState, Outcome).
factor_ladder(compliance_with_measures_previously_ordered, Profile, Outcome) :-
    profile_state(Profile, measures_previously_ordered_on_same_subject_matter, MeasuresState),
    profile_state(Profile, previously_ordered_measures_complied_with, ComplianceState),
    profile_state(Profile, reinforced_commitment_beyond_measures_ordered, CommitmentState),
    compliance_step(MeasuresState, ComplianceState, CommitmentState, Outcome).
factor_ladder(adherence_to_codes_of_conduct_or_certification, Profile, Outcome) :-
    profile_state(Profile, adheres_to_approved_code_of_conduct_or_certification_mechanism, AdheresState),
    profile_state(Profile, failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, FailureState),
    adherence_step(AdheresState, FailureState, Outcome).

one_key_step(absent, _, FactorKey, decided(indeterminate([FactorKey]), [])).
one_key_step(present(unsure), _, FactorKey, Outcome) :-
    judgement_referral(FactorKey, [FactorKey - present(unsure)], Outcome).
one_key_step(present(true), Factor, _, decided(Effect, Citations)) :-
    factor_effect(Factor, true, Effect),
    factor_citations(Factor, Citations).
one_key_step(present(false), Factor, _, decided(Effect, Citations)) :-
    factor_effect(Factor, false, Effect),
    factor_citations(Factor, Citations).

not_false_state(absent).
not_false_state(present(true)).
not_false_state(present(unsure)).

not_true_state(absent).
not_true_state(present(false)).
not_true_state(present(unsure)).

true_or_unsure_state(present(true)).
true_or_unsure_state(present(unsure)).

manner_step(present(false), _, decided(neutral, Citations)) :-
    implements(edpb_gl_04_2022_para_99),
    factor_citations(manner_infringement_became_known, Citations).
manner_step(NotifiedState, present(true), decided(neutral, Citations)) :-
    implements(edpb_gl_04_2022_para_98),
    not_false_state(NotifiedState),
    factor_citations(manner_infringement_became_known, Citations).
manner_step(absent, ObligationState, decided(indeterminate([infringement_notified_of_own_motion_before_authority_knew]), [])) :-
    not_true_state(ObligationState).
manner_step(present(true), absent, decided(indeterminate([notification_required_by_specific_notification_obligation]), [])).
manner_step(present(unsure), absent, decided(indeterminate([notification_required_by_specific_notification_obligation]), [])).
manner_step(present(unsure), present(false), Outcome) :-
    manner_referral(infringement_notified_of_own_motion_before_authority_knew, present(unsure), present(false), Outcome).
manner_step(present(unsure), present(unsure), Outcome) :-
    manner_referral(infringement_notified_of_own_motion_before_authority_knew, present(unsure), present(unsure), Outcome).
manner_step(present(true), present(unsure), Outcome) :-
    manner_referral(notification_required_by_specific_notification_obligation, present(true), present(unsure), Outcome).
manner_step(present(true), present(false), decided(may_be_mitigating, Citations)) :-
    implements(edpb_gl_04_2022_para_99),
    factor_citations(manner_infringement_became_known, Citations).

manner_referral(ReferralKey, NotifiedState, ObligationState, Outcome) :-
    judgement_referral(ReferralKey, [infringement_notified_of_own_motion_before_authority_knew - NotifiedState, notification_required_by_specific_notification_obligation - ObligationState], Outcome).

compliance_step(present(false), _, _, decided(circumstance_does_not_arise, Citations)) :-
    implements(eu_reg_2016_679_art_83_2_i),
    factor_citations(compliance_with_measures_previously_ordered, Citations).
compliance_step(absent, _, _, decided(indeterminate([measures_previously_ordered_on_same_subject_matter]), [])).
compliance_step(MeasuresState, absent, _, decided(indeterminate([previously_ordered_measures_complied_with]), [])) :-
    true_or_unsure_state(MeasuresState).
compliance_step(present(unsure), present(false), CommitmentState, Outcome) :-
    compliance_referral(measures_previously_ordered_on_same_subject_matter, present(unsure), present(false), CommitmentState, Outcome).
compliance_step(present(true), present(false), _, decided(may_be_aggravating_or_separate_infringement, Citations)) :-
    implements(edpb_gl_04_2022_para_103),
    factor_citations(compliance_with_measures_previously_ordered, Citations).
compliance_step(MeasuresState, ComplianceState, absent, decided(indeterminate([reinforced_commitment_beyond_measures_ordered]), [])) :-
    true_or_unsure_state(MeasuresState),
    true_or_unsure_state(ComplianceState).
compliance_step(present(unsure), ComplianceState, present(Commitment), Outcome) :-
    true_or_unsure_state(ComplianceState),
    compliance_referral(measures_previously_ordered_on_same_subject_matter, present(unsure), ComplianceState, present(Commitment), Outcome).
compliance_step(present(true), present(unsure), present(Commitment), Outcome) :-
    compliance_referral(previously_ordered_measures_complied_with, present(true), present(unsure), present(Commitment), Outcome).
compliance_step(present(true), present(true), present(unsure), Outcome) :-
    compliance_referral(reinforced_commitment_beyond_measures_ordered, present(true), present(true), present(unsure), Outcome).
compliance_step(present(true), present(true), present(true), decided(may_be_mitigating, Citations)) :-
    implements(edpb_gl_04_2022_para_102),
    factor_citations(compliance_with_measures_previously_ordered, Citations).
compliance_step(present(true), present(true), present(false), decided(not_mitigating, Citations)) :-
    implements(edpb_gl_04_2022_para_102),
    factor_citations(compliance_with_measures_previously_ordered, Citations).

compliance_referral(ReferralKey, MeasuresState, ComplianceState, CommitmentState, Outcome) :-
    judgement_referral(ReferralKey, [measures_previously_ordered_on_same_subject_matter - MeasuresState, previously_ordered_measures_complied_with - ComplianceState, reinforced_commitment_beyond_measures_ordered - CommitmentState], Outcome).

adherence_step(present(false), _, decided(no_effect_stated, Citations)) :-
    implements(eu_reg_2016_679_art_83_2_j),
    factor_citations(adherence_to_codes_of_conduct_or_certification, Citations).
adherence_step(absent, _, decided(indeterminate([adheres_to_approved_code_of_conduct_or_certification_mechanism]), [])).
adherence_step(AdheresState, absent, decided(indeterminate([failure_to_comply_with_code_or_certification_directly_relevant_to_infringement]), [])) :-
    true_or_unsure_state(AdheresState).
adherence_step(present(unsure), present(Failure), Outcome) :-
    adherence_referral(adheres_to_approved_code_of_conduct_or_certification_mechanism, present(unsure), present(Failure), Outcome).
adherence_step(present(true), present(unsure), Outcome) :-
    adherence_referral(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, present(true), present(unsure), Outcome).
adherence_step(present(true), present(true), decided(may_be_aggravating, Citations)) :-
    implements(edpb_gl_04_2022_para_106),
    factor_citations(adherence_to_codes_of_conduct_or_certification, Citations).
adherence_step(present(true), present(false), decided(may_be_mitigating, Citations)) :-
    implements(edpb_gl_04_2022_para_105),
    factor_citations(adherence_to_codes_of_conduct_or_certification, Citations).

adherence_referral(ReferralKey, AdheresState, FailureState, Outcome) :-
    judgement_referral(ReferralKey, [adheres_to_approved_code_of_conduct_or_certification_mechanism - AdheresState, failure_to_comply_with_code_or_certification_directly_relevant_to_infringement - FailureState], Outcome).

separate_fine_for_each_infringement.

single_infringement.

gravest_of_several_infringements.

lower_maximum_tier.

higher_maximum_tier.

fixed_amount.

percentage_of_turnover.

fixed_amount_for_non_undertaking.

low_seriousness.

medium_seriousness.

high_seriousness.

no_turnover_adjustment_above_500_million_euros.

no_turnover_adjustment_stated_for_non_undertaking.

may_be_mitigating.

mitigating.

may_be_aggravating.

likely_aggravating_or_neutral.

neutral.

not_mitigating.

may_be_aggravating_or_separate_infringement.

no_effect_stated.

circumstance_does_not_arise.

requirement_met.

further_adjustment_necessary.

increase_may_be_considered.

reduction_may_be_considered.

no_reduction_for_inability_to_pay.

euro_cents_amount(AmountEurCents) :-
    integer(AmountEurCents),
    AmountEurCents >= 0.

starting_amount(legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents), seriousness_range(Level, LowerEurCents, UpperEurCents), Adjustment) :-
    legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents),
    seriousness_range(Level, LowerEurCents, UpperEurCents),
    adjustment_term(Adjustment).

adjustment_term(turnover_adjustment_range(AdjustedLowerEurCents, AdjustedUpperEurCents)) :-
    turnover_adjustment_range(AdjustedLowerEurCents, AdjustedUpperEurCents).
adjustment_term(no_turnover_adjustment_above_500_million_euros).
adjustment_term(no_turnover_adjustment_stated_for_non_undertaking).

legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents) :-
    member(MaximumMode, [single_infringement, gravest_of_several_infringements]),
    member(MaximumTier, [lower_maximum_tier, higher_maximum_tier]),
    member(Basis, [fixed_amount, percentage_of_turnover, fixed_amount_for_non_undertaking]),
    euro_cents_amount(CapInEuroCents).

seriousness_range(Level, LowerEurCents, UpperEurCents) :-
    member(Level, [low_seriousness, medium_seriousness, high_seriousness]),
    euro_cents_amount(LowerEurCents),
    euro_cents_amount(UpperEurCents).

turnover_adjustment_range(AdjustedLowerEurCents, AdjustedUpperEurCents) :-
    euro_cents_amount(AdjustedLowerEurCents),
    euro_cents_amount(AdjustedUpperEurCents).

amount_within_legal_maximum(legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents)) :-
    legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents).

amount_exceeds_legal_maximum(legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents)) :-
    legal_maximum(MaximumMode, MaximumTier, Basis, CapInEuroCents).

indeterminate([MissingKey]) :-
    atom(MissingKey).

needs_legal_review(Reason, [inputs_relied_on(Pairs)]) :-
    referral_reason(Reason),
    inputs_relied_on(Pairs).

referral_reason(open_textured(Input, Citation)) :-
    open_textured(Input, Citation).
referral_reason(not_governed_here(Citations)) :-
    not_governed_here(Citations).

open_textured(Input, Citation) :-
    referral_citation(Input, Citation).

not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([_|Problems]) :-
    clausal_is_list(Problems).

decide_gdpr_fine_calculation(Profile, gdpr_fine_calculation_verdict(Result, Citations)) :-
    fine_legal_maximum_check(Profile, Result, Citations).

gdpr_fine_calculation_status(Profile, Status) :-
    decide_gdpr_fine_calculation(Profile, gdpr_fine_calculation_verdict(Result, _)),
    functor(Result, Status, _).

gdpr_fine_calculation_status_values([amount_within_legal_maximum, amount_exceeds_legal_maximum, separate_fine_for_each_infringement, indeterminate, needs_legal_review, input_problems]).

gdpr_fine_calculation_checklist(Profile, [item(starting_amount, StartingResult, StartingCitations), item(legal_maximum_check, CheckResult, CheckCitations)|FactorItems]) :-
    fine_starting_amount(Profile, StartingResult, StartingCitations),
    fine_legal_maximum_check(Profile, CheckResult, CheckCitations),
    factor_atoms(Factors),
    findall(item(Factor, FactorResult, FactorCitations), (member(Factor, Factors), fine_adjustment_factor(Profile, Factor, FactorResult, FactorCitations)), FactorItems).

gdpr_fine_calculation_decision_resolvable(Profile) :-
    decide_gdpr_fine_calculation(Profile, _).

test(single_lower_tier_non_undertaking_low_seriousness) :-
    findall(Result - Citations, fine_starting_amount([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness)], Result, Citations), Answers),
    Answers = [Result - Citations],
    Result = starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000), seriousness_range(low_seriousness, 0, 100000000), no_turnover_adjustment_stated_for_non_undertaking),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_a), cite(eu_reg_2016_679_art_83_2_b), cite(eu_reg_2016_679_art_83_2_g), cite(edpb_gl_04_2022_para_60), cite(edpb_gl_04_2022_para_60_bullet1)], Sorted).
test(turnover_just_above_500_million_uses_the_percentage) :-
    fine_starting_amount([attribute(infringed_provisions, [article_6]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000001), attribute(infringement_seriousness_level, medium_seriousness)], Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, higher_maximum_tier, percentage_of_turnover, 2000000004), seriousness_range(medium_seriousness, 200000001, 400000000), no_turnover_adjustment_above_500_million_euros),
    member(cite(edpb_gl_04_2022_para_66_bullet4), Citations).
test(low_seriousness_upper_end_rounds_down) :-
    fine_starting_amount([attribute(infringed_provisions, [article_6]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000001), attribute(infringement_seriousness_level, low_seriousness)], starting_amount(_, seriousness_range(low_seriousness, 0, 200000000), _), _).
test(second_turnover_band_adjustment) :-
    fine_starting_amount([attribute(infringed_provisions, [article_6]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 5000000), attribute(infringement_seriousness_level, high_seriousness)], Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount, 2000000000), seriousness_range(high_seriousness, 400000000, 2000000000), turnover_adjustment_range(1200000, 40000000)),
    member(cite(edpb_gl_04_2022_para_65_bullet2), Citations).
test(turnover_of_exactly_500_million_is_in_the_sixth_band) :-
    fine_starting_amount([attribute(infringed_provisions, [article_6]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000000), attribute(infringement_seriousness_level, low_seriousness)], starting_amount(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount, 2000000000), seriousness_range(low_seriousness, 0, 200000000), turnover_adjustment_range(0, 200000000)), _).
test(a_provision_named_twice_is_one_infringement) :-
    fine_starting_amount([attribute(infringed_provisions, [article_6, article_6]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness)], starting_amount(legal_maximum(single_infringement, _, _, _), _, _), _).
test(not_same_or_linked_gives_separate_fines) :-
    findall(Result - Citations, fine_starting_amount([attribute(infringed_provisions, [article_5, article_32]), attribute(infringements_concern_same_or_linked_processing_operations, false)], Result, Citations), Answers),
    Answers = [separate_fine_for_each_infringement - Citations],
    sort(Citations, [cite(edpb_gl_04_2022_para_45), cite(eu_reg_2016_679_art_83_3)]).
test(no_fault_gives_separate_fines_whatever_the_other_key) :-
    fine_legal_maximum_check([attribute(infringed_provisions, [article_5, article_99]), attribute(infringements_concern_same_or_linked_processing_operations, unsure), attribute(infringements_intentional_or_negligent, false)], separate_fine_for_each_infringement, _).
test(several_provisions_ask_for_the_same_or_linked_key) :-
    fine_starting_amount([attribute(infringed_provisions, [article_5, article_32])], indeterminate([infringements_concern_same_or_linked_processing_operations]), []).
test(absent_provisions_are_asked_for) :-
    fine_starting_amount([], indeterminate([infringed_provisions]), []).
test(undertaking_without_turnover_asks_for_turnover) :-
    fine_starting_amount([attribute(infringed_provisions, [article_5]), attribute(infringer_is_undertaking, true)], indeterminate([total_worldwide_annual_turnover_in_euros]), []).
test(non_undertaking_does_not_ask_for_turnover) :-
    fine_starting_amount([attribute(infringed_provisions, [article_5]), attribute(infringer_is_undertaking, false)], indeterminate([infringement_seriousness_level]), []).
test(an_unlisted_provision_is_referred) :-
    fine_starting_amount([attribute(infringed_provisions, [article_99]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness)], needs_legal_review(not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]), [inputs_relied_on([infringed_provisions - [article_99]])]), []).
test(an_unsure_undertaking_is_referred_with_its_pairs) :-
    fine_starting_amount([attribute(infringed_provisions, [article_5]), attribute(infringer_is_undertaking, unsure), attribute(total_worldwide_annual_turnover_in_euros, 1), attribute(infringement_seriousness_level, low_seriousness)], needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking - unsure, infringement_seriousness_level - low_seriousness])]), []).
test(gravest_of_several_infringements_within_the_maximum) :-
    fine_legal_maximum_check([attribute(infringed_provisions, [article_32, article_6]), attribute(infringements_concern_same_or_linked_processing_operations, true), attribute(infringements_intentional_or_negligent, true), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 2000000000)], Result, Citations),
    Result = amount_within_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, fixed_amount_for_non_undertaking, 2000000000)),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_5_a), cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_39), cite(edpb_gl_04_2022_para_43), cite(edpb_gl_04_2022_para_113)], Sorted).
test(one_cent_above_the_maximum_exceeds_it) :-
    fine_legal_maximum_check([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 1000000001)], amount_exceeds_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000)), _).
test(an_order_infringement_cites_article_83_6) :-
    fine_legal_maximum_check([attribute(infringed_provisions, [non_compliance_with_supervisory_authority_order]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 1)], _, Citations),
    member(cite(eu_reg_2016_679_art_83_6), Citations).
test(a_malformed_value_is_an_input_problem) :-
    fine_starting_amount([attribute(infringed_provisions, [])], input_problems([wrong_type(infringed_provisions)]), []).
test(mitigating_measures_may_be_mitigating) :-
    findall(Result, fine_adjustment_factor([attribute(appropriate_measures_taken_to_mitigate_damage, true)], action_to_mitigate_damage, Result, _), [may_be_mitigating]).
test(mitigating_measures_absent_is_asked_for) :-
    fine_adjustment_factor([], action_to_mitigate_damage, indeterminate([appropriate_measures_taken_to_mitigate_damage]), []).
test(unsure_mitigating_measures_are_referred) :-
    fine_adjustment_factor([attribute(appropriate_measures_taken_to_mitigate_damage, unsure)], action_to_mitigate_damage, needs_legal_review(open_textured(appropriate_measures_taken_to_mitigate_damage, cite(eu_reg_2016_679_art_83_2_c)), [inputs_relied_on([appropriate_measures_taken_to_mitigate_damage - unsure])]), []).
test(a_dissuasive_shortfall_may_be_increased) :-
    fine_adjustment_factor([attribute(calculated_amount_is_dissuasive, false)], dissuasiveness, increase_may_be_considered, Citations),
    member(cite(edpb_gl_04_2022_para_144), Citations).
test(a_specific_obligation_makes_notification_neutral) :-
    fine_adjustment_factor([attribute(notification_required_by_specific_notification_obligation, true)], manner_infringement_became_known, neutral, _).
test(an_absent_own_motion_key_is_asked_for) :-
    fine_adjustment_factor([attribute(notification_required_by_specific_notification_obligation, false)], manner_infringement_became_known, indeterminate([infringement_notified_of_own_motion_before_authority_knew]), []).
test(non_compliance_may_be_aggravating_or_separate) :-
    fine_adjustment_factor([attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, false)], compliance_with_measures_previously_ordered, may_be_aggravating_or_separate_infringement, _).
test(compliance_without_reinforced_commitment_is_not_mitigating) :-
    fine_adjustment_factor([attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, true), attribute(reinforced_commitment_beyond_measures_ordered, false)], compliance_with_measures_previously_ordered, not_mitigating, _).
test(missing_commitment_is_named_before_an_unsure_referral) :-
    fine_adjustment_factor([attribute(measures_previously_ordered_on_same_subject_matter, unsure), attribute(previously_ordered_measures_complied_with, true)], compliance_with_measures_previously_ordered, indeterminate([reinforced_commitment_beyond_measures_ordered]), []).
test(adherence_without_relevant_failure_may_be_mitigating) :-
    fine_adjustment_factor([attribute(adheres_to_approved_code_of_conduct_or_certification_mechanism, true), attribute(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, false)], adherence_to_codes_of_conduct_or_certification, may_be_mitigating, _).
test(an_unknown_factor_is_a_wrong_type) :-
    fine_adjustment_factor([], bogus_factor, input_problems([wrong_type(factor)]), []).
test(an_unbound_factor_is_a_wrong_type) :-
    fine_adjustment_factor([], _, input_problems([wrong_type(factor)]), []).
test(the_checklist_has_fourteen_rows) :-
    gdpr_fine_calculation_checklist([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 5)], Items),
    length(Items, 14),
    member(item(legal_maximum_check, amount_within_legal_maximum(_), _), Items).
test(the_status_projection) :-
    gdpr_fine_calculation_status([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 5)], amount_within_legal_maximum).

test(single_lower_tier_is_not_higher_tier, fail) :-
    fine_starting_amount([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness)], starting_amount(legal_maximum(_, higher_maximum_tier, _, _), _, _), _).
test(one_cent_above_the_maximum_is_not_within, fail) :-
    fine_legal_maximum_check([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 1000000001)], amount_within_legal_maximum(_), _).
test(adherence_without_relevant_failure_is_not_aggravating, fail) :-
    fine_adjustment_factor([attribute(adheres_to_approved_code_of_conduct_or_certification_mechanism, true), attribute(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, false)], adherence_to_codes_of_conduct_or_certification, may_be_aggravating, _).
