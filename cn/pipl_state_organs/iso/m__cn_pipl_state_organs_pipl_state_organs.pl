% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_pipl_state_organs, [decide_pipl_state_organs/2, pipl_state_organs_status/2, pipl_state_organs_checklist/2, pipl_state_organs_decision_resolvable/1, pipl_state_organs_status_values/1, state_organ_rules_apply/3, statutory_bounds/3, notice_duty/3, storage_and_provision_abroad/3, pinned_text_not_applicable/0, applies_to_state_organ/0, applies_to_authorised_organisation/0, section_not_applicable/0, within_article_34/0, outside_article_34/0, notice_owed/0, notice_not_owed/0, store_within_china/0, provision_abroad_not_permitted/0, security_assessment_required/0, provision_abroad_after_security_assessment/0, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).

pipl_state_organs_status_values([pinned_text_not_applicable, applies_to_state_organ, applies_to_authorised_organisation, section_not_applicable]).

pinned_text_not_applicable.

applies_to_state_organ.

applies_to_authorised_organisation.

section_not_applicable.

within_article_34.

outside_article_34.

notice_owed.

notice_not_owed.

store_within_china.

provision_abroad_not_permitted.

security_assessment_required.

provision_abroad_after_security_assessment.

indeterminate([MissingKey]) :-
    atom(MissingKey).

needs_legal_review(open_textured(KeyName, CitationTerm), [inputs_relied_on(Pairs)]) :-
    open_textured(KeyName, CitationTerm),
    inputs_relied_on(Pairs).

open_textured(KeyName, cite(CitationKey)) :-
    atom(KeyName),
    atom(CitationKey).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([Problem|Problems]) :-
    clausal_is_list([Problem|Problems]).

wrong_type(KeyName) :-
    atom(KeyName).

duplicate_key(KeyName) :-
    atom(KeyName).

key_state(Profile, KeyName, absent) :-
    profile_lacks(Profile, KeyName).
key_state(Profile, KeyName, Value) :-
    profile_get(Profile, KeyName, Value).

state_organ_rules_apply(Profile, Result, Citations) :-
    pipl_state_organs_input_problems(Profile, Problems),
    state_organ_rules_apply_checked(Problems, Profile, Result, Citations).

state_organ_rules_apply_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).
state_organ_rules_apply_checked([], Profile, Result, Citations) :-
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    key_state(Profile, handler_category, HandlerState),
    key_state(Profile, processing_for_statutory_duties, DutiesState),
    state_organ_rules_apply_ladder(TextState, HandlerState, DutiesState, Result, Citations).

state_organ_rules_apply_ladder(absent, _, _, indeterminate([pinned_text_in_force_on_reference_day]), []) :-
    implements(cn_pipl_art_33_p1).
state_organ_rules_apply_ladder(false, _, _, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_33_p1).
state_organ_rules_apply_ladder(true, absent, _, indeterminate([handler_category]), []) :-
    implements(cn_pipl_art_33_p1).
state_organ_rules_apply_ladder(true, state_organ, _, applies_to_state_organ, [cite(cn_pipl_art_33_p1)]) :-
    implements(cn_pipl_art_33_p1).
state_organ_rules_apply_ladder(true, other_handler, _, section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_33_p1).
state_organ_rules_apply_ladder(true, authorised_public_affairs_organisation, false, section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_37_p1).
state_organ_rules_apply_ladder(true, authorised_public_affairs_organisation, absent, indeterminate([processing_for_statutory_duties]), []) :-
    implements(cn_pipl_art_37_p1).
state_organ_rules_apply_ladder(true, authorised_public_affairs_organisation, true, applies_to_authorised_organisation, [cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_37_p1).

duty_reach(other_handler, _, not_reached) :-
    implements(cn_pipl_art_33_p1).
duty_reach(state_organ, false, not_reached) :-
    implements(cn_pipl_art_33_p1).
duty_reach(authorised_public_affairs_organisation, false, not_reached) :-
    implements(cn_pipl_art_37_p1).
duty_reach(absent, false, not_reached) :-
    implements(cn_pipl_art_33_p1).
duty_reach(absent, true, missing(handler_category)) :-
    implements(cn_pipl_art_33_p1).
duty_reach(absent, absent, missing(handler_category)) :-
    implements(cn_pipl_art_33_p1).
duty_reach(state_organ, absent, missing(processing_for_statutory_duties)) :-
    implements(cn_pipl_art_33_p1).
duty_reach(authorised_public_affairs_organisation, absent, missing(processing_for_statutory_duties)) :-
    implements(cn_pipl_art_37_p1).
duty_reach(state_organ, true, reached) :-
    implements(cn_pipl_art_33_p1).
duty_reach(authorised_public_affairs_organisation, true, reached) :-
    implements(cn_pipl_art_37_p1).

statutory_bounds(Profile, Result, Citations) :-
    pipl_state_organs_input_problems(Profile, Problems),
    statutory_bounds_checked(Problems, Profile, Result, Citations).

statutory_bounds_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).
statutory_bounds_checked([], Profile, Result, Citations) :-
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    key_state(Profile, handler_category, HandlerState),
    key_state(Profile, processing_for_statutory_duties, DutiesState),
    key_state(Profile, within_statutory_authority_and_procedure, AuthorityState),
    key_state(Profile, within_necessary_scope_and_limit, NecessityState),
    duty_reach(HandlerState, DutiesState, ReachState),
    statutory_bounds_ladder(TextState, ReachState, AuthorityState, NecessityState, Result, Citations).

statutory_bounds_ladder(absent, _, _, _, indeterminate([pinned_text_in_force_on_reference_day]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_ladder(false, _, _, _, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_ladder(true, not_reached, _, _, section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_ladder(true, missing(MissingKey), _, _, indeterminate([MissingKey]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_ladder(true, reached, AuthorityState, NecessityState, Result, Citations) :-
    implements(cn_pipl_art_34_p1),
    statutory_bounds_reached(AuthorityState, NecessityState, Result, Citations).

statutory_bounds_reached(false, _, outside_article_34, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(true, false, outside_article_34, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(absent, false, outside_article_34, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(absent, true, indeterminate([within_statutory_authority_and_procedure]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(absent, unsure, indeterminate([within_statutory_authority_and_procedure]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(absent, absent, indeterminate([within_statutory_authority_and_procedure]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(true, absent, indeterminate([within_necessary_scope_and_limit]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(true, unsure, needs_legal_review(open_textured(within_necessary_scope_and_limit, cite(cn_pipl_art_34_p1)), [inputs_relied_on([within_necessary_scope_and_limit - unsure])]), []) :-
    implements(cn_pipl_art_34_p1).
statutory_bounds_reached(true, true, within_article_34, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_34_p1).

notice_duty(Profile, Result, Citations) :-
    pipl_state_organs_input_problems(Profile, Problems),
    notice_duty_checked(Problems, Profile, Result, Citations).

notice_duty_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).
notice_duty_checked([], Profile, Result, Citations) :-
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    key_state(Profile, handler_category, HandlerState),
    key_state(Profile, processing_for_statutory_duties, DutiesState),
    key_state(Profile, article_18_1_case, ArticleEighteenState),
    key_state(Profile, notice_would_hinder_statutory_duties, HindranceState),
    duty_reach(HandlerState, DutiesState, ReachState),
    notice_duty_ladder(TextState, ReachState, ArticleEighteenState, HindranceState, Result, Citations).

notice_duty_ladder(absent, _, _, _, indeterminate([pinned_text_in_force_on_reference_day]), []) :-
    implements(cn_pipl_art_35_p1).
notice_duty_ladder(false, _, _, _, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_35_p1).
notice_duty_ladder(true, not_reached, _, _, section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_35_p1).
notice_duty_ladder(true, missing(MissingKey), _, _, indeterminate([MissingKey]), []) :-
    implements(cn_pipl_art_35_p1).
notice_duty_ladder(true, reached, ArticleEighteenState, HindranceState, Result, Citations) :-
    implements(cn_pipl_art_35_p1),
    notice_duty_reached(ArticleEighteenState, HindranceState, Result, Citations).

notice_duty_reached(true, _, notice_not_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_18_p1).
notice_duty_reached(false, true, notice_not_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_35_p1).
notice_duty_reached(absent, true, notice_not_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_35_p1).
notice_duty_reached(absent, false, indeterminate([article_18_1_case]), []) :-
    implements(cn_pipl_art_18_p1).
notice_duty_reached(absent, unsure, indeterminate([article_18_1_case]), []) :-
    implements(cn_pipl_art_18_p1).
notice_duty_reached(absent, absent, indeterminate([article_18_1_case]), []) :-
    implements(cn_pipl_art_18_p1).
notice_duty_reached(false, absent, indeterminate([notice_would_hinder_statutory_duties]), []) :-
    implements(cn_pipl_art_35_p1).
notice_duty_reached(false, unsure, needs_legal_review(open_textured(notice_would_hinder_statutory_duties, cite(cn_pipl_art_35_p1)), [inputs_relied_on([notice_would_hinder_statutory_duties - unsure])]), []) :-
    implements(cn_pipl_art_35_p1).
notice_duty_reached(false, false, notice_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_35_p1).

storage_reach(other_handler, _, not_reached) :-
    implements(cn_pipl_art_33_p1).
storage_reach(authorised_public_affairs_organisation, false, not_reached) :-
    implements(cn_pipl_art_37_p1).
storage_reach(absent, _, missing(handler_category)) :-
    implements(cn_pipl_art_33_p1).
storage_reach(authorised_public_affairs_organisation, absent, missing(processing_for_statutory_duties)) :-
    implements(cn_pipl_art_37_p1).
storage_reach(authorised_public_affairs_organisation, true, reached) :-
    implements(cn_pipl_art_37_p1).
storage_reach(state_organ, _, reached) :-
    implements(cn_pipl_art_36_p1).

storage_and_provision_abroad(Profile, Result, Citations) :-
    pipl_state_organs_input_problems(Profile, Problems),
    storage_and_provision_abroad_checked(Problems, Profile, Result, Citations).

storage_and_provision_abroad_checked([Problem|Problems], _, input_problems([Problem|Problems]), []).
storage_and_provision_abroad_checked([], Profile, Result, Citations) :-
    key_state(Profile, pinned_text_in_force_on_reference_day, TextState),
    key_state(Profile, handler_category, HandlerState),
    key_state(Profile, processing_for_statutory_duties, DutiesState),
    key_state(Profile, provision_abroad_intended, IntendedState),
    key_state(Profile, provision_abroad_truly_necessary, NecessityState),
    key_state(Profile, security_assessment_conducted, AssessmentState),
    storage_reach(HandlerState, DutiesState, ReachState),
    storage_ladder(TextState, ReachState, IntendedState, NecessityState, AssessmentState, Result, Citations).

storage_ladder(absent, _, _, _, _, indeterminate([pinned_text_in_force_on_reference_day]), []) :-
    implements(cn_pipl_art_36_p1).
storage_ladder(false, _, _, _, _, pinned_text_not_applicable, []) :-
    implements(cn_pipl_art_36_p1).
storage_ladder(true, not_reached, _, _, _, section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_36_p1).
storage_ladder(true, missing(MissingKey), _, _, _, indeterminate([MissingKey]), []) :-
    implements(cn_pipl_art_36_p1).
storage_ladder(true, reached, IntendedState, NecessityState, AssessmentState, Result, Citations) :-
    implements(cn_pipl_art_36_p1),
    storage_reached(IntendedState, NecessityState, AssessmentState, Result, Citations).

storage_reached(false, _, _, store_within_china, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_36_p1).
storage_reached(absent, _, _, indeterminate([provision_abroad_intended]), []) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, false, _, provision_abroad_not_permitted, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, absent, _, indeterminate([provision_abroad_truly_necessary]), []) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, true, absent, indeterminate([security_assessment_conducted]), []) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, unsure, absent, indeterminate([security_assessment_conducted]), []) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, unsure, true, needs_legal_review(open_textured(provision_abroad_truly_necessary, cite(cn_pipl_art_36_p1)), [inputs_relied_on([provision_abroad_truly_necessary - unsure])]), []) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, unsure, false, needs_legal_review(open_textured(provision_abroad_truly_necessary, cite(cn_pipl_art_36_p1)), [inputs_relied_on([provision_abroad_truly_necessary - unsure])]), []) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, true, true, provision_abroad_after_security_assessment, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_36_p1).
storage_reached(true, true, false, security_assessment_required, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]) :-
    implements(cn_pipl_art_36_p1).

decide_pipl_state_organs(Profile, pipl_state_organs_verdict(Status, Citations)) :-
    state_organ_rules_apply(Profile, Status, Citations).

pipl_state_organs_status(Profile, Status) :-
    decide_pipl_state_organs(Profile, pipl_state_organs_verdict(Status, _Citations)).

pipl_state_organs_checklist(Profile, [item(section_coverage, CoverageResult, CoverageCitations), item(statutory_authority_and_necessity, BoundsResult, BoundsCitations), item(duty_to_inform, NoticeResult, NoticeCitations), item(storage_within_territory, StorageResult, StorageCitations)]) :-
    state_organ_rules_apply(Profile, CoverageResult, CoverageCitations),
    statutory_bounds(Profile, BoundsResult, BoundsCitations),
    notice_duty(Profile, NoticeResult, NoticeCitations),
    storage_and_provision_abroad(Profile, StorageResult, StorageCitations).

pipl_state_organs_decision_resolvable(Profile) :-
    decide_pipl_state_organs(Profile, _Verdict).

test(coverage_empty_profile_names_the_text_key) :-
    findall(Result - Citations, state_organ_rules_apply([], Result, Citations), Answers),
    Answers == [indeterminate([pinned_text_in_force_on_reference_day]) - []].
test(coverage_text_not_in_force) :-
    findall(Result - Citations, state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, false), attribute(handler_category, other_handler)], Result, Citations), Answers),
    Answers == [pinned_text_not_applicable - []].
test(coverage_handler_absent) :-
    state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true)], indeterminate([handler_category]), []).
test(coverage_state_organ_whatever_the_purpose) :-
    findall(Result - Citations, state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, false)], Result, Citations), Answers),
    Answers == [applies_to_state_organ - [cite(cn_pipl_art_33_p1)]].
test(coverage_other_handler) :-
    state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, other_handler)], section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_37_p1)]).
test(coverage_authorised_not_for_duties) :-
    state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(processing_for_statutory_duties, false)], section_not_applicable, _).
test(coverage_authorised_duties_absent) :-
    state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation)], indeterminate([processing_for_statutory_duties]), []).
test(coverage_authorised_for_duties) :-
    findall(Result - Citations, state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(processing_for_statutory_duties, true)], Result, Citations), Answers),
    Answers == [applies_to_authorised_organisation - [cite(cn_pipl_art_37_p1)]].
test(bounds_other_handler_settles_before_other_keys) :-
    findall(Result - Citations, statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, other_handler)], Result, Citations), Answers),
    Answers == [section_not_applicable - [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_34_p1), cite(cn_pipl_art_37_p1)]].
test(bounds_not_for_duties_with_handler_absent) :-
    statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true), attribute(processing_for_statutory_duties, false)], section_not_applicable, _).
test(bounds_handler_named_before_duties) :-
    statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true)], indeterminate([handler_category]), []).
test(bounds_authority_false_decides_over_unsure) :-
    statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, false), attribute(within_necessary_scope_and_limit, unsure)], outside_article_34, _).
test(bounds_authority_named_before_referral) :-
    statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_necessary_scope_and_limit, unsure)], indeterminate([within_statutory_authority_and_procedure]), []).
test(bounds_necessity_unsure_referred) :-
    findall(Result - Citations, statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, unsure)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(within_necessary_scope_and_limit, cite(cn_pipl_art_34_p1)), [inputs_relied_on([within_necessary_scope_and_limit - unsure])]) - []].
test(bounds_within) :-
    findall(Result, statutory_bounds([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true)], Result, _), Results),
    Results == [within_article_34].
test(notice_article_18_decides_over_unsure) :-
    notice_duty([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(article_18_1_case, true), attribute(notice_would_hinder_statutory_duties, unsure)], notice_not_owed, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_35_p1), cite(cn_pipl_art_37_p1)]).
test(notice_article_18_named_before_referral) :-
    notice_duty([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(notice_would_hinder_statutory_duties, unsure)], indeterminate([article_18_1_case]), []).
test(notice_hindrance_unsure_referred) :-
    notice_duty([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, unsure)], needs_legal_review(open_textured(notice_would_hinder_statutory_duties, cite(cn_pipl_art_35_p1)), [inputs_relied_on([notice_would_hinder_statutory_duties - unsure])]), []).
test(notice_owed) :-
    findall(Result, notice_duty([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false)], Result, _), Results),
    Results == [notice_owed].
test(storage_state_organ_whatever_the_purpose) :-
    storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_intended, false)], store_within_china, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]).
test(storage_authorised_duties_absent) :-
    storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(provision_abroad_intended, false)], indeterminate([processing_for_statutory_duties]), []).
test(storage_not_truly_necessary) :-
    storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, false)], provision_abroad_not_permitted, _).
test(storage_assessment_named_before_referral) :-
    storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, unsure)], indeterminate([security_assessment_conducted]), []).
test(storage_necessity_unsure_referred) :-
    storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, unsure), attribute(security_assessment_conducted, false)], needs_legal_review(open_textured(provision_abroad_truly_necessary, cite(cn_pipl_art_36_p1)), [inputs_relied_on([provision_abroad_truly_necessary - unsure])]), []).
test(storage_after_assessment) :-
    findall(Result, storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, true), attribute(security_assessment_conducted, true)], Result, _), Results),
    Results == [provision_abroad_after_security_assessment].
test(storage_assessment_required) :-
    storage_and_provision_abroad([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, true), attribute(security_assessment_conducted, false)], security_assessment_required, _).
test(input_unknown_key) :-
    findall(Result - Citations, notice_duty([attribute(colour, blue)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(colour)]) - []].
test(input_duplicate_key) :-
    statutory_bounds([attribute(handler_category, state_organ), attribute(handler_category, state_organ)], input_problems([duplicate_key(handler_category)]), []).
test(input_crisp_key_given_unsure) :-
    storage_and_provision_abroad([attribute(provision_abroad_intended, unsure)], input_problems([wrong_type(provision_abroad_intended)]), []).
test(input_not_an_attribute_list) :-
    state_organ_rules_apply(not_a_list, input_problems([wrong_type(profile)]), []).
test(input_unbound_profile) :-
    findall(Result, state_organ_rules_apply(_, Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(facade_verdict_carries_the_coverage_answer) :-
    decide_pipl_state_organs([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ)], pipl_state_organs_verdict(applies_to_state_organ, [cite(cn_pipl_art_33_p1)])).
test(facade_checklist_has_one_row_per_article) :-
    pipl_state_organs_checklist([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, other_handler)], Items),
    length(Items, 4),
    member(item(storage_within_territory, section_not_applicable, [cite(cn_pipl_art_33_p1), cite(cn_pipl_art_36_p1), cite(cn_pipl_art_37_p1)]), Items).

test(coverage_authorised_is_not_a_state_organ, fail) :-
    state_organ_rules_apply([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(processing_for_statutory_duties, true)], applies_to_state_organ, _).
test(notice_owed_is_not_not_owed, fail) :-
    notice_duty([attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false)], notice_not_owed, _).
