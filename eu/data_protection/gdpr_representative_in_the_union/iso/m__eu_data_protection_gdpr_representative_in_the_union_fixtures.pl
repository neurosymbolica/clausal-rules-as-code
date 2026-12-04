% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_subject/1, gdpr_representative_in_the_union_profile_for/2, gdpr_representative_in_the_union_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [decide_gdpr_representative_in_the_union/2]).

gdpr_representative_in_the_union_subject(representative_meeting_article_27).
gdpr_representative_in_the_union_subject(representative_outside_the_data_subject_states).
gdpr_representative_in_the_union_subject(representative_in_no_member_state).
gdpr_representative_in_the_union_subject(mandate_without_data_subjects).
gdpr_representative_in_the_union_subject(mandate_unsure_on_all_issues).
gdpr_representative_in_the_union_subject(other_addresser_on_a_processing_issue).
gdpr_representative_in_the_union_subject(data_subject_addresser_on_a_processing_issue).
gdpr_representative_in_the_union_subject(issue_outside_processing).
gdpr_representative_in_the_union_subject(issue_unsure_with_supervisory_authority).
gdpr_representative_in_the_union_subject(issue_unsure_without_addresser).
gdpr_representative_in_the_union_subject(scope_not_settled_in_the_scope_order).
gdpr_representative_in_the_union_subject(exempt_under_article_27_2_a).
gdpr_representative_in_the_union_subject(representative_not_designated).
gdpr_representative_in_the_union_subject(scope_answer_missing).
gdpr_representative_in_the_union_subject(designation_stated_as_unsure).

gdpr_representative_in_the_union_profile_for(representative_meeting_article_27, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(representative_outside_the_data_subject_states, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, malta), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(representative_in_no_member_state, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, not_in_a_member_state), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(mandate_without_data_subjects, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, false), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(mandate_unsure_on_all_issues, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, unsure), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(other_addresser_on_a_processing_issue, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, other_addresser)]).
gdpr_representative_in_the_union_profile_for(data_subject_addresser_on_a_processing_issue, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, data_subject)]).
gdpr_representative_in_the_union_profile_for(issue_outside_processing, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, false), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(issue_unsure_with_supervisory_authority, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, unsure), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(issue_unsure_without_addresser, [attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, unsure)]).
gdpr_representative_in_the_union_profile_for(scope_not_settled_in_the_scope_order, [attribute(representative_requirement, not_reached), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(exempt_under_article_27_2_a, [attribute(representative_requirement, exempt_art27_2_a), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(representative_not_designated, [attribute(representative_requirement, required), attribute(representative_designated, false), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(scope_answer_missing, [attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).
gdpr_representative_in_the_union_profile_for(designation_stated_as_unsure, [attribute(representative_requirement, required), attribute(representative_designated, unsure), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland]), attribute(mandate_covers_supervisory_authorities, true), attribute(mandate_covers_data_subjects, true), attribute(mandate_covers_all_issues_related_to_processing, true), attribute(issue_related_to_processing, true), attribute(addresser, supervisory_authority)]).

gdpr_representative_in_the_union_assess(Subject, Result) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    decide_gdpr_representative_in_the_union(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, gdpr_representative_in_the_union_subject(Subject), Subjects),
    findall(Subject, gdpr_representative_in_the_union_profile_for(Subject, _), ProfiledSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ProfiledSubjects, SortedProfiledSubjects),
    SortedSubjects == SortedProfiledSubjects.
test(every_subject_is_assessed_once) :-
    findall(Subject - Verdict, gdpr_representative_in_the_union_assess(Subject, Verdict), Assessed),
    length(Assessed, 15).
