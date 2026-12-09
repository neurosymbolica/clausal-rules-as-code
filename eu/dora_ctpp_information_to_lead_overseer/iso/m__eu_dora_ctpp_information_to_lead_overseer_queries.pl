% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_information_to_lead_overseer_queries, [dora_ctpp_information_to_lead_overseer_profile_keys/1, dora_ctpp_information_to_lead_overseer_what_if/4, required/0, required_where_applicable/0, required_where_available/0, required_on_request/0, not_named_for_this_document/0, not_a_template_item/0, ict_services_of_the_group_as_a_whole/0, ict_services_of_the_provider/0, no_submission_duty_in_this_regulation/0, compliant/0, not_compliant/0, general_information/0, overview_of_subcontracting_arrangements/0, subcontractors_information/0, description_of_services_provided_by_subcontractors/0, subcontracting_governance_and_oversight/0, risk_management_and_compliance/0, business_continuity_and_contingency_planning/0, reporting/0, remediation_and_incident_management/0, certifications_and_audits/0, use_dedicated_secure_electronic_channel_indicated_in_request/0, use_form_set_out_by_lead_overseer/0, follow_structure_indicated_in_information_request/0, clearly_locate_relevant_information/0, use_language_customary_in_international_finance/0, be_consistent_with_timeline_set_by_lead_overseer/0, use_annex_template/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_kernel, [dora_ctpp_information_to_lead_overseer_input_problems/2]).
:- use_module(m__eu_dora_ctpp_information_to_lead_overseer_dora_ctpp_information_to_lead_overseer, [dora_ctpp_information_to_lead_overseer_status/2, document_content_requirement/4, document_content_items/3, template_information_category/3, application_information_scope/3, submission_duties/3, submission_compliance/4]).

dora_ctpp_information_to_lead_overseer_profile_keys([provider_belongs_to_a_group, provided_through_channel_indicated_in_request, provided_in_form_set_out_by_lead_overseer, follows_structure_indicated_in_request, relevant_information_clearly_located, in_language_customary_in_international_finance, consistent_with_timeline_set_by_lead_overseer, provided_according_to_annex_template]).

dora_ctpp_information_to_lead_overseer_what_if(submission(Document, Profile), OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_ctpp_information_to_lead_overseer_status(submission(Document, Hypothesis), NewStatus).

override_attribute(Profile, Key, Value, [attribute(Key, Value)|Kept]) :-
    drop_key(Profile, Key, Kept).

drop_key([], _, []).
drop_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    drop_key(Elements, Key, Kept).
drop_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    drop_key(Elements, Key, Kept).

required.

required_where_applicable.

required_where_available.

required_on_request.

not_named_for_this_document.

not_a_template_item.

ict_services_of_the_group_as_a_whole.

ict_services_of_the_provider.

no_submission_duty_in_this_regulation.

compliant.

not_compliant.

general_information.

overview_of_subcontracting_arrangements.

subcontractors_information.

description_of_services_provided_by_subcontractors.

subcontracting_governance_and_oversight.

risk_management_and_compliance.

business_continuity_and_contingency_planning.

reporting.

remediation_and_incident_management.

certifications_and_audits.

use_dedicated_secure_electronic_channel_indicated_in_request.

use_form_set_out_by_lead_overseer.

follow_structure_indicated_in_information_request.

clearly_locate_relevant_information.

use_language_customary_in_international_finance.

be_consistent_with_timeline_set_by_lead_overseer.

use_annex_template.

test(what_if_the_template_is_used) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(subcontracting_template, [attribute(provided_through_channel_indicated_in_request, true), attribute(provided_in_form_set_out_by_lead_overseer, true), attribute(follows_structure_indicated_in_request, true), attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(provided_according_to_annex_template, false)]), provided_according_to_annex_template, true, Status),
    Status == compliant.
test(what_if_has_one_answer) :-
    findall(Status, dora_ctpp_information_to_lead_overseer_what_if(submission(remediation_plan_report, []), consistent_with_timeline_set_by_lead_overseer, false, Status), Statuses),
    Statuses == [not_compliant].
test(the_profile_keys_are_eight) :-
    dora_ctpp_information_to_lead_overseer_profile_keys(Keys),
    length(Keys, 8).

test(what_if_the_template_is_used_is_not_not_compliant, fail) :-
    dora_ctpp_information_to_lead_overseer_what_if(submission(subcontracting_template, [attribute(provided_through_channel_indicated_in_request, true), attribute(provided_in_form_set_out_by_lead_overseer, true), attribute(follows_structure_indicated_in_request, true), attribute(relevant_information_clearly_located, true), attribute(in_language_customary_in_international_finance, true), attribute(provided_according_to_annex_template, false)]), provided_according_to_annex_template, true, not_compliant).
