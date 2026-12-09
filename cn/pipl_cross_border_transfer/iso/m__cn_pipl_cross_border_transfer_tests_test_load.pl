% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_cross_border_transfer_kernel, [pipl_cross_border_transfer_input_problems/2, key_absent/2, key_true/2, key_false/2, key_unsure/2, key_not_true/2, key_not_false/2, relied_pairs/3]).
:- use_module(m__cn_pipl_cross_border_transfer_citations, [citation/2, citation_vocabulary/2, implements/1]).

test(the_verdict_term_carries_status_and_checklist) :-
    Verdict = pipl_cross_border_transfer_verdict(eligible, [item(transfer_condition, condition_met, [cite(cn_pipl_art_38_p1)])]),
    Verdict = pipl_cross_border_transfer_verdict(Status, Checklist),
    Status == eligible,
    Checklist = [item(ItemId, ItemStatus, ItemCitations)],
    ItemId == transfer_condition,
    ItemStatus == condition_met,
    ItemCitations == [cite(cn_pipl_art_38_p1)].
test(the_indeterminate_status_names_one_key) :-
    Result = indeterminate([pinned_text_in_force_at_provision]),
    Result = indeterminate([Key]),
    Key == pinned_text_in_force_at_provision.
test(the_referral_status_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on([necessary_measures_taken - unsure])]),
    Result = needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Input == necessary_measures_taken,
    CitationKey == cn_pipl_art_38_p3,
    Pairs == [necessary_measures_taken - unsure].
test(the_input_problems_status_builds_and_destructures) :-
    Result = input_problems([wrong_type(stored_in_china)]),
    Result = input_problems([wrong_type(Key)]),
    Key == stored_in_china.
test(the_scope_atoms_are_distinct) :-
    dif(in_scope, out_of_scope),
    dif(in_scope, pinned_text_not_applicable),
    dif(out_of_scope, pinned_text_not_applicable).
test(the_transfer_condition_atoms_are_distinct) :-
    dif(condition_met, security_assessment_required),
    dif(condition_met, no_condition_met),
    dif(security_assessment_required, no_condition_met).
test(the_duty_atoms_are_distinct) :-
    dif(store_in_china, not_required),
    dif(requirement_met, requirement_not_met),
    dif(approval_not_required, approval_obtained),
    dif(approval_obtained, provision_prohibited),
    dif(approval_not_required, provision_prohibited),
    dif(listed_recipient, not_listed).
test(the_facade_statuses_are_distinct) :-
    dif(eligible, ineligible),
    dif(eligible, undetermined),
    dif(ineligible, undetermined),
    dif(input_invalid, eligible).
test(the_article_40_citation_is_recorded) :-
    citation(cn_pipl_art_40_p1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_article_39_citation_is_recorded) :-
    citation(cn_pipl_art_39_p1, _).
test(the_handler_definition_is_in_the_vocabulary) :-
    citation_vocabulary(cn_pipl_art_73_p1_i1, Unit),
    Unit == 'cn-pipl-2021#art_73_p1_i1'.
test(a_recorded_key_implements) :-
    implements(cn_pipl_art_41_p1).
test(a_well_formed_profile_has_no_problem) :-
    pipl_cross_border_transfer_input_problems([attribute(pinned_text_in_force_at_provision, true), attribute(necessary_measures_taken, unsure)], Problems),
    Problems == [].
test(a_non_list_profile_is_a_wrong_type) :-
    pipl_cross_border_transfer_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(the_key_readers_read_presence_then_value) :-
    Profile = [attribute(stored_in_china, true), attribute(competent_authority_approved, false), attribute(separate_consent_obtained, unsure)],
    key_true(Profile, stored_in_china),
    key_false(Profile, competent_authority_approved),
    key_unsure(Profile, separate_consent_obtained),
    key_absent(Profile, recipient_on_restriction_list).
test(not_true_holds_once_for_an_absent_key) :-
    findall(found, key_not_true([], security_assessment_passed), Solutions),
    Solutions == [found].
test(not_false_holds_for_a_true_key) :-
    key_not_false([attribute(security_assessment_passed, true)], security_assessment_passed).
test(the_pairs_keep_present_judgements_in_order) :-
    relied_pairs([decides_purposes_and_means, offers_products_or_services_to_individuals_in_china, analyses_or_evaluates_individuals_in_china], [attribute(analyses_or_evaluates_individuals_in_china, unsure), attribute(decides_purposes_and_means, true)], Pairs),
    Pairs == [decides_purposes_and_means - true, analyses_or_evaluates_individuals_in_china - unsure].

test(the_placeholder_key_does_not_implement, fail) :-
    implements(cn_todo_primary_source).
test(not_false_fails_for_a_false_key, fail) :-
    key_not_false([attribute(security_assessment_passed, false)], security_assessment_passed).

cp_test_names([the_verdict_term_carries_status_and_checklist, the_indeterminate_status_names_one_key, the_referral_status_builds_and_destructures, the_input_problems_status_builds_and_destructures, the_scope_atoms_are_distinct, the_transfer_condition_atoms_are_distinct, the_duty_atoms_are_distinct, the_facade_statuses_are_distinct, the_article_40_citation_is_recorded, the_article_39_citation_is_recorded, the_handler_definition_is_in_the_vocabulary, a_recorded_key_implements, a_well_formed_profile_has_no_problem, a_non_list_profile_is_a_wrong_type, the_key_readers_read_presence_then_value, not_true_holds_once_for_an_absent_key, not_false_holds_for_a_true_key, the_pairs_keep_present_judgements_in_order]).
cp_test_fail_names([the_placeholder_key_does_not_implement, not_false_fails_for_a_false_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
