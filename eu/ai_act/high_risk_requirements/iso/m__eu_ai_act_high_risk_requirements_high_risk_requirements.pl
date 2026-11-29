% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2, high_risk_requirements_status/2, high_risk_requirements_checklist/2, high_risk_requirements_decision_resolvable/1, high_risk_requirements_status_values/1, high_risk_requirement_status/5, documentation_element_status/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3]).
:- use_module(m__eu_ai_act_high_risk_requirements_kernel, [high_risk_requirements_input_problems/2, real_calendar_day_t/2, day_before_t/3]).
:- use_module(m__eu_ai_act_high_risk_requirements_citations, [implements/1, referral_row/4]).

high_risk_requirements_status_values([not_applicable_on_date, not_a_high_risk_ai_system, requirement_does_not_apply, compliance_required_by_31_december_2030, existing_system_without_significant_changes_not_covered, compliance_required_by_2_august_2030, requirement_applies_to_testing_data_sets_only, requirement_applies_and_the_simplified_form_may_be_used, requirement_applies, element_not_required, element_required_subject_to_an_open_condition, element_required]).

chapter_iii_date(annex_iii_route, date(2027, 12, 2), cite(eu_reg_2024_1689_art_113_c_i)).
chapter_iii_date(annex_i_route, date(2028, 8, 2), cite(eu_reg_2024_1689_art_113_c_ii)).

transitional_deadline(annex_x_components, date(2030, 12, 31), cite(eu_reg_2024_1689_art_111_1)).
transitional_deadline(public_authority_systems, date(2030, 8, 2), cite(eu_reg_2024_1689_art_111_2)).

requirement_row(risk_management_system, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
requirement_row(data_and_data_governance, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_10_1)]).
requirement_row(technical_documentation, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_11_1)]).
requirement_row(record_keeping, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_12_1)]).
requirement_row(minimum_logging_capabilities_for_point_1_a_systems, point_1_a_systems_only, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_12_3)]).
requirement_row(transparency_and_instructions_for_use, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_13_1), cite(eu_reg_2024_1689_art_13_2)]).
requirement_row(human_oversight, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_14_1)]).
requirement_row(separate_verification_by_at_least_two_natural_persons, point_1_a_systems_with_exception, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_14_5)]).
requirement_row(accuracy_robustness_and_cybersecurity, unconditional, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_15_1)]).

requirement_final_kind(risk_management_system, plain).
requirement_final_kind(data_and_data_governance, training_dependent).
requirement_final_kind(technical_documentation, provider_size_dependent).
requirement_final_kind(record_keeping, plain).
requirement_final_kind(minimum_logging_capabilities_for_point_1_a_systems, plain).
requirement_final_kind(transparency_and_instructions_for_use, plain).
requirement_final_kind(human_oversight, plain).
requirement_final_kind(separate_verification_by_at_least_two_natural_persons, plain).
requirement_final_kind(accuracy_robustness_and_cybersecurity, plain).

element_row(annex_iv_point_1_a, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_a)]).
element_row(annex_iv_point_1_b, open_condition, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_b)]).
element_row(annex_iv_point_1_c, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_c)]).
element_row(annex_iv_point_1_d, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_d)]).
element_row(annex_iv_point_1_e, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_e)]).
element_row(annex_iv_point_1_f, condition(system_is_a_component_of_products), [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_f)]).
element_row(annex_iv_point_1_g, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_g)]).
element_row(annex_iv_point_1_h, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_h)]).
element_row(annex_iv_point_2_a, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_a)]).
element_row(annex_iv_point_2_b, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_b)]).
element_row(annex_iv_point_2_c, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_c)]).
element_row(annex_iv_point_2_d, open_condition, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_d)]).
element_row(annex_iv_point_2_e, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_e)]).
element_row(annex_iv_point_2_f, condition(pre_determined_changes_to_the_system_and_its_performance), [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_f)]).
element_row(annex_iv_point_2_g, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_g)]).
element_row(annex_iv_point_2_h, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_h)]).
element_row(annex_iv_point_3, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_3)]).
element_row(annex_iv_point_4, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_4)]).
element_row(annex_iv_point_5, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_5)]).
element_row(annex_iv_point_6, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_6)]).
element_row(annex_iv_point_7, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_7)]).
element_row(annex_iv_point_8, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_8)]).
element_row(annex_iv_point_9, unconditional, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_9)]).
element_row(article_11_2_information_under_annex_i_section_a_legislation, condition(related_to_a_product_covered_by_annex_i_section_a), [cite(eu_reg_2024_1689_art_11_2)]).
element_row(article_13_3_point_a, unconditional, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_a)]).
element_row(article_13_3_point_b_i, unconditional, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_i)]).
element_row(article_13_3_point_b_ii, unconditional, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_ii)]).
element_row(article_13_3_point_b_iii, unconditional, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_iii)]).
element_row(article_13_3_point_b_iv, open_condition, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_iv)]).
element_row(article_13_3_point_b_v, open_condition, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_v)]).
element_row(article_13_3_point_b_vi, open_condition, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_vi)]).
element_row(article_13_3_point_b_vii, open_condition, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_b_vii)]).
element_row(article_13_3_point_c, condition(pre_determined_changes_to_the_system_and_its_performance), [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_c)]).
element_row(article_13_3_point_d, unconditional, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_d)]).
element_row(article_13_3_point_e, unconditional, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_e)]).
element_row(article_13_3_point_f, open_condition, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_f)]).
element_row(article_15_3_levels_of_accuracy_and_accuracy_metrics, unconditional, [cite(eu_reg_2024_1689_art_15_3)]).

requirement_query_keys([system_is_a_high_risk_ai_system_listed_in_annex_iii, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, system_listed_under_point_1_a_of_annex_iii, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, union_or_national_law_considers_the_separate_verification_disproportionate, uses_techniques_involving_the_training_of_ai_models_with_data, provider_is_an_sme_including_a_start_up_or_an_smc, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, significant_changes_in_design_as_from_the_chapter_iii_date, intended_to_be_used_by_public_authorities]).

element_query_keys([system_is_a_component_of_products, pre_determined_changes_to_the_system_and_its_performance, related_to_a_product_covered_by_annex_i_section_a]).

judgement_keys([significant_changes_in_design_as_from_the_chapter_iii_date, intended_to_be_used_by_public_authorities]).

ladder_base_keys([system_is_a_high_risk_ai_system_listed_in_annex_iii, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, significant_changes_in_design_as_from_the_chapter_iii_date, intended_to_be_used_by_public_authorities]).

condition_read_keys(unconditional, []).
condition_read_keys(point_1_a_systems_only, [system_listed_under_point_1_a_of_annex_iii]).
condition_read_keys(point_1_a_systems_with_exception, [system_listed_under_point_1_a_of_annex_iii, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, union_or_national_law_considers_the_separate_verification_disproportionate]).

final_read_keys(plain, []).
final_read_keys(training_dependent, [uses_techniques_involving_the_training_of_ai_models_with_data]).
final_read_keys(provider_size_dependent, [provider_is_an_sme_including_a_start_up_or_an_smc]).

requirement_read_keys(Requirement, ReadKeys) :-
    requirement_row(Requirement, OwnCondition, _),
    requirement_final_kind(Requirement, FinalKind),
    ladder_base_keys(BaseKeys),
    condition_read_keys(OwnCondition, ConditionKeys),
    final_read_keys(FinalKind, FinalKeys),
    append(BaseKeys, ConditionKeys, EarlierKeys),
    append(EarlierKeys, FinalKeys, ReadKeys).

keys_read([], _, []).
keys_read([Key|Keys], ReadKeys, LadderKeys) :-
    memberd_t(Key, ReadKeys, IsRead),
    keys_read(Keys, ReadKeys, LaterKeys),
    keep_read_key(IsRead, Key, LaterKeys, LadderKeys).

keep_read_key(true, Key, Keys, [Key|Keys]).
keep_read_key(false, _, Keys, Keys).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

truth_not(true, false).
truth_not(false, true).

argument_problems(true, _, []).
argument_problems(false, ArgumentName, [wrong_type(ArgumentName)]).

requirement_atom_t(Term, false) :-
    var(Term).
requirement_atom_t(Term, Truth) :-
    nonvar(Term),
    findall(Requirement, requirement_row(Requirement, _, _), Requirements),
    memberd_t(Term, Requirements, Truth).

element_atom_t(Term, false) :-
    var(Term).
element_atom_t(Term, Truth) :-
    nonvar(Term),
    findall(Element, element_row(Element, _, _), Elements),
    memberd_t(Term, Elements, Truth).

completion_status_rule(Profile, QueryKeys, LadderKeys, Referrals, Ladder, Result, Citations) :-
    free_keys(LadderKeys, Profile, FreeKeys, AbsentKeys, UnsureKeys),
    completion_answers(Profile, FreeKeys, Ladder, Leaves),
    pairs_values(Leaves, Answers),
    sort(Answers, DistinctAnswers),
    rule_answer(DistinctAnswers, completion_state(Profile, QueryKeys, Referrals, FreeKeys, AbsentKeys, UnsureKeys, Leaves), Result, Citations).

ladder_answer(requirement_ladder(Requirement, DayFacts), Profile, Result, Citations) :-
    requirement_ladder(Requirement, DayFacts, Profile, Result, Citations).
ladder_answer(element_ladder(Element), Profile, Result, Citations) :-
    element_ladder(Element, Profile, Result, Citations).

rule_answer([Result - Citations], _, Result, Citations).
rule_answer([_, _|_], State, Result, []) :-
    State = completion_state(_, _, _, FreeKeys, AbsentKeys, _, Leaves),
    length(FreeKeys, Count),
    witness_table(FreeKeys, 0, Count, Leaves, Table),
    missing_key_choice(AbsentKeys, AbsentKeys, Table, Choice),
    unsettled_answer(Choice, State, Table, Result).

unsettled_answer(found(Key), _, _, indeterminate([Key])).
unsettled_answer(none, completion_state(Profile, QueryKeys, Referrals, _, _, UnsureKeys, _), Table, needs_legal_review(open_textured(Judgement, cite(CitationKey)), [inputs_relied_on(Pairs)])) :-
    referral_choice(UnsureKeys, Table, found(Judgement)),
    member(referral(Judgement, CitationKey), Referrals),
    judgement_pairs(QueryKeys, Profile, Pairs).

key_state(Profile, Key, State) :-
    findall(Value, profile_get(Profile, Key, Value), Values),
    values_state(Values, State).

values_state([], absent).
values_state([unsure], unsure).
values_state([true], given).
values_state([false], given).

free_keys([], _, [], [], []).
free_keys([Key|Keys], Profile, FreeKeys, AbsentKeys, UnsureKeys) :-
    key_state(Profile, Key, State),
    free_keys(Keys, Profile, LaterFree, LaterAbsent, LaterUnsure),
    add_free_key(State, Key, LaterFree, LaterAbsent, LaterUnsure, FreeKeys, AbsentKeys, UnsureKeys).

add_free_key(given, _, FreeKeys, AbsentKeys, UnsureKeys, FreeKeys, AbsentKeys, UnsureKeys).
add_free_key(absent, Key, FreeKeys, AbsentKeys, UnsureKeys, [Key|FreeKeys], [Key|AbsentKeys], UnsureKeys).
add_free_key(unsure, Key, FreeKeys, AbsentKeys, UnsureKeys, [Key|FreeKeys], AbsentKeys, [Key|UnsureKeys]).

completion_answers(Profile, FreeKeys, Ladder, Leaves) :-
    keys_removed(Profile, FreeKeys, Kept),
    findall(Assignment - Answer, completion_answer(Kept, FreeKeys, Ladder, Assignment, Answer), Leaves).

completion_answer(Kept, FreeKeys, Ladder, Assignment, Result - SortedCitations) :-
    key_assignment(FreeKeys, Assignment),
    assignment_attributes(Assignment, Added),
    append(Kept, Added, Completed),
    ladder_answer(Ladder, Completed, Result, Citations),
    sort(Citations, SortedCitations).

key_assignment([], []).
key_assignment([Key|Keys], [Key - Value|Values]) :-
    member(Value, [false, true]),
    key_assignment(Keys, Values).

assignment_attributes([], []).
assignment_attributes([Key - Value|Values], [attribute(Key, Value)|Attributes]) :-
    assignment_attributes(Values, Attributes).

keys_removed([], _, []).
keys_removed([attribute(Key, Value)|Elements], FreeKeys, Kept) :-
    memberd_t(Key, FreeKeys, IsFree),
    keys_removed(Elements, FreeKeys, LaterKept),
    keep_attribute(IsFree, attribute(Key, Value), LaterKept, Kept).

keep_attribute(true, _, Kept, Kept).
keep_attribute(false, Attribute, Kept, [Attribute|Kept]).

witness_table([], _, _, _, []).
witness_table([Key|Keys], Position, Count, Leaves, [Key - Witnesses|Table]) :-
    key_witnesses(Leaves, Position, Count, Witnesses),
    NextPosition #= Position + 1,
    witness_table(Keys, NextPosition, Count, Leaves, Table).

key_witnesses(Leaves, Position, Count, Witnesses) :-
    Exponent #= Count - Position - 1,
    HalfSize #= 2 ^ Exponent,
    block_witnesses(Leaves, HalfSize, Witnesses).

block_witnesses([], _, []).
block_witnesses([Leaf|Leaves], HalfSize, Witnesses) :-
    length(FalseHalf, HalfSize),
    append(FalseHalf, AfterFalse, [Leaf|Leaves]),
    length(TrueHalf, HalfSize),
    append(TrueHalf, LaterBlocks, AfterFalse),
    half_witnesses(FalseHalf, TrueHalf, BlockWitnesses),
    block_witnesses(LaterBlocks, HalfSize, LaterWitnesses),
    append(BlockWitnesses, LaterWitnesses, Witnesses).

half_witnesses([], [], []).
half_witnesses([_ - FalseAnswer|FalseLeaves], [_ - TrueAnswer|TrueLeaves], Witnesses) :-
    FalseAnswer == TrueAnswer,
    half_witnesses(FalseLeaves, TrueLeaves, Witnesses).
half_witnesses([Assignment - FalseAnswer|FalseLeaves], [_ - TrueAnswer|TrueLeaves], [Assignment|Witnesses]) :-
    FalseAnswer \== TrueAnswer,
    half_witnesses(FalseLeaves, TrueLeaves, Witnesses).

table_witnesses(Table, Key, Witnesses) :-
    member(Key - Witnesses, Table).

matters_t([], false).
matters_t([_|_], true).

missing_key_choice([], _, _, none).
missing_key_choice([Key|Keys], AbsentKeys, Table, Choice) :-
    table_witnesses(Table, Key, Witnesses),
    matters_t(Witnesses, Matters),
    behind_some_t(Key, Witnesses, AbsentKeys, Table, Behind),
    truth_not(Behind, NotBehind),
    truth_and(Matters, NotBehind, IsChoice),
    next_missing_key(IsChoice, Key, Keys, AbsentKeys, Table, Choice).

next_missing_key(true, Key, _, _, _, found(Key)).
next_missing_key(false, _, Keys, AbsentKeys, Table, Choice) :-
    missing_key_choice(Keys, AbsentKeys, Table, Choice).

behind_some_t(_, _, [], _, false).
behind_some_t(Key, Witnesses, [Other|Others], Table, Truth) :-
    Other == Key,
    behind_some_t(Key, Witnesses, Others, Table, Truth).
behind_some_t(Key, Witnesses, [Other|Others], Table, Truth) :-
    Other \== Key,
    table_witnesses(Table, Other, OtherWitnesses),
    behind_t(Key, Witnesses, Other, OtherWitnesses, IsBehind),
    behind_some_t(Key, Witnesses, Others, Table, LaterBehind),
    truth_or(IsBehind, LaterBehind, Truth).

behind_t(Key, Witnesses, Other, OtherWitnesses, Truth) :-
    witness_values(Witnesses, Other, OtherValues),
    witness_values(OtherWitnesses, Key, KeyValues),
    one_value_t(OtherValues, OneValue),
    every_value_t(KeyValues, EveryValue),
    truth_and(OneValue, EveryValue, Truth).

witness_values(Witnesses, Key, Values) :-
    findall(Value, (member(Assignment, Witnesses), member(Key - Value, Assignment)), AllValues),
    sort(AllValues, Values).

one_value_t([], false).
one_value_t([_], true).
one_value_t([_, _|_], false).

every_value_t([false, true], true).
every_value_t(Values, false) :-
    dif(Values, [false, true]).

referral_choice([], _, none).
referral_choice([Key|Keys], Table, Choice) :-
    table_witnesses(Table, Key, Witnesses),
    matters_t(Witnesses, Matters),
    next_referral(Matters, Key, Keys, Table, Choice).

next_referral(true, Key, _, _, found(Key)).
next_referral(false, _, Keys, Table, Choice) :-
    referral_choice(Keys, Table, Choice).

judgement_pairs([], _, []).
judgement_pairs([Key|Keys], Profile, Pairs) :-
    judgement_keys(JudgementKeys),
    memberd_t(Key, JudgementKeys, IsJudgement),
    key_state(Profile, Key, State),
    judgement_pairs(Keys, Profile, LaterPairs),
    add_judgement_pair(IsJudgement, State, Key, Profile, LaterPairs, Pairs).

add_judgement_pair(false, _, _, _, Pairs, Pairs).
add_judgement_pair(true, absent, _, _, Pairs, Pairs).
add_judgement_pair(true, unsure, Key, _, Pairs, [Key - unsure|Pairs]).
add_judgement_pair(true, given, Key, Profile, Pairs, [Key - Value|Pairs]) :-
    profile_get(Profile, Key, Value).

high_risk_requirement_status(Profile, Requirement, AssessmentDate, Result, Citations) :-
    high_risk_requirements_input_problems(Profile, ProfileProblems),
    requirement_atom_t(Requirement, IsRequirement),
    argument_problems(IsRequirement, requirement, RequirementProblems),
    real_calendar_day_t(AssessmentDate, IsCalendarDay),
    argument_problems(IsCalendarDay, assessment_date, DateProblems),
    append(ProfileProblems, RequirementProblems, EarlierProblems),
    append(EarlierProblems, DateProblems, Problems),
    requirement_answer(Problems, Profile, Requirement, AssessmentDate, Result, Citations).

requirement_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).
requirement_answer([], Profile, Requirement, AssessmentDate, Result, Citations) :-
    requirement_query_keys(QueryKeys),
    requirement_read_keys(Requirement, ReadKeys),
    keys_read(QueryKeys, ReadKeys, LadderKeys),
    assessment_day_facts(AssessmentDate, DayFacts),
    findall(referral(JudgementKey, CitationKey), referral_row(high_risk_requirement_status/5, JudgementKey, CitationKey, _), Referrals),
    completion_status_rule(Profile, QueryKeys, LadderKeys, Referrals, requirement_ladder(Requirement, DayFacts), Result, Citations).

assessment_day_facts(AssessmentDate, day_facts(BeforeGeneralDate, BeforeAnnexOneDate, BeforeAnnexTenDeadline, BeforePublicDeadline)) :-
    implements(eu_reg_2024_1689_art_113_c),
    implements(eu_reg_2024_1689_art_111_1),
    implements(eu_reg_2024_1689_art_111_2),
    chapter_iii_date(annex_iii_route, EarliestDate, _),
    day_before_t(AssessmentDate, EarliestDate, BeforeGeneralDate),
    chapter_iii_date(annex_i_route, AnnexOneDate, _),
    day_before_t(AssessmentDate, AnnexOneDate, BeforeAnnexOneDate),
    transitional_deadline(annex_x_components, AnnexTenDeadline, _),
    day_before_t(AssessmentDate, AnnexTenDeadline, BeforeAnnexTenDeadline),
    transitional_deadline(public_authority_systems, PublicDeadline, _),
    day_before_t(AssessmentDate, PublicDeadline, BeforePublicDeadline).

requirement_ladder(Requirement, DayFacts, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_113_c),
    DayFacts = day_facts(BeforeGeneralDate, _, _, _),
    general_date_step(BeforeGeneralDate, Requirement, DayFacts, Profile, Result, Citations).

general_date_step(true, _, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i), cite(eu_reg_2024_1689_art_113_c_ii)]) :-
    implements(eu_reg_2024_1689_art_113_c).
general_date_step(false, Requirement, DayFacts, Profile, Result, Citations) :-
    high_risk_route(Profile, Route),
    route_step(Route, Requirement, DayFacts, Profile, Result, Citations).

high_risk_route(Profile, Route) :-
    implements(eu_reg_2024_1689_art_8_1),
    profile_get(Profile, system_is_a_high_risk_ai_system_listed_in_annex_iii, AnnexThree),
    profile_get(Profile, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, AnnexOne),
    route_of(AnnexThree, AnnexOne, Route).

route_of(true, true, annex_iii_route).
route_of(true, false, annex_iii_route).
route_of(false, true, annex_i_route).
route_of(false, false, not_high_risk).

route_step(not_high_risk, _, _, _, not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_8_1)]) :-
    implements(eu_reg_2024_1689_art_8_1).
route_step(annex_iii_route, Requirement, DayFacts, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    own_condition_step(Requirement, DayFacts, Profile, Result, Citations).
route_step(annex_i_route, Requirement, DayFacts, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    DayFacts = day_facts(_, BeforeAnnexOneDate, _, _),
    annex_i_date_step(BeforeAnnexOneDate, Requirement, DayFacts, Profile, Result, Citations).

annex_i_date_step(true, _, _, _, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]) :-
    implements(eu_reg_2024_1689_art_113_c_ii).
annex_i_date_step(false, Requirement, DayFacts, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    own_condition_step(Requirement, DayFacts, Profile, Result, Citations).

own_condition_step(Requirement, DayFacts, Profile, Result, Citations) :-
    not_applying_t(Requirement, Profile, NotApplying),
    own_condition_answer(NotApplying, Requirement, DayFacts, Profile, Result, Citations).

own_condition_answer(true, minimum_logging_capabilities_for_point_1_a_systems, _, _, requirement_does_not_apply, [cite(eu_reg_2024_1689_art_12_3)]) :-
    implements(eu_reg_2024_1689_art_12_3).
own_condition_answer(true, separate_verification_by_at_least_two_natural_persons, _, _, requirement_does_not_apply, [cite(eu_reg_2024_1689_art_14_5)]) :-
    implements(eu_reg_2024_1689_art_14_5).
own_condition_answer(false, Requirement, DayFacts, Profile, Result, Citations) :-
    transitional_outcome(Profile, DayFacts, Outcome),
    transitional_answer(Outcome, Requirement, Profile, Result, Citations).

not_applying_t(Requirement, _, false) :-
    implements(eu_reg_2024_1689_art_8_1),
    requirement_row(Requirement, unconditional, _).
not_applying_t(Requirement, Profile, NotApplying) :-
    implements(eu_reg_2024_1689_art_12_3),
    requirement_row(Requirement, point_1_a_systems_only, _),
    point_1_a_system_t(Profile, IsPointSystem),
    truth_not(IsPointSystem, NotApplying).
not_applying_t(Requirement, Profile, NotApplying) :-
    implements(eu_reg_2024_1689_art_14_5),
    requirement_row(Requirement, point_1_a_systems_with_exception, _),
    point_1_a_system_t(Profile, IsPointSystem),
    separate_verification_exception_t(Profile, Excepted),
    truth_not(IsPointSystem, NotPointSystem),
    truth_or(NotPointSystem, Excepted, NotApplying).

point_1_a_system_t(Profile, IsPointSystem) :-
    implements(eu_reg_2024_1689_art_12_3),
    implements(eu_reg_2024_1689_art_14_5),
    profile_get(Profile, system_is_a_high_risk_ai_system_listed_in_annex_iii, AnnexThree),
    profile_get(Profile, system_listed_under_point_1_a_of_annex_iii, PointListed),
    truth_and(AnnexThree, PointListed, IsPointSystem).

separate_verification_exception_t(Profile, Excepted) :-
    implements(eu_reg_2024_1689_art_14_5),
    profile_get(Profile, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, Purposes),
    profile_get(Profile, union_or_national_law_considers_the_separate_verification_disproportionate, Disproportionate),
    truth_and(Purposes, Disproportionate, Excepted).

transitional_outcome(Profile, DayFacts, Outcome) :-
    profile_get(Profile, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, AnnexTenComponent),
    annex_x_outcome(AnnexTenComponent, Profile, DayFacts, Outcome).

annex_x_outcome(true, _, DayFacts, Outcome) :-
    implements(eu_reg_2024_1689_art_111_1),
    DayFacts = day_facts(_, _, BeforeDeadline, _),
    annex_x_window(BeforeDeadline, Outcome).
annex_x_outcome(false, Profile, DayFacts, Outcome) :-
    implements(eu_reg_2024_1689_art_111_2),
    implements(eu_reg_2024_1689_art_3_8),
    implements(eu_reg_2024_1689_art_3_9),
    implements(eu_reg_2024_1689_art_3_11),
    profile_get(Profile, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, PlacedBefore),
    profile_get(Profile, significant_changes_in_design_as_from_the_chapter_iii_date, SignificantChanges),
    existing_system_t(PlacedBefore, SignificantChanges, IsExistingSystem),
    existing_outcome(IsExistingSystem, Profile, DayFacts, Outcome).

annex_x_window(true, annex_x_compliance_pending).
annex_x_window(false, no_transitional_rule).

existing_system_t(true, false, true).
existing_system_t(true, true, false).
existing_system_t(false, false, false).
existing_system_t(false, true, false).

existing_outcome(false, _, _, no_transitional_rule).
existing_outcome(true, Profile, DayFacts, Outcome) :-
    implements(eu_reg_2024_1689_art_111_2),
    profile_get(Profile, intended_to_be_used_by_public_authorities, PublicAuthorities),
    public_authority_outcome(PublicAuthorities, DayFacts, Outcome).

public_authority_outcome(false, _, existing_system_not_covered).
public_authority_outcome(true, DayFacts, Outcome) :-
    implements(eu_reg_2024_1689_art_111_2),
    DayFacts = day_facts(_, _, _, BeforeDeadline),
    public_authority_window(BeforeDeadline, Outcome).

public_authority_window(true, public_authority_compliance_pending).
public_authority_window(false, no_transitional_rule).

transitional_answer(annex_x_compliance_pending, Requirement, _, compliance_required_by_31_december_2030, [cite(eu_reg_2024_1689_art_111_1)|RequirementCitations]) :-
    implements(eu_reg_2024_1689_art_111_1),
    requirement_row(Requirement, _, RequirementCitations).
transitional_answer(existing_system_not_covered, _, _, existing_system_without_significant_changes_not_covered, [cite(eu_reg_2024_1689_art_111_2)]) :-
    implements(eu_reg_2024_1689_art_111_2).
transitional_answer(public_authority_compliance_pending, Requirement, _, compliance_required_by_2_august_2030, [cite(eu_reg_2024_1689_art_111_2)|RequirementCitations]) :-
    implements(eu_reg_2024_1689_art_111_2),
    requirement_row(Requirement, _, RequirementCitations).
transitional_answer(no_transitional_rule, Requirement, Profile, Result, Citations) :-
    requirement_final_kind(Requirement, FinalKind),
    final_answer(FinalKind, Requirement, Profile, Result, Citations).

final_answer(plain, Requirement, _, requirement_applies, RequirementCitations) :-
    implements(eu_reg_2024_1689_art_8_1),
    requirement_row(Requirement, _, RequirementCitations).
final_answer(training_dependent, Requirement, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_10_1),
    profile_get(Profile, uses_techniques_involving_the_training_of_ai_models_with_data, Training),
    training_answer(Training, Requirement, Result, Citations).
final_answer(provider_size_dependent, Requirement, Profile, Result, Citations) :-
    implements(eu_reg_2024_1689_art_11_1),
    profile_get(Profile, provider_is_an_sme_including_a_start_up_or_an_smc, SmallProvider),
    provider_size_answer(SmallProvider, Requirement, Result, Citations).

training_answer(true, Requirement, requirement_applies, RequirementCitations) :-
    implements(eu_reg_2024_1689_art_10_1),
    requirement_row(Requirement, _, RequirementCitations).
training_answer(false, _, requirement_applies_to_testing_data_sets_only, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_10_6)]) :-
    implements(eu_reg_2024_1689_art_10_6).

provider_size_answer(true, _, requirement_applies_and_the_simplified_form_may_be_used, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_11_1)]) :-
    implements(eu_reg_2024_1689_art_11_1),
    implements(eu_reg_2024_1689_art_3_14a),
    implements(eu_reg_2024_1689_art_3_14b).
provider_size_answer(false, Requirement, requirement_applies, RequirementCitations) :-
    implements(eu_reg_2024_1689_art_11_1),
    requirement_row(Requirement, _, RequirementCitations).

documentation_element_status(Profile, Element, Result, Citations) :-
    high_risk_requirements_input_problems(Profile, ProfileProblems),
    element_atom_t(Element, IsElement),
    argument_problems(IsElement, element, ElementProblems),
    append(ProfileProblems, ElementProblems, Problems),
    element_answer(Problems, Profile, Element, Result, Citations).

element_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
element_answer([], Profile, Element, Result, Citations) :-
    element_query_keys(QueryKeys),
    completion_status_rule(Profile, QueryKeys, QueryKeys, [], element_ladder(Element), Result, Citations).

element_ladder(Element, Profile, Result, Citations) :-
    element_row(Element, ElementKind, ElementCitations),
    element_kind_answer(ElementKind, Profile, ElementCitations, Result, Citations).

element_kind_answer(unconditional, _, ElementCitations, element_required, ElementCitations) :-
    implements(eu_reg_2024_1689_annex_iv),
    implements(eu_reg_2024_1689_art_13_3).
element_kind_answer(open_condition, _, ElementCitations, element_required_subject_to_an_open_condition, ElementCitations) :-
    implements(eu_reg_2024_1689_annex_iv),
    implements(eu_reg_2024_1689_art_13_3).
element_kind_answer(condition(system_is_a_component_of_products), Profile, ElementCitations, Result, Citations) :-
    implements(eu_reg_2024_1689_annex_iv_1_f),
    profile_get(Profile, system_is_a_component_of_products, ConditionValue),
    condition_answer(ConditionValue, ElementCitations, Result, Citations).
element_kind_answer(condition(pre_determined_changes_to_the_system_and_its_performance), Profile, ElementCitations, Result, Citations) :-
    implements(eu_reg_2024_1689_annex_iv_2_f),
    implements(eu_reg_2024_1689_art_13_3_c),
    profile_get(Profile, pre_determined_changes_to_the_system_and_its_performance, ConditionValue),
    condition_answer(ConditionValue, ElementCitations, Result, Citations).
element_kind_answer(condition(related_to_a_product_covered_by_annex_i_section_a), Profile, ElementCitations, Result, Citations) :-
    implements(eu_reg_2024_1689_art_11_2),
    profile_get(Profile, related_to_a_product_covered_by_annex_i_section_a, ConditionValue),
    condition_answer(ConditionValue, ElementCitations, Result, Citations).

condition_answer(false, ElementCitations, element_not_required, ElementCitations).
condition_answer(true, ElementCitations, element_required, ElementCitations).

decide_high_risk_requirements(requirement_query(Profile, Requirement, AssessmentDate), high_risk_requirements_verdict(Result, Citations)) :-
    high_risk_requirement_status(Profile, Requirement, AssessmentDate, Result, Citations).
decide_high_risk_requirements(element_query(Profile, Element), high_risk_requirements_verdict(Result, Citations)) :-
    documentation_element_status(Profile, Element, Result, Citations).

high_risk_requirements_status(Request, Status) :-
    decide_high_risk_requirements(Request, high_risk_requirements_verdict(Status, _Citations)).

high_risk_requirements_checklist(requirement_query(Profile, _, AssessmentDate), Items) :-
    findall(Requirement, requirement_row(Requirement, _, _), Requirements),
    maplist(requirement_item(Profile, AssessmentDate), Requirements, Items).
high_risk_requirements_checklist(element_query(Profile, _), Items) :-
    findall(Element, element_row(Element, _, _), Elements),
    maplist(element_item(Profile), Elements, Items).

requirement_item(Profile, AssessmentDate, Requirement, item(Requirement, Result, Citations)) :-
    high_risk_requirement_status(Profile, Requirement, AssessmentDate, Result, Citations).

element_item(Profile, Element, item(Element, Result, Citations)) :-
    documentation_element_status(Profile, Element, Result, Citations).

high_risk_requirements_decision_resolvable(Request) :-
    decide_high_risk_requirements(Request, _Verdict).

system_profile(AnnexThree, AnnexOne, PointListed, Purposes, Disproportionate, Training, SmallProvider, AnnexTenComponent, PlacedBefore, SignificantChanges, PublicAuthorities, [attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, AnnexThree), attribute(system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, AnnexOne), attribute(system_listed_under_point_1_a_of_annex_iii, PointListed), attribute(used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, Purposes), attribute(union_or_national_law_considers_the_separate_verification_disproportionate, Disproportionate), attribute(uses_techniques_involving_the_training_of_ai_models_with_data, Training), attribute(provider_is_an_sme_including_a_start_up_or_an_smc, SmallProvider), attribute(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, AnnexTenComponent), attribute(placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, PlacedBefore), attribute(significant_changes_in_design_as_from_the_chapter_iii_date, SignificantChanges), attribute(intended_to_be_used_by_public_authorities, PublicAuthorities)]).

annex_three_profile(Profile) :-
    system_profile(true, false, false, false, false, true, false, false, false, false, false, Profile).

same_citations(Citations, Expected) :-
    sort(Citations, Sorted),
    sort(Expected, Sorted).

test(before_the_general_date_nothing_applies) :-
    annex_three_profile(Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2027, 12, 1), not_applicable_on_date, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(on_the_general_date_the_requirement_applies) :-
    annex_three_profile(Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2027, 12, 2), requirement_applies, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
test(a_system_under_neither_route_is_not_high_risk) :-
    system_profile(false, false, false, false, false, true, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, human_oversight, date(2029, 1, 1), not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_8_1)]).
test(an_annex_i_system_waits_for_august_2028) :-
    system_profile(false, true, false, false, false, true, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, record_keeping, date(2028, 8, 1), not_applicable_on_date, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(an_annex_i_system_is_covered_from_august_2028) :-
    system_profile(false, true, false, false, false, true, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, record_keeping, date(2028, 8, 2), requirement_applies, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_12_1)]).
test(minimum_logging_needs_a_point_1_a_system) :-
    annex_three_profile(Profile),
    high_risk_requirement_status(Profile, minimum_logging_capabilities_for_point_1_a_systems, date(2028, 1, 1), requirement_does_not_apply, [cite(eu_reg_2024_1689_art_12_3)]).
test(minimum_logging_applies_to_a_point_1_a_system) :-
    system_profile(true, false, true, false, false, true, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, minimum_logging_capabilities_for_point_1_a_systems, date(2028, 1, 1), requirement_applies, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_12_3)]).
test(separate_verification_exception_needs_both_conditions) :-
    system_profile(true, false, true, true, true, true, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, separate_verification_by_at_least_two_natural_persons, date(2028, 1, 1), requirement_does_not_apply, [cite(eu_reg_2024_1689_art_14_5)]).
test(separate_verification_applies_without_the_disproportionate_view) :-
    system_profile(true, false, true, true, false, true, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, separate_verification_by_at_least_two_natural_persons, date(2028, 1, 1), requirement_applies, _).
test(an_annex_x_component_has_until_31_december_2030) :-
    system_profile(true, false, false, false, false, true, false, true, false, false, false, Profile),
    high_risk_requirement_status(Profile, human_oversight, date(2030, 12, 30), compliance_required_by_31_december_2030, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_111_1), cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_14_1)]).
test(an_annex_x_component_is_covered_on_31_december_2030) :-
    system_profile(true, false, false, false, false, true, false, true, false, false, false, Profile),
    high_risk_requirement_status(Profile, human_oversight, date(2030, 12, 31), requirement_applies, _).
test(an_unchanged_existing_system_is_not_covered) :-
    system_profile(true, false, false, false, false, true, false, false, true, false, false, Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2029, 1, 1), existing_system_without_significant_changes_not_covered, [cite(eu_reg_2024_1689_art_111_2)]).
test(an_existing_public_authority_system_has_until_2_august_2030) :-
    system_profile(true, false, false, false, false, true, false, false, true, false, true, Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2030, 8, 1), compliance_required_by_2_august_2030, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_111_2), cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
test(an_existing_public_authority_system_is_covered_on_2_august_2030) :-
    system_profile(true, false, false, false, false, true, false, false, true, false, true, Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2030, 8, 2), requirement_applies, _).
test(no_training_reaches_the_testing_data_sets_only) :-
    system_profile(true, false, false, false, false, false, false, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, data_and_data_governance, date(2028, 1, 1), requirement_applies_to_testing_data_sets_only, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_10_6)]).
test(a_small_provider_may_use_the_simplified_form) :-
    system_profile(true, false, false, false, false, true, true, false, false, false, false, Profile),
    high_risk_requirement_status(Profile, technical_documentation, date(2028, 1, 1), requirement_applies_and_the_simplified_form_may_be_used, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_11_1)]).
test(an_empty_profile_asks_for_the_annex_iii_key) :-
    high_risk_requirement_status([], risk_management_system, date(2028, 1, 1), indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii]), []).
test(an_empty_profile_on_a_leap_day_asks_for_the_annex_iii_key) :-
    high_risk_requirement_status([], risk_management_system, date(2028, 2, 29), indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii]), []).
test(an_empty_profile_for_the_separate_verification_asks_for_the_annex_iii_key) :-
    high_risk_requirement_status([], separate_verification_by_at_least_two_natural_persons, date(2028, 2, 29), indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii]), []).
test(an_unsure_design_change_is_referred) :-
    system_profile(true, false, false, false, false, true, false, false, true, unsure, false, Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2029, 1, 1), needs_legal_review(open_textured(significant_changes_in_design_as_from_the_chapter_iii_date, cite(eu_reg_2024_1689_art_111_2)), [inputs_relied_on([significant_changes_in_design_as_from_the_chapter_iii_date - unsure, intended_to_be_used_by_public_authorities - false])]), []).
test(bad_arguments_are_input_problems) :-
    high_risk_requirement_status([], not_a_requirement, date(1500, 2, 29), input_problems([wrong_type(requirement), wrong_type(assessment_date)]), []).
test(an_unbound_requirement_is_an_input_problem) :-
    high_risk_requirement_status([], _, date(2028, 1, 1), input_problems([wrong_type(requirement)]), []).
test(a_duplicate_key_is_an_input_problem) :-
    high_risk_requirement_status([attribute(provider_is_an_sme_including_a_start_up_or_an_smc, true), attribute(provider_is_an_sme_including_a_start_up_or_an_smc, false)], technical_documentation, date(2028, 1, 1), input_problems([duplicate_key(provider_is_an_sme_including_a_start_up_or_an_smc)]), []).
test(exactly_one_answer) :-
    annex_three_profile(Profile),
    findall(Result - Citations, high_risk_requirement_status(Profile, data_and_data_governance, date(2028, 1, 1), Result, Citations), Answers),
    length(Answers, 1).
test(an_element_without_its_condition_is_not_required) :-
    documentation_element_status([attribute(system_is_a_component_of_products, false)], annex_iv_point_1_f, element_not_required, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_f)]).
test(an_element_with_its_condition_is_required) :-
    documentation_element_status([attribute(system_is_a_component_of_products, true)], annex_iv_point_1_f, element_required, _).
test(an_open_element_is_reported) :-
    documentation_element_status([], article_13_3_point_f, element_required_subject_to_an_open_condition, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_f)]).
test(an_unconditional_element_is_settled_on_an_empty_profile) :-
    documentation_element_status([], annex_iv_point_1_a, element_required, _).
test(a_missing_condition_key_is_asked) :-
    documentation_element_status([], article_11_2_information_under_annex_i_section_a_legislation, indeterminate([related_to_a_product_covered_by_annex_i_section_a]), []).
test(an_unbound_element_is_an_input_problem) :-
    documentation_element_status([], _, input_problems([wrong_type(element)]), []).
test(the_checklist_has_a_row_per_requirement) :-
    annex_three_profile(Profile),
    high_risk_requirements_checklist(requirement_query(Profile, risk_management_system, date(2028, 1, 1)), Items),
    length(Items, 9).
test(the_facade_projects_the_status) :-
    annex_three_profile(Profile),
    high_risk_requirements_status(requirement_query(Profile, human_oversight, date(2028, 1, 1)), requirement_applies).

test(on_the_general_date_it_is_not_not_applicable, fail) :-
    annex_three_profile(Profile),
    high_risk_requirement_status(Profile, risk_management_system, date(2027, 12, 2), not_applicable_on_date, _).
test(an_unconditional_element_is_not_open, fail) :-
    documentation_element_status([], annex_iv_point_1_a, element_required_subject_to_an_open_condition, _).
