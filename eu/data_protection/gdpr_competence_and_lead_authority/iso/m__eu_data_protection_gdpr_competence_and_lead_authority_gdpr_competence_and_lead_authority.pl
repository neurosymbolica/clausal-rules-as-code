% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_checklist/2, gdpr_competence_and_lead_authority_decision_resolvable/1, gdpr_competence_and_lead_authority_status_values/1, lead_authority_check/3, case_handling_check/3, interlocutor_check/3, gdpr_does_not_apply/0, article_55_2_applies/0, no_lead_processing_not_cross_border/0, no_lead_main_or_single_establishment_not_identified/0, lead_authority_of_the_main_or_single_establishment/0, seized_authority_is_the_lead/0, not_a_local_case_lead_authority_handles/0, local_case_handled_by_the_lead_under_article_60/0, local_case_handled_by_the_informing_authority/0, local_case_awaiting_the_lead_decision/0, is_the_sole_interlocutor/0, is_not_the_sole_interlocutor/0, no_authority_named/0, competence_result/2, supervisory_authority_of/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, clausal_msort/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_citations, [implements/1]).

member_state_atom(austria).
member_state_atom(belgium).
member_state_atom(bulgaria).
member_state_atom(croatia).
member_state_atom(cyprus).
member_state_atom(czechia).
member_state_atom(denmark).
member_state_atom(estonia).
member_state_atom(finland).
member_state_atom(france).
member_state_atom(germany).
member_state_atom(greece).
member_state_atom(hungary).
member_state_atom(ireland).
member_state_atom(italy).
member_state_atom(latvia).
member_state_atom(lithuania).
member_state_atom(luxembourg).
member_state_atom(malta).
member_state_atom(netherlands).
member_state_atom(poland).
member_state_atom(portugal).
member_state_atom(romania).
member_state_atom(slovakia).
member_state_atom(slovenia).
member_state_atom(spain).
member_state_atom(sweden).

lead_decision_atom(decided_to_handle).
lead_decision_atom(decided_not_to_handle).
lead_decision_atom(not_yet_decided).

contract_keys([gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, member_state_concerned, cross_border_processing, main_or_single_establishment_member_state, seized_authority_member_state, subject_matter_relates_only_to_establishment_in_seized_member_state, substantially_affects_data_subjects_only_in_seized_member_state, lead_authority_decision, interlocutor_member_state]).

contract_key(Key) :-
    contract_keys(Keys),
    member(Key, Keys).

query_keys(lead_authority_check, [gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, cross_border_processing, main_or_single_establishment_member_state]).
query_keys(case_handling_check, [gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, member_state_concerned, cross_border_processing, main_or_single_establishment_member_state, seized_authority_member_state, subject_matter_relates_only_to_establishment_in_seized_member_state, substantially_affects_data_subjects_only_in_seized_member_state, lead_authority_decision]).
query_keys(interlocutor_check, [gdpr_applies, processing_by_body_acting_on_article_6_1_c_or_e, cross_border_processing, main_or_single_establishment_member_state, interlocutor_member_state]).

final_citations(lead_authority_check, gdpr_does_not_apply, []).
final_citations(lead_authority_check, article_55_2_applies, [cite(eu_reg_2016_679_art_55_2)]).
final_citations(lead_authority_check, no_lead_processing_not_cross_border, [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]).
final_citations(lead_authority_check, no_lead_main_or_single_establishment_not_identified, [cite(eu_reg_2016_679_art_56_1)]).
final_citations(lead_authority_check, lead_authority_of_the_main_or_single_establishment, [cite(eu_reg_2016_679_art_56_1)]).
final_citations(case_handling_check, gdpr_does_not_apply, []).
final_citations(case_handling_check, article_55_2_applies, [cite(eu_reg_2016_679_art_55_2)]).
final_citations(case_handling_check, no_lead_processing_not_cross_border, [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_1)]).
final_citations(case_handling_check, no_lead_main_or_single_establishment_not_identified, [cite(eu_reg_2016_679_art_56_1)]).
final_citations(case_handling_check, seized_authority_is_the_lead, [cite(eu_reg_2016_679_art_56_1)]).
final_citations(case_handling_check, not_a_local_case_lead_authority_handles, [cite(eu_reg_2016_679_art_56_1), cite(eu_reg_2016_679_art_56_2)]).
final_citations(case_handling_check, local_case_handled_by_the_lead_under_article_60, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_4)]).
final_citations(case_handling_check, local_case_handled_by_the_informing_authority, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
final_citations(case_handling_check, local_case_awaiting_the_lead_decision, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3)]).
final_citations(interlocutor_check, gdpr_does_not_apply, []).
final_citations(interlocutor_check, article_55_2_applies, [cite(eu_reg_2016_679_art_55_2)]).
final_citations(interlocutor_check, no_lead_processing_not_cross_border, [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_6)]).
final_citations(interlocutor_check, no_lead_main_or_single_establishment_not_identified, [cite(eu_reg_2016_679_art_56_6)]).
final_citations(interlocutor_check, is_the_sole_interlocutor, [cite(eu_reg_2016_679_art_56_6)]).
final_citations(interlocutor_check, is_not_the_sole_interlocutor, [cite(eu_reg_2016_679_art_56_6)]).

referral_citation(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)).
referral_citation(substantially_affects_data_subjects_only_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)).

gdpr_does_not_apply.

article_55_2_applies.

no_lead_processing_not_cross_border.

no_lead_main_or_single_establishment_not_identified.

lead_authority_of_the_main_or_single_establishment.

seized_authority_is_the_lead.

not_a_local_case_lead_authority_handles.

local_case_handled_by_the_lead_under_article_60.

local_case_handled_by_the_informing_authority.

local_case_awaiting_the_lead_decision.

is_the_sole_interlocutor.

is_not_the_sole_interlocutor.

no_authority_named.

competence_result(Outcome, Authority) :-
    outcome_atoms(Outcomes),
    member(Outcome, Outcomes),
    authority_value(Authority).

outcome_atoms(Outcomes) :-
    findall(Outcome, final_citations(_, Outcome, _), Found),
    sort(Found, Outcomes).

authority_value(no_authority_named).
authority_value(supervisory_authority_of(MemberState)) :-
    member_state_atom(MemberState).

supervisory_authority_of(MemberState) :-
    member_state_atom(MemberState).

indeterminate([Key]) :-
    contract_key(Key).

needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]) :-
    referral_citation(Key, Citation),
    clausal_is_list(Pairs).

open_textured(Key, Citation) :-
    referral_citation(Key, Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

input_problems([_Problem|Problems]) :-
    clausal_is_list(Problems).

wrong_type(profile).
wrong_type(Key) :-
    contract_key(Key).

duplicate_key(Key) :-
    contract_key(Key).

key_reading([], _, absent).
key_reading([attribute(ElementKey, Value)|_], Key, present(Value)) :-
    ElementKey == Key.
key_reading([attribute(ElementKey, _)|Elements], Key, Reading) :-
    ElementKey \== Key,
    key_reading(Elements, Key, Reading).

lead_authority_check(Profile, Result, Citations) :-
    gdpr_competence_and_lead_authority_input_problems(Profile, Problems),
    query_answer(Problems, lead_authority_check, Profile, Result, Citations).

case_handling_check(Profile, Result, Citations) :-
    gdpr_competence_and_lead_authority_input_problems(Profile, Problems),
    query_answer(Problems, case_handling_check, Profile, Result, Citations).

interlocutor_check(Profile, Result, Citations) :-
    gdpr_competence_and_lead_authority_input_problems(Profile, Problems),
    query_answer(Problems, interlocutor_check, Profile, Result, Citations).

query_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
query_answer([], Query, Profile, Result, Citations) :-
    front_ladder(Query, Profile, Front),
    tail_ladder(Front, Query, Profile, Walk),
    walk_answer(Walk, Query, Profile, Result, Citations).

walk_answer(open(Key), _, _, indeterminate([Key]), []).
walk_answer(decided(Outcome, Authority), Query, _, competence_result(Outcome, Authority), Citations) :-
    final_citations(Query, Outcome, Citations).
walk_answer(referral(Key), Query, Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    referral_citation(Key, Citation),
    query_keys(Query, Keys),
    relied_pairs(Keys, Profile, Pairs).

relied_pairs([], _, []).
relied_pairs([Key|Keys], Profile, Pairs) :-
    key_reading(Profile, Key, Reading),
    relied_pairs(Keys, Profile, LaterPairs),
    add_pair(Reading, Key, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(present(Value), Key, Pairs, [Key - Value|Pairs]).

front_ladder(Query, Profile, Front) :-
    key_reading(Profile, gdpr_applies, Reading),
    scope_step(Reading, Step),
    after_scope(Step, Query, Profile, Front).

scope_step(absent, open(gdpr_applies)) :-
    implements(eu_reg_2016_679_art_55_1).
scope_step(present(does_not_apply), decided(gdpr_does_not_apply, no_authority_named)) :-
    implements(eu_reg_2016_679_art_55_1).
scope_step(present(applies), passed) :-
    implements(eu_reg_2016_679_art_55_1).

after_scope(open(Key), _, _, stop(open(Key))).
after_scope(decided(Outcome, Authority), _, _, stop(decided(Outcome, Authority))).
after_scope(passed, Query, Profile, Front) :-
    key_reading(Profile, processing_by_body_acting_on_article_6_1_c_or_e, Reading),
    article_55_2_step(Query, Reading, Profile, Step),
    after_article_55_2(Step, Profile, Front).

article_55_2_step(_, absent, _, open(processing_by_body_acting_on_article_6_1_c_or_e)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_step(_, present(false), _, passed) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_step(lead_authority_check, present(true), _, decided(article_55_2_applies, no_authority_named)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_step(interlocutor_check, present(true), _, decided(article_55_2_applies, no_authority_named)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_step(case_handling_check, present(true), Profile, Step) :-
    implements(eu_reg_2016_679_art_55_2),
    key_reading(Profile, member_state_concerned, Reading),
    concerned_step(Reading, Step).

concerned_step(absent, open(member_state_concerned)) :-
    implements(eu_reg_2016_679_art_55_2).
concerned_step(present(MemberState), decided(article_55_2_applies, supervisory_authority_of(MemberState))) :-
    implements(eu_reg_2016_679_art_55_2),
    member_state_atom(MemberState).

after_article_55_2(open(Key), _, stop(open(Key))).
after_article_55_2(decided(Outcome, Authority), _, stop(decided(Outcome, Authority))).
after_article_55_2(passed, Profile, Front) :-
    key_reading(Profile, cross_border_processing, Reading),
    cross_border_step(Reading, Step),
    after_cross_border(Step, Profile, Front).

cross_border_step(absent, open(cross_border_processing)) :-
    implements(eu_reg_2016_679_art_56_1).
cross_border_step(present(not_met), decided(no_lead_processing_not_cross_border, no_authority_named)) :-
    implements(eu_reg_2016_679_art_55_1).
cross_border_step(present(met), passed) :-
    implements(eu_reg_2016_679_art_56_1).

after_cross_border(open(Key), _, stop(open(Key))).
after_cross_border(decided(Outcome, Authority), _, stop(decided(Outcome, Authority))).
after_cross_border(passed, Profile, Front) :-
    key_reading(Profile, main_or_single_establishment_member_state, Reading),
    establishment_step(Reading, Step),
    after_establishment(Step, Front).

establishment_step(absent, open(main_or_single_establishment_member_state)) :-
    implements(eu_reg_2016_679_art_56_1).
establishment_step(present(no_main_or_single_establishment_identified), decided(no_lead_main_or_single_establishment_not_identified, no_authority_named)) :-
    implements(eu_reg_2016_679_art_56_1).
establishment_step(present(MemberState), passed(MemberState)) :-
    implements(eu_reg_2016_679_art_56_1),
    member_state_atom(MemberState).

after_establishment(open(Key), stop(open(Key))).
after_establishment(decided(Outcome, Authority), stop(decided(Outcome, Authority))).
after_establishment(passed(MemberState), lead(MemberState)).

tail_ladder(stop(Step), _, _, Step).
tail_ladder(lead(LeadMemberState), Query, Profile, Walk) :-
    lead_tail(Query, Profile, LeadMemberState, Walk).

lead_tail(lead_authority_check, _, LeadMemberState, decided(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_1).
lead_tail(interlocutor_check, Profile, LeadMemberState, Walk) :-
    implements(eu_reg_2016_679_art_56_6),
    key_reading(Profile, interlocutor_member_state, Reading),
    interlocutor_step(Reading, LeadMemberState, Walk).
lead_tail(case_handling_check, Profile, LeadMemberState, Walk) :-
    implements(eu_reg_2016_679_art_56_2),
    key_reading(Profile, seized_authority_member_state, Reading),
    seized_step(Reading, LeadMemberState, Profile, Walk).

interlocutor_step(absent, _, open(interlocutor_member_state)) :-
    implements(eu_reg_2016_679_art_56_6).
interlocutor_step(present(AskedMemberState), LeadMemberState, decided(is_the_sole_interlocutor, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_6),
    AskedMemberState == LeadMemberState.
interlocutor_step(present(AskedMemberState), LeadMemberState, decided(is_not_the_sole_interlocutor, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_6),
    AskedMemberState \== LeadMemberState.

seized_step(absent, _, _, open(seized_authority_member_state)) :-
    implements(eu_reg_2016_679_art_56_2).
seized_step(present(SeizedMemberState), LeadMemberState, _, decided(seized_authority_is_the_lead, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_1),
    SeizedMemberState == LeadMemberState.
seized_step(present(SeizedMemberState), LeadMemberState, Profile, Walk) :-
    implements(eu_reg_2016_679_art_56_2),
    SeizedMemberState \== LeadMemberState,
    key_reading(Profile, subject_matter_relates_only_to_establishment_in_seized_member_state, EstablishmentReading),
    key_reading(Profile, substantially_affects_data_subjects_only_in_seized_member_state, DataSubjectsReading),
    local_case_test(EstablishmentReading, DataSubjectsReading, LocalCase),
    after_local_case(LocalCase, LeadMemberState, SeizedMemberState, Profile, Walk).

not_true_reading(absent).
not_true_reading(present(false)).
not_true_reading(present(unsure)).

local_case_test(present(true), _, local) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_test(EstablishmentReading, present(true), local) :-
    implements(eu_reg_2016_679_art_56_2),
    not_true_reading(EstablishmentReading).
local_case_test(absent, DataSubjectsReading, open_absence(subject_matter_relates_only_to_establishment_in_seized_member_state)) :-
    implements(eu_reg_2016_679_art_56_2),
    not_true_reading(DataSubjectsReading).
local_case_test(present(EstablishmentValue), absent, open_absence(substantially_affects_data_subjects_only_in_seized_member_state)) :-
    implements(eu_reg_2016_679_art_56_2),
    member(EstablishmentValue, [false, unsure]).
local_case_test(present(unsure), present(DataSubjectsValue), open_judgement(subject_matter_relates_only_to_establishment_in_seized_member_state)) :-
    implements(eu_reg_2016_679_art_56_2),
    member(DataSubjectsValue, [false, unsure]).
local_case_test(present(false), present(unsure), open_judgement(substantially_affects_data_subjects_only_in_seized_member_state)) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_test(present(false), present(false), not_local) :-
    implements(eu_reg_2016_679_art_56_2).

after_local_case(open_absence(Key), _, _, _, open(Key)).
after_local_case(not_local, LeadMemberState, _, _, decided(not_a_local_case_lead_authority_handles, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_1).
after_local_case(local, LeadMemberState, SeizedMemberState, Profile, Walk) :-
    key_reading(Profile, lead_authority_decision, Reading),
    decision_step(Reading, LeadMemberState, SeizedMemberState, Walk).
after_local_case(open_judgement(Key), _, _, Profile, Walk) :-
    key_reading(Profile, lead_authority_decision, Reading),
    pending_decision_step(Reading, Key, Walk).

decision_step(absent, _, _, open(lead_authority_decision)) :-
    implements(eu_reg_2016_679_art_56_3).
decision_step(present(decided_to_handle), LeadMemberState, _, decided(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_4).
decision_step(present(decided_not_to_handle), _, SeizedMemberState, decided(local_case_handled_by_the_informing_authority, supervisory_authority_of(SeizedMemberState))) :-
    implements(eu_reg_2016_679_art_56_5).
decision_step(present(not_yet_decided), _, _, decided(local_case_awaiting_the_lead_decision, no_authority_named)) :-
    implements(eu_reg_2016_679_art_56_3).

pending_decision_step(absent, _, open(lead_authority_decision)) :-
    implements(eu_reg_2016_679_art_56_3).
pending_decision_step(present(Decision), Key, referral(Key)) :-
    implements(eu_reg_2016_679_art_56_2),
    lead_decision_atom(Decision).

gdpr_competence_and_lead_authority_status_values([gdpr_does_not_apply, article_55_2_applies, no_lead_processing_not_cross_border, no_lead_main_or_single_establishment_not_identified, lead_authority_of_the_main_or_single_establishment]).

decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(Status, Citations)) :-
    lead_authority_check(Profile, Result, Citations),
    verdict_status(Result, Status).

verdict_status(competence_result(Outcome, _), Outcome).
verdict_status(indeterminate(Keys), indeterminate(Keys)).
verdict_status(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
verdict_status(input_problems(Problems), input_problems(Problems)).

gdpr_competence_and_lead_authority_status(Profile, Status) :-
    decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(Status, _Citations)).

gdpr_competence_and_lead_authority_checklist(Profile, Items) :-
    gdpr_competence_and_lead_authority_input_problems(Profile, Problems),
    checklist_for(Problems, Profile, Items).

checklist_for([_|_], _, []).
checklist_for([], Profile, Items) :-
    checklist_row_ids(RowIds),
    maplist(checklist_item(Profile), RowIds, Items).

checklist_row_ids([regulation_applies, article_55_2_does_not_apply, processing_is_cross_border, main_or_single_establishment_in_a_member_state]).

checklist_item(Profile, regulation_applies, Item) :-
    implements(eu_reg_2016_679_art_55_1),
    row_item(Profile, regulation_applies, gdpr_applies, [applies], cite(eu_reg_2016_679_art_55_1), Item).
checklist_item(Profile, article_55_2_does_not_apply, Item) :-
    implements(eu_reg_2016_679_art_55_2),
    row_item(Profile, article_55_2_does_not_apply, processing_by_body_acting_on_article_6_1_c_or_e, [false], cite(eu_reg_2016_679_art_55_2), Item).
checklist_item(Profile, processing_is_cross_border, Item) :-
    implements(eu_reg_2016_679_art_56_1),
    row_item(Profile, processing_is_cross_border, cross_border_processing, [met], cite(eu_reg_2016_679_art_56_1), Item).
checklist_item(Profile, main_or_single_establishment_in_a_member_state, Item) :-
    implements(eu_reg_2016_679_art_56_1),
    findall(MemberState, member_state_atom(MemberState), MemberStates),
    row_item(Profile, main_or_single_establishment_in_a_member_state, main_or_single_establishment_member_state, MemberStates, cite(eu_reg_2016_679_art_56_1), Item).

row_item(Profile, RowId, Key, Wanted, Citation, item(RowId, Status, Citation)) :-
    key_reading(Profile, Key, Reading),
    row_status(Reading, Key, Wanted, Status).

row_status(absent, Key, _, unknown([Key])).
row_status(present(Value), _, Wanted, Status) :-
    memberd_t(Value, Wanted, InWanted),
    present_status(InWanted, Value, Status).

present_status(true, _, met).
present_status(false, Value, unmet(Value)).

gdpr_competence_and_lead_authority_decision_resolvable(Profile) :-
    decide_gdpr_competence_and_lead_authority(Profile, _Verdict).

test(the_lead_is_the_authority_of_the_main_establishment) :-
    lead_authority_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(the_lead_query_yields_one_solution) :-
    findall(Result - Citations, lead_authority_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], Result, Citations), Answers),
    length(Answers, 1).
test(an_empty_profile_names_the_scope_key) :-
    lead_authority_check([], indeterminate([gdpr_applies]), []).
test(the_regulation_not_applying_names_no_authority) :-
    interlocutor_check([attribute(gdpr_applies, does_not_apply)], competence_result(gdpr_does_not_apply, no_authority_named), []).
test(a_malformed_profile_gives_input_problems) :-
    case_handling_check(not_a_list, input_problems([wrong_type(profile)]), []).
test(article_55_2_names_no_lead) :-
    lead_authority_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, true)], competence_result(article_55_2_applies, no_authority_named), [cite(eu_reg_2016_679_art_55_2)]).
test(article_55_2_names_the_member_state_concerned_for_a_case) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, true), attribute(member_state_concerned, spain)], competence_result(article_55_2_applies, supervisory_authority_of(spain)), [cite(eu_reg_2016_679_art_55_2)]).
test(article_55_2_without_the_member_state_concerned_names_it) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, true)], indeterminate([member_state_concerned]), []).
test(processing_not_cross_border_names_no_lead) :-
    interlocutor_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, not_met)], competence_result(no_lead_processing_not_cross_border, no_authority_named), [cite(eu_reg_2016_679_art_55_1), cite(eu_reg_2016_679_art_56_6)]).
test(no_main_establishment_names_no_lead) :-
    lead_authority_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, no_main_or_single_establishment_identified)], competence_result(no_lead_main_or_single_establishment_not_identified, no_authority_named), [cite(eu_reg_2016_679_art_56_1)]).
test(the_seized_authority_that_is_the_lead) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, ireland)], competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(a_local_case_the_lead_declines_goes_to_the_informing_authority) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, true), attribute(lead_authority_decision, decided_not_to_handle)], competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), Citations),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
test(a_true_second_judgement_makes_the_case_local) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, true), attribute(lead_authority_decision, decided_to_handle)], competence_result(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(ireland)), _).
test(both_judgements_false_is_not_a_local_case) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, false), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false)], competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), _).
test(an_absent_judgement_is_named_before_an_unsure_one) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(substantially_affects_data_subjects_only_in_seized_member_state, unsure)], indeterminate([subject_matter_relates_only_to_establishment_in_seized_member_state]), []).
test(an_unsure_judgement_with_the_decision_missing_names_the_decision) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false)], indeterminate([lead_authority_decision]), []).
test(an_unsure_judgement_goes_to_a_lawyer) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, false), attribute(substantially_affects_data_subjects_only_in_seized_member_state, unsure), attribute(lead_authority_decision, not_yet_decided), attribute(interlocutor_member_state, malta)], needs_legal_review(open_textured(substantially_affects_data_subjects_only_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, processing_by_body_acting_on_article_6_1_c_or_e - false, cross_border_processing - met, main_or_single_establishment_member_state - ireland, seized_authority_member_state - france, subject_matter_relates_only_to_establishment_in_seized_member_state - false, substantially_affects_data_subjects_only_in_seized_member_state - unsure, lead_authority_decision - not_yet_decided])]), []).
test(the_awaited_decision_names_no_authority) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, true), attribute(lead_authority_decision, not_yet_decided)], competence_result(local_case_awaiting_the_lead_decision, no_authority_named), _).
test(the_lead_is_the_sole_interlocutor) :-
    interlocutor_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(interlocutor_member_state, ireland)], competence_result(is_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(another_authority_is_not_the_sole_interlocutor) :-
    interlocutor_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(interlocutor_member_state, germany)], competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(the_facade_verdict_is_the_lead_outcome) :-
    decide_gdpr_competence_and_lead_authority([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], gdpr_competence_and_lead_authority_verdict(lead_authority_of_the_main_or_single_establishment, [cite(eu_reg_2016_679_art_56_1)])).
test(the_checklist_carries_a_citation_per_row) :-
    gdpr_competence_and_lead_authority_checklist([attribute(gdpr_applies, applies), attribute(cross_border_processing, not_met)], [item(regulation_applies, met, cite(eu_reg_2016_679_art_55_1)), item(article_55_2_does_not_apply, unknown([processing_by_body_acting_on_article_6_1_c_or_e]), cite(eu_reg_2016_679_art_55_2)), item(processing_is_cross_border, unmet(not_met), cite(eu_reg_2016_679_art_56_1)), item(main_or_single_establishment_in_a_member_state, unknown([main_or_single_establishment_member_state]), cite(eu_reg_2016_679_art_56_1))]).

test(the_lead_is_not_another_authority, fail) :-
    lead_authority_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)], competence_result(_, supervisory_authority_of(france)), _).
test(another_authority_is_never_the_sole_interlocutor, fail) :-
    interlocutor_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland), attribute(interlocutor_member_state, germany)], competence_result(is_the_sole_interlocutor, _), _).
