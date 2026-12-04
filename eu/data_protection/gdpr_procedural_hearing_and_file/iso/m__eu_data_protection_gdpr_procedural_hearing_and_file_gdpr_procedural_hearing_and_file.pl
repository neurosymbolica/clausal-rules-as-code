% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_procedural_hearing_and_file_gdpr_procedural_hearing_and_file, [decide_gdpr_procedural_hearing_and_file/2, gdpr_procedural_hearing_and_file_status/2, gdpr_procedural_hearing_and_file_checklist/2, gdpr_procedural_hearing_and_file_decision_resolvable/1, gdpr_procedural_hearing_and_file_status_values/1, preliminary_findings_check/3, time_limit_check/4, complainant_findings_check/3, new_elements_hearing_check/3, file_access_check/3, confidentiality_claim_check/3, requirements_met/0, requirements_not_met/0, time_limit_within_the_bounds/0, time_limit_shorter_than_three_weeks/0, time_limit_longer_than_six_weeks/0, findings_to_be_provided_to_the_complainant/0, no_provision_under_article_20/0, views_to_be_heard_before_submission/0, no_duty_under_article_22_1/0, not_in_the_administrative_file/0, excluded_correspondence_or_deliberations/0, excluded_confidential_information/0, objection_access_not_necessary/0, access_to_be_granted/0, access_to_objection_to_be_granted/0, no_access_right_for_the_complainant/0, requirements_not_met_authority_may_assume_not_confidential/0, findings_of_the_investigation/0, all_the_facts/0, list_of_evidence_relied_upon/0, entire_legal_assessment/0, corrective_measures_considered/0, main_elements_for_the_fine/0, reply_time_limit/0, access_to_the_administrative_file/0, exhaustive_and_sufficiently_clear_allegations/0, clear_identification_of_the_information/0, reasons_for_the_confidentiality_claimed/0, full_version_of_the_information/0, proposed_non_confidential_version/0, required_identification_of_documents_and_persons/0, substantiation_for_each_document_or_part/0, redacted_non_confidential_version/0, concise_description_of_each_redaction/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_kernel, [gdpr_procedural_hearing_and_file_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_procedural_hearing_and_file_citations, [implements/1]).

time_limit_window(preliminary_findings_reply, preliminary_findings_reply_time_limit_days, cite(eu_reg_2025_2518_art_19_5)).
time_limit_window(complainant_views, complainant_views_time_limit_days, cite(eu_reg_2025_2518_art_20_1)).
time_limit_window(new_elements_views, new_elements_views_time_limit_days, cite(eu_reg_2025_2518_art_22_2)).
time_limit_window(confidentiality_substantiation, confidentiality_substantiation_time_limit_days, cite(eu_reg_2025_2518_art_25_5)).

requirements_met.

requirements_not_met.

requirements_not_met_authority_may_assume_not_confidential.

time_limit_within_the_bounds.

time_limit_shorter_than_three_weeks.

time_limit_longer_than_six_weeks.

findings_to_be_provided_to_the_complainant.

no_provision_under_article_20.

views_to_be_heard_before_submission.

no_duty_under_article_22_1.

not_in_the_administrative_file.

excluded_correspondence_or_deliberations.

excluded_confidential_information.

objection_access_not_necessary.

access_to_be_granted.

access_to_objection_to_be_granted.

no_access_right_for_the_complainant.

findings_of_the_investigation.

all_the_facts.

list_of_evidence_relied_upon.

entire_legal_assessment.

corrective_measures_considered.

main_elements_for_the_fine.

reply_time_limit.

access_to_the_administrative_file.

exhaustive_and_sufficiently_clear_allegations.

clear_identification_of_the_information.

reasons_for_the_confidentiality_claimed.

full_version_of_the_information.

proposed_non_confidential_version.

required_identification_of_documents_and_persons.

substantiation_for_each_document_or_part.

redacted_non_confidential_version.

concise_description_of_each_redaction.

gdpr_procedural_hearing_and_file_status_values([requirements_met, requirements_not_met, requirements_not_met_authority_may_assume_not_confidential, time_limit_within_the_bounds, time_limit_shorter_than_three_weeks, time_limit_longer_than_six_weeks, findings_to_be_provided_to_the_complainant, no_provision_under_article_20, views_to_be_heard_before_submission, no_duty_under_article_22_1, not_in_the_administrative_file, excluded_correspondence_or_deliberations, excluded_confidential_information, objection_access_not_necessary, access_to_be_granted, access_to_objection_to_be_granted, no_access_right_for_the_complainant]).

key_reading(Profile, ProfileKey, present(Value)) :-
    profile_get(Profile, ProfileKey, Value).
key_reading(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).

first_absent_pair([], none).
first_absent_pair([ProfileKey - absent|_], key(ProfileKey)).
first_absent_pair([_ - present(_)|Remaining], First) :-
    first_absent_pair(Remaining, First).

either_true(true, _, true).
either_true(false, Truth, Truth).

judgement_pairs(_, [], []).
judgement_pairs(Profile, [JudgementKey|JudgementKeys], Pairs) :-
    key_reading(Profile, JudgementKey, Reading),
    judgement_pairs(Profile, JudgementKeys, LaterPairs),
    add_pair(Reading, JudgementKey, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(present(Value), JudgementKey, LaterPairs, [JudgementKey - Value|LaterPairs]).

referral_citation(allegations_presented_exhaustively_and_sufficiently_clearly, cite(eu_reg_2025_2518_art_19_2)).
referral_citation(document_contains_confidential_information_under_article_25_1, cite(eu_reg_2025_2518_art_25_1)).
referral_citation(access_to_objection_necessary_to_make_views_known, cite(eu_reg_2025_2518_art_24_4)).
referral_citation(decision_liable_to_affect_complainant_adversely, cite(eu_reg_2025_2518_art_24_2)).
referral_citation(proposed_non_confidential_version_provided_where_possible, cite(eu_reg_2025_2518_art_25_3)).
referral_citation(redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, cite(eu_reg_2025_2518_art_25_5_b)).

open_textured_referral(JudgementKey, Profile, JudgementKeys, needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)])) :-
    referral_citation(JudgementKey, Citation),
    judgement_pairs(Profile, JudgementKeys, Pairs).

needed_entries(_, [], []).
needed_entries(Profile, [checklist_row(ProfileKey, RowRole, _)|ChecklistRows], Entries) :-
    key_reading(Profile, ProfileKey, Reading),
    row_needed_t(RowRole, Profile, Needed),
    needed_entries(Profile, ChecklistRows, LaterEntries),
    add_entry(Needed, ProfileKey, Reading, RowRole, LaterEntries, Entries).

add_entry(false, _, _, _, Entries, Entries).
add_entry(true, ProfileKey, Reading, RowRole, LaterEntries, [entry(ProfileKey, Reading, EntryKind)|LaterEntries]) :-
    role_entry_kind(RowRole, EntryKind).

role_entry_kind(plain_item(ItemAtom), item(ItemAtom)).
role_entry_kind(gated_item(ItemAtom, _), item(ItemAtom)).
role_entry_kind(gate(_), gate).

row_needed_t(plain_item(_), _, true).
row_needed_t(gate(GatedKeys), Profile, Needed) :-
    maplist(key_reading(Profile), GatedKeys, Readings),
    all_true_t(Readings, AllTrue),
    gate_needed(AllTrue, Needed).
row_needed_t(gated_item(_, GateKey), Profile, Needed) :-
    key_reading(Profile, GateKey, GateReading),
    gate_open_t(GateReading, Needed).

all_true_t([], true).
all_true_t([present(true)|Readings], Truth) :-
    all_true_t(Readings, Truth).
all_true_t([present(false)|_], false).
all_true_t([present(unsure)|_], false).
all_true_t([absent|_], false).

gate_needed(true, false).
gate_needed(false, true).

gate_open_t(present(true), true).
gate_open_t(present(false), false).
gate_open_t(absent, false).

checklist_reading(Entries, ChecklistReading) :-
    first_absent_entry(Entries, FirstAbsent),
    checklist_after_absence(FirstAbsent, Entries, ChecklistReading).

checklist_after_absence(key(ProfileKey), _, missing(ProfileKey)).
checklist_after_absence(none, Entries, ChecklistReading) :-
    first_unsure_entry(Entries, FirstUnsure),
    checklist_after_judgement(FirstUnsure, Entries, ChecklistReading).

checklist_after_judgement(key(JudgementKey), _, unsure(JudgementKey)).
checklist_after_judgement(none, Entries, unmet(UnmetItems)) :-
    unmet_items(Entries, UnmetItems).

first_absent_entry([], none).
first_absent_entry([entry(ProfileKey, absent, _)|_], key(ProfileKey)).
first_absent_entry([entry(_, present(_), _)|Entries], First) :-
    first_absent_entry(Entries, First).

first_unsure_entry([], none).
first_unsure_entry([entry(ProfileKey, present(unsure), _)|_], key(ProfileKey)).
first_unsure_entry([entry(_, present(true), _)|Entries], First) :-
    first_unsure_entry(Entries, First).
first_unsure_entry([entry(_, present(false), _)|Entries], First) :-
    first_unsure_entry(Entries, First).
first_unsure_entry([entry(_, absent, _)|Entries], First) :-
    first_unsure_entry(Entries, First).

unmet_items([], []).
unmet_items([entry(_, present(false), item(ItemAtom))|Entries], [ItemAtom|UnmetItems]) :-
    unmet_items(Entries, UnmetItems).
unmet_items([entry(_, present(false), gate)|Entries], UnmetItems) :-
    unmet_items(Entries, UnmetItems).
unmet_items([entry(_, present(true), _)|Entries], UnmetItems) :-
    unmet_items(Entries, UnmetItems).

checklist_items(_, [], []).
checklist_items(Profile, [checklist_row(ProfileKey, RowRole, Citation)|ChecklistRows], Items) :-
    checklist_items(Profile, ChecklistRows, LaterItems),
    row_items(RowRole, ProfileKey, Citation, Profile, LaterItems, Items).

row_items(gate(_), _, _, _, Items, Items).
row_items(plain_item(ItemAtom), ProfileKey, Citation, Profile, LaterItems, [item(ItemAtom, ItemStatus, Citation)|LaterItems]) :-
    key_reading(Profile, ProfileKey, Reading),
    reading_status(Reading, ProfileKey, ItemStatus).
row_items(gated_item(ItemAtom, GateKey), ProfileKey, Citation, Profile, LaterItems, [item(ItemAtom, ItemStatus, Citation)|LaterItems]) :-
    key_reading(Profile, GateKey, GateReading),
    key_reading(Profile, ProfileKey, Reading),
    gated_status(GateReading, Reading, ProfileKey, ItemStatus).

gated_status(present(false), _, _, inapplicable).
gated_status(GateReading, Reading, ProfileKey, ItemStatus) :-
    dif(GateReading, present(false)),
    reading_status(Reading, ProfileKey, ItemStatus).

reading_status(present(true), _, met).
reading_status(present(false), ProfileKey, unmet(ProfileKey)).
reading_status(present(unsure), ProfileKey, unknown([ProfileKey])).
reading_status(absent, ProfileKey, unknown([ProfileKey])).

preliminary_findings_row(preliminary_findings_include_findings_of_the_investigation, plain_item(findings_of_the_investigation), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(preliminary_findings_set_out_all_the_facts, plain_item(all_the_facts), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(preliminary_findings_include_list_of_evidence_relied_upon, plain_item(list_of_evidence_relied_upon), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(preliminary_findings_set_out_entire_legal_assessment, plain_item(entire_legal_assessment), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(preliminary_findings_indicate_corrective_measures_considered, plain_item(corrective_measures_considered), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(administrative_fine_considered, gate([preliminary_findings_list_main_elements_for_the_fine]), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(preliminary_findings_list_main_elements_for_the_fine, gated_item(main_elements_for_the_fine, administrative_fine_considered), cite(eu_reg_2025_2518_art_19_2)).
preliminary_findings_row(reply_time_limit_set_on_notification, plain_item(reply_time_limit), cite(eu_reg_2025_2518_art_19_5)).
preliminary_findings_row(file_access_provided_on_notification, plain_item(access_to_the_administrative_file), cite(eu_reg_2025_2518_art_19_6)).
preliminary_findings_row(allegations_presented_exhaustively_and_sufficiently_clearly, plain_item(exhaustive_and_sufficiently_clear_allegations), cite(eu_reg_2025_2518_art_19_2)).

preliminary_findings_judgement_keys([allegations_presented_exhaustively_and_sufficiently_clearly]).

preliminary_findings_citations([cite(eu_reg_2025_2518_art_19_2), cite(eu_reg_2025_2518_art_19_4), cite(eu_reg_2025_2518_art_19_5), cite(eu_reg_2025_2518_art_19_6)]).

preliminary_findings_rows(ChecklistRows) :-
    findall(checklist_row(ProfileKey, RowRole, Citation), preliminary_findings_row(ProfileKey, RowRole, Citation), ChecklistRows).

preliminary_findings_check(Profile, Result, Citations) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    preliminary_findings_answer(Problems, Profile, Result, Citations).

preliminary_findings_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
preliminary_findings_answer([], Profile, Result, Citations) :-
    implements(eu_reg_2025_2518_art_19_1),
    implements(eu_reg_2025_2518_art_19_7),
    preliminary_findings_rows(ChecklistRows),
    needed_entries(Profile, ChecklistRows, Entries),
    checklist_reading(Entries, ChecklistReading),
    preliminary_findings_result(ChecklistReading, Profile, Result, Citations).

preliminary_findings_result(missing(ProfileKey), _, indeterminate([ProfileKey]), []).
preliminary_findings_result(unsure(JudgementKey), Profile, Referral, []) :-
    implements(eu_reg_2025_2518_art_19_2),
    preliminary_findings_judgement_keys(JudgementKeys),
    open_textured_referral(JudgementKey, Profile, JudgementKeys, Referral).
preliminary_findings_result(unmet([]), _, checklist_result(requirements_met, []), Citations) :-
    implements(eu_reg_2025_2518_art_19_2),
    preliminary_findings_citations(Citations).
preliminary_findings_result(unmet([UnmetItem|UnmetItems]), _, checklist_result(requirements_not_met, [UnmetItem|UnmetItems]), Citations) :-
    implements(eu_reg_2025_2518_art_19_2),
    preliminary_findings_citations(Citations).

time_limit_check(Profile, Window, Result, Citations) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, ProfileProblems),
    window_problems(Window, WindowProblems),
    append(ProfileProblems, WindowProblems, Problems),
    time_limit_answer(Problems, Profile, Window, Result, Citations).

window_problems(Window, [wrong_type(window)]) :-
    var(Window).
window_problems(Window, WindowProblems) :-
    nonvar(Window),
    findall(KnownWindow, time_limit_window(KnownWindow, _, _), KnownWindows),
    memberd_t(Window, KnownWindows, IsKnown),
    known_window_problems(IsKnown, WindowProblems).

known_window_problems(true, []).
known_window_problems(false, [wrong_type(window)]).

time_limit_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
time_limit_answer([], Profile, Window, Result, Citations) :-
    time_limit_window(Window, WindowDayKey, Citation),
    key_reading(Profile, WindowDayKey, Reading),
    time_limit_result(Reading, Window, WindowDayKey, Citation, Result, Citations).

time_limit_result(absent, _, WindowDayKey, _, indeterminate([WindowDayKey]), []).
time_limit_result(present(WindowDays), Window, _, Citation, Outcome, [Citation]) :-
    window_outcome(Window, WindowDays, Outcome).

window_outcome(preliminary_findings_reply, WindowDays, time_limit_shorter_than_three_weeks) :-
    implements(eu_reg_2025_2518_art_19_5),
    WindowDays #< 21.
window_outcome(preliminary_findings_reply, WindowDays, time_limit_within_the_bounds) :-
    implements(eu_reg_2025_2518_art_19_5),
    WindowDays #>= 21,
    WindowDays #< 43.
window_outcome(preliminary_findings_reply, WindowDays, time_limit_longer_than_six_weeks) :-
    implements(eu_reg_2025_2518_art_19_5),
    WindowDays #> 42.
window_outcome(complainant_views, WindowDays, time_limit_shorter_than_three_weeks) :-
    implements(eu_reg_2025_2518_art_20_1),
    WindowDays #< 21.
window_outcome(complainant_views, WindowDays, time_limit_within_the_bounds) :-
    implements(eu_reg_2025_2518_art_20_1),
    WindowDays #>= 21,
    WindowDays #< 43.
window_outcome(complainant_views, WindowDays, time_limit_longer_than_six_weeks) :-
    implements(eu_reg_2025_2518_art_20_1),
    WindowDays #> 42.
window_outcome(new_elements_views, WindowDays, time_limit_shorter_than_three_weeks) :-
    implements(eu_reg_2025_2518_art_22_2),
    WindowDays #< 21.
window_outcome(new_elements_views, WindowDays, time_limit_within_the_bounds) :-
    implements(eu_reg_2025_2518_art_22_2),
    WindowDays #>= 21,
    WindowDays #< 43.
window_outcome(new_elements_views, WindowDays, time_limit_longer_than_six_weeks) :-
    implements(eu_reg_2025_2518_art_22_2),
    WindowDays #> 42.
window_outcome(confidentiality_substantiation, WindowDays, time_limit_within_the_bounds) :-
    implements(eu_reg_2025_2518_art_25_5),
    WindowDays #< 43.
window_outcome(confidentiality_substantiation, WindowDays, time_limit_longer_than_six_weeks) :-
    implements(eu_reg_2025_2518_art_25_5),
    WindowDays #> 42.

complainant_findings_trigger(complaint_received_on_matter_of_preliminary_findings, cite(eu_reg_2025_2518_art_20_1)).
complainant_findings_trigger(complaint_handled_jointly_with_other_complaints, cite(eu_reg_2025_2518_art_20_3_a)).
complainant_findings_trigger(part_of_complaint_handled_separately, cite(eu_reg_2025_2518_art_20_3_b)).
complainant_findings_trigger(investigation_scope_modified_in_preliminary_findings, cite(eu_reg_2025_2518_art_20_3_c)).

complainant_findings_citations([cite(eu_reg_2025_2518_art_20_1), cite(eu_reg_2025_2518_art_20_3), cite(eu_reg_2025_2518_art_20_3_a), cite(eu_reg_2025_2518_art_20_3_b), cite(eu_reg_2025_2518_art_20_3_c)]).

complainant_findings_check(Profile, Result, Citations) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    complainant_findings_answer(Problems, Profile, Result, Citations).

complainant_findings_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
complainant_findings_answer([], Profile, Result, Citations) :-
    implements(eu_reg_2025_2518_art_20_2),
    findall(TriggerKey, complainant_findings_trigger(TriggerKey, _), TriggerKeys),
    maplist(key_reading(Profile), TriggerKeys, Readings),
    memberd_t(present(true), Readings, AnyTrue),
    pairs_keys_values(KeyReadings, TriggerKeys, Readings),
    first_absent_pair(KeyReadings, FirstAbsent),
    complainant_findings_result(AnyTrue, FirstAbsent, Result, Citations).

complainant_findings_result(true, _, findings_to_be_provided_to_the_complainant, Citations) :-
    implements(eu_reg_2025_2518_art_20_1),
    complainant_findings_citations(Citations).
complainant_findings_result(false, key(ProfileKey), indeterminate([ProfileKey]), []).
complainant_findings_result(false, none, no_provision_under_article_20, Citations) :-
    implements(eu_reg_2025_2518_art_20_3),
    complainant_findings_citations(Citations).

new_elements_condition(revised_draft_decision_finds_infringement, cite(eu_reg_2025_2518_art_22_1)).
new_elements_condition(lead_authority_determined_new_elements_in_revised_draft, cite(eu_reg_2025_2518_art_22_1)).

new_elements_hearing_check(Profile, Result, Citations) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    new_elements_hearing_answer(Problems, Profile, Result, Citations).

new_elements_hearing_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
new_elements_hearing_answer([], Profile, Result, Citations) :-
    findall(ConditionKey, new_elements_condition(ConditionKey, _), ConditionKeys),
    maplist(key_reading(Profile), ConditionKeys, Readings),
    memberd_t(present(false), Readings, AnyFalse),
    pairs_keys_values(KeyReadings, ConditionKeys, Readings),
    first_absent_pair(KeyReadings, FirstAbsent),
    new_elements_hearing_result(AnyFalse, FirstAbsent, Result, Citations).

new_elements_hearing_result(true, _, no_duty_under_article_22_1, [cite(eu_reg_2025_2518_art_22_1)]) :-
    implements(eu_reg_2025_2518_art_22_1).
new_elements_hearing_result(false, key(ProfileKey), indeterminate([ProfileKey]), []).
new_elements_hearing_result(false, none, views_to_be_heard_before_submission, [cite(eu_reg_2025_2518_art_22_1), cite(eu_reg_2025_2518_art_22_2)]) :-
    implements(eu_reg_2025_2518_art_22_1).

document_kind_rule(internal_communication_within_a_supervisory_authority, outside_the_file, cite(eu_reg_2025_2518_art_24_1)).
document_kind_rule(document_outside_the_administrative_file, outside_the_file, cite(eu_reg_2025_2518_art_24_1)).
document_kind_rule(correspondence_or_deliberations_between_supervisory_authorities, excluded_correspondence, cite(eu_reg_2025_2518_art_24_3_a)).
document_kind_rule(relevant_and_reasoned_objection_relied_on_for_revised_draft, relied_on_objection, cite(eu_reg_2025_2518_art_24_4)).
document_kind_rule(other_document_in_the_administrative_file, file_document, cite(eu_reg_2025_2518_art_24_1)).

access_outcome_citations(not_in_the_administrative_file, [cite(eu_reg_2025_2518_art_24_1)]).
access_outcome_citations(excluded_correspondence_or_deliberations, [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_a)]).
access_outcome_citations(excluded_confidential_information, [cite(eu_reg_2025_2518_art_24_3), cite(eu_reg_2025_2518_art_24_3_b), cite(eu_reg_2025_2518_art_25_1), cite(eu_reg_2025_2518_art_25_2)]).
access_outcome_citations(objection_access_not_necessary, [cite(eu_reg_2025_2518_art_24_4)]).
access_outcome_citations(access_to_be_granted, [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]).
access_outcome_citations(access_to_objection_to_be_granted, [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2), cite(eu_reg_2025_2518_art_24_4)]).
access_outcome_citations(no_access_right_for_the_complainant, [cite(eu_reg_2025_2518_art_24_2)]).

outside_fact_row(national_law_grants_more_favourable_access_to_the_file, cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)).

file_access_judgement_keys([document_contains_confidential_information_under_article_25_1, access_to_objection_necessary_to_make_views_known, decision_liable_to_affect_complainant_adversely]).

file_access_check(Profile, Result, Citations) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    file_access_answer(Problems, Profile, Result, Citations).

file_access_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
file_access_answer([], Profile, Result, Citations) :-
    file_access_steps(Profile, LadderSteps),
    ladder(LadderSteps, none, LadderReading),
    file_access_result(LadderReading, Profile, Result, Citations).

file_access_steps(Profile, [KindStep, ConfidentialityStep, ObjectionStep, RequesterStep, NationalStep]) :-
    key_reading(Profile, document_kind, KindReading),
    document_kind_step(KindReading, KindStep),
    key_reading(Profile, document_contains_confidential_information_under_article_25_1, ConfidentialityReading),
    confidentiality_step(ConfidentialityReading, ConfidentialityStep),
    objection_step(KindReading, Profile, ObjectionStep),
    access_outcome(KindReading, AccessOutcome),
    key_reading(Profile, access_requester, RequesterReading),
    key_reading(Profile, decision_liable_to_affect_complainant_adversely, AdverseReading),
    requester_step(RequesterReading, AdverseReading, AccessOutcome, RequesterStep),
    key_reading(Profile, national_law_grants_more_favourable_access_to_the_file, NationalReading),
    national_law_step(NationalReading, AccessOutcome, NationalStep).

document_kind_step(absent, open_absence(document_kind)).
document_kind_step(present(DocumentKind), decides(not_in_the_administrative_file, [])) :-
    implements(eu_reg_2025_2518_art_24_1),
    document_kind_rule(DocumentKind, outside_the_file, _).
document_kind_step(present(DocumentKind), decides(excluded_correspondence_or_deliberations, [])) :-
    implements(eu_reg_2025_2518_art_24_3_a),
    document_kind_rule(DocumentKind, excluded_correspondence, _).
document_kind_step(present(DocumentKind), passed) :-
    implements(eu_reg_2025_2518_art_24_4),
    document_kind_rule(DocumentKind, relied_on_objection, _).
document_kind_step(present(DocumentKind), passed) :-
    implements(eu_reg_2025_2518_art_24_1),
    document_kind_rule(DocumentKind, file_document, _).

confidentiality_step(absent, open_absence(document_contains_confidential_information_under_article_25_1)).
confidentiality_step(present(true), decides(excluded_confidential_information, [])) :-
    implements(eu_reg_2025_2518_art_24_3_b).
confidentiality_step(present(unsure), open_judgement(document_contains_confidential_information_under_article_25_1)) :-
    implements(eu_reg_2025_2518_art_25_1),
    implements(eu_reg_2025_2518_art_25_7).
confidentiality_step(present(false), passed) :-
    implements(eu_reg_2025_2518_art_25_1).

objection_step(present(relevant_and_reasoned_objection_relied_on_for_revised_draft), Profile, ObjectionStep) :-
    key_reading(Profile, access_to_objection_necessary_to_make_views_known, NecessityReading),
    necessity_step(NecessityReading, ObjectionStep).
objection_step(KindReading, _, passed) :-
    dif(KindReading, present(relevant_and_reasoned_objection_relied_on_for_revised_draft)).

necessity_step(absent, open_absence(access_to_objection_necessary_to_make_views_known)).
necessity_step(present(false), decides(objection_access_not_necessary, [])) :-
    implements(eu_reg_2025_2518_art_24_4).
necessity_step(present(unsure), open_judgement(access_to_objection_necessary_to_make_views_known)) :-
    implements(eu_reg_2025_2518_art_24_4).
necessity_step(present(true), passed) :-
    implements(eu_reg_2025_2518_art_24_4).

access_outcome(present(relevant_and_reasoned_objection_relied_on_for_revised_draft), access_to_objection_to_be_granted) :-
    implements(eu_reg_2025_2518_art_24_4).
access_outcome(KindReading, access_to_be_granted) :-
    implements(eu_reg_2025_2518_art_24_2),
    dif(KindReading, present(relevant_and_reasoned_objection_relied_on_for_revised_draft)).

requester_step(present(party_under_investigation), _, AccessOutcome, decides(AccessOutcome, [])) :-
    implements(eu_reg_2025_2518_art_24_2).
requester_step(RequesterReading, present(true), AccessOutcome, decides(AccessOutcome, [])) :-
    implements(eu_reg_2025_2518_art_24_2),
    dif(RequesterReading, present(party_under_investigation)).
requester_step(absent, AdverseReading, _, open_absence(access_requester)) :-
    dif(AdverseReading, present(true)).
requester_step(present(complainant), absent, _, open_absence(decision_liable_to_affect_complainant_adversely)).
requester_step(present(complainant), present(unsure), _, open_judgement(decision_liable_to_affect_complainant_adversely)) :-
    implements(eu_reg_2025_2518_art_24_2).
requester_step(present(complainant), present(false), _, passed) :-
    implements(eu_reg_2025_2518_art_24_2).

national_law_step(absent, _, open_outside).
national_law_step(present(attested(true, Attestation)), AccessOutcome, decides(AccessOutcome, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(true, Attestation))])) :-
    implements(eu_reg_2025_2518_art_24_2).
national_law_step(present(attested(false, Attestation)), _, decides(no_access_right_for_the_complainant, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(false, Attestation))])) :-
    implements(eu_reg_2025_2518_art_24_2).

ladder([LadderStep|LadderSteps], FirstJudgement, LadderReading) :-
    ladder_step(LadderStep, LadderSteps, FirstJudgement, LadderReading).

ladder_step(passed, LadderSteps, FirstJudgement, LadderReading) :-
    ladder(LadderSteps, FirstJudgement, LadderReading).
ladder_step(decides(Outcome, Basis), _, none, final(Outcome, Basis)).
ladder_step(decides(_, _), _, key(JudgementKey), unsure(JudgementKey)).
ladder_step(open_absence(ProfileKey), _, _, missing(ProfileKey)).
ladder_step(open_judgement(JudgementKey), LadderSteps, none, LadderReading) :-
    ladder(LadderSteps, key(JudgementKey), LadderReading).
ladder_step(open_judgement(_), LadderSteps, key(JudgementKey), LadderReading) :-
    ladder(LadderSteps, key(JudgementKey), LadderReading).
ladder_step(open_outside, _, _, outside).

file_access_result(missing(ProfileKey), _, indeterminate([ProfileKey]), []).
file_access_result(unsure(JudgementKey), Profile, Referral, []) :-
    implements(eu_reg_2025_2518_art_24_2),
    file_access_judgement_keys(JudgementKeys),
    open_textured_referral(JudgementKey, Profile, JudgementKeys, Referral).
file_access_result(outside, _, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on([OutsideKey - absent])]), []) :-
    implements(eu_reg_2025_2518_art_24_2),
    outside_fact_row(OutsideKey, Citation, Target).
file_access_result(final(Outcome, Basis), _, access_result(Outcome, Basis), Citations) :-
    implements(eu_reg_2025_2518_art_24_2),
    access_outcome_citations(Outcome, Citations).

confidentiality_claim_row(confidential_information_clearly_identified, plain_item(clear_identification_of_the_information), cite(eu_reg_2025_2518_art_25_3)).
confidentiality_claim_row(reasons_for_confidentiality_given, plain_item(reasons_for_the_confidentiality_claimed), cite(eu_reg_2025_2518_art_25_3)).
confidentiality_claim_row(full_version_provided, plain_item(full_version_of_the_information), cite(eu_reg_2025_2518_art_25_3)).
confidentiality_claim_row(proposed_non_confidential_version_provided_where_possible, plain_item(proposed_non_confidential_version), cite(eu_reg_2025_2518_art_25_3)).
confidentiality_claim_row(identification_required_by_the_authority, gate([required_identification_provided]), cite(eu_reg_2025_2518_art_25_4)).
confidentiality_claim_row(required_identification_provided, gated_item(required_identification_of_documents_and_persons, identification_required_by_the_authority), cite(eu_reg_2025_2518_art_25_4)).
confidentiality_claim_row(substantiation_time_limit_set, gate([claims_substantiated_for_each_document_or_part_within_the_time_limit, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, concise_description_of_each_redaction_provided_within_the_time_limit]), cite(eu_reg_2025_2518_art_25_5)).
confidentiality_claim_row(claims_substantiated_for_each_document_or_part_within_the_time_limit, gated_item(substantiation_for_each_document_or_part, substantiation_time_limit_set), cite(eu_reg_2025_2518_art_25_5_a)).
confidentiality_claim_row(redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, gated_item(redacted_non_confidential_version, substantiation_time_limit_set), cite(eu_reg_2025_2518_art_25_5_b)).
confidentiality_claim_row(concise_description_of_each_redaction_provided_within_the_time_limit, gated_item(concise_description_of_each_redaction, substantiation_time_limit_set), cite(eu_reg_2025_2518_art_25_5_c)).

article_25_6_item(required_identification_of_documents_and_persons, cite(eu_reg_2025_2518_art_25_4)).
article_25_6_item(substantiation_for_each_document_or_part, cite(eu_reg_2025_2518_art_25_5_a)).
article_25_6_item(redacted_non_confidential_version, cite(eu_reg_2025_2518_art_25_5_b)).
article_25_6_item(concise_description_of_each_redaction, cite(eu_reg_2025_2518_art_25_5_c)).

confidentiality_claim_judgement_keys([proposed_non_confidential_version_provided_where_possible, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit]).

confidentiality_claim_citations(requirements_met, [cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c)]).
confidentiality_claim_citations(requirements_not_met, [cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c)]).
confidentiality_claim_citations(requirements_not_met_authority_may_assume_not_confidential, [cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c), cite(eu_reg_2025_2518_art_25_6)]).

confidentiality_claim_rows(ChecklistRows) :-
    findall(checklist_row(ProfileKey, RowRole, Citation), confidentiality_claim_row(ProfileKey, RowRole, Citation), ChecklistRows).

confidentiality_claim_check(Profile, Result, Citations) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    confidentiality_claim_answer(Problems, Profile, Result, Citations).

confidentiality_claim_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
confidentiality_claim_answer([], Profile, Result, Citations) :-
    confidentiality_claim_rows(ChecklistRows),
    needed_entries(Profile, ChecklistRows, Entries),
    checklist_reading(Entries, ChecklistReading),
    confidentiality_claim_result(ChecklistReading, Profile, Result, Citations).

confidentiality_claim_result(missing(ProfileKey), _, indeterminate([ProfileKey]), []).
confidentiality_claim_result(unsure(JudgementKey), Profile, Referral, []) :-
    implements(eu_reg_2025_2518_art_25_3),
    confidentiality_claim_judgement_keys(JudgementKeys),
    open_textured_referral(JudgementKey, Profile, JudgementKeys, Referral).
confidentiality_claim_result(unmet([]), _, checklist_result(requirements_met, []), Citations) :-
    implements(eu_reg_2025_2518_art_25_3),
    confidentiality_claim_citations(requirements_met, Citations).
confidentiality_claim_result(unmet([UnmetItem|UnmetItems]), _, checklist_result(requirements_not_met, [UnmetItem|UnmetItems]), Citations) :-
    implements(eu_reg_2025_2518_art_25_3),
    article_25_6_items_t([UnmetItem|UnmetItems], false),
    confidentiality_claim_citations(requirements_not_met, Citations).
confidentiality_claim_result(unmet([UnmetItem|UnmetItems]), _, checklist_result(requirements_not_met_authority_may_assume_not_confidential, [UnmetItem|UnmetItems]), Citations) :-
    implements(eu_reg_2025_2518_art_25_6),
    article_25_6_items_t([UnmetItem|UnmetItems], true),
    confidentiality_claim_citations(requirements_not_met_authority_may_assume_not_confidential, Citations).

article_25_6_items_t([], false).
article_25_6_items_t([UnmetItem|UnmetItems], Truth) :-
    implements(eu_reg_2025_2518_art_25_6),
    findall(AssumptionItem, article_25_6_item(AssumptionItem, _), AssumptionItems),
    memberd_t(UnmetItem, AssumptionItems, ItemTruth),
    article_25_6_items_t(UnmetItems, LaterTruth),
    either_true(ItemTruth, LaterTruth, Truth).

decide_gdpr_procedural_hearing_and_file(preliminary_findings(Profile), gdpr_procedural_hearing_and_file_verdict(Result, Citations)) :-
    preliminary_findings_check(Profile, Result, Citations).
decide_gdpr_procedural_hearing_and_file(time_limit(Profile, Window), gdpr_procedural_hearing_and_file_verdict(Result, Citations)) :-
    time_limit_check(Profile, Window, Result, Citations).
decide_gdpr_procedural_hearing_and_file(complainant_findings(Profile), gdpr_procedural_hearing_and_file_verdict(Result, Citations)) :-
    complainant_findings_check(Profile, Result, Citations).
decide_gdpr_procedural_hearing_and_file(new_elements_hearing(Profile), gdpr_procedural_hearing_and_file_verdict(Result, Citations)) :-
    new_elements_hearing_check(Profile, Result, Citations).
decide_gdpr_procedural_hearing_and_file(file_access(Profile), gdpr_procedural_hearing_and_file_verdict(Result, Citations)) :-
    file_access_check(Profile, Result, Citations).
decide_gdpr_procedural_hearing_and_file(confidentiality_claim(Profile), gdpr_procedural_hearing_and_file_verdict(Result, Citations)) :-
    confidentiality_claim_check(Profile, Result, Citations).

gdpr_procedural_hearing_and_file_status(Request, Status) :-
    decide_gdpr_procedural_hearing_and_file(Request, gdpr_procedural_hearing_and_file_verdict(Status, _Citations)).

gdpr_procedural_hearing_and_file_checklist(preliminary_findings(Profile), Items) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    preliminary_findings_rows(ChecklistRows),
    checklist_facade_items(Problems, Profile, ChecklistRows, Items).
gdpr_procedural_hearing_and_file_checklist(confidentiality_claim(Profile), Items) :-
    gdpr_procedural_hearing_and_file_input_problems(Profile, Problems),
    confidentiality_claim_rows(ChecklistRows),
    checklist_facade_items(Problems, Profile, ChecklistRows, Items).
gdpr_procedural_hearing_and_file_checklist(time_limit(Profile, Window), [item(overall, Result, Citations)]) :-
    time_limit_check(Profile, Window, Result, Citations).
gdpr_procedural_hearing_and_file_checklist(complainant_findings(Profile), [item(overall, Result, Citations)]) :-
    complainant_findings_check(Profile, Result, Citations).
gdpr_procedural_hearing_and_file_checklist(new_elements_hearing(Profile), [item(overall, Result, Citations)]) :-
    new_elements_hearing_check(Profile, Result, Citations).
gdpr_procedural_hearing_and_file_checklist(file_access(Profile), [item(overall, Result, Citations)]) :-
    file_access_check(Profile, Result, Citations).

checklist_facade_items([Problem|Problems], _, _, [item(overall, input_problems([Problem|Problems]), [])]).
checklist_facade_items([], Profile, ChecklistRows, Items) :-
    checklist_items(Profile, ChecklistRows, Items).

gdpr_procedural_hearing_and_file_decision_resolvable(Request) :-
    decide_gdpr_procedural_hearing_and_file(Request, _Verdict).

complete_preliminary_findings_profile([attribute(preliminary_findings_include_findings_of_the_investigation, true), attribute(preliminary_findings_set_out_all_the_facts, true), attribute(preliminary_findings_include_list_of_evidence_relied_upon, true), attribute(preliminary_findings_set_out_entire_legal_assessment, true), attribute(preliminary_findings_indicate_corrective_measures_considered, true), attribute(administrative_fine_considered, true), attribute(preliminary_findings_list_main_elements_for_the_fine, true), attribute(reply_time_limit_set_on_notification, true), attribute(file_access_provided_on_notification, true), attribute(allegations_presented_exhaustively_and_sufficiently_clearly, true)]).

complete_confidentiality_claim_profile([attribute(confidential_information_clearly_identified, true), attribute(reasons_for_confidentiality_given, true), attribute(full_version_provided, true), attribute(proposed_non_confidential_version_provided_where_possible, true), attribute(identification_required_by_the_authority, true), attribute(required_identification_provided, true), attribute(substantiation_time_limit_set, true), attribute(claims_substantiated_for_each_document_or_part_within_the_time_limit, true), attribute(redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, true), attribute(concise_description_of_each_redaction_provided_within_the_time_limit, true)]).

sample_attestation(attestation(host_user, host_time, stated_reason, none)).

replaced_attribute([], _, _, []).
replaced_attribute([attribute(ProfileKey, _)|Attributes], ProfileKey, Value, [attribute(ProfileKey, Value)|LaterAttributes]) :-
    replaced_attribute(Attributes, ProfileKey, Value, LaterAttributes).
replaced_attribute([attribute(OtherKey, OtherValue)|Attributes], ProfileKey, Value, [attribute(OtherKey, OtherValue)|LaterAttributes]) :-
    dif(OtherKey, ProfileKey),
    replaced_attribute(Attributes, ProfileKey, Value, LaterAttributes).

removed_attribute([], _, []).
removed_attribute([attribute(ProfileKey, _)|Attributes], ProfileKey, LaterAttributes) :-
    removed_attribute(Attributes, ProfileKey, LaterAttributes).
removed_attribute([attribute(OtherKey, OtherValue)|Attributes], ProfileKey, [attribute(OtherKey, OtherValue)|LaterAttributes]) :-
    dif(OtherKey, ProfileKey),
    removed_attribute(Attributes, ProfileKey, LaterAttributes).

test(preliminary_findings_all_items_met) :-
    complete_preliminary_findings_profile(Profile),
    findall(Result - Citations, preliminary_findings_check(Profile, Result, Citations), Answers),
    Answers == [checklist_result(requirements_met, []) - [cite(eu_reg_2025_2518_art_19_2), cite(eu_reg_2025_2518_art_19_4), cite(eu_reg_2025_2518_art_19_5), cite(eu_reg_2025_2518_art_19_6)]].
test(preliminary_findings_missing_fine_elements_is_unmet) :-
    complete_preliminary_findings_profile(Complete),
    replaced_attribute(Complete, preliminary_findings_list_main_elements_for_the_fine, false, Profile),
    findall(Result, preliminary_findings_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_not_met, [main_elements_for_the_fine])].
test(preliminary_findings_fine_gate_not_read_when_elements_true) :-
    complete_preliminary_findings_profile(Complete),
    removed_attribute(Complete, administrative_fine_considered, Profile),
    findall(Result, preliminary_findings_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_met, [])].
test(preliminary_findings_fine_gate_named_when_elements_false) :-
    complete_preliminary_findings_profile(Complete),
    removed_attribute(Complete, administrative_fine_considered, Partial),
    replaced_attribute(Partial, preliminary_findings_list_main_elements_for_the_fine, false, Profile),
    findall(Result - Citations, preliminary_findings_check(Profile, Result, Citations), Answers),
    Answers == [indeterminate([administrative_fine_considered]) - []].
test(preliminary_findings_fine_not_considered_ignores_elements) :-
    complete_preliminary_findings_profile(Complete),
    replaced_attribute(Complete, administrative_fine_considered, false, Partial),
    removed_attribute(Partial, preliminary_findings_list_main_elements_for_the_fine, Profile),
    findall(Result, preliminary_findings_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_met, [])].
test(preliminary_findings_unsure_allegations_referred) :-
    complete_preliminary_findings_profile(Complete),
    replaced_attribute(Complete, allegations_presented_exhaustively_and_sufficiently_clearly, unsure, Profile),
    findall(Result - Citations, preliminary_findings_check(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(allegations_presented_exhaustively_and_sufficiently_clearly, cite(eu_reg_2025_2518_art_19_2)), [inputs_relied_on([allegations_presented_exhaustively_and_sufficiently_clearly - unsure])]) - []].
test(preliminary_findings_absent_key_before_unsure_judgement) :-
    complete_preliminary_findings_profile(Complete),
    replaced_attribute(Complete, allegations_presented_exhaustively_and_sufficiently_clearly, unsure, Partial),
    removed_attribute(Partial, preliminary_findings_include_findings_of_the_investigation, Profile),
    findall(Result, preliminary_findings_check(Profile, Result, _), Results),
    Results == [indeterminate([preliminary_findings_include_findings_of_the_investigation])].
test(preliminary_findings_unmet_in_order) :-
    complete_preliminary_findings_profile(Complete),
    replaced_attribute(Complete, allegations_presented_exhaustively_and_sufficiently_clearly, false, Partial),
    replaced_attribute(Partial, preliminary_findings_set_out_all_the_facts, false, Profile),
    findall(Result, preliminary_findings_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_not_met, [all_the_facts, exhaustive_and_sufficiently_clear_allegations])].
test(preliminary_findings_unknown_key_is_an_input_problem) :-
    findall(Result - Citations, preliminary_findings_check([attribute(unexpected_key, true)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(unexpected_key)]) - []].
test(reply_window_of_three_weeks_is_within_the_bounds) :-
    findall(Result - Citations, time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 21)], preliminary_findings_reply, Result, Citations), Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_19_5)]].
test(reply_window_of_twenty_days_is_too_short) :-
    findall(Result, time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 20)], preliminary_findings_reply, Result, _), Results),
    Results == [time_limit_shorter_than_three_weeks].
test(complainant_window_of_six_weeks_is_within_the_bounds) :-
    findall(Result - Citations, time_limit_check([attribute(complainant_views_time_limit_days, 42)], complainant_views, Result, Citations), Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_20_1)]].
test(new_elements_window_of_forty_three_days_is_too_long) :-
    findall(Result - Citations, time_limit_check([attribute(new_elements_views_time_limit_days, 43)], new_elements_views, Result, Citations), Answers),
    Answers == [time_limit_longer_than_six_weeks - [cite(eu_reg_2025_2518_art_22_2)]].
test(substantiation_window_of_zero_days_is_within_the_bounds) :-
    findall(Result - Citations, time_limit_check([attribute(confidentiality_substantiation_time_limit_days, 0)], confidentiality_substantiation, Result, Citations), Answers),
    Answers == [time_limit_within_the_bounds - [cite(eu_reg_2025_2518_art_25_5)]].
test(substantiation_window_of_forty_three_days_is_too_long) :-
    findall(Result, time_limit_check([attribute(confidentiality_substantiation_time_limit_days, 43)], confidentiality_substantiation, Result, _), Results),
    Results == [time_limit_longer_than_six_weeks].
test(absent_window_is_indeterminate) :-
    findall(Result - Citations, time_limit_check([], complainant_views, Result, Citations), Answers),
    Answers == [indeterminate([complainant_views_time_limit_days]) - []].
test(unknown_window_and_unknown_key_are_input_problems) :-
    findall(Result - Citations, time_limit_check([attribute(unexpected_key, 1)], other_window, Result, Citations), Answers),
    Answers == [input_problems([unknown_key(unexpected_key), wrong_type(window)]) - []].
test(one_trigger_true_is_enough_for_the_complainant) :-
    findall(Result, complainant_findings_check([attribute(part_of_complaint_handled_separately, true)], Result, _), Results),
    Results == [findings_to_be_provided_to_the_complainant].
test(all_triggers_false_gives_no_provision) :-
    findall(Result - Citations, complainant_findings_check([attribute(complaint_received_on_matter_of_preliminary_findings, false), attribute(complaint_handled_jointly_with_other_complaints, false), attribute(part_of_complaint_handled_separately, false), attribute(investigation_scope_modified_in_preliminary_findings, false)], Result, Citations), Answers),
    Answers == [no_provision_under_article_20 - [cite(eu_reg_2025_2518_art_20_1), cite(eu_reg_2025_2518_art_20_3), cite(eu_reg_2025_2518_art_20_3_a), cite(eu_reg_2025_2518_art_20_3_b), cite(eu_reg_2025_2518_art_20_3_c)]].
test(first_absent_trigger_is_named) :-
    findall(Result, complainant_findings_check([attribute(complaint_received_on_matter_of_preliminary_findings, false)], Result, _), Results),
    Results == [indeterminate([complaint_handled_jointly_with_other_complaints])].
test(one_condition_false_gives_no_duty) :-
    findall(Result - Citations, new_elements_hearing_check([attribute(revised_draft_decision_finds_infringement, false)], Result, Citations), Answers),
    Answers == [no_duty_under_article_22_1 - [cite(eu_reg_2025_2518_art_22_1)]].
test(both_conditions_true_require_a_hearing) :-
    findall(Result - Citations, new_elements_hearing_check([attribute(revised_draft_decision_finds_infringement, true), attribute(lead_authority_determined_new_elements_in_revised_draft, true)], Result, Citations), Answers),
    Answers == [views_to_be_heard_before_submission - [cite(eu_reg_2025_2518_art_22_1), cite(eu_reg_2025_2518_art_22_2)]].
test(absent_determination_is_named) :-
    findall(Result, new_elements_hearing_check([attribute(revised_draft_decision_finds_infringement, true)], Result, _), Results),
    Results == [indeterminate([lead_authority_determined_new_elements_in_revised_draft])].
test(internal_communication_is_not_in_the_file) :-
    findall(Result - Citations, file_access_check([attribute(document_kind, internal_communication_within_a_supervisory_authority)], Result, Citations), Answers),
    Answers == [access_result(not_in_the_administrative_file, []) - [cite(eu_reg_2025_2518_art_24_1)]].
test(party_has_access_to_a_file_document) :-
    findall(Result - Citations, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, party_under_investigation)], Result, Citations), Answers),
    Answers == [access_result(access_to_be_granted, []) - [cite(eu_reg_2025_2518_art_24_1), cite(eu_reg_2025_2518_art_24_2)]].
test(confidential_document_is_excluded) :-
    findall(Result, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, true)], Result, _), Results),
    Results == [access_result(excluded_confidential_information, [])].
test(objection_access_not_necessary) :-
    findall(Result - Citations, file_access_check([attribute(document_kind, relevant_and_reasoned_objection_relied_on_for_revised_draft), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_to_objection_necessary_to_make_views_known, false)], Result, Citations), Answers),
    Answers == [access_result(objection_access_not_necessary, []) - [cite(eu_reg_2025_2518_art_24_4)]].
test(complainant_without_national_rules_is_referred) :-
    findall(Result - Citations, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, false)], Result, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2025_2518_art_24_2), cite(more_favourable_national_access_rules_statement)), [resolution(cite(more_favourable_national_access_rules_statement), not_attempted), inputs_relied_on([national_law_grants_more_favourable_access_to_the_file - absent])]) - []].
test(complainant_with_no_national_rules_has_no_right) :-
    sample_attestation(Attestation),
    findall(Result - Citations, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, false), attribute(national_law_grants_more_favourable_access_to_the_file, attested(false, Attestation))], Result, Citations), Answers),
    Answers == [access_result(no_access_right_for_the_complainant, [outside_fact(national_law_grants_more_favourable_access_to_the_file, attested(false, Attestation))]) - [cite(eu_reg_2025_2518_art_24_2)]].
test(adversely_affected_complainant_has_access_with_empty_basis) :-
    sample_attestation(Attestation),
    findall(Result, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, false), attribute(access_requester, complainant), attribute(decision_liable_to_affect_complainant_adversely, true), attribute(national_law_grants_more_favourable_access_to_the_file, attested(true, Attestation))], Result, _), Results),
    Results == [access_result(access_to_be_granted, [])].
test(unsure_confidentiality_for_a_party_is_referred) :-
    findall(Result - Citations, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, unsure), attribute(access_requester, party_under_investigation)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(document_contains_confidential_information_under_article_25_1, cite(eu_reg_2025_2518_art_25_1)), [inputs_relied_on([document_contains_confidential_information_under_article_25_1 - unsure])]) - []].
test(missing_adverse_effect_named_before_unsure_confidentiality) :-
    findall(Result, file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, unsure), attribute(access_requester, complainant)], Result, _), Results),
    Results == [indeterminate([decision_liable_to_affect_complainant_adversely])].
test(confidentiality_claim_all_items_met) :-
    complete_confidentiality_claim_profile(Profile),
    findall(Result, confidentiality_claim_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_met, [])].
test(missing_required_identification_lets_the_authority_assume) :-
    complete_confidentiality_claim_profile(Complete),
    replaced_attribute(Complete, required_identification_provided, false, Profile),
    findall(Result - Citations, confidentiality_claim_check(Profile, Result, Citations), Answers),
    Answers == [checklist_result(requirements_not_met_authority_may_assume_not_confidential, [required_identification_of_documents_and_persons]) - [cite(eu_reg_2025_2518_art_25_3), cite(eu_reg_2025_2518_art_25_4), cite(eu_reg_2025_2518_art_25_5), cite(eu_reg_2025_2518_art_25_5_a), cite(eu_reg_2025_2518_art_25_5_b), cite(eu_reg_2025_2518_art_25_5_c), cite(eu_reg_2025_2518_art_25_6)]].
test(missing_reasons_alone_is_requirements_not_met) :-
    complete_confidentiality_claim_profile(Complete),
    replaced_attribute(Complete, reasons_for_confidentiality_given, false, Profile),
    findall(Result, confidentiality_claim_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_not_met, [reasons_for_the_confidentiality_claimed])].
test(unsure_redacted_version_is_referred_with_pairs) :-
    complete_confidentiality_claim_profile(Complete),
    replaced_attribute(Complete, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, unsure, Profile),
    findall(Result - Citations, confidentiality_claim_check(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, cite(eu_reg_2025_2518_art_25_5_b)), [inputs_relied_on([proposed_non_confidential_version_provided_where_possible - true, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit - unsure])]) - []].
test(no_time_limit_set_leaves_unsure_redacted_version_unread) :-
    complete_confidentiality_claim_profile(Complete),
    replaced_attribute(Complete, redacted_non_confidential_version_proposed_where_possible_within_the_time_limit, unsure, Partial),
    replaced_attribute(Partial, substantiation_time_limit_set, false, Profile),
    findall(Result, confidentiality_claim_check(Profile, Result, _), Results),
    Results == [checklist_result(requirements_met, [])].
test(facade_status_projects_the_result) :-
    findall(Status, gdpr_procedural_hearing_and_file_status(time_limit([attribute(new_elements_views_time_limit_days, 30)], new_elements_views), Status), Statuses),
    Statuses == [time_limit_within_the_bounds].
test(facade_checklist_lists_items) :-
    complete_preliminary_findings_profile(Profile),
    gdpr_procedural_hearing_and_file_checklist(preliminary_findings(Profile), Items),
    length(Items, 9).

test(preliminary_findings_missing_fine_elements_is_not_met_overall, fail) :-
    complete_preliminary_findings_profile(Complete),
    replaced_attribute(Complete, preliminary_findings_list_main_elements_for_the_fine, false, Profile),
    preliminary_findings_check(Profile, checklist_result(requirements_met, _), _).
test(reply_window_of_twenty_days_is_not_within, fail) :-
    time_limit_check([attribute(preliminary_findings_reply_time_limit_days, 20)], preliminary_findings_reply, time_limit_within_the_bounds, _).
test(confidential_document_is_not_granted, fail) :-
    file_access_check([attribute(document_kind, other_document_in_the_administrative_file), attribute(document_contains_confidential_information_under_article_25_1, true), attribute(access_requester, party_under_investigation)], access_result(access_to_be_granted, _), _).
test(missing_reasons_alone_does_not_let_the_authority_assume, fail) :-
    complete_confidentiality_claim_profile(Complete),
    replaced_attribute(Complete, reasons_for_confidentiality_given, false, Profile),
    confidentiality_claim_check(Profile, checklist_result(requirements_not_met_authority_may_assume_not_confidential, _), _).
