% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(uk_dpa_2018_s_164a_1, [label - 'Data Protection Act 2018 s 164A(1) (complaint by a data subject to the controller)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'A data subject may make a complaint to the controller if the data subject considers that, in connection with personal data relating to the data subject, there is an infringement of the UK GDPR or Part 3 of this Act.']).
citation(uk_dpa_2018_s_164a_2, [label - 'Data Protection Act 2018 s 164A(2) (duty to facilitate the making of complaints)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'A controller must facilitate the making of complaints under this section by taking steps such as providing a complaint form which can be completed electronically and by other means.']).
citation(uk_dpa_2018_s_164a_3, [label - 'Data Protection Act 2018 s 164A(3) (acknowledgement of receipt within 30 days)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'If a controller receives a complaint under this section, the controller must acknowledge receipt of the complaint within the period of 30 days beginning when the complaint is received.']).
citation(uk_dpa_2018_s_164a_4, [label - 'Data Protection Act 2018 s 164A(4) (duties without undue delay on receiving a complaint)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'If a controller receives a complaint under this section, the controller must without undue delay']).
citation(uk_dpa_2018_s_164a_4_a, [label - 'Data Protection Act 2018 s 164A(4)(a) (appropriate steps to respond to the complaint)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'take appropriate steps to respond to the complaint']).
citation(uk_dpa_2018_s_164a_4_b, [label - 'Data Protection Act 2018 s 164A(4)(b) (informing the complainant of the outcome)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'inform the complainant of the outcome of the complaint']).
citation(uk_dpa_2018_s_164a_5, [label - 'Data Protection Act 2018 s 164A(5) (what appropriate steps to respond include)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'The reference in subsection (4)(a) to taking appropriate steps to respond to the complaint includes']).
citation(uk_dpa_2018_s_164a_5_a, [label - 'Data Protection Act 2018 s 164A(5)(a) (enquiries into the subject matter, to the extent appropriate)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'making enquiries into the subject matter of the complaint, to the extent appropriate']).
citation(uk_dpa_2018_s_164a_5_b, [label - 'Data Protection Act 2018 s 164A(5)(b) (informing the complainant about progress)', ref - 'https://www.legislation.gov.uk/ukpga/2018/12/section/164A', verbatim - 'informing the complainant about progress on the complaint']).
citation(uk_si_2026_82_reg_3, [label - 'S.I. 2026/82 reg 3 (provisions of the 2025 Act coming into force on 19 June 2026)', ref - 'https://www.legislation.gov.uk/uksi/2026/82/regulation/3/made', verbatim - 'The following provisions of the 2025 Act, so far as not already in force, come into force on 19th June 2026']).
citation(uk_si_2026_82_reg_3_a, [label - 'S.I. 2026/82 reg 3(a) (commencement of section 103 of the 2025 Act)', ref - 'https://www.legislation.gov.uk/uksi/2026/82/regulation/3/made', verbatim - 'section 103 (complaints by data subjects)']).
citation(uk_si_2026_82_reg_7, [label - 'S.I. 2026/82 reg 7 (s 164A(3) and (4) apply only to complaints received on or after 19 June 2026)', ref - 'https://www.legislation.gov.uk/uksi/2026/82/regulation/7/made', verbatim - 'The duties in section 164A(3) and (4) of the 2018 Act (handling of complaints by data subjects to controllers) inserted by section 103 of the 2025 Act apply only in relation to a complaint that is received by the controller on or after the 19th June 2026.']).
citation(uk_duaa_2025_s_103_1, [label - 'Data (Use and Access) Act 2025 s 103(1) (amendment of the 2018 Act; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'The 2018 Act is amended in accordance with subsections (2) and (3).']).
citation(uk_duaa_2025_s_103_2, [label - 'Data (Use and Access) Act 2025 s 103(2) (insertion of ss 164A and 164B before s 165; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'Before section 165 (but after the italic heading before it) insert']).
citation(uk_duaa_2025_s_103_3, [label - 'Data (Use and Access) Act 2025 s 103(3) (amendment of s 165; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'In section 165 (complaints by data subjects to the Commissioner)']).
citation(uk_duaa_2025_s_103_4, [label - 'Data (Use and Access) Act 2025 s 103(4) (amendment of the UK GDPR; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'The UK GDPR is amended in accordance with subsections (5) and (6).']).
citation(uk_duaa_2025_s_103_5, [label - 'Data (Use and Access) Act 2025 s 103(5) (amendment of UK GDPR Article 57; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'In Article 57 (Commissioner']).
citation(uk_duaa_2025_s_103_6, [label - 'Data (Use and Access) Act 2025 s 103(6) (omission of UK GDPR Article 77; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'Omit Article 77 (right to lodge a complaint with the Commissioner).']).
citation(uk_duaa_2025_s_103_7, [label - 'Data (Use and Access) Act 2025 s 103(7) (Schedule 10 minor and consequential amendments; deferred)', ref - 'https://www.legislation.gov.uk/ukpga/2025/18/section/103', verbatim - 'Schedule 10 to this Act contains minor and consequential amendments.']).

test(every_operative_key_is_recorded) :-
    implements(uk_dpa_2018_s_164a_1),
    implements(uk_dpa_2018_s_164a_2),
    implements(uk_dpa_2018_s_164a_3),
    implements(uk_dpa_2018_s_164a_4),
    implements(uk_dpa_2018_s_164a_4_a),
    implements(uk_dpa_2018_s_164a_4_b),
    implements(uk_dpa_2018_s_164a_5),
    implements(uk_dpa_2018_s_164a_5_a),
    implements(uk_dpa_2018_s_164a_5_b),
    implements(uk_si_2026_82_reg_3),
    implements(uk_si_2026_82_reg_3_a),
    implements(uk_si_2026_82_reg_7).

test(an_unrecorded_key_fails, fail) :-
    implements(uk_gdpr_art_77a).
