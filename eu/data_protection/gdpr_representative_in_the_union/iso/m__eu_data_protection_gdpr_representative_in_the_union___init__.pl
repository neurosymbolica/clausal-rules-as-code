% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_citations, [citation/2, implements/1]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [decide_gdpr_representative_in_the_union/2, gdpr_representative_in_the_union_checklist/2, gdpr_representative_in_the_union_decision_resolvable/1, gdpr_representative_in_the_union_status/2, gdpr_representative_in_the_union_status_values/1, representative_addressable_by/3, representative_establishment_check/3, representative_mandate_check/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_queries, [article_27_5_not_reached/0, duplicate_key/1, established_in_a_member_state_of_the_data_subjects/0, gdpr_representative_in_the_union_profile_keys/1, gdpr_representative_in_the_union_what_if/4, indeterminate/1, input_problems/1, inputs_relied_on/1, legal_action_not_barred/0, mandate_does_not_meet_article_27_4/0, mandate_meets_article_27_4/0, named_in_article_27_4/0, needs_legal_review/2, no_representative_designated/0, no_representative_duty/0, not_established_in_a_member_state/0, not_established_in_a_member_state_of_the_data_subjects/0, not_named_not_excluded/0, open_textured/2, outside_article_27_4/0, representative_result/2, scope_not_settled/0, wrong_type/1]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_assess/2, gdpr_representative_in_the_union_profile_for/2, gdpr_representative_in_the_union_subject/1]).

root_export(addresser).
root_export(article_27_5_not_reached).
root_export(austria).
root_export(belgium).
root_export(bulgaria).
root_export(croatia).
root_export(cyprus).
root_export(czechia).
root_export(data_subject).
root_export(data_subject_member_states).
root_export(denmark).
root_export(established_in_a_member_state_of_the_data_subjects).
root_export(estonia).
root_export(exempt_art27_2_a).
root_export(exempt_art27_2_b).
root_export(finland).
root_export(france).
root_export(germany).
root_export(greece).
root_export(hungary).
root_export(ireland).
root_export(issue_related_to_processing).
root_export(italy).
root_export(latvia).
root_export(legal_action_not_barred).
root_export(lithuania).
root_export(luxembourg).
root_export(malta).
root_export(mandate_covers_all_issues_related_to_processing).
root_export(mandate_covers_data_subjects).
root_export(mandate_covers_supervisory_authorities).
root_export(mandate_does_not_meet_article_27_4).
root_export(mandate_meets_article_27_4).
root_export(named_in_article_27_4).
root_export(netherlands).
root_export(no_representative_designated).
root_export(no_representative_duty).
root_export(not_applicable).
root_export(not_established_in_a_member_state).
root_export(not_established_in_a_member_state_of_the_data_subjects).
root_export(not_in_a_member_state).
root_export(not_named_not_excluded).
root_export(not_reached).
root_export(other_addresser).
root_export(outside_article_27_4).
root_export(poland).
root_export(portugal).
root_export(representative_designated).
root_export(representative_member_state).
root_export(representative_requirement).
root_export(required).
root_export(romania).
root_export(scope_not_settled).
root_export(slovakia).
root_export(slovenia).
root_export(spain).
root_export(supervisory_authority).
root_export(sweden).
root_export(unknown_key).
root_export(unsure).
