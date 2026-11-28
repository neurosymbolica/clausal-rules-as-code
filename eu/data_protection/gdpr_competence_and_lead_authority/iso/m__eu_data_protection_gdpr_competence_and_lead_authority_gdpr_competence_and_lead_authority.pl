% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [lead_authority_check/3, case_handling_check/3, interlocutor_check/3, gdpr_does_not_apply/0, article_55_2_applies/0, no_lead_processing_not_cross_border/0, no_lead_main_or_single_establishment_not_identified/0, lead_authority_of_the_main_or_single_establishment/0, seized_authority_is_the_lead/0, not_a_local_case_lead_authority_handles/0, local_case_handled_by_the_lead_under_article_60/0, local_case_handled_by_the_informing_authority/0, local_case_awaiting_the_lead_decision/0, is_the_sole_interlocutor/0, is_not_the_sole_interlocutor/0, no_authority_named/0, decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_checklist/2, gdpr_competence_and_lead_authority_decision_resolvable/1, gdpr_competence_and_lead_authority_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_citations, [implements/1]).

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

member_state(austria).
member_state(belgium).
member_state(bulgaria).
member_state(croatia).
member_state(cyprus).
member_state(czechia).
member_state(denmark).
member_state(estonia).
member_state(finland).
member_state(france).
member_state(germany).
member_state(greece).
member_state(hungary).
member_state(ireland).
member_state(italy).
member_state(latvia).
member_state(lithuania).
member_state(luxembourg).
member_state(malta).
member_state(netherlands).
member_state(poland).
member_state(portugal).
member_state(romania).
member_state(slovakia).
member_state(slovenia).
member_state(spain).
member_state(sweden).

query_steps(lead_authority_check, [scope, article_55_2_names_no_authority, cross_border, main_or_single_establishment, lead_named]).
query_steps(case_handling_check, [scope, article_55_2_names_member_state_concerned, cross_border, main_or_single_establishment, seized_authority, local_case, lead_decision]).
query_steps(interlocutor_check, [scope, article_55_2_names_no_authority, cross_border, main_or_single_establishment, interlocutor]).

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
    query_steps(Query, Steps),
    ladder(Steps, Profile, no_lead, no_judgement, Answer),
    final_answer(Answer, Query, Profile, Result, Citations).

ladder([Step|Steps], Profile, Context, Remembered, Answer) :-
    step(Step, Profile, Context, StepResult),
    ladder_after(StepResult, Steps, Profile, Remembered, Answer).

ladder_after(passed(Context), Steps, Profile, Remembered, Answer) :-
    ladder(Steps, Profile, Context, Remembered, Answer).
ladder_after(decides(Outcome, Authority), _, _, Remembered, Answer) :-
    decided_answer(Remembered, Outcome, Authority, Answer).
ladder_after(open_by_absence(Key), _, _, _, missing(Key)).
ladder_after(open_by_judgement(Key, Context), Steps, Profile, Remembered, Answer) :-
    remember_first(Remembered, Key, Now),
    ladder(Steps, Profile, Context, Now, Answer).

decided_answer(no_judgement, Outcome, Authority, decided(Outcome, Authority)).
decided_answer(judged(Key), _, _, referred(Key)).

remember_first(no_judgement, Key, judged(Key)).
remember_first(judged(First), _, judged(First)).

final_answer(decided(Outcome, Authority), Query, _, competence_result(Outcome, Authority), Citations) :-
    final_citations(Query, Outcome, Citations).
final_answer(missing(Key), _, _, indeterminate([Key]), []).
final_answer(referred(Key), Query, Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2016_679_art_56_2),
    referral_citation(Key, Citation),
    query_keys(Query, Keys),
    relied_pairs(Keys, Profile, Pairs).

key_reading([], _, absent).
key_reading([attribute(ElementKey, Value)|_], Key, value(Value)) :-
    ElementKey == Key.
key_reading([attribute(ElementKey, _)|Elements], Key, Reading) :-
    ElementKey \== Key,
    key_reading(Elements, Key, Reading).

relied_pairs([], _, []).
relied_pairs([Key|Keys], Profile, Pairs) :-
    key_reading(Profile, Key, Reading),
    relied_pairs(Keys, Profile, LaterPairs),
    add_pair(Reading, Key, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(value(Value), Key, Pairs, [Key - Value|Pairs]).

step(scope, Profile, Context, Result) :-
    key_reading(Profile, gdpr_applies, Reading),
    scope_step(Reading, Context, Result).
step(article_55_2_names_no_authority, Profile, Context, Result) :-
    key_reading(Profile, processing_by_body_acting_on_article_6_1_c_or_e, Reading),
    article_55_2_no_authority_step(Reading, Context, Result).
step(article_55_2_names_member_state_concerned, Profile, Context, Result) :-
    key_reading(Profile, processing_by_body_acting_on_article_6_1_c_or_e, Reading),
    article_55_2_concerned_step(Reading, Profile, Context, Result).
step(cross_border, Profile, Context, Result) :-
    key_reading(Profile, cross_border_processing, Reading),
    cross_border_step(Reading, Context, Result).
step(main_or_single_establishment, Profile, _, Result) :-
    key_reading(Profile, main_or_single_establishment_member_state, Reading),
    establishment_step(Reading, Result).
step(lead_named, _, lead(LeadMemberState), decides(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_1).
step(seized_authority, Profile, Context, Result) :-
    key_reading(Profile, seized_authority_member_state, Reading),
    seized_step(Reading, Context, Result).
step(local_case, Profile, Context, Result) :-
    key_reading(Profile, subject_matter_relates_only_to_establishment_in_seized_member_state, FirstReading),
    key_reading(Profile, substantially_affects_data_subjects_only_in_seized_member_state, SecondReading),
    judgement_class(FirstReading, FirstClass),
    judgement_class(SecondReading, SecondClass),
    local_case_row(FirstClass, SecondClass, Row),
    local_case_result(Row, Context, Result).
step(lead_decision, Profile, Context, Result) :-
    key_reading(Profile, lead_authority_decision, Reading),
    lead_decision_step(Reading, Context, Result).
step(interlocutor, Profile, Context, Result) :-
    key_reading(Profile, interlocutor_member_state, Reading),
    interlocutor_step(Reading, Context, Result).

scope_step(absent, _, open_by_absence(gdpr_applies)) :-
    implements(eu_reg_2016_679_art_55_1).
scope_step(value(does_not_apply), _, decides(gdpr_does_not_apply, no_authority_named)) :-
    implements(eu_reg_2016_679_art_55_1).
scope_step(value(applies), Context, passed(Context)) :-
    implements(eu_reg_2016_679_art_55_1),
    implements(eu_reg_2016_679_art_55_3).

article_55_2_no_authority_step(absent, _, open_by_absence(processing_by_body_acting_on_article_6_1_c_or_e)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_no_authority_step(value(true), _, decides(article_55_2_applies, no_authority_named)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_no_authority_step(value(false), Context, passed(Context)) :-
    implements(eu_reg_2016_679_art_55_2).

article_55_2_concerned_step(absent, _, _, open_by_absence(processing_by_body_acting_on_article_6_1_c_or_e)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_concerned_step(value(false), _, Context, passed(Context)) :-
    implements(eu_reg_2016_679_art_55_2).
article_55_2_concerned_step(value(true), Profile, _, Result) :-
    implements(eu_reg_2016_679_art_55_2),
    key_reading(Profile, member_state_concerned, Reading),
    member_state_concerned_step(Reading, Result).

member_state_concerned_step(absent, open_by_absence(member_state_concerned)) :-
    implements(eu_reg_2016_679_art_55_2).
member_state_concerned_step(value(MemberState), decides(article_55_2_applies, supervisory_authority_of(MemberState))) :-
    implements(eu_reg_2016_679_art_55_2),
    member_state(MemberState).

cross_border_step(absent, _, open_by_absence(cross_border_processing)) :-
    implements(eu_reg_2016_679_art_56_1).
cross_border_step(value(not_met), _, decides(no_lead_processing_not_cross_border, no_authority_named)) :-
    implements(eu_reg_2016_679_art_56_1).
cross_border_step(value(met), Context, passed(Context)) :-
    implements(eu_reg_2016_679_art_56_1).

establishment_step(absent, open_by_absence(main_or_single_establishment_member_state)) :-
    implements(eu_reg_2016_679_art_56_1).
establishment_step(value(no_main_or_single_establishment_identified), decides(no_lead_main_or_single_establishment_not_identified, no_authority_named)) :-
    implements(eu_reg_2016_679_art_56_1).
establishment_step(value(LeadMemberState), passed(lead(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_1),
    member_state(LeadMemberState).

seized_step(absent, _, open_by_absence(seized_authority_member_state)) :-
    implements(eu_reg_2016_679_art_56_2).
seized_step(value(LeadMemberState), lead(LeadMemberState), decides(seized_authority_is_the_lead, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_1).
seized_step(value(SeizedMemberState), lead(LeadMemberState), passed(lead_seized(LeadMemberState, SeizedMemberState))) :-
    implements(eu_reg_2016_679_art_56_2),
    member_state(SeizedMemberState),
    dif(SeizedMemberState, LeadMemberState).

judgement_class(absent, absent).
judgement_class(value(true), yes).
judgement_class(value(false), no).
judgement_class(value(unsure), unsure).

local_case_row(yes, yes, local).
local_case_row(yes, no, local).
local_case_row(yes, absent, local).
local_case_row(yes, unsure, local).
local_case_row(no, yes, local).
local_case_row(absent, yes, local).
local_case_row(unsure, yes, local).
local_case_row(absent, no, absent_first).
local_case_row(absent, absent, absent_first).
local_case_row(absent, unsure, absent_first).
local_case_row(no, absent, absent_second).
local_case_row(unsure, absent, absent_second).
local_case_row(unsure, no, judgement_first).
local_case_row(unsure, unsure, judgement_first).
local_case_row(no, unsure, judgement_second).
local_case_row(no, no, not_local).

local_case_result(local, Context, passed(Context)) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_result(absent_first, _, open_by_absence(subject_matter_relates_only_to_establishment_in_seized_member_state)) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_result(absent_second, _, open_by_absence(substantially_affects_data_subjects_only_in_seized_member_state)) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_result(judgement_first, Context, open_by_judgement(subject_matter_relates_only_to_establishment_in_seized_member_state, Context)) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_result(judgement_second, Context, open_by_judgement(substantially_affects_data_subjects_only_in_seized_member_state, Context)) :-
    implements(eu_reg_2016_679_art_56_2).
local_case_result(not_local, lead_seized(LeadMemberState, _), decides(not_a_local_case_lead_authority_handles, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_2).

lead_decision_step(absent, _, open_by_absence(lead_authority_decision)) :-
    implements(eu_reg_2016_679_art_56_3).
lead_decision_step(value(decided_to_handle), lead_seized(LeadMemberState, _), decides(local_case_handled_by_the_lead_under_article_60, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_4).
lead_decision_step(value(decided_not_to_handle), lead_seized(_, SeizedMemberState), decides(local_case_handled_by_the_informing_authority, supervisory_authority_of(SeizedMemberState))) :-
    implements(eu_reg_2016_679_art_56_5).
lead_decision_step(value(not_yet_decided), lead_seized(_, _), decides(local_case_awaiting_the_lead_decision, no_authority_named)) :-
    implements(eu_reg_2016_679_art_56_3).

interlocutor_step(absent, _, open_by_absence(interlocutor_member_state)) :-
    implements(eu_reg_2016_679_art_56_6).
interlocutor_step(value(LeadMemberState), lead(LeadMemberState), decides(is_the_sole_interlocutor, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_6).
interlocutor_step(value(AskedMemberState), lead(LeadMemberState), decides(is_not_the_sole_interlocutor, supervisory_authority_of(LeadMemberState))) :-
    implements(eu_reg_2016_679_art_56_6),
    member_state(AskedMemberState),
    dif(AskedMemberState, LeadMemberState).

gdpr_competence_and_lead_authority_status_values([gdpr_does_not_apply, article_55_2_applies, no_lead_processing_not_cross_border, no_lead_main_or_single_establishment_not_identified, lead_authority_of_the_main_or_single_establishment]).

decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(Status, Citations)) :-
    lead_authority_check(Profile, Result, Citations),
    result_status(Result, Status).

result_status(competence_result(Outcome, _), Outcome).
result_status(indeterminate(MissingKeys), indeterminate(MissingKeys)).
result_status(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
result_status(input_problems(Problems), input_problems(Problems)).

gdpr_competence_and_lead_authority_status(Profile, Status) :-
    decide_gdpr_competence_and_lead_authority(Profile, gdpr_competence_and_lead_authority_verdict(Status, _Citations)).

gdpr_competence_and_lead_authority_checklist(Profile, [item(lead_authority, LeadResult, LeadCitations), item(case_handling, CaseResult, CaseCitations), item(sole_interlocutor, InterlocutorResult, InterlocutorCitations)]) :-
    lead_authority_check(Profile, LeadResult, LeadCitations),
    case_handling_check(Profile, CaseResult, CaseCitations),
    interlocutor_check(Profile, InterlocutorResult, InterlocutorCitations).

gdpr_competence_and_lead_authority_decision_resolvable(Profile) :-
    decide_gdpr_competence_and_lead_authority(Profile, _Verdict).

lead_profile([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)]).

test(the_lead_is_the_authority_of_the_main_establishment) :-
    lead_profile(Profile),
    findall(Result - Citations, lead_authority_check(Profile, Result, Citations), Answers),
    Answers == [competence_result(lead_authority_of_the_main_or_single_establishment, supervisory_authority_of(ireland)) - [cite(eu_reg_2016_679_art_56_1)]].
test(an_empty_profile_names_the_scope_key) :-
    lead_authority_check([], indeterminate([gdpr_applies]), []).
test(scope_not_applying_names_no_authority) :-
    interlocutor_check([attribute(gdpr_applies, does_not_apply)], competence_result(gdpr_does_not_apply, no_authority_named), []).
test(article_55_2_needs_the_member_state_concerned) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, true)], indeterminate([member_state_concerned]), []).
test(article_55_2_names_the_member_state_concerned) :-
    case_handling_check([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, true), attribute(member_state_concerned, spain)], competence_result(article_55_2_applies, supervisory_authority_of(spain)), [cite(eu_reg_2016_679_art_55_2)]).
test(an_unsure_judgement_with_a_decision_goes_to_review) :-
    lead_profile(Base),
    append(Base, [attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, decided_to_handle)], Profile),
    findall(Result, case_handling_check(Profile, Result, []), Results),
    Results == [needs_legal_review(open_textured(subject_matter_relates_only_to_establishment_in_seized_member_state, cite(eu_reg_2016_679_art_56_2)), [inputs_relied_on([gdpr_applies - applies, processing_by_body_acting_on_article_6_1_c_or_e - false, cross_border_processing - met, main_or_single_establishment_member_state - ireland, seized_authority_member_state - france, subject_matter_relates_only_to_establishment_in_seized_member_state - unsure, substantially_affects_data_subjects_only_in_seized_member_state - false, lead_authority_decision - decided_to_handle])])].
test(an_unsure_judgement_still_names_a_missing_decision) :-
    lead_profile(Base),
    append(Base, [attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false)], Profile),
    case_handling_check(Profile, indeterminate([lead_authority_decision]), []).
test(a_local_case_the_lead_declines_goes_to_the_informing_authority) :-
    lead_profile(Base),
    append(Base, [attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, false), attribute(substantially_affects_data_subjects_only_in_seized_member_state, true), attribute(lead_authority_decision, decided_not_to_handle)], Profile),
    case_handling_check(Profile, competence_result(local_case_handled_by_the_informing_authority, supervisory_authority_of(france)), Citations),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_56_2), cite(eu_reg_2016_679_art_56_3), cite(eu_reg_2016_679_art_56_5)]).
test(not_a_local_case_goes_to_the_lead) :-
    lead_profile(Base),
    append(Base, [attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, false), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false)], Profile),
    case_handling_check(Profile, competence_result(not_a_local_case_lead_authority_handles, supervisory_authority_of(ireland)), _).
test(the_seized_lead_handles_the_case) :-
    lead_profile(Base),
    append(Base, [attribute(seized_authority_member_state, ireland)], Profile),
    case_handling_check(Profile, competence_result(seized_authority_is_the_lead, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_1)]).
test(another_authority_is_not_the_sole_interlocutor) :-
    lead_profile(Base),
    append(Base, [attribute(interlocutor_member_state, france)], Profile),
    interlocutor_check(Profile, competence_result(is_not_the_sole_interlocutor, supervisory_authority_of(ireland)), [cite(eu_reg_2016_679_art_56_6)]).
test(an_unknown_key_is_an_input_problem) :-
    lead_authority_check([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(the_facade_projects_the_lead_outcome) :-
    lead_profile(Profile),
    gdpr_competence_and_lead_authority_status(Profile, lead_authority_of_the_main_or_single_establishment).

test(the_lead_is_not_another_authority, fail) :-
    lead_profile(Profile),
    lead_authority_check(Profile, competence_result(_, supervisory_authority_of(france)), _).
test(another_authority_is_never_the_sole_interlocutor, fail) :-
    lead_profile(Base),
    append(Base, [attribute(interlocutor_member_state, france)], Profile),
    interlocutor_check(Profile, competence_result(is_the_sole_interlocutor, _), _).
