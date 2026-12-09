% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(in_dpdp_act_2023_s_2_c, [label - 'Digital Personal Data Protection Act 2023 s 2(c) definition of Board', ref - 'in-dpdp-act-2023-meity-pdf#s2_c https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'means the Data Protection Board of India established by the Central Government under section 18']).
citation(in_dpdp_act_2023_s_2_i, [label - 'Digital Personal Data Protection Act 2023 s 2(i) definition of Data Fiduciary', ref - 'in-dpdp-act-2023-meity-pdf#s2_i https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'means any person who alone or in conjunction with other persons determines the purpose and means of processing of personal data']).
citation(in_dpdp_act_2023_s_2_l, [label - 'Digital Personal Data Protection Act 2023 s 2(l) definition of Data Protection Officer', ref - 'in-dpdp-act-2023-meity-pdf#s2_l https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'means an individual appointed by the Significant Data Fiduciary under clause (a) of sub-section (2) of section 10']).
citation(in_dpdp_act_2023_s_2_z, [label - 'Digital Personal Data Protection Act 2023 s 2(z) definition of Significant Data Fiduciary', ref - 'in-dpdp-act-2023-meity-pdf#s2_z https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'means any Data Fiduciary or class of Data Fiduciaries as may be notified by the Central Government under section 10']).
citation(in_dpdp_act_2023_s_10_1, [label - 'Digital Personal Data Protection Act 2023 s 10(1) notification as Significant Data Fiduciary', ref - 'in-dpdp-act-2023-meity-pdf#s10_1 https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'The Central Government may notify any Data Fiduciary or class of Data Fiduciaries as Significant Data Fiduciary, on the basis of an assessment of such relevant factors as it may determine']).
citation(in_dpdp_act_2023_s_10_2_a, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(a) appointment of a Data Protection Officer', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_a https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'appoint a Data Protection Officer who shall']).
citation(in_dpdp_act_2023_s_10_2_a_i, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(a)(i) Data Protection Officer represents the Significant Data Fiduciary', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_a_i https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'represent the Significant Data Fiduciary under the provisions of this Act']).
citation(in_dpdp_act_2023_s_10_2_a_ii, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(a)(ii) Data Protection Officer based in India', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_a_ii https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'be based in India']).
citation(in_dpdp_act_2023_s_10_2_a_iii, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(a)(iii) Data Protection Officer an individual responsible to the governing body', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_a_iii https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'be an individual responsible to the Board of Directors or similar governing body of the Significant Data Fiduciary']).
citation(in_dpdp_act_2023_s_10_2_a_iv, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(a)(iv) Data Protection Officer point of contact for grievance redressal', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_a_iv https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'be the point of contact for the grievance redressal mechanism under the provisions of this Act']).
citation(in_dpdp_act_2023_s_10_2_b, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(b) appointment of an independent data auditor', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_b https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'appoint an independent data auditor to carry out data audit, who shall evaluate the compliance of the Significant Data Fiduciary in accordance with the provisions of this Act']).
citation(in_dpdp_act_2023_s_10_2_c_i, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(c)(i) periodic Data Protection Impact Assessment', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_c_i https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'periodic Data Protection Impact Assessment, which shall be a process comprising a description of the rights of Data Principals and the purpose of processing of their personal data, assessment and management of the risk to the rights of the Data Principals']).
citation(in_dpdp_act_2023_s_10_2_c_ii, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(c)(ii) periodic audit', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_c_ii https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'periodic audit']).
citation(in_dpdp_act_2023_s_10_2_c_iii, [label - 'Digital Personal Data Protection Act 2023 s 10(2)(c)(iii) such other measures as may be prescribed', ref - 'in-dpdp-act-2023-meity-pdf#s10_2_c_iii https://www.meity.gov.in/static/uploads/2024/06/2bf1f0e9f04e6fb4f8fef35e82c42aa5.pdf', verbatim - 'such other measures, consistent with the provisions of this Act, as may be prescribed']).
citation(in_dpdp_rules_2025_r_1_4, [label - 'Digital Personal Data Protection Rules 2025 rule 1(4) commencement of rules 3, 5 to 16, 22 and 23', ref - 'in-dpdp-rules-2025-meity-pdf#r1_4 https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf', verbatim - 'Rules 3, 5 to 16, 22 and 23 shall come into force eighteen months after the date of publication of this Gazette.']).
citation(in_dpdp_rules_2025_r_13_1, [label - 'Digital Personal Data Protection Rules 2025 rule 13(1) Data Protection Impact Assessment and audit once in every period of twelve months', ref - 'in-dpdp-rules-2025-meity-pdf#r13_1 https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf', verbatim - 'A Significant Data Fiduciary shall, once in every period of twelve months from the date on which it is notified as such or is included in the class of Data Fiduciaries notified as such, undertake a Data Protection Impact Assessment and an audit']).
citation(in_dpdp_rules_2025_r_13_2, [label - 'Digital Personal Data Protection Rules 2025 rule 13(2) report of significant observations to the Board', ref - 'in-dpdp-rules-2025-meity-pdf#r13_2 https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf', verbatim - 'A Significant Data Fiduciary shall cause the person carrying out the Data Protection Impact Assessment and audit to furnish to the Board a report containing significant observations in the Data Protection Impact Assessment and audit.']).
citation(in_dpdp_rules_2025_r_13_3, [label - 'Digital Personal Data Protection Rules 2025 rule 13(3) due diligence on technical measures including algorithmic software', ref - 'in-dpdp-rules-2025-meity-pdf#r13_3 https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf', verbatim - 'A Significant Data Fiduciary shall observe due diligence to verify that technical measures including algorithmic software adopted by it for hosting, display, uploading, modification, publishing, transmission, storage, updating or sharing of personal data processed by it are not likely to pose a risk to the rights of Data Principals.']).
citation(in_dpdp_rules_2025_r_13_4, [label - 'Digital Personal Data Protection Rules 2025 rule 13(4) specified personal data and its traffic data not transferred outside India', ref - 'in-dpdp-rules-2025-meity-pdf#r13_4 https://www.meity.gov.in/static/uploads/2025/11/53450e6e5dc0bfa85ebd78686cadad39.pdf', verbatim - 'A Significant Data Fiduciary shall undertake measures to ensure that personal data specified by the Central Government, on the basis of the recommendations of a committee constituted by it, is processed subject to the restriction that the personal data and the traffic data pertaining to its flow is not transferred outside the territory of India.']).

test(every_emitted_key_is_recorded) :-
    implements(in_dpdp_act_2023_s_10_1),
    implements(in_dpdp_act_2023_s_2_z),
    implements(in_dpdp_act_2023_s_2_l),
    implements(in_dpdp_act_2023_s_10_2_a),
    implements(in_dpdp_act_2023_s_10_2_b),
    implements(in_dpdp_act_2023_s_10_2_c_i),
    implements(in_dpdp_act_2023_s_10_2_c_ii),
    implements(in_dpdp_act_2023_s_10_2_c_iii),
    implements(in_dpdp_rules_2025_r_1_4),
    implements(in_dpdp_rules_2025_r_13_1),
    implements(in_dpdp_rules_2025_r_13_2),
    implements(in_dpdp_rules_2025_r_13_3),
    implements(in_dpdp_rules_2025_r_13_4).

test(a_shortened_key_is_not_recorded, fail) :-
    implements(s_10_1).
