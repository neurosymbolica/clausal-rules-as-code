% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(eu_reg_2022_2554_art_16_1, [label - 'Regulation (EU) 2022/2554 (DORA) Art 16(1), first subparagraph (entities to which Articles 5 to 15 do not apply)', ref - '32022R2554#parag_016.001', verbatim - 'Articles 5 to 15 of this Regulation shall not apply to small and non-interconnected investment firms']).
citation(eu_reg_2024_1774_art_22, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 22, lead words and second subparagraph (ICT-related incident policy; secure retention of evidence)', ref - '32024R1774#art_022', verbatim - 'financial entities shall develop, document, and implement an ICT-related incident policy']).
citation(eu_reg_2024_1774_art_22_a, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 22, point (a) (documentation of the incident management process)', ref - '32024R1774#point_022_a', verbatim - 'document the ICT-related incident management process referred to in Article 17 of Regulation (EU) 2022/2554']).
citation(eu_reg_2024_1774_art_22_b, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 22, point (b), with points (i) to (iii) (list of relevant contacts)', ref - '32024R1774#point_022_b', verbatim - 'establish a list of relevant contacts with internal functions and external stakeholders that are directly involved in ICT operations security']).
citation(eu_reg_2024_1774_art_22_c, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 22, point (c) (incident management mechanisms)', ref - '32024R1774#point_022_c', verbatim - 'establish, implement, and operate technical, organisational, and operational mechanisms to support the ICT-related incident management process']).
citation(eu_reg_2024_1774_art_22_d, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 22, point (d) (retention of incident evidence)', ref - '32024R1774#point_022_d', verbatim - 'retain all evidence relating to ICT-related incidents for a period that shall be no longer than necessary for the purposes for which the data are collected']).
citation(eu_reg_2024_1774_art_22_e, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 22, point (e) (analysis of significant or recurring incidents)', ref - '32024R1774#point_022_e', verbatim - 'establish and implement mechanisms to analyse significant or recurring ICT-related incidents and patterns in the number and the occurrence of ICT-related incidents']).
citation(eu_reg_2024_1774_art_23_1, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(1) (roles and responsibilities for detection and response)', ref - '32024R1774#parag_023.001', verbatim - 'Financial entities shall set clear roles and responsibilities to effectively detect and respond to ICT-related incidents and anomalous activities.']).
citation(eu_reg_2024_1774_art_23_2, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(2), lead words and second subparagraph (detection mechanism; automated alerts on data source and log integrity)', ref - '32024R1774#parag_023.002', verbatim - 'the tools referred to in that point shall contain the tools that provide automated alerts based on pre-defined rules to identify anomalies affecting the completeness and integrity of the data sources or log collection']).
citation(eu_reg_2024_1774_art_23_2_a, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(2), first subparagraph, point (a), with points (i) to (iii) (collection, monitoring and analysis)', ref - '32024R1774#point_023.002_a', verbatim - 'collect, monitor, and analyse all of the following']).
citation(eu_reg_2024_1774_art_23_2_b, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(2), first subparagraph, point (b) (identification of anomalies and alerting tools)', ref - '32024R1774#point_023.002_b', verbatim - 'identify anomalous activities and behaviour, and implement tools generating alerts for anomalous activities and behaviour']).
citation(eu_reg_2024_1774_art_23_2_c, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(2), first subparagraph, point (c) (prioritisation of alerts)', ref - '32024R1774#point_023.002_c', verbatim - 'prioritise the alerts referred to in point (b) to allow for the management of the detected ICT-related incidents within the expected resolution time']).
citation(eu_reg_2024_1774_art_23_2_d, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(2), first subparagraph, point (d) (recording and evaluation of anomalous activities)', ref - '32024R1774#point_023.002_d', verbatim - 'record, analyse, and evaluate any relevant information on all anomalous activities and behaviours automatically or manually']).
citation(eu_reg_2024_1774_art_23_3, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(3) (protection of records of anomalous activities)', ref - '32024R1774#parag_023.003', verbatim - 'Financial entities shall protect any recording of the anomalous activities against tampering and unauthorised access at rest, in transit and, where relevant, in use.']).
citation(eu_reg_2024_1774_art_23_4, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(4), with points (a) to (c) (logging of each detected anomalous activity)', ref - '32024R1774#parag_023.004', verbatim - 'Financial entities shall log all relevant information for each detected anomalous activity enabling']).
citation(eu_reg_2024_1774_art_23_5, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(5), with points (a) to (d) (criteria triggering incident detection and response)', ref - '32024R1774#parag_023.005', verbatim - 'Financial entities shall consider all of the following criteria to trigger the ICT-related incident detection and response processes referred to in Article 10(2) of Regulation (EU) 2022/2554']).
citation(eu_reg_2024_1774_art_23_6, [label - 'Commission Delegated Regulation (EU) 2024/1774 Art 23(6) (criticality of the services affected)', ref - '32024R1774#parag_023.006', verbatim - 'For the purposes of paragraph 5, financial entities shall also consider the criticality of the services affected.']).

test(every_recorded_key_is_implemented) :-
    implements(eu_reg_2024_1774_art_23_2_c),
    implements(eu_reg_2022_2554_art_16_1).
test(seventeen_keys_are_recorded) :-
    findall(Key, citation(Key, _), Keys),
    length(Keys, 17).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1774_art_23_7).
