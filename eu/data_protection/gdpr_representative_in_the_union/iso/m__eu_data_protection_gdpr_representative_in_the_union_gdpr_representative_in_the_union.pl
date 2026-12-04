% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [representative_establishment_check/3, representative_mandate_check/3, representative_addressable_by/3, decide_gdpr_representative_in_the_union/2, gdpr_representative_in_the_union_status/2, gdpr_representative_in_the_union_checklist/2, gdpr_representative_in_the_union_decision_resolvable/1, gdpr_representative_in_the_union_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

gdpr_representative_in_the_union_status_values([scope_not_settled, no_representative_duty, no_representative_designated, not_established_in_a_member_state, established_in_a_member_state_of_the_data_subjects, not_established_in_a_member_state_of_the_data_subjects, mandate_does_not_meet_article_27_4, mandate_meets_article_27_4, outside_article_27_4, named_in_article_27_4, not_named_not_excluded, legal_action_not_barred, article_27_5_not_reached]).

requirement_value_step(required, passed, cite(eu_reg_2016_679_art_27_1)).
requirement_value_step(not_reached, decides(scope_not_settled), cite(eu_reg_2016_679_art_27_1)).
requirement_value_step(exempt_art27_2_a, decides(no_representative_duty), cite(eu_reg_2016_679_art_27_1)).
requirement_value_step(exempt_art27_2_b, decides(no_representative_duty), cite(eu_reg_2016_679_art_27_1)).
requirement_value_step(not_applicable, decides(no_representative_duty), cite(eu_reg_2016_679_art_27_1)).

designation_value_step(true, passed, cite(eu_reg_2016_679_art_27_1)).
designation_value_step(false, decides(no_representative_designated), cite(eu_reg_2016_679_art_27_1)).

member_state(austria, cite(eu_reg_2016_679_art_27_3)).
member_state(belgium, cite(eu_reg_2016_679_art_27_3)).
member_state(bulgaria, cite(eu_reg_2016_679_art_27_3)).
member_state(croatia, cite(eu_reg_2016_679_art_27_3)).
member_state(cyprus, cite(eu_reg_2016_679_art_27_3)).
member_state(czechia, cite(eu_reg_2016_679_art_27_3)).
member_state(denmark, cite(eu_reg_2016_679_art_27_3)).
member_state(estonia, cite(eu_reg_2016_679_art_27_3)).
member_state(finland, cite(eu_reg_2016_679_art_27_3)).
member_state(france, cite(eu_reg_2016_679_art_27_3)).
member_state(germany, cite(eu_reg_2016_679_art_27_3)).
member_state(greece, cite(eu_reg_2016_679_art_27_3)).
member_state(hungary, cite(eu_reg_2016_679_art_27_3)).
member_state(ireland, cite(eu_reg_2016_679_art_27_3)).
member_state(italy, cite(eu_reg_2016_679_art_27_3)).
member_state(latvia, cite(eu_reg_2016_679_art_27_3)).
member_state(lithuania, cite(eu_reg_2016_679_art_27_3)).
member_state(luxembourg, cite(eu_reg_2016_679_art_27_3)).
member_state(malta, cite(eu_reg_2016_679_art_27_3)).
member_state(netherlands, cite(eu_reg_2016_679_art_27_3)).
member_state(poland, cite(eu_reg_2016_679_art_27_3)).
member_state(portugal, cite(eu_reg_2016_679_art_27_3)).
member_state(romania, cite(eu_reg_2016_679_art_27_3)).
member_state(slovakia, cite(eu_reg_2016_679_art_27_3)).
member_state(slovenia, cite(eu_reg_2016_679_art_27_3)).
member_state(spain, cite(eu_reg_2016_679_art_27_3)).
member_state(sweden, cite(eu_reg_2016_679_art_27_3)).

representative_state_failure(not_in_a_member_state, decides(not_established_in_a_member_state), cite(eu_reg_2016_679_art_27_3)).

establishment_truth_step(true, decides(established_in_a_member_state_of_the_data_subjects), cite(eu_reg_2016_679_art_27_3)).
establishment_truth_step(false, decides(not_established_in_a_member_state_of_the_data_subjects), cite(eu_reg_2016_679_art_27_3)).

mandate_element(mandate_covers_supervisory_authorities, cite(eu_reg_2016_679_art_27_4)).
mandate_element(mandate_covers_data_subjects, cite(eu_reg_2016_679_art_27_4)).
mandate_element(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)).

issue_value_step(true, passed, cite(eu_reg_2016_679_art_27_4)).
issue_value_step(false, decides(outside_article_27_4), cite(eu_reg_2016_679_art_27_4)).
issue_value_step(unsure, judgement(issue_related_to_processing), cite(eu_reg_2016_679_art_27_4)).

addresser_value_step(supervisory_authority, decides(named_in_article_27_4), cite(eu_reg_2016_679_art_27_4)).
addresser_value_step(data_subject, decides(named_in_article_27_4), cite(eu_reg_2016_679_art_27_4)).
addresser_value_step(other_addresser, decides(not_named_not_excluded), cite(eu_reg_2016_679_art_27_4)).

step_legal_action(1, article_27_5_not_reached, cite(eu_reg_2016_679_art_27_1)).
step_legal_action(2, article_27_5_not_reached, cite(eu_reg_2016_679_art_27_1)).
step_legal_action(3, legal_action_not_barred, cite(eu_reg_2016_679_art_27_5)).
step_legal_action(4, legal_action_not_barred, cite(eu_reg_2016_679_art_27_5)).

final_citations(establishment, [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]).
final_citations(mandate, [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).
final_citations(addressable, [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).

referral_citation(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)).
referral_citation(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)).

query_keys(establishment, [representative_requirement, representative_designated, representative_member_state, data_subject_member_states]).
query_keys(mandate, [representative_requirement, representative_designated, mandate_covers_supervisory_authorities, mandate_covers_data_subjects, mandate_covers_all_issues_related_to_processing]).
query_keys(addressable, [representative_requirement, representative_designated, issue_related_to_processing, addresser]).

key_reading(Profile, Key, present(Value)) :-
    profile_get(Profile, Key, Value).
key_reading(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

key_readings(_, [], []).
key_readings(Profile, [Key|Keys], [Key - Reading|Readings]) :-
    key_reading(Profile, Key, Reading),
    key_readings(Profile, Keys, Readings).

relied_pairs([], _, []).
relied_pairs([Key|Keys], Profile, Pairs) :-
    key_reading(Profile, Key, Reading),
    relied_pairs(Keys, Profile, LaterPairs),
    add_pair(Reading, Key, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(present(Value), Key, Pairs, [Key - Value|Pairs]).

requirement_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_1),
    key_reading(Profile, representative_requirement, Reading),
    requirement_reading_step(Reading, Result).

requirement_reading_step(absent, absent(representative_requirement)).
requirement_reading_step(present(Value), Result) :-
    implements(eu_reg_2016_679_art_27_1),
    requirement_value_step(Value, Result, _Citation).

designation_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_1),
    key_reading(Profile, representative_designated, Reading),
    designation_reading_step(Reading, Result).

designation_reading_step(absent, absent(representative_designated)).
designation_reading_step(present(Value), Result) :-
    implements(eu_reg_2016_679_art_27_1),
    designation_value_step(Value, Result, _Citation).

member_state_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_3),
    implements(eu_reg_2016_679_art_4_17),
    key_reading(Profile, representative_member_state, Reading),
    member_state_reading_step(Reading, Result).

member_state_reading_step(absent, absent(representative_member_state)).
member_state_reading_step(present(State), Result) :-
    implements(eu_reg_2016_679_art_27_3),
    representative_state_failure(State, Result, _Citation).
member_state_reading_step(present(State), passed) :-
    implements(eu_reg_2016_679_art_27_3),
    member_state(State, _Citation).

data_subject_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_3),
    key_reading(Profile, data_subject_member_states, Reading),
    data_subject_reading_step(Reading, Profile, Result).

data_subject_reading_step(absent, _, absent(data_subject_member_states)).
data_subject_reading_step(present(States), Profile, Result) :-
    implements(eu_reg_2016_679_art_27_3),
    profile_get(Profile, representative_member_state, State),
    memberd_t(State, States, Truth),
    establishment_truth_step(Truth, Result, _Citation).

mandate_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_4),
    findall(Element, mandate_element(Element, _), Elements),
    key_readings(Profile, Elements, KeyReadings),
    pairs_values(KeyReadings, Readings),
    memberd_t(present(false), Readings, AnyFalse),
    mandate_falsity_step(AnyFalse, KeyReadings, Result).

mandate_falsity_step(true, _, decides(mandate_does_not_meet_article_27_4)).
mandate_falsity_step(false, KeyReadings, Result) :-
    implements(eu_reg_2016_679_art_27_4),
    mandate_scan(KeyReadings, Result).

mandate_scan([], decides(mandate_meets_article_27_4)).
mandate_scan([Key - absent|_], absent(Key)).
mandate_scan([_ - present(true)|Remaining], Result) :-
    implements(eu_reg_2016_679_art_27_4),
    mandate_scan(Remaining, Result).
mandate_scan([Key - present(unsure)|_], judgement(Key)).

issue_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_4),
    key_reading(Profile, issue_related_to_processing, Reading),
    issue_reading_step(Reading, Result).

issue_reading_step(absent, absent(issue_related_to_processing)).
issue_reading_step(present(Value), Result) :-
    implements(eu_reg_2016_679_art_27_4),
    issue_value_step(Value, Result, _Citation).

addresser_step(Profile, Result) :-
    implements(eu_reg_2016_679_art_27_4),
    key_reading(Profile, addresser, Reading),
    addresser_reading_step(Reading, Result).

addresser_reading_step(absent, absent(addresser)).
addresser_reading_step(present(Value), Result) :-
    implements(eu_reg_2016_679_art_27_4),
    addresser_value_step(Value, Result, _Citation).

step_result(_, 1, Profile, Result) :-
    requirement_step(Profile, Result).
step_result(_, 2, Profile, Result) :-
    designation_step(Profile, Result).
step_result(establishment, 3, Profile, Result) :-
    member_state_step(Profile, Result).
step_result(establishment, 4, Profile, Result) :-
    data_subject_step(Profile, Result).
step_result(establishment, 5, _, end).
step_result(mandate, 3, Profile, Result) :-
    mandate_step(Profile, Result).
step_result(mandate, 4, _, end).
step_result(addressable, 3, Profile, Result) :-
    issue_step(Profile, Result).
step_result(addressable, 4, Profile, Result) :-
    addresser_step(Profile, Result).
step_result(addressable, 5, _, end).

walk(Query, Profile, Step, Pending, Answer) :-
    step_result(Query, Step, Profile, StepResult),
    walk_on(StepResult, Query, Profile, Step, Pending, Answer).

walk_on(passed, Query, Profile, Step, Pending, Answer) :-
    succ(Step, NextStep),
    walk(Query, Profile, NextStep, Pending, Answer).
walk_on(decides(Outcome), _, _, Step, none, decided(Step, Outcome)).
walk_on(decides(_), _, _, _, judgement(Key), open(Key)).
walk_on(absent(Key), _, _, _, _, missing(Key)).
walk_on(judgement(Key), Query, Profile, Step, none, Answer) :-
    succ(Step, NextStep),
    walk(Query, Profile, NextStep, judgement(Key), Answer).
walk_on(judgement(_), Query, Profile, Step, judgement(Key), Answer) :-
    succ(Step, NextStep),
    walk(Query, Profile, NextStep, judgement(Key), Answer).
walk_on(end, _, _, _, judgement(Key), open(Key)).

answer_result(missing(Key), _, _, indeterminate([Key]), []).
answer_result(open(Key), Query, Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    referral_citation(Key, Citation),
    query_keys(Query, Keys),
    relied_pairs(Keys, Profile, Pairs).
answer_result(decided(Step, Outcome), Query, _, representative_result(Outcome, LegalAction), Citations) :-
    step_legal_action(Step, LegalAction, _Citation),
    legal_action_citations(LegalAction, Query, Citations).

legal_action_citations(article_27_5_not_reached, _, []).
legal_action_citations(legal_action_not_barred, Query, Citations) :-
    implements(eu_reg_2016_679_art_27_5),
    final_citations(Query, Citations).

query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
query_answer([], Query, Profile, Result, Citations) :-
    walk(Query, Profile, 1, none, Answer),
    answer_result(Answer, Query, Profile, Result, Citations).

representative_establishment_check(Profile, Result, Citations) :-
    gdpr_representative_in_the_union_input_problems(Profile, Problems),
    query_answer(Problems, establishment, Profile, Result, Citations).

representative_mandate_check(Profile, Result, Citations) :-
    gdpr_representative_in_the_union_input_problems(Profile, Problems),
    query_answer(Problems, mandate, Profile, Result, Citations).

representative_addressable_by(Profile, Result, Citations) :-
    gdpr_representative_in_the_union_input_problems(Profile, Problems),
    query_answer(Problems, addressable, Profile, Result, Citations).

decide_gdpr_representative_in_the_union(Profile, gdpr_representative_in_the_union_verdict(representative_answers(EstablishmentResult, MandateResult, AddresserResult), Citations)) :-
    representative_establishment_check(Profile, EstablishmentResult, EstablishmentCitations),
    representative_mandate_check(Profile, MandateResult, MandateCitations),
    representative_addressable_by(Profile, AddresserResult, AddresserCitations),
    append([EstablishmentCitations, MandateCitations, AddresserCitations], AllCitations),
    sort(AllCitations, Citations).

gdpr_representative_in_the_union_status(Profile, Status) :-
    decide_gdpr_representative_in_the_union(Profile, gdpr_representative_in_the_union_verdict(Status, _Citations)).

gdpr_representative_in_the_union_checklist(Profile, [item(establishment_in_a_member_state_of_the_data_subjects, EstablishmentResult, cite(eu_reg_2016_679_art_27_3)), item(mandate_to_be_addressed, MandateResult, cite(eu_reg_2016_679_art_27_4)), item(addresser_named_in_article_27_4, AddresserResult, cite(eu_reg_2016_679_art_27_4))]) :-
    representative_establishment_check(Profile, EstablishmentResult, _EstablishmentCitations),
    representative_mandate_check(Profile, MandateResult, _MandateCitations),
    representative_addressable_by(Profile, AddresserResult, _AddresserCitations).

gdpr_representative_in_the_union_decision_resolvable(Profile) :-
    decide_gdpr_representative_in_the_union(Profile, _Verdict).

test(established_in_a_member_state_of_the_data_subjects) :-
    findall(Result - Citations, representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland, france])], Result, Citations), Answers),
    Answers == [representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred) - [cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]].
test(established_elsewhere_is_not_in_a_member_state_of_the_data_subjects) :-
    representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, malta), attribute(data_subject_member_states, [france])], representative_result(not_established_in_a_member_state_of_the_data_subjects, legal_action_not_barred), _Citations).
test(no_member_state_decides_before_the_data_subjects_are_read) :-
    representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, not_in_a_member_state)], representative_result(not_established_in_a_member_state, legal_action_not_barred), _Citations).
test(scope_not_settled_carries_no_citation) :-
    representative_establishment_check([attribute(representative_requirement, not_reached)], representative_result(scope_not_settled, article_27_5_not_reached), []).
test(an_exemption_gives_no_duty) :-
    representative_mandate_check([attribute(representative_requirement, exempt_art27_2_b)], representative_result(no_representative_duty, article_27_5_not_reached), []).
test(no_designation_decides_at_step_two) :-
    representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, false)], representative_result(no_representative_designated, article_27_5_not_reached), []).
test(an_empty_profile_names_the_requirement_first) :-
    representative_establishment_check([], indeterminate([representative_requirement]), []).
test(a_false_element_decides_whatever_the_others_are) :-
    representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_data_subjects, false), attribute(mandate_covers_all_issues_related_to_processing, unsure)], representative_result(mandate_does_not_meet_article_27_4, legal_action_not_barred), _Citations).
test(the_first_absent_element_is_named) :-
    representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_all_issues_related_to_processing, unsure)], indeterminate([mandate_covers_supervisory_authorities]), []).
test(an_unsure_mandate_goes_to_a_lawyer) :-
    findall(Result - Citations, representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, unsure), attribute(addresser, data_subject)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(mandate_covers_all_issues_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, mandate_covers_supervisory_authorities - true, mandate_covers_data_subjects - true, mandate_covers_all_issues_related_to_processing - unsure])]) - []].
test(a_full_mandate_meets_article_27_4) :-
    representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true)], representative_result(mandate_meets_article_27_4, legal_action_not_barred), _Citations).
test(an_unsure_issue_still_names_the_missing_addresser) :-
    representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(issue_related_to_processing, unsure)], indeterminate([addresser]), []).
test(an_unsure_issue_with_an_addresser_goes_to_a_lawyer) :-
    representative_addressable_by([attribute(addresser, other_addresser), attribute(issue_related_to_processing, unsure), attribute(representative_designated, true), attribute(representative_requirement, required)], needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, issue_related_to_processing - unsure, addresser - other_addresser])]), []).
test(another_addresser_is_not_named_not_excluded) :-
    representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(issue_related_to_processing, true), attribute(addresser, other_addresser)], representative_result(not_named_not_excluded, legal_action_not_barred), [cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]).
test(an_issue_outside_processing_is_outside_article_27_4) :-
    representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(issue_related_to_processing, false)], representative_result(outside_article_27_4, legal_action_not_barred), _Citations).
test(input_problems_come_first) :-
    representative_mandate_check([attribute(representative_requirement, required), attribute(representative_designated, unsure)], input_problems([wrong_type(representative_designated)]), []).
test(an_unbound_profile_has_one_answer) :-
    findall(Result, representative_addressable_by(_, Result, _), Results),
    Results == [input_problems([wrong_type(profile)])].
test(the_facade_answers_once) :-
    findall(Verdict, decide_gdpr_representative_in_the_union([attribute(representative_requirement, not_applicable)], Verdict), Verdicts),
    length(Verdicts, 1).

test(established_elsewhere_is_not_established_in_their_state, fail) :-
    representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, malta), attribute(data_subject_member_states, [france])], representative_result(established_in_a_member_state_of_the_data_subjects, _), _Citations).
test(another_addresser_is_not_named, fail) :-
    representative_addressable_by([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(issue_related_to_processing, true), attribute(addresser, other_addresser)], representative_result(named_in_article_27_4, _), _Citations).
