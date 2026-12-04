% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_queries, [gdpr_representative_in_the_union_profile_keys/1, gdpr_representative_in_the_union_what_if/4, scope_not_settled/0, no_representative_duty/0, no_representative_designated/0, not_established_in_a_member_state/0, established_in_a_member_state_of_the_data_subjects/0, not_established_in_a_member_state_of_the_data_subjects/0, mandate_does_not_meet_article_27_4/0, mandate_meets_article_27_4/0, outside_article_27_4/0, named_in_article_27_4/0, not_named_not_excluded/0, legal_action_not_barred/0, article_27_5_not_reached/0, representative_result/2, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [gdpr_representative_in_the_union_status/2]).

gdpr_representative_in_the_union_profile_keys([representative_requirement, representative_designated, representative_member_state, data_subject_member_states, mandate_covers_supervisory_authorities, mandate_covers_data_subjects, mandate_covers_all_issues_related_to_processing, issue_related_to_processing, addresser]).

gdpr_representative_in_the_union_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_representative_in_the_union_status(Hypothesis, NewStatus).

override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([attribute(ItemKey, ItemValue)|Items], Key, Value, [attribute(ItemKey, ItemValue)|Hypothesis]) :-
    ItemKey \== Key,
    override_attribute(Items, Key, Value, Hypothesis).
override_attribute([attribute(ItemKey, _)|Items], Key, Value, [attribute(Key, Value)|Hypothesis]) :-
    ItemKey == Key,
    drop_attribute(Items, Key, Hypothesis).

drop_attribute([], _, []).
drop_attribute([attribute(ItemKey, ItemValue)|Items], Key, [attribute(ItemKey, ItemValue)|Kept]) :-
    ItemKey \== Key,
    drop_attribute(Items, Key, Kept).
drop_attribute([attribute(ItemKey, _)|Items], Key, Kept) :-
    ItemKey == Key,
    drop_attribute(Items, Key, Kept).

scope_not_settled.

no_representative_duty.

no_representative_designated.

not_established_in_a_member_state.

established_in_a_member_state_of_the_data_subjects.

not_established_in_a_member_state_of_the_data_subjects.

mandate_does_not_meet_article_27_4.

mandate_meets_article_27_4.

outside_article_27_4.

named_in_article_27_4.

not_named_not_excluded.

legal_action_not_barred.

article_27_5_not_reached.

outcome_atom(scope_not_settled).
outcome_atom(no_representative_duty).
outcome_atom(no_representative_designated).
outcome_atom(not_established_in_a_member_state).
outcome_atom(established_in_a_member_state_of_the_data_subjects).
outcome_atom(not_established_in_a_member_state_of_the_data_subjects).
outcome_atom(mandate_does_not_meet_article_27_4).
outcome_atom(mandate_meets_article_27_4).
outcome_atom(outside_article_27_4).
outcome_atom(named_in_article_27_4).
outcome_atom(not_named_not_excluded).

legal_action_atom(legal_action_not_barred).
legal_action_atom(article_27_5_not_reached).

representative_result(Outcome, LegalAction) :-
    outcome_atom(Outcome),
    legal_action_atom(LegalAction).

indeterminate([Key]) :-
    gdpr_representative_in_the_union_profile_keys(Keys),
    member(Key, Keys).

needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]) :-
    open_textured(Key, Citation),
    inputs_relied_on(Pairs).

open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)).
open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([_|_]).

wrong_type(profile).
wrong_type(Key) :-
    gdpr_representative_in_the_union_profile_keys(Keys),
    member(Key, Keys).

duplicate_key(Key) :-
    gdpr_representative_in_the_union_profile_keys(Keys),
    member(Key, Keys).

test(the_profile_keys_are_the_nine_contract_keys) :-
    gdpr_representative_in_the_union_profile_keys(ContractKeys),
    length(ContractKeys, 9),
    ContractKeys = [representative_requirement|_].
test(the_input_check_names_a_wrong_addresser) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, banana)], [wrong_type(addresser)]).
test(a_named_addresser_has_no_problem) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject)], []).
test(a_final_answer_shape_is_recognised) :-
    representative_result(mandate_meets_article_27_4, legal_action_not_barred).
test(a_referral_shape_is_recognised) :-
    needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([issue_related_to_processing - unsure])]).
test(an_override_replaces_a_present_key_once) :-
    findall(Hypothesis, override_attribute([attribute(addresser, data_subject), attribute(representative_designated, true)], addresser, other_addresser, Hypothesis), Hypotheses),
    Hypotheses == [[attribute(addresser, other_addresser), attribute(representative_designated, true)]].
test(an_override_adds_an_absent_key) :-
    override_attribute([attribute(representative_designated, true)], addresser, data_subject, Hypothesis),
    Hypothesis == [attribute(representative_designated, true), attribute(addresser, data_subject)].

test(a_named_addresser_is_not_wrong_type, fail) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject)], [wrong_type(addresser)]).
test(a_synonym_is_not_an_outcome, fail) :-
    representative_result(compliant, legal_action_not_barred).
test(a_crisp_key_is_not_open_textured, fail) :-
    open_textured(representative_designated, _).
