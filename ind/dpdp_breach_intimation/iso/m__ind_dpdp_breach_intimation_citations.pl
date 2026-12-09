% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).

implements(Key) :-
    citation(Key, _).

citation(in_dpdp_act_2023_s_2_c, [label - 'Digital Personal Data Protection Act 2023 s 2(c) definition of Board', ref - 'in-dpdp-act-2023-meity-pdf#s2_c', verbatim - 'means the Data Protection Board of India established by the Central Government under section 18']).
citation(in_dpdp_act_2023_s_2_i, [label - 'Digital Personal Data Protection Act 2023 s 2(i) definition of Data Fiduciary', ref - 'in-dpdp-act-2023-meity-pdf#s2_i', verbatim - 'means any person who alone or in conjunction with other persons determines the purpose and means of processing of personal data']).
citation(in_dpdp_act_2023_s_2_j, [label - 'Digital Personal Data Protection Act 2023 s 2(j) definition of Data Principal', ref - 'in-dpdp-act-2023-meity-pdf#s2_j', verbatim - 'means the individual to whom the personal data relates']).
citation(in_dpdp_act_2023_s_2_u, [label - 'Digital Personal Data Protection Act 2023 s 2(u) definition of personal data breach', ref - 'in-dpdp-act-2023-meity-pdf#s2_u', verbatim - 'means any unauthorised processing of personal data or accidental disclosure, acquisition, sharing, use, alteration, destruction or loss of access to personal data, that compromises the confidentiality, integrity or availability of personal data']).
citation(in_dpdp_act_2023_s_8_5, [label - 'Digital Personal Data Protection Act 2023 s 8(5) reasonable security safeguards', ref - 'in-dpdp-act-2023-meity-pdf#s8_5', verbatim - 'A Data Fiduciary shall protect personal data in its possession or under its control, including in respect of any processing undertaken by it or on its behalf by a Data Processor, by taking reasonable security safeguards to prevent personal data breach.']).
citation(in_dpdp_act_2023_s_8_6, [label - 'Digital Personal Data Protection Act 2023 s 8(6) intimation of personal data breach to the Board and each affected Data Principal', ref - 'in-dpdp-act-2023-meity-pdf#s8_6', verbatim - 'In the event of a personal data breach, the Data Fiduciary shall give the Board and each affected Data Principal, intimation of such breach in such form and manner as may be prescribed.']).
citation(in_dpdp_rules_2025_r_1_1, [label - 'Digital Personal Data Protection Rules 2025 rule 1(1) short title', ref - 'in-dpdp-rules-2025-meity-pdf#r1_1', verbatim - 'These rules may be called the Digital Personal Data Protection Rules, 2025.']).
citation(in_dpdp_rules_2025_r_1_2, [label - 'Digital Personal Data Protection Rules 2025 rule 1(2) commencement on publication', ref - 'in-dpdp-rules-2025-meity-pdf#r1_2', verbatim - 'Rules 1, 2 and 17 to 21 shall come into force on the date of their publication in the Official Gazette.']).
citation(in_dpdp_rules_2025_r_1_3, [label - 'Digital Personal Data Protection Rules 2025 rule 1(3) commencement of rule 4', ref - 'in-dpdp-rules-2025-meity-pdf#r1_3', verbatim - 'Rule 4 shall come into force one year after the date of publication of this Gazette.']).
citation(in_dpdp_rules_2025_r_1_4, [label - 'Digital Personal Data Protection Rules 2025 rule 1(4) commencement of rules 3, 5 to 16, 22 and 23 (rule 7 included)', ref - 'in-dpdp-rules-2025-meity-pdf#r1_4', verbatim - 'Rules 3, 5 to 16, 22 and 23 shall come into force eighteen months after the date of publication of this Gazette.']).
citation(in_dpdp_rules_2025_r_7_1, [label - 'Digital Personal Data Protection Rules 2025 rule 7(1) intimation to each affected Data Principal', ref - 'in-dpdp-rules-2025-meity-pdf#r7_1', verbatim - 'On becoming aware of any personal data breach, the Data Fiduciary shall, to the best of its knowledge, intimate to each affected Data Principal, in a concise, clear and plain manner and without delay, through her user account or any mode of communication registered by her with the Data Fiduciary']).
citation(in_dpdp_rules_2025_r_7_1_a, [label - 'Digital Personal Data Protection Rules 2025 rule 7(1)(a) description of the breach', ref - 'in-dpdp-rules-2025-meity-pdf#r7_1_a', verbatim - 'a description of the breach, including its nature, extent and the timing of its occurrence']).
citation(in_dpdp_rules_2025_r_7_1_b, [label - 'Digital Personal Data Protection Rules 2025 rule 7(1)(b) likely consequences for the Data Principal', ref - 'in-dpdp-rules-2025-meity-pdf#r7_1_b', verbatim - 'the consequences relevant to her, that are likely to arise from the breach']).
citation(in_dpdp_rules_2025_r_7_1_c, [label - 'Digital Personal Data Protection Rules 2025 rule 7(1)(c) mitigation measures implemented and being implemented', ref - 'in-dpdp-rules-2025-meity-pdf#r7_1_c', verbatim - 'the measures implemented and being implemented by the Data Fiduciary, if any, to mitigate risk']).
citation(in_dpdp_rules_2025_r_7_1_d, [label - 'Digital Personal Data Protection Rules 2025 rule 7(1)(d) safety measures the Data Principal may take', ref - 'in-dpdp-rules-2025-meity-pdf#r7_1_d', verbatim - 'the safety measures that she may take to protect her interests']).
citation(in_dpdp_rules_2025_r_7_1_e, [label - 'Digital Personal Data Protection Rules 2025 rule 7(1)(e) business contact information for queries', ref - 'in-dpdp-rules-2025-meity-pdf#r7_1_e', verbatim - 'business contact information of a person who is able to respond on behalf of the Data Fiduciary, to queries, if any, of the Data Principal']).
citation(in_dpdp_rules_2025_r_7_2, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2) intimation to the Board (chapeau)', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2', verbatim - 'On becoming aware of any personal data breach, the Data Fiduciary shall intimate to the Board']).
citation(in_dpdp_rules_2025_r_7_2_a, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(a) first intimation to the Board without delay', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_a', verbatim - 'without delay, a description of the breach, including its nature, extent, timing and location of occurrence and the likely impact']).
citation(in_dpdp_rules_2025_r_7_2_b, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b) report to the Board within seventy-two hours or a longer period the Board allows', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b', verbatim - 'within seventy -two hours of becoming aware of the breach, or within such longer period as the Board may allow on a request made in writing in this behalf']).
citation(in_dpdp_rules_2025_r_7_2_b_i, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b)(i) updated and detailed description', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b_i', verbatim - 'updated and detailed information in respect of such description']).
citation(in_dpdp_rules_2025_r_7_2_b_ii, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b)(ii) facts, events, circumstances and reasons', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b_ii', verbatim - 'the broad facts related to the events, circumstances and reasons leading to the breach']).
citation(in_dpdp_rules_2025_r_7_2_b_iii, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b)(iii) mitigation measures implemented or proposed', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b_iii', verbatim - 'measures implemented or proposed, if any, to mitigate risk']).
citation(in_dpdp_rules_2025_r_7_2_b_iv, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b)(iv) findings on the person who caused the breach', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b_iv', verbatim - 'any findings regarding the person who caused the breach']).
citation(in_dpdp_rules_2025_r_7_2_b_v, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b)(v) remedial measures to prevent recurrence', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b_v', verbatim - 'remedial measures taken to prevent recurrence of such breach']).
citation(in_dpdp_rules_2025_r_7_2_b_vi, [label - 'Digital Personal Data Protection Rules 2025 rule 7(2)(b)(vi) report on the intimations given to Data Principals', ref - 'in-dpdp-rules-2025-meity-pdf#r7_2_b_vi', verbatim - 'a report regarding the intimations given to affected Data Principals']).

test(a_recorded_key_is_implemented) :-
    implements(in_dpdp_act_2023_s_8_6).
test(each_key_is_recorded_once) :-
    findall(Key, citation(Key, _), Keys),
    clausal_msort(Keys, SortedKeys),
    sort(Keys, UniqueKeys),
    SortedKeys == UniqueKeys.

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(in_dpdp_act_2023_s_8).
