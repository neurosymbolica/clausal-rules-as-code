% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_and_individual_notification_due/0, authority_notification_due/0, not_applicable/0, eligible/0, ineligible/0, all_requirements_met/0, without_undue_delay/0, reasons_for_delay/0, within_72_hours_where_feasible/0, nature_of_breach/0, consequences_of_breach/0, measures_taken_or_proposed/0, contact_point/0, mitigation_measures_recommendations/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(error), [must_be/2]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [implements/1]).

uk_pecr_breach_notification_status_values([eligible, ineligible, notification_requirement_not_met(without_undue_delay), notification_requirement_not_met(reasons_for_delay), notification_requirement_not_met(within_72_hours_where_feasible)]).

authority_content_row(nature_of_breach, notification_describes_nature_of_breach, cite(uk_si_2003_2426_reg_5a_4_a)).
authority_content_row(consequences_of_breach, notification_describes_consequences_of_breach, cite(uk_si_2003_2426_reg_5a_4_b)).
authority_content_row(measures_taken_or_proposed, notification_describes_measures_taken_or_proposed, cite(uk_si_2003_2426_reg_5a_4_c)).

subscriber_content_row(without_undue_delay, communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)).
subscriber_content_row(nature_of_breach, communication_describes_nature_of_breach, cite(uk_si_2003_2426_reg_5a_5_a)).
subscriber_content_row(contact_point, communication_gives_contact_point, cite(uk_si_2003_2426_reg_5a_5_b)).
subscriber_content_row(mitigation_measures_recommendations, communication_recommends_mitigation_measures, cite(uk_si_2003_2426_reg_5a_5_c)).

referral_citation(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)).
referral_citation(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)).
referral_citation(breach_likely_to_adversely_affect_subscriber_or_user, cite(uk_si_2003_2426_reg_5a_3)).
referral_citation(notification_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_2)).
referral_citation(delay_justified_by_reasons, cite(uk_si_2003_2426_reg_5a_2)).
referral_citation(communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)).

query_keys(status, [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority]).
query_keys(verdict, [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons]).
query_keys(authority_content, [notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed]).
query_keys(subscriber_content, [communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

authority_and_individual_notification_due.

authority_notification_due.

not_applicable.

eligible.

ineligible.

all_requirements_met.

without_undue_delay.

reasons_for_delay.

within_72_hours_where_feasible.

nature_of_breach.

consequences_of_breach.

measures_taken_or_proposed.

contact_point.

mitigation_measures_recommendations.

personal_data_breach_notification_status(Profile, input_problems([Problem|Problems]), []) :-
    uk_pecr_breach_notification_input_problems(Profile, [Problem|Problems]).
personal_data_breach_notification_status(Profile, Result, Citations) :-
    uk_pecr_breach_notification_input_problems(Profile, []),
    determine(status, none, Profile, Result, Citations).

breach_notification_verdict(Profile, HoursElapsed, input_problems([Problem|Problems]), []) :-
    verdict_problems(Profile, HoursElapsed, [Problem|Problems]).
breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites) :-
    verdict_problems(Profile, HoursElapsed, []),
    determine(verdict, HoursElapsed, Profile, Verdict, Cites).

authority_notification_content_check(Profile, input_problems([Problem|Problems]), []) :-
    uk_pecr_breach_notification_input_problems(Profile, [Problem|Problems]).
authority_notification_content_check(Profile, Result, Citations) :-
    uk_pecr_breach_notification_input_problems(Profile, []),
    determine(authority_content, none, Profile, Result, Citations).

subscriber_or_user_notification_check(Profile, input_problems([Problem|Problems]), []) :-
    uk_pecr_breach_notification_input_problems(Profile, [Problem|Problems]).
subscriber_or_user_notification_check(Profile, Result, Citations) :-
    uk_pecr_breach_notification_input_problems(Profile, []),
    determine(subscriber_content, none, Profile, Result, Citations).

verdict_problems(Profile, HoursElapsed, Problems) :-
    uk_pecr_breach_notification_input_problems(Profile, ProfileProblems),
    hours_problems(HoursElapsed, HoursProblems),
    append(ProfileProblems, HoursProblems, Problems).

hours_problems(HoursElapsed, []) :-
    integer(HoursElapsed),
    HoursElapsed #>= 0.
hours_problems(HoursElapsed, [wrong_type(hours_elapsed)]) :-
    integer(HoursElapsed),
    HoursElapsed #< 0.
hours_problems(HoursElapsed, [wrong_type(hours_elapsed)]) :-
    not_an_integer(HoursElapsed).

not_an_integer(HoursElapsed) :-
    var(HoursElapsed).
not_an_integer(HoursElapsed) :-
    nonvar(HoursElapsed),
    catch(must_be(integer, HoursElapsed), error(_, _), Raised = true),
    Raised == true.

determine(Query, HoursElapsed, Profile, Result, Citations) :-
    query_keys(Query, Keys),
    maplist(key_state(Profile), Keys, KeyStates),
    findall(answer(CompletedResult, CompletedCitations), completed_answer(Query, HoursElapsed, KeyStates, CompletedResult, CompletedCitations), Answers),
    sort(Answers, DistinctAnswers),
    resolve(DistinctAnswers, Query, HoursElapsed, KeyStates, Result, Citations).

completed_answer(Query, HoursElapsed, KeyStates, Result, Citations) :-
    completion(KeyStates, Assignment),
    outcome(Query, HoursElapsed, Assignment, Result, Citations).

resolve([answer(Result, Citations)], _, _, _, Result, Citations).
resolve([_, _|_], Query, HoursElapsed, KeyStates, Result, []) :-
    mattering_keys(Query, HoursElapsed, KeyStates, KeyStates, absent, AbsentKeys),
    mattering_keys(Query, HoursElapsed, KeyStates, KeyStates, unsure, UnsureKeys),
    unresolved(AbsentKeys, UnsureKeys, Query, HoursElapsed, KeyStates, Result).

unresolved([Key|_], _, _, _, _, indeterminate([Key])).
unresolved([], [Key|_], Query, HoursElapsed, KeyStates, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    referral_citation(Key, Citation),
    relied_pairs(Query, HoursElapsed, KeyStates, Pairs).

key_state(Profile, Key, Key - absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Key - given(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    dif(Value, unsure).
key_state(Profile, Key, Key - unsure) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, unsure).

state_values(absent, [true, false]).
state_values(unsure, [true, false]).
state_values(given(Value), [Value]).

state_kind(absent, absent).
state_kind(unsure, unsure).
state_kind(given(_), given).

completed_pair(Key - State, Key - Value) :-
    state_values(State, Values),
    member(Value, Values).

completion(KeyStates, Assignment) :-
    maplist(completed_pair, KeyStates, Assignment),
    contradictory_pair_t(Assignment, false).

contradictory_pair_t(Assignment, Truth) :-
    implements(uk_si_2003_2426_reg_5a_3a),
    memberd_t(delay_justified_by_reasons - true, Assignment, JustifiedTrue),
    memberd_t(notification_accompanied_by_reasons_for_delay - false, Assignment, ReasonsFalse),
    truth_and(JustifiedTrue, ReasonsFalse, Truth).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

mattering_keys(_, _, _, [], _, []).
mattering_keys(Query, HoursElapsed, AllStates, [Key - State|LaterStates], Kind, Keys) :-
    state_kind(State, StateKind),
    kind_matters_t(Query, HoursElapsed, AllStates, Key, StateKind, Kind, Matters),
    mattering_keys(Query, HoursElapsed, AllStates, LaterStates, Kind, LaterKeys),
    include_key(Matters, Key, LaterKeys, Keys).

kind_matters_t(Query, HoursElapsed, AllStates, Key, Kind, Kind, Matters) :-
    matters_t(Query, HoursElapsed, AllStates, Key, Matters).
kind_matters_t(_, _, _, _, StateKind, Kind, false) :-
    dif(StateKind, Kind).

include_key(true, Key, Keys, [Key|Keys]).
include_key(false, _, Keys, Keys).

matters_t(Query, HoursElapsed, KeyStates, Key, Matters) :-
    findall(witness, differing_pair(Query, HoursElapsed, KeyStates, Key), Witnesses),
    has_members_t(Witnesses, Matters).

differing_pair(Query, HoursElapsed, KeyStates, Key) :-
    completion(KeyStates, FirstAssignment),
    member(Key - true, FirstAssignment),
    maplist(replace_pair(Key, false), FirstAssignment, SecondAssignment),
    contradictory_pair_t(SecondAssignment, false),
    outcome(Query, HoursElapsed, FirstAssignment, FirstResult, FirstCitations),
    outcome(Query, HoursElapsed, SecondAssignment, SecondResult, SecondCitations),
    dif(answer(FirstResult, FirstCitations), answer(SecondResult, SecondCitations)).

replace_pair(Key, NewValue, Key - _, Key - NewValue).
replace_pair(Key, _, OtherKey - Value, OtherKey - Value) :-
    dif(OtherKey, Key).

has_members_t([], false).
has_members_t([_|_], true).

relied_pairs(verdict, HoursElapsed, KeyStates, [hours_elapsed - HoursElapsed|Pairs]) :-
    present_pairs(KeyStates, Pairs).
relied_pairs(Query, _, KeyStates, Pairs) :-
    dif(Query, verdict),
    present_pairs(KeyStates, Pairs).

present_pairs([], []).
present_pairs([_ - absent|LaterStates], Pairs) :-
    present_pairs(LaterStates, Pairs).
present_pairs([Key - unsure|LaterStates], [Key - unsure|Pairs]) :-
    present_pairs(LaterStates, Pairs).
present_pairs([Key - given(Value)|LaterStates], [Key - Value|Pairs]) :-
    present_pairs(LaterStates, Pairs).

value_in(Assignment, Key, Value) :-
    member(Key - Value, Assignment).

outcome(status, _, Assignment, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_1),
    implements(uk_si_2003_2426_reg_5_1),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, false).
outcome(status, _, Assignment, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_2_1),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, false).
outcome(status, _, Assignment, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]) :-
    implements(uk_si_2003_2426_reg_5a_7),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    value_in(Assignment, authority_required_individual_notification, true).
outcome(status, _, Assignment, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]) :-
    implements(uk_si_2003_2426_reg_5a_3),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    value_in(Assignment, authority_required_individual_notification, false),
    value_in(Assignment, breach_likely_to_adversely_affect_subscriber_or_user, true),
    value_in(Assignment, protection_measures_demonstrated_to_authority, false).
outcome(status, _, Assignment, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_6),
    implements(uk_si_2003_2426_reg_5a_6_a),
    implements(uk_si_2003_2426_reg_5a_6_b),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    value_in(Assignment, authority_required_individual_notification, false),
    value_in(Assignment, breach_likely_to_adversely_affect_subscriber_or_user, true),
    value_in(Assignment, protection_measures_demonstrated_to_authority, true).
outcome(status, _, Assignment, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    implements(uk_reg_611_2013_art_2_1),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    value_in(Assignment, authority_required_individual_notification, false),
    value_in(Assignment, breach_likely_to_adversely_affect_subscriber_or_user, false).
outcome(verdict, _, Assignment, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_1),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, false).
outcome(verdict, _, Assignment, ineligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_2_1),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, false).
outcome(verdict, HoursElapsed, Assignment, eligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    implements(uk_reg_611_2013_art_2_2),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    HoursElapsed #< 73,
    value_in(Assignment, notification_made_without_undue_delay, true).
outcome(verdict, HoursElapsed, Assignment, notification_requirement_not_met(without_undue_delay), [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    HoursElapsed #< 73,
    value_in(Assignment, notification_made_without_undue_delay, false).
outcome(verdict, HoursElapsed, Assignment, notification_requirement_not_met(reasons_for_delay), [cite(uk_si_2003_2426_reg_5a_3a)]) :-
    implements(uk_si_2003_2426_reg_5a_3a),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    HoursElapsed #> 72,
    value_in(Assignment, notification_accompanied_by_reasons_for_delay, false).
outcome(verdict, HoursElapsed, Assignment, eligible, [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    implements(uk_si_2003_2426_reg_5a_3a),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    HoursElapsed #> 72,
    value_in(Assignment, notification_accompanied_by_reasons_for_delay, true),
    value_in(Assignment, delay_justified_by_reasons, true).
outcome(verdict, HoursElapsed, Assignment, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]) :-
    implements(uk_si_2003_2426_reg_5a_2),
    value_in(Assignment, breach_provider_of_public_electronic_communications_service, true),
    value_in(Assignment, personal_data_breach_occurred, true),
    HoursElapsed #> 72,
    value_in(Assignment, notification_accompanied_by_reasons_for_delay, true),
    value_in(Assignment, delay_justified_by_reasons, false).
outcome(authority_content, _, Assignment, Result, [cite(uk_si_2003_2426_reg_5a_4)]) :-
    implements(uk_si_2003_2426_reg_5a_4),
    implements(uk_reg_611_2013_art_2_3),
    findall(row(Item, Key, Citation), authority_content_row(Item, Key, Citation), Rows),
    content_gaps(Rows, Assignment, Items),
    content_result(Items, Result).
outcome(subscriber_content, _, Assignment, Result, [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]) :-
    implements(uk_si_2003_2426_reg_5a_3),
    implements(uk_si_2003_2426_reg_5a_5),
    findall(row(Item, Key, Citation), subscriber_content_row(Item, Key, Citation), Rows),
    content_gaps(Rows, Assignment, Items),
    content_result(Items, Result).

content_gaps([], _, []).
content_gaps([row(Item, Key, _)|LaterRows], Assignment, Items) :-
    value_in(Assignment, Key, Value),
    content_gaps(LaterRows, Assignment, LaterItems),
    item_gap(Value, Item, LaterItems, Items).

item_gap(true, _, Items, Items).
item_gap(false, Item, Items, [Item|Items]).

content_result([], all_requirements_met).
content_result([Item|Items], requirements_not_met([Item|Items])).

decide_uk_pecr_breach_notification(case(Profile, HoursElapsed), uk_pecr_breach_notification_verdict(Verdict, Cites)) :-
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites).

uk_pecr_breach_notification_status(Case, Status) :-
    decide_uk_pecr_breach_notification(Case, uk_pecr_breach_notification_verdict(Status, _Citations)).

uk_pecr_breach_notification_checklist(case(Profile, HoursElapsed), [item(notifications_due, DueResult, DueCitations), item(notification_to_commission, Verdict, Cites), item(content_of_notification_to_commission, AuthorityResult, AuthorityCitations), item(notification_to_subscriber_or_user, SubscriberResult, SubscriberCitations)]) :-
    personal_data_breach_notification_status(Profile, DueResult, DueCitations),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites),
    authority_notification_content_check(Profile, AuthorityResult, AuthorityCitations),
    subscriber_or_user_notification_check(Profile, SubscriberResult, SubscriberCitations).

uk_pecr_breach_notification_decision_resolvable(Case) :-
    decide_uk_pecr_breach_notification(Case, _Verdict).

test(not_a_provider_is_not_applicable) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, false)], Result, Citations),
    Result == not_applicable,
    Citations == [cite(uk_si_2003_2426_reg_5a_2)].
test(a_required_notification_is_due_to_both) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, true)], Result, Citations),
    Result == authority_and_individual_notification_due,
    Citations == [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)].
test(demonstrated_protection_is_the_commission_only) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], Result, _),
    Result == authority_notification_due.
test(the_requirement_is_asked_first) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true)], Result, Citations),
    Result == indeterminate([authority_required_individual_notification]),
    Citations == [].
test(an_empty_profile_asks_for_the_provider_once) :-
    findall(Result - Citations, personal_data_breach_notification_status([], Result, Citations), Solutions),
    Solutions == [indeterminate([breach_provider_of_public_electronic_communications_service]) - []].
test(an_unsure_provider_is_referred) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, unsure), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, false), attribute(protection_measures_demonstrated_to_authority, false)], Result, Citations),
    Result == needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), [inputs_relied_on([breach_provider_of_public_electronic_communications_service - unsure, personal_data_breach_occurred - true, authority_required_individual_notification - false, breach_likely_to_adversely_affect_subscriber_or_user - false, protection_measures_demonstrated_to_authority - false])]),
    Citations == [].
test(exactly_72_hours_is_in_time) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true)], 72, Verdict, Cites),
    Verdict == eligible,
    Cites == [cite(uk_si_2003_2426_reg_5a_2)].
test(unduly_delayed_within_72_hours) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, false)], 10, Verdict, _),
    Verdict == notification_requirement_not_met(without_undue_delay).
test(after_72_hours_without_reasons) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, Verdict, Cites),
    Verdict == notification_requirement_not_met(reasons_for_delay),
    Cites == [cite(uk_si_2003_2426_reg_5a_3a)].
test(justified_reasons_settle_absent_reasons) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(delay_justified_by_reasons, true)], 100, Verdict, _),
    Verdict == eligible.
test(unjustified_reasons_after_72_hours) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_accompanied_by_reasons_for_delay, true), attribute(delay_justified_by_reasons, false)], 80, Verdict, _),
    Verdict == notification_requirement_not_met(within_72_hours_where_feasible).
test(after_72_hours_the_reasons_are_asked_first) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true)], 90, Verdict, _),
    Verdict == indeterminate([notification_accompanied_by_reasons_for_delay]).
test(an_unsure_undue_delay_is_referred) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, unsure)], 10, Verdict, Cites),
    Verdict == needs_legal_review(open_textured(notification_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_2)), [inputs_relied_on([hours_elapsed - 10, breach_provider_of_public_electronic_communications_service - true, personal_data_breach_occurred - true, notification_made_without_undue_delay - unsure])]),
    Cites == [].
test(negative_hours_are_wrong_type) :-
    breach_notification_verdict([], -1, Verdict, Cites),
    Verdict == input_problems([wrong_type(hours_elapsed)]),
    Cites == [].
test(the_contradictory_pair_is_refused) :-
    breach_notification_verdict([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 80, Verdict, _),
    Verdict == input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(a_full_notification_to_the_commission) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, true), attribute(notification_describes_measures_taken_or_proposed, true)], Result, Citations),
    Result == all_requirements_met,
    Citations == [cite(uk_si_2003_2426_reg_5a_4)].
test(consequences_missing_from_the_notification) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true), attribute(notification_describes_consequences_of_breach, false), attribute(notification_describes_measures_taken_or_proposed, true)], Result, _),
    Result == requirements_not_met([consequences_of_breach]).
test(an_absent_content_key_is_asked_for) :-
    authority_notification_content_check([attribute(notification_describes_nature_of_breach, true)], Result, _),
    Result == indeterminate([notification_describes_consequences_of_breach]).
test(the_subscriber_notification_lists_its_gaps) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_of_breach, false), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], Result, Citations),
    Result == requirements_not_met([without_undue_delay, nature_of_breach]),
    Citations == [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)].
test(an_unsure_subscriber_timing_is_referred) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, unsure), attribute(communication_describes_nature_of_breach, true), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], Result, _),
    Result == needs_legal_review(open_textured(communication_made_without_undue_delay, cite(uk_si_2003_2426_reg_5a_3)), [inputs_relied_on([communication_made_without_undue_delay - unsure, communication_describes_nature_of_breach - true, communication_gives_contact_point - true, communication_recommends_mitigation_measures - true])]).
test(the_facade_gives_the_verdict) :-
    decide_uk_pecr_breach_notification(case([attribute(breach_provider_of_public_electronic_communications_service, false)], 5), uk_pecr_breach_notification_verdict(Status, _)),
    Status == ineligible.

test(a_required_notification_is_not_the_commission_only, fail) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, true)], authority_notification_due, _).
test(unduly_delayed_within_72_hours_is_not_eligible, fail) :-
    breach_notification_verdict([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, false)], 10, eligible, _).
test(the_subscriber_notification_with_gaps_is_not_met, fail) :-
    subscriber_or_user_notification_check([attribute(communication_made_without_undue_delay, false), attribute(communication_describes_nature_of_breach, false), attribute(communication_gives_contact_point, true), attribute(communication_recommends_mitigation_measures, true)], all_requirements_met, _).
