% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [decide_gdpr_churches_and_religious_associations/2, gdpr_churches_and_religious_associations_status/2, gdpr_churches_and_religious_associations_checklist/2, gdpr_churches_and_religious_associations_decision_resolvable/1, gdpr_churches_and_religious_associations_status_values/1, church_rules_continuation/4, church_supervision/4, church_rules_may_continue_to_apply/0, church_rules_not_covered_by_article_91_1/0, article_91_2_not_engaged/0, subject_to_independent_supervisory_authority/0, specific_supervisory_authority_permitted/0, specific_supervisory_authority_not_permitted/0, indeterminate/1, needs_legal_review/2, open_textured/2, cross_reference_unresolved/2, resolution/2, inputs_relied_on/1, outside_fact/2, attested/2, attestation/4, url/2, document/2, input_problems/1, unknown_key/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1, clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_kernel, [gdpr_churches_and_religious_associations_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

church_rules_may_continue_to_apply.

church_rules_not_covered_by_article_91_1.

article_91_2_not_engaged.

subject_to_independent_supervisory_authority.

specific_supervisory_authority_permitted.

specific_supervisory_authority_not_permitted.

indeterminate([Key]) :-
    atom(Key).

needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]) :-
    atom(Key),
    atom(CitationKey),
    clausal_is_list(Pairs).
needs_legal_review(cross_reference_unresolved(cite(CitationKey), cite(Target)), [resolution(cite(Target), not_attempted), inputs_relied_on(Pairs)]) :-
    atom(CitationKey),
    atom(Target),
    clausal_is_list(Pairs).

open_textured(Key, cite(CitationKey)) :-
    atom(Key),
    atom(CitationKey).

cross_reference_unresolved(cite(CitationKey), cite(Target)) :-
    atom(CitationKey),
    atom(Target).

resolution(cite(Target), not_attempted) :-
    atom(Target).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

outside_fact(Key, attested(AttestedValue, Attestation)) :-
    atom(Key),
    attested(AttestedValue, Attestation).

attested(true, attestation(By, At, Reason, Evidence)) :-
    attestation(By, At, Reason, Evidence).
attested(false, attestation(By, At, Reason, Evidence)) :-
    attestation(By, At, Reason, Evidence).

attestation(By, At, Reason, Evidence) :-
    ground(attestation(By, At, Reason, Evidence)).

url(Address, RetrievedAt) :-
    ground(url(Address, RetrievedAt)).

document(UploadIdentifier, Digest) :-
    ground(document(UploadIdentifier, Digest)).

input_problems([Problem|Problems]) :-
    nonvar(Problem),
    clausal_is_list(Problems).

unknown_key(Key) :-
    nonvar(Key).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

gdpr_churches_and_religious_associations_status_values([church_rules_may_continue_to_apply, church_rules_not_covered_by_article_91_1]).

article_91_1_condition(body_is_church_or_religious_association_or_community, crisp, cite(eu_reg_2016_679_art_91_1)).
article_91_1_condition(rules_applied_in_a_member_state, crisp, cite(eu_reg_2016_679_art_91_1)).
article_91_1_condition(comprehensive_rules_relating_to_protection_with_regard_to_processing, judgement, cite(eu_reg_2016_679_art_91_1)).
article_91_1_condition(rules_applied_at_entry_into_force_of_the_regulation, outside_fact, cite(eu_reg_2016_679_art_91_1)).
article_91_1_condition(rules_brought_into_line_with_the_regulation, judgement, cite(eu_reg_2016_679_art_91_1)).

statement_kind(crisp).
statement_kind(judgement).

outside_fact_row(rules_applied_at_entry_into_force_of_the_regulation, cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)).
outside_fact_row(specific_authority_fulfils_chapter_vi_conditions, cite(eu_reg_2016_679_art_91_2), cite(chapter_vi_conditions_statement)).

key_presence(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_presence(Profile, Key, present(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

condition_keys(Keys) :-
    findall(Key, article_91_1_condition(Key, _, _), Keys).

statement_condition_keys(Keys) :-
    findall(Key, (article_91_1_condition(Key, Kind, _), statement_kind(Kind)), Keys).

judgement_condition_keys(Keys) :-
    findall(Key, article_91_1_condition(Key, judgement, _), Keys).

first_absent(_, [], none).
first_absent(Profile, [Key|_], key(Key)) :-
    profile_lacks(Profile, Key).
first_absent(Profile, [Key|RestKeys], Found) :-
    profile_has(Profile, Key),
    first_absent(Profile, RestKeys, Found).

first_unsure(_, [], none).
first_unsure(Profile, [Key|_], key(Key)) :-
    profile_get(Profile, Key, unsure).
first_unsure(Profile, [Key|RestKeys], Found) :-
    profile_get(Profile, Key, true),
    first_unsure(Profile, RestKeys, Found).

condition_state(Profile, Key, State) :-
    implements(eu_reg_2016_679_art_91_1),
    article_91_1_condition(Key, Kind, _Citation),
    key_presence(Profile, Key, Presence),
    presence_state(Presence, Kind, State).

presence_state(absent, _, not_established).
presence_state(present(Value), crisp, State) :-
    statement_state(Value, State).
presence_state(present(Value), judgement, State) :-
    statement_state(Value, State).
presence_state(present(Value), outside_fact, State) :-
    attested_state(Value, State).

statement_state(true, holds).
statement_state(false, failed).
statement_state(unsure, unsure).

attested_state(attested(true, _Attestation), holds).
attested_state(attested(false, _Attestation), failed).

any_condition_failed(Profile, AnyFailed) :-
    implements(eu_reg_2016_679_art_91_1),
    condition_keys(Keys),
    maplist(condition_state(Profile), Keys, States),
    memberd_t(failed, States, AnyFailed).

entry_referral(Profile, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_91_1),
    outside_fact_row(rules_applied_at_entry_into_force_of_the_regulation, Citation, Target),
    profile_get(Profile, comprehensive_rules_relating_to_protection_with_regard_to_processing, ComprehensiveValue),
    profile_get(Profile, rules_brought_into_line_with_the_regulation, BroughtValue),
    Pairs = [comprehensive_rules_relating_to_protection_with_regard_to_processing - ComprehensiveValue, rules_applied_at_entry_into_force_of_the_regulation - absent, rules_brought_into_line_with_the_regulation - BroughtValue].

chapter_referral(Profile, needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, not_attempted), inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_91_2),
    outside_fact_row(specific_authority_fulfils_chapter_vi_conditions, Citation, Target),
    profile_get(Profile, comprehensive_rules_relating_to_protection_with_regard_to_processing, ComprehensiveValue),
    profile_get(Profile, rules_brought_into_line_with_the_regulation, BroughtValue),
    Pairs = [comprehensive_rules_relating_to_protection_with_regard_to_processing - ComprehensiveValue, rules_brought_into_line_with_the_regulation - BroughtValue, specific_authority_fulfils_chapter_vi_conditions - absent].

open_textured_referral(Profile, Key, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2016_679_art_91_1),
    article_91_1_condition(Key, judgement, Citation),
    profile_get(Profile, comprehensive_rules_relating_to_protection_with_regard_to_processing, ComprehensiveValue),
    profile_get(Profile, rules_brought_into_line_with_the_regulation, BroughtValue),
    Pairs = [comprehensive_rules_relating_to_protection_with_regard_to_processing - ComprehensiveValue, rules_brought_into_line_with_the_regulation - BroughtValue].

church_rules_continuation(Profile, Result, Basis, Citations) :-
    gdpr_churches_and_religious_associations_input_problems(Profile, Problems),
    continuation_after_check(Problems, Profile, Result, Basis, Citations).

continuation_after_check([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
continuation_after_check([], Profile, Result, Basis, Citations) :-
    any_condition_failed(Profile, AnyFailed),
    continuation_after_failure(AnyFailed, Profile, Result, Basis, Citations).

continuation_after_failure(true, _, church_rules_not_covered_by_article_91_1, [], [cite(eu_reg_2016_679_art_91_1)]) :-
    implements(eu_reg_2016_679_art_91_1).
continuation_after_failure(false, Profile, Result, Basis, Citations) :-
    statement_condition_keys(Keys),
    first_absent(Profile, Keys, FirstAbsent),
    continuation_after_absent(FirstAbsent, Profile, Result, Basis, Citations).

continuation_after_absent(key(Key), _, indeterminate([Key]), [], []).
continuation_after_absent(none, Profile, Result, Basis, Citations) :-
    key_presence(Profile, rules_applied_at_entry_into_force_of_the_regulation, EntryPresence),
    continuation_after_entry(EntryPresence, Profile, Result, Basis, Citations).

continuation_after_entry(absent, Profile, Review, [], []) :-
    entry_referral(Profile, Review).
continuation_after_entry(present(EntryAttested), Profile, Result, Basis, Citations) :-
    judgement_condition_keys(Keys),
    first_unsure(Profile, Keys, FirstUnsure),
    continuation_after_unsure(FirstUnsure, EntryAttested, Profile, Result, Basis, Citations).

continuation_after_unsure(key(Key), _, Profile, Review, [], []) :-
    open_textured_referral(Profile, Key, Review).
continuation_after_unsure(none, EntryAttested, _, church_rules_may_continue_to_apply, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested)], [cite(eu_reg_2016_679_art_91_1)]) :-
    implements(eu_reg_2016_679_art_91_1).

church_supervision(Profile, Result, Basis, Citations) :-
    gdpr_churches_and_religious_associations_input_problems(Profile, Problems),
    supervision_after_check(Problems, Profile, Result, Basis, Citations).

supervision_after_check([Problem|Problems], _, input_problems([Problem|Problems]), [], []).
supervision_after_check([], Profile, Result, Basis, Citations) :-
    any_condition_failed(Profile, AnyFailed),
    supervision_after_failure(AnyFailed, Profile, Result, Basis, Citations).

supervision_after_failure(true, _, article_91_2_not_engaged, [], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]) :-
    implements(eu_reg_2016_679_art_91_2).
supervision_after_failure(false, Profile, Result, Basis, Citations) :-
    statement_condition_keys(Keys),
    first_absent(Profile, Keys, FirstAbsent),
    supervision_after_absent(FirstAbsent, Profile, Result, Basis, Citations).

supervision_after_absent(key(Key), _, indeterminate([Key]), [], []).
supervision_after_absent(none, Profile, Result, Basis, Citations) :-
    key_presence(Profile, supervisory_authority_is_specific, SpecificPresence),
    supervision_after_specific(SpecificPresence, Profile, Result, Basis, Citations).

supervision_after_specific(absent, _, indeterminate([supervisory_authority_is_specific]), [], []).
supervision_after_specific(present(Specific), Profile, Result, Basis, Citations) :-
    key_presence(Profile, rules_applied_at_entry_into_force_of_the_regulation, EntryPresence),
    supervision_after_entry(EntryPresence, Specific, Profile, Result, Basis, Citations).

supervision_after_entry(absent, _, Profile, Review, [], []) :-
    entry_referral(Profile, Review).
supervision_after_entry(present(EntryAttested), Specific, Profile, Result, Basis, Citations) :-
    authority_state(Specific, Profile, AuthorityState),
    supervision_after_authority(AuthorityState, EntryAttested, Profile, Result, Basis, Citations).

authority_state(false, _, not_specific) :-
    implements(eu_reg_2016_679_art_91_2).
authority_state(true, Profile, specific(ChapterPresence)) :-
    implements(eu_reg_2016_679_art_91_2),
    key_presence(Profile, specific_authority_fulfils_chapter_vi_conditions, ChapterPresence).

supervision_after_authority(specific(absent), _, Profile, Review, [], []) :-
    chapter_referral(Profile, Review).
supervision_after_authority(not_specific, EntryAttested, Profile, Result, Basis, Citations) :-
    judgement_condition_keys(Keys),
    first_unsure(Profile, Keys, FirstUnsure),
    supervision_final(FirstUnsure, not_specific, EntryAttested, Profile, Result, Basis, Citations).
supervision_after_authority(specific(present(ChapterAttested)), EntryAttested, Profile, Result, Basis, Citations) :-
    judgement_condition_keys(Keys),
    first_unsure(Profile, Keys, FirstUnsure),
    supervision_final(FirstUnsure, chapter(ChapterAttested), EntryAttested, Profile, Result, Basis, Citations).

supervision_final(key(Key), _, _, Profile, Review, [], []) :-
    open_textured_referral(Profile, Key, Review).
supervision_final(none, not_specific, EntryAttested, _, subject_to_independent_supervisory_authority, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested)], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]) :-
    implements(eu_reg_2016_679_art_91_2).
supervision_final(none, chapter(attested(true, Attestation)), EntryAttested, _, specific_supervisory_authority_permitted, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested), outside_fact(specific_authority_fulfils_chapter_vi_conditions, attested(true, Attestation))], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]) :-
    implements(eu_reg_2016_679_art_91_2).
supervision_final(none, chapter(attested(false, Attestation)), EntryAttested, _, specific_supervisory_authority_not_permitted, [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested), outside_fact(specific_authority_fulfils_chapter_vi_conditions, attested(false, Attestation))], [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]) :-
    implements(eu_reg_2016_679_art_91_2).

decide_gdpr_churches_and_religious_associations(Profile, gdpr_churches_and_religious_associations_verdict(Status, Citations)) :-
    church_rules_continuation(Profile, Status, _Basis, Citations).

gdpr_churches_and_religious_associations_status(Profile, Status) :-
    decide_gdpr_churches_and_religious_associations(Profile, gdpr_churches_and_religious_associations_verdict(Status, _Citations)).

gdpr_churches_and_religious_associations_checklist(Profile, Items) :-
    gdpr_churches_and_religious_associations_input_problems(Profile, Problems),
    checklist_after_check(Problems, Profile, Items).

checklist_after_check([Problem|Problems], _, [item(input_check, unmet(input_problems([Problem|Problems])), cite(eu_reg_2016_679_art_91_1))]).
checklist_after_check([], Profile, Items) :-
    condition_keys(Keys),
    maplist(checklist_item(Profile), Keys, Items).

checklist_item(Profile, Key, item(Key, Status, Citation)) :-
    implements(eu_reg_2016_679_art_91_1),
    article_91_1_condition(Key, _Kind, Citation),
    condition_state(Profile, Key, State),
    item_status(State, Key, Status).

item_status(holds, _, met).
item_status(failed, _, unmet(condition_not_met)).
item_status(unsure, Key, unknown([Key])).
item_status(not_established, Key, unknown([Key])).

gdpr_churches_and_religious_associations_decision_resolvable(Profile) :-
    decide_gdpr_churches_and_religious_associations(Profile, _Verdict).

sample_attested(TruthValue, attested(TruthValue, attestation(host_identity, '2026-11-20', body_records, none))).

holding_profile(EntryAttested, [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested), attribute(rules_brought_into_line_with_the_regulation, true)]).

test(all_five_conditions_let_the_rules_continue) :-
    sample_attested(true, EntryAttested),
    holding_profile(EntryAttested, Profile),
    findall(Result - Basis - Citations, church_rules_continuation(Profile, Result, Basis, Citations), Answers),
    Answers == [church_rules_may_continue_to_apply - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested)] - [cite(eu_reg_2016_679_art_91_1)]].
test(one_false_condition_decides_whatever_is_absent) :-
    findall(Result - Basis - Citations, church_rules_continuation([attribute(rules_applied_in_a_member_state, false)], Result, Basis, Citations), Answers),
    Answers == [church_rules_not_covered_by_article_91_1 - [] - [cite(eu_reg_2016_679_art_91_1)]].
test(an_attested_false_entry_fact_gives_an_empty_basis) :-
    sample_attested(false, EntryAttested),
    holding_profile(EntryAttested, Profile),
    church_rules_continuation(Profile, church_rules_not_covered_by_article_91_1, [], [cite(eu_reg_2016_679_art_91_1)]).
test(the_first_absent_statement_is_named) :-
    findall(Result, church_rules_continuation([], Result, _, _), Results),
    Results == [indeterminate([body_is_church_or_religious_association_or_community])].
test(an_absent_entry_fact_is_referred) :-
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_brought_into_line_with_the_regulation, unsure)],
    findall(Result - Basis - Citations, church_rules_continuation(Profile, Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_1), cite(rules_applied_at_entry_into_force_statement)), [resolution(cite(rules_applied_at_entry_into_force_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_applied_at_entry_into_force_of_the_regulation - absent, rules_brought_into_line_with_the_regulation - unsure])]) - [] - []].
test(an_unsure_judgement_goes_to_a_lawyer) :-
    sample_attested(true, EntryAttested),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, unsure), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested), attribute(rules_brought_into_line_with_the_regulation, true)],
    findall(Result, church_rules_continuation(Profile, Result, _, _), Results),
    Results == [needs_legal_review(open_textured(comprehensive_rules_relating_to_protection_with_regard_to_processing, cite(eu_reg_2016_679_art_91_1)), [inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - unsure, rules_brought_into_line_with_the_regulation - true])])].
test(an_unknown_key_is_an_input_problem) :-
    findall(Result - Basis - Citations, church_rules_continuation([attribute(stray_key, true)], Result, Basis, Citations), Answers),
    Answers == [input_problems([unknown_key(stray_key)]) - [] - []].
test(a_failed_condition_leaves_article_91_2_not_engaged) :-
    church_supervision([attribute(body_is_church_or_religious_association_or_community, false)], article_91_2_not_engaged, [], Citations),
    clausal_msort(Citations, [cite(eu_reg_2016_679_art_91_1), cite(eu_reg_2016_679_art_91_2)]).
test(an_authority_not_specific_is_not_tested_against_chapter_vi) :-
    sample_attested(true, EntryAttested),
    sample_attested(false, ChapterAttested),
    holding_profile(EntryAttested, HoldingProfile),
    append(HoldingProfile, [attribute(supervisory_authority_is_specific, false), attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterAttested)], Profile),
    findall(Result - Basis, church_supervision(Profile, Result, Basis, _), Answers),
    Answers == [subject_to_independent_supervisory_authority - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested)]].
test(a_specific_authority_meeting_chapter_vi_is_permitted) :-
    sample_attested(true, EntryAttested),
    sample_attested(true, ChapterAttested),
    holding_profile(EntryAttested, HoldingProfile),
    append(HoldingProfile, [attribute(supervisory_authority_is_specific, true), attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterAttested)], Profile),
    findall(Result - Basis, church_supervision(Profile, Result, Basis, _), Answers),
    Answers == [specific_supervisory_authority_permitted - [outside_fact(rules_applied_at_entry_into_force_of_the_regulation, EntryAttested), outside_fact(specific_authority_fulfils_chapter_vi_conditions, ChapterAttested)]].
test(a_specific_authority_failing_chapter_vi_is_not_permitted) :-
    sample_attested(true, EntryAttested),
    sample_attested(false, ChapterAttested),
    holding_profile(EntryAttested, HoldingProfile),
    append(HoldingProfile, [attribute(supervisory_authority_is_specific, true), attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterAttested)], Profile),
    church_supervision(Profile, specific_supervisory_authority_not_permitted, _, _).
test(an_absent_chapter_vi_statement_is_referred) :-
    sample_attested(true, EntryAttested),
    holding_profile(EntryAttested, HoldingProfile),
    append(HoldingProfile, [attribute(supervisory_authority_is_specific, true)], Profile),
    findall(Result, church_supervision(Profile, Result, _, _), Results),
    Results == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_91_2), cite(chapter_vi_conditions_statement)), [resolution(cite(chapter_vi_conditions_statement), not_attempted), inputs_relied_on([comprehensive_rules_relating_to_protection_with_regard_to_processing - true, rules_brought_into_line_with_the_regulation - true, specific_authority_fulfils_chapter_vi_conditions - absent])])].
test(the_specific_key_is_named_before_the_entry_fact_is_referred) :-
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_brought_into_line_with_the_regulation, true)],
    findall(Result, church_supervision(Profile, Result, _, _), Results),
    Results == [indeterminate([supervisory_authority_is_specific])].
test(the_checklist_cites_each_condition) :-
    sample_attested(true, EntryAttested),
    holding_profile(EntryAttested, Profile),
    gdpr_churches_and_religious_associations_checklist(Profile, Items),
    length(Items, 5),
    member(item(rules_applied_at_entry_into_force_of_the_regulation, met, cite(eu_reg_2016_679_art_91_1)), Items).
test(the_facade_verdict_is_the_continuation_answer) :-
    decide_gdpr_churches_and_religious_associations([attribute(rules_brought_into_line_with_the_regulation, false)], gdpr_churches_and_religious_associations_verdict(church_rules_not_covered_by_article_91_1, [cite(eu_reg_2016_679_art_91_1)])).
test(a_result_constructor_accepts_its_own_shape) :-
    indeterminate([supervisory_authority_is_specific]),
    open_textured(rules_brought_into_line_with_the_regulation, cite(eu_reg_2016_679_art_91_1)).

test(one_false_condition_does_not_let_the_rules_continue, fail) :-
    church_rules_continuation([attribute(rules_applied_in_a_member_state, false)], church_rules_may_continue_to_apply, _, _).
test(an_authority_not_specific_is_not_refused, fail) :-
    sample_attested(true, EntryAttested),
    sample_attested(false, ChapterAttested),
    holding_profile(EntryAttested, HoldingProfile),
    append(HoldingProfile, [attribute(supervisory_authority_is_specific, false), attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterAttested)], Profile),
    church_supervision(Profile, specific_supervisory_authority_not_permitted, _, _).
test(a_result_constructor_rejects_an_unbound_term, fail) :-
    indeterminate(_).
