% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [decide_swiss_fadp_art24_breach_notification/2, swiss_fadp_art24_breach_notification_status/2, swiss_fadp_art24_breach_notification_checklist/2, swiss_fadp_art24_breach_notification_decision_resolvable/1, swiss_fadp_art24_breach_notification_status_values/1, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, compare_swiss_eu_authority_notification/5, breach_report_content_check/3, data_subject_information_content_check/3, authority_notification_required/0, authority_notification_not_required/0, report_to_controller_required/0, report_to_controller_not_required/0, information_of_data_subject_required/0, information_of_data_subject_not_required/0, information_of_data_subject_may_be_restricted_deferred_or_omitted/0, same/0, differs/0, not_comparable/0, all_requirements_met/0, nature_of_breach/0, time_and_duration/0, categories_and_approximate_number_of_personal_data/0, categories_and_approximate_number_of_data_subjects/0, consequences_including_risks/0, measures_taken_or_planned/0, contact_person/0, simple_and_understandable_language/0, requirements_not_met/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_kernel, [swiss_fadp_art24_breach_notification_input_problems/2, key_state/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_citations, [implements/1]).

authority_notification_required.

authority_notification_not_required.

report_to_controller_required.

report_to_controller_not_required.

information_of_data_subject_required.

information_of_data_subject_not_required.

information_of_data_subject_may_be_restricted_deferred_or_omitted.

same.

differs.

not_comparable.

all_requirements_met.

nature_of_breach.

time_and_duration.

categories_and_approximate_number_of_personal_data.

categories_and_approximate_number_of_data_subjects.

consequences_including_risks.

measures_taken_or_planned.

contact_person.

simple_and_understandable_language.

requirements_not_met(ItemAtoms) :-
    clausal_is_list(ItemAtoms).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    nonvar(Reason),
    clausal_is_list(Context).

open_textured(ProfileKey, Citation) :-
    atom(ProfileKey),
    nonvar(Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Source, Detail) :-
    nonvar(Source),
    nonvar(Detail).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(ProfileKey) :-
    nonvar(ProfileKey).

duplicate_key(ProfileKey) :-
    atom(ProfileKey).

swiss_fadp_art24_breach_notification_status_values([authority_notification_required, authority_notification_not_required]).

referral_row(breach_of_data_security, cite(ch_fadp_art_5_h)).
referral_row(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, cite(ch_fadp_art_24_1)).
referral_row(information_necessary_for_protection_of_data_subject, cite(ch_fadp_art_24_4)).
referral_row(article_26_ground_or_statutory_secrecy_obligation_applies, cite(ch_fadp_art_24_5_a)).
referral_row(information_impossible_or_requires_disproportionate_effort, cite(ch_fadp_art_24_5_b)).
referral_row(information_ensured_comparably_by_public_announcement, cite(ch_fadp_art_24_5_c)).
referral_row(personal_data_breach, cite(eu_reg_2016_679_art_33_1)).
referral_row(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)).
referral_row(report_states_time_and_duration_so_far_as_possible, cite(ch_fadp_ord_art_15_1_b)).
referral_row(report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, cite(ch_fadp_ord_art_15_1_c)).
referral_row(report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, cite(ch_fadp_ord_art_15_1_d)).
referral_row(data_subject_information_in_simple_and_understandable_language, cite(ch_fadp_ord_art_15_3)).

query_inputs(swiss_controller_report_to_commissioner, [breach_of_data_security, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights]).
query_inputs(swiss_processor_report_to_controller, [breach_of_data_security]).
query_inputs(swiss_information_of_data_subject, [breach_of_data_security, information_necessary_for_protection_of_data_subject, commissioner_requested_information_of_data_subject, article_26_ground_or_statutory_secrecy_obligation_applies, information_impossible_or_requires_disproportionate_effort, information_ensured_comparably_by_public_announcement]).
query_inputs(eu_controller_notification_to_supervisory_authority, [personal_data_breach, breach_unlikely_to_result_in_risk]).

breach_report_content_rows([row(report_states_nature_of_breach, nature_of_breach, cite(ch_fadp_ord_art_15_1_a)), row(report_states_time_and_duration_so_far_as_possible, time_and_duration, cite(ch_fadp_ord_art_15_1_b)), row(report_states_categories_and_approximate_number_of_personal_data_so_far_as_possible, categories_and_approximate_number_of_personal_data, cite(ch_fadp_ord_art_15_1_c)), row(report_states_categories_and_approximate_number_of_data_subjects_so_far_as_possible, categories_and_approximate_number_of_data_subjects, cite(ch_fadp_ord_art_15_1_d)), row(report_states_consequences_including_risks, consequences_including_risks, cite(ch_fadp_ord_art_15_1_e)), row(report_states_measures_taken_or_planned, measures_taken_or_planned, cite(ch_fadp_ord_art_15_1_f)), row(report_states_contact_person, contact_person, cite(ch_fadp_ord_art_15_1_g))]).

breach_report_content_citations([cite(ch_fadp_art_24_2), cite(ch_fadp_ord_art_15_1), cite(ch_fadp_ord_art_15_1_a), cite(ch_fadp_ord_art_15_1_b), cite(ch_fadp_ord_art_15_1_c), cite(ch_fadp_ord_art_15_1_d), cite(ch_fadp_ord_art_15_1_e), cite(ch_fadp_ord_art_15_1_f), cite(ch_fadp_ord_art_15_1_g)]).

data_subject_information_content_rows([row(data_subject_information_states_nature_of_breach, nature_of_breach, cite(ch_fadp_ord_art_15_1_a)), row(data_subject_information_states_consequences_including_risks, consequences_including_risks, cite(ch_fadp_ord_art_15_1_e)), row(data_subject_information_states_measures_taken_or_planned, measures_taken_or_planned, cite(ch_fadp_ord_art_15_1_f)), row(data_subject_information_states_contact_person, contact_person, cite(ch_fadp_ord_art_15_1_g)), row(data_subject_information_in_simple_and_understandable_language, simple_and_understandable_language, cite(ch_fadp_ord_art_15_3))]).

data_subject_information_content_citations([cite(ch_fadp_ord_art_15_1_a), cite(ch_fadp_ord_art_15_1_e), cite(ch_fadp_ord_art_15_1_f), cite(ch_fadp_ord_art_15_1_g), cite(ch_fadp_ord_art_15_3)]).

first_key_in_state(_, [], _, none_found).
first_key_in_state(Profile, [ProfileKey|RemainingKeys], Wanted, Found) :-
    key_state(Profile, ProfileKey, State),
    first_key_step(State, Wanted, ProfileKey, Profile, RemainingKeys, Found).

first_key_step(Wanted, Wanted, ProfileKey, _, _, found(ProfileKey)).
first_key_step(State, Wanted, _, Profile, RemainingKeys, Found) :-
    dif(State, Wanted),
    first_key_in_state(Profile, RemainingKeys, Wanted, Found).

present_pairs(_, [], []).
present_pairs(Profile, [ProfileKey|RemainingKeys], Pairs) :-
    key_state(Profile, ProfileKey, State),
    present_pairs(Profile, RemainingKeys, LaterPairs),
    add_pair(State, ProfileKey, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(State, ProfileKey, LaterPairs, [ProfileKey - State|LaterPairs]) :-
    dif(State, absent).

open_answer(Profile, CandidateKeys, InputKeys, Result) :-
    first_key_in_state(Profile, CandidateKeys, absent, AbsentFound),
    open_answer_by_absent(AbsentFound, Profile, CandidateKeys, InputKeys, Result).

open_answer_by_absent(found(ProfileKey), _, _, _, indeterminate([ProfileKey])).
open_answer_by_absent(none_found, Profile, CandidateKeys, InputKeys, Result) :-
    first_key_in_state(Profile, CandidateKeys, unsure, UnsureFound),
    referral_answer(UnsureFound, Profile, InputKeys, Result).

referral_answer(found(ProfileKey), Profile, InputKeys, needs_legal_review(open_textured(ProfileKey, Citation), [inputs_relied_on(Pairs)])) :-
    referral_row(ProfileKey, Citation),
    present_pairs(Profile, InputKeys, Pairs).

swiss_controller_report_to_commissioner(Profile, Result, Citations) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    controller_report_answer(Problems, Profile, Result, Citations).

controller_report_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
controller_report_answer([], Profile, Result, Citations) :-
    key_state(Profile, breach_of_data_security, BreachState),
    key_state(Profile, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, HighRiskState),
    controller_report_route(BreachState, HighRiskState, Profile, Result, Citations).

controller_report_route(false, _, _, authority_notification_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]) :-
    implements(ch_fadp_art_5_h).
controller_report_route(BreachState, false, _, authority_notification_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]) :-
    implements(ch_fadp_art_24_1),
    member(BreachState, [true, unsure, absent]).
controller_report_route(true, true, _, authority_notification_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]) :-
    implements(ch_fadp_art_24_1).
controller_report_route(BreachState, HighRiskState, Profile, Result, []) :-
    implements(ch_fadp_art_24_1),
    controller_report_open(BreachState, HighRiskState),
    query_inputs(swiss_controller_report_to_commissioner, InputKeys),
    open_answer(Profile, InputKeys, InputKeys, Result).

controller_report_open(true, HighRiskState) :-
    member(HighRiskState, [unsure, absent]).
controller_report_open(BreachState, HighRiskState) :-
    member(BreachState, [unsure, absent]),
    member(HighRiskState, [true, unsure, absent]).

swiss_processor_report_to_controller(Profile, Result, Citations) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    processor_report_answer(Problems, Profile, Result, Citations).

processor_report_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
processor_report_answer([], Profile, Result, Citations) :-
    key_state(Profile, breach_of_data_security, BreachState),
    processor_report_route(BreachState, Profile, Result, Citations).

processor_report_route(false, _, report_to_controller_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]) :-
    implements(ch_fadp_art_5_h).
processor_report_route(true, _, report_to_controller_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]) :-
    implements(ch_fadp_art_24_3).
processor_report_route(BreachState, Profile, Result, []) :-
    implements(ch_fadp_art_24_3),
    member(BreachState, [unsure, absent]),
    query_inputs(swiss_processor_report_to_controller, InputKeys),
    open_answer(Profile, InputKeys, InputKeys, Result).

swiss_information_of_data_subject(Profile, Result, Citations) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    information_answer(Problems, Profile, Result, Citations).

information_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
information_answer([], Profile, Result, Citations) :-
    key_state(Profile, breach_of_data_security, BreachState),
    key_state(Profile, information_necessary_for_protection_of_data_subject, NecessityState),
    key_state(Profile, commissioner_requested_information_of_data_subject, RequestState),
    key_state(Profile, article_26_ground_or_statutory_secrecy_obligation_applies, Article26State),
    key_state(Profile, information_impossible_or_requires_disproportionate_effort, ImpossibilityState),
    key_state(Profile, information_ensured_comparably_by_public_announcement, AnnouncementState),
    information_ground_state(NecessityState, RequestState, Ground),
    restriction_exception_state([Article26State, ImpossibilityState, AnnouncementState], Exception),
    information_route(BreachState, Ground, Exception, Profile, Result, Citations).

information_ground_state(true, _, met) :-
    implements(ch_fadp_art_24_4).
information_ground_state(NecessityState, true, met) :-
    implements(ch_fadp_art_24_4),
    member(NecessityState, [false, unsure, absent]).
information_ground_state(false, false, failed) :-
    implements(ch_fadp_art_24_4).
information_ground_state(false, absent, open) :-
    implements(ch_fadp_art_24_4).
information_ground_state(NecessityState, RequestState, open) :-
    implements(ch_fadp_art_24_4),
    member(NecessityState, [unsure, absent]),
    member(RequestState, [false, absent]).

restriction_exception_state(ExceptionStates, held) :-
    implements(ch_fadp_art_24_5),
    memberd_t(true, ExceptionStates, true).
restriction_exception_state(ExceptionStates, all_failed) :-
    implements(ch_fadp_art_24_5),
    memberd_t(true, ExceptionStates, false),
    sort(ExceptionStates, [false]).
restriction_exception_state(ExceptionStates, open) :-
    implements(ch_fadp_art_24_5),
    memberd_t(true, ExceptionStates, false),
    sort(ExceptionStates, SortedStates),
    dif(SortedStates, [false]).

information_route(false, _, _, _, information_of_data_subject_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]) :-
    implements(ch_fadp_art_5_h).
information_route(BreachState, failed, _, _, information_of_data_subject_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]) :-
    implements(ch_fadp_art_24_4),
    member(BreachState, [true, unsure, absent]).
information_route(true, met, held, _, information_of_data_subject_may_be_restricted_deferred_or_omitted, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]) :-
    implements(ch_fadp_art_24_5).
information_route(true, met, all_failed, _, information_of_data_subject_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]) :-
    implements(ch_fadp_art_24_4).
information_route(BreachState, Ground, Exception, Profile, Result, []) :-
    implements(ch_fadp_art_24_4),
    information_open(BreachState, Ground, Exception),
    information_candidate_keys(Ground, Exception, CandidateKeys),
    query_inputs(swiss_information_of_data_subject, InputKeys),
    open_answer(Profile, CandidateKeys, InputKeys, Result).

information_open(BreachState, Ground, _) :-
    member(BreachState, [unsure, absent]),
    member(Ground, [met, open]).
information_open(true, open, _).
information_open(true, met, open).

information_candidate_keys(Ground, Exception, CandidateKeys) :-
    ground_candidate_keys(Ground, GroundKeys),
    exception_candidate_keys(Exception, ExceptionKeys),
    append([breach_of_data_security|GroundKeys], ExceptionKeys, CandidateKeys).

ground_candidate_keys(met, []).
ground_candidate_keys(open, [information_necessary_for_protection_of_data_subject, commissioner_requested_information_of_data_subject]).

exception_candidate_keys(held, []).
exception_candidate_keys(all_failed, [article_26_ground_or_statutory_secrecy_obligation_applies, information_impossible_or_requires_disproportionate_effort, information_ensured_comparably_by_public_announcement]).
exception_candidate_keys(open, [article_26_ground_or_statutory_secrecy_obligation_applies, information_impossible_or_requires_disproportionate_effort, information_ensured_comparably_by_public_announcement]).

eu_controller_notification_to_supervisory_authority(Profile, Result, Citations) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    eu_notification_answer(Problems, Profile, Result, Citations).

eu_notification_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
eu_notification_answer([], Profile, Result, Citations) :-
    key_state(Profile, personal_data_breach, BreachState),
    key_state(Profile, breach_unlikely_to_result_in_risk, UnlikelyState),
    eu_notification_route(BreachState, UnlikelyState, Profile, Result, Citations).

eu_notification_route(false, _, _, authority_notification_not_required, [cite(eu_reg_2016_679_art_33_1)]) :-
    implements(eu_reg_2016_679_art_33_1).
eu_notification_route(BreachState, true, _, authority_notification_not_required, [cite(eu_reg_2016_679_art_33_1)]) :-
    implements(eu_reg_2016_679_art_33_1),
    member(BreachState, [true, unsure, absent]).
eu_notification_route(true, false, _, authority_notification_required, [cite(eu_reg_2016_679_art_33_1)]) :-
    implements(eu_reg_2016_679_art_33_1).
eu_notification_route(BreachState, UnlikelyState, Profile, Result, []) :-
    implements(eu_reg_2016_679_art_33_1),
    eu_notification_open(BreachState, UnlikelyState),
    query_inputs(eu_controller_notification_to_supervisory_authority, InputKeys),
    open_answer(Profile, InputKeys, InputKeys, Result).

eu_notification_open(true, UnlikelyState) :-
    member(UnlikelyState, [unsure, absent]).
eu_notification_open(BreachState, UnlikelyState) :-
    member(BreachState, [unsure, absent]),
    member(UnlikelyState, [false, unsure, absent]).

compare_swiss_eu_authority_notification(Profile, SwissResult, EuResult, Difference, ChangedBy) :-
    swiss_controller_report_to_commissioner(Profile, SwissResult, _SwissCitations),
    eu_controller_notification_to_supervisory_authority(Profile, EuResult, _EuCitations),
    answer_kind(SwissResult, SwissKind),
    answer_kind(EuResult, EuKind),
    difference_by_kind(SwissKind, EuKind, SwissResult, EuResult, Difference, ChangedBy).

answer_kind(authority_notification_required, final).
answer_kind(authority_notification_not_required, final).
answer_kind(indeterminate(_), status).
answer_kind(needs_legal_review(_, _), status).
answer_kind(input_problems(_), status).

difference_by_kind(final, final, SameResult, SameResult, same, []) :-
    implements(ch_fadp_art_24_1).
difference_by_kind(final, final, SwissResult, EuResult, differs, [cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)]) :-
    implements(ch_fadp_art_24_1),
    dif(SwissResult, EuResult).
difference_by_kind(status, _, _, _, not_comparable, []).
difference_by_kind(final, status, _, _, not_comparable, []).

breach_report_content_check(Profile, Result, Citations) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    breach_report_content_answer(Problems, Profile, Result, Citations).

breach_report_content_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
breach_report_content_answer([], Profile, Result, Citations) :-
    implements(ch_fadp_ord_art_15_1),
    breach_report_content_rows(ContentRows),
    breach_report_content_citations(ContentCitations),
    content_check_answer(Profile, ContentRows, ContentCitations, Result, Citations).

data_subject_information_content_check(Profile, Result, Citations) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    data_subject_information_content_answer(Problems, Profile, Result, Citations).

data_subject_information_content_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
data_subject_information_content_answer([], Profile, Result, Citations) :-
    implements(ch_fadp_ord_art_15_3),
    data_subject_information_content_rows(ContentRows),
    data_subject_information_content_citations(ContentCitations),
    content_check_answer(Profile, ContentRows, ContentCitations, Result, Citations).

content_check_answer(Profile, ContentRows, ContentCitations, Result, Citations) :-
    maplist(row_key, ContentRows, ContentKeys),
    first_key_in_state(Profile, ContentKeys, absent, AbsentFound),
    content_by_absent(AbsentFound, Profile, ContentRows, ContentKeys, ContentCitations, Result, Citations).

row_key(row(ProfileKey, _, _), ProfileKey).

content_by_absent(found(ProfileKey), _, _, _, _, indeterminate([ProfileKey]), []).
content_by_absent(none_found, Profile, ContentRows, ContentKeys, ContentCitations, Result, Citations) :-
    first_key_in_state(Profile, ContentKeys, unsure, UnsureFound),
    content_by_unsure(UnsureFound, Profile, ContentRows, ContentKeys, ContentCitations, Result, Citations).

content_by_unsure(found(ProfileKey), Profile, _, ContentKeys, _, Review, []) :-
    referral_answer(found(ProfileKey), Profile, ContentKeys, Review).
content_by_unsure(none_found, Profile, ContentRows, _, ContentCitations, Result, ContentCitations) :-
    missing_items(Profile, ContentRows, ItemAtoms),
    content_verdict(ItemAtoms, Result).

missing_items(_, [], []).
missing_items(Profile, [row(ProfileKey, ItemAtom, _)|LaterRows], ItemAtoms) :-
    key_state(Profile, ProfileKey, State),
    missing_items(Profile, LaterRows, LaterItems),
    item_if_false(State, ItemAtom, LaterItems, ItemAtoms).

item_if_false(false, ItemAtom, LaterItems, [ItemAtom|LaterItems]).
item_if_false(true, _, LaterItems, LaterItems).

content_verdict([], all_requirements_met) :-
    implements(ch_fadp_ord_art_15_1).
content_verdict([ItemAtom|LaterItems], requirements_not_met([ItemAtom|LaterItems])) :-
    implements(ch_fadp_ord_art_15_1).

decide_swiss_fadp_art24_breach_notification(Profile, swiss_fadp_art24_breach_notification_verdict(Status, Citations)) :-
    swiss_controller_report_to_commissioner(Profile, Status, Citations).

swiss_fadp_art24_breach_notification_status(Profile, Status) :-
    decide_swiss_fadp_art24_breach_notification(Profile, swiss_fadp_art24_breach_notification_verdict(Status, _Citations)).

headline_checklist_rows([row(breach_of_data_security, breach_of_data_security, cite(ch_fadp_art_5_h)), row(likely_high_risk_to_personality_or_fundamental_rights, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, cite(ch_fadp_art_24_1))]).

swiss_fadp_art24_breach_notification_checklist(Profile, ChecklistItems) :-
    swiss_fadp_art24_breach_notification_input_problems(Profile, Problems),
    checklist_by_problems(Problems, Profile, ChecklistItems).

checklist_by_problems([Problem|Problems], _, [item(input_check, input_problems([Problem|Problems]), cite(ch_fadp_art_24_1))]).
checklist_by_problems([], Profile, ChecklistItems) :-
    headline_checklist_rows(ChecklistRows),
    maplist(checklist_item(Profile), ChecklistRows, ChecklistItems).

checklist_item(Profile, row(Identifier, ProfileKey, Citation), item(Identifier, Status, Citation)) :-
    key_state(Profile, ProfileKey, State),
    checklist_status(State, ProfileKey, Status).

checklist_status(true, _, met).
checklist_status(false, ProfileKey, unmet(ProfileKey)).
checklist_status(absent, ProfileKey, unknown([ProfileKey])).
checklist_status(unsure, ProfileKey, unknown([ProfileKey])).

swiss_fadp_art24_breach_notification_decision_resolvable(Profile) :-
    decide_swiss_fadp_art24_breach_notification(Profile, _Verdict).

rows_profile(ContentRows, Values, Profile) :-
    maplist(row_attribute, ContentRows, Values, Profile).

row_attribute(row(ProfileKey, _, _), Value, attribute(ProfileKey, Value)).

test(controller_must_report_a_likely_high_risk_breach) :-
    swiss_controller_report_to_commissioner([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true)], Result, Citations),
    Result == authority_notification_required,
    Citations == [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)].
test(controller_no_breach_settles_with_the_other_key_absent) :-
    swiss_controller_report_to_commissioner([attribute(breach_of_data_security, false)], authority_notification_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)]).
test(controller_missing_key_named_before_unsure) :-
    swiss_controller_report_to_commissioner([attribute(breach_of_data_security, unsure)], Result, Citations),
    Result == indeterminate([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights]),
    Citations == [].
test(controller_unsure_breach_is_referred) :-
    swiss_controller_report_to_commissioner([attribute(breach_of_data_security, unsure), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true)], Result, Citations),
    Result == needs_legal_review(open_textured(breach_of_data_security, cite(ch_fadp_art_5_h)), [inputs_relied_on([breach_of_data_security - unsure, breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights - true])]),
    Citations == [].
test(controller_gives_exactly_one_solution) :-
    findall(Result - Citations, swiss_controller_report_to_commissioner([attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, false)], Result, Citations), Answers),
    length(Answers, 1).
test(controller_input_problem_comes_first) :-
    swiss_controller_report_to_commissioner([attribute(as_of_date, whatever), attribute(breach_of_data_security, true)], Result, Citations),
    Result == input_problems([unknown_key(as_of_date)]),
    Citations == [].
test(processor_must_report_every_breach) :-
    swiss_processor_report_to_controller([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, false)], report_to_controller_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_3)]).
test(processor_unsure_breach_is_referred) :-
    swiss_processor_report_to_controller([attribute(breach_of_data_security, unsure)], Result, []),
    Result == needs_legal_review(open_textured(breach_of_data_security, cite(ch_fadp_art_5_h)), [inputs_relied_on([breach_of_data_security - unsure])]).
test(processor_not_an_attribute_list) :-
    swiss_processor_report_to_controller(foo, Result, []),
    Result == input_problems([wrong_type(profile)]).
test(information_required_on_request_without_exception) :-
    swiss_information_of_data_subject([attribute(breach_of_data_security, true), attribute(information_necessary_for_protection_of_data_subject, false), attribute(commissioner_requested_information_of_data_subject, true), attribute(article_26_ground_or_statutory_secrecy_obligation_applies, false), attribute(information_impossible_or_requires_disproportionate_effort, false), attribute(information_ensured_comparably_by_public_announcement, false)], information_of_data_subject_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]).
test(information_may_be_restricted_when_an_exception_holds) :-
    swiss_information_of_data_subject([attribute(breach_of_data_security, true), attribute(information_necessary_for_protection_of_data_subject, true), attribute(article_26_ground_or_statutory_secrecy_obligation_applies, unsure), attribute(information_impossible_or_requires_disproportionate_effort, true)], information_of_data_subject_may_be_restricted_deferred_or_omitted, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4), cite(ch_fadp_art_24_5)]).
test(information_unsure_exception_is_referred) :-
    swiss_information_of_data_subject([attribute(breach_of_data_security, true), attribute(information_necessary_for_protection_of_data_subject, true), attribute(article_26_ground_or_statutory_secrecy_obligation_applies, unsure), attribute(information_impossible_or_requires_disproportionate_effort, false), attribute(information_ensured_comparably_by_public_announcement, false)], Result, []),
    Result == needs_legal_review(open_textured(article_26_ground_or_statutory_secrecy_obligation_applies, cite(ch_fadp_art_24_5_a)), [inputs_relied_on([breach_of_data_security - true, information_necessary_for_protection_of_data_subject - true, article_26_ground_or_statutory_secrecy_obligation_applies - unsure, information_impossible_or_requires_disproportionate_effort - false, information_ensured_comparably_by_public_announcement - false])]).
test(information_missing_necessity_is_named) :-
    swiss_information_of_data_subject([attribute(breach_of_data_security, true), attribute(commissioner_requested_information_of_data_subject, false)], Result, []),
    Result == indeterminate([information_necessary_for_protection_of_data_subject]).
test(information_missing_exception_named_before_unsure_one) :-
    swiss_information_of_data_subject([attribute(breach_of_data_security, true), attribute(information_necessary_for_protection_of_data_subject, true), attribute(information_impossible_or_requires_disproportionate_effort, unsure)], Result, []),
    Result == indeterminate([article_26_ground_or_statutory_secrecy_obligation_applies]).
test(information_failed_ground_settles_an_unsure_breach) :-
    swiss_information_of_data_subject([attribute(breach_of_data_security, unsure), attribute(information_necessary_for_protection_of_data_subject, false), attribute(commissioner_requested_information_of_data_subject, false)], information_of_data_subject_not_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_4)]).
test(information_unsure_crisp_key_is_an_input_problem) :-
    swiss_information_of_data_subject([attribute(commissioner_requested_information_of_data_subject, unsure)], Result, []),
    Result == input_problems([wrong_type(commissioner_requested_information_of_data_subject)]).
test(eu_notification_required) :-
    eu_controller_notification_to_supervisory_authority([attribute(personal_data_breach, true), attribute(breach_unlikely_to_result_in_risk, false)], authority_notification_required, [cite(eu_reg_2016_679_art_33_1)]).
test(eu_unlikely_risk_settles_an_unsure_breach) :-
    eu_controller_notification_to_supervisory_authority([attribute(personal_data_breach, unsure), attribute(breach_unlikely_to_result_in_risk, true)], authority_notification_not_required, [cite(eu_reg_2016_679_art_33_1)]).
test(comparison_differs_on_the_thresholds) :-
    compare_swiss_eu_authority_notification([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, false), attribute(personal_data_breach, true), attribute(breach_unlikely_to_result_in_risk, false)], SwissResult, EuResult, Difference, ChangedBy),
    SwissResult == authority_notification_not_required,
    EuResult == authority_notification_required,
    Difference == differs,
    ChangedBy == [cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)].
test(comparison_same) :-
    compare_swiss_eu_authority_notification([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true), attribute(personal_data_breach, true), attribute(breach_unlikely_to_result_in_risk, false)], authority_notification_required, authority_notification_required, same, []).
test(comparison_not_comparable_keeps_each_side) :-
    compare_swiss_eu_authority_notification([attribute(personal_data_breach, true), attribute(breach_unlikely_to_result_in_risk, false)], SwissResult, EuResult, Difference, ChangedBy),
    SwissResult == indeterminate([breach_of_data_security]),
    EuResult == authority_notification_required,
    Difference == not_comparable,
    ChangedBy == [].
test(comparison_with_input_problems) :-
    compare_swiss_eu_authority_notification([attribute(personal_data_breach, maybe)], SwissResult, EuResult, not_comparable, []),
    SwissResult == input_problems([wrong_type(personal_data_breach)]),
    EuResult == input_problems([wrong_type(personal_data_breach)]).
test(comparison_gives_exactly_one_solution) :-
    findall(Difference, compare_swiss_eu_authority_notification([], _, _, Difference, _), Differences),
    Differences == [not_comparable].
test(report_with_all_items_meets_the_requirements) :-
    breach_report_content_rows(ContentRows),
    rows_profile(ContentRows, [true, true, true, true, true, true, true], Profile),
    breach_report_content_check(Profile, Result, Citations),
    Result == all_requirements_met,
    breach_report_content_citations(Citations).
test(report_lists_missing_items_in_letter_order) :-
    breach_report_content_rows(ContentRows),
    rows_profile(ContentRows, [false, true, true, true, true, true, false], Profile),
    breach_report_content_check(Profile, Result, _),
    Result == requirements_not_met([nature_of_breach, contact_person]).
test(report_absent_key_named_even_with_a_false_item) :-
    breach_report_content_check([attribute(report_states_nature_of_breach, false)], Result, []),
    Result == indeterminate([report_states_time_and_duration_so_far_as_possible]).
test(report_unsure_as_far_as_possible_is_referred) :-
    breach_report_content_rows(ContentRows),
    rows_profile(ContentRows, [true, unsure, true, true, true, true, true], Profile),
    breach_report_content_check(Profile, Result, []),
    Result = needs_legal_review(open_textured(report_states_time_and_duration_so_far_as_possible, cite(ch_fadp_ord_art_15_1_b)), [inputs_relied_on(Pairs)]),
    length(Pairs, 7).
test(information_content_lists_the_language) :-
    data_subject_information_content_rows(ContentRows),
    rows_profile(ContentRows, [true, true, true, true, false], Profile),
    data_subject_information_content_check(Profile, Result, Citations),
    Result == requirements_not_met([simple_and_understandable_language]),
    data_subject_information_content_citations(Citations).
test(information_content_unsure_language_is_referred) :-
    data_subject_information_content_rows(ContentRows),
    rows_profile(ContentRows, [true, false, true, true, unsure], Profile),
    data_subject_information_content_check(Profile, Result, []),
    Result = needs_legal_review(open_textured(data_subject_information_in_simple_and_understandable_language, cite(ch_fadp_ord_art_15_3)), [inputs_relied_on(_)]).
test(facade_headline_verdict) :-
    decide_swiss_fadp_art24_breach_notification([attribute(breach_of_data_security, true), attribute(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, true)], swiss_fadp_art24_breach_notification_verdict(authority_notification_required, [cite(ch_fadp_art_5_h), cite(ch_fadp_art_24_1)])).
test(checklist_carries_a_citation_per_item) :-
    swiss_fadp_art24_breach_notification_checklist([attribute(breach_of_data_security, true)], ChecklistItems),
    ChecklistItems == [item(breach_of_data_security, met, cite(ch_fadp_art_5_h)), item(likely_high_risk_to_personality_or_fundamental_rights, unknown([breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights]), cite(ch_fadp_art_24_1))].

test(controller_no_breach_is_not_required_to_report, fail) :-
    swiss_controller_report_to_commissioner([attribute(breach_of_data_security, false)], authority_notification_required, _).
test(eu_unlikely_risk_is_not_required, fail) :-
    eu_controller_notification_to_supervisory_authority([attribute(personal_data_breach, unsure), attribute(breach_unlikely_to_result_in_risk, true)], authority_notification_required, _).
test(report_missing_items_are_not_all_met, fail) :-
    breach_report_content_rows(ContentRows),
    rows_profile(ContentRows, [false, true, true, true, true, true, false], Profile),
    breach_report_content_check(Profile, all_requirements_met, _).
