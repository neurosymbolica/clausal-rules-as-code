% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_citations, [citation/2, citation_vocabulary/1, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(uae_pdpl_art_1_data_breach, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Data Breach', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_data_breach)']).
citation(uae_pdpl_art_9_1, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1), the Controller notifies the Bureau', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1)']).
citation(uae_pdpl_art_9_1_a, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1)([quotation omitted]', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_a)']).
citation(uae_pdpl_art_9_1_b, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1)([quotation omitted]', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_b)']).
citation(uae_pdpl_art_9_1_c, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1)(c), potential and expected effects', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_c)']).
citation(uae_pdpl_art_9_1_d, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1)(d), corrective measures and actions', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_d)']).
citation(uae_pdpl_art_9_1_e, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1)([quotation omitted]', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_e)']).
citation(uae_pdpl_art_9_1_f, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(1)(f), other requirements of the Bureau', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_1_f)']).
citation(uae_pdpl_art_9_2, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(2), the Controller notifies the Data Subject', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_2)']).
citation(uae_pdpl_art_9_3, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(3), the Processor notifies the Controller', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_3)']).
citation(uae_pdpl_art_1, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, Definitions (heading and lead-in)', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1)']).
citation(uae_pdpl_art_1_office, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Office', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_office)']).
citation(uae_pdpl_art_1_personal_data, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Personal Data', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_personal_data)']).
citation(uae_pdpl_art_1_data_subject, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Data Subject', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_data_subject)']).
citation(uae_pdpl_art_1_controller, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Controller', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_controller)']).
citation(uae_pdpl_art_1_processor, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Processor', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_processor)']).
citation(uae_pdpl_art_1_data_protection_officer, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 1, definition of Data Protection Officer', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art1_data_protection_officer)']).
citation(uae_pdpl_art_9, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9, heading (Reporting Personal Data Breach)', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9)']).
citation(uae_pdpl_art_9_4, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 9(4), verification by the Bureau and penalties (deferred)', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art9_4)']).
citation(uae_pdpl_art_26, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 26, administrative penalties (deferred)', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art26)']).
citation(uae_pdpl_art_28, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 28, the Executive Regulations (named gap)', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art28)']).
citation(uae_pdpl_art_31, [label - 'Federal Decree by Law No. (45) of 2021 (UAE PDPL) Art 31, publication and entry into force (not read)', ref - 'https://uaelegislation.gov.ae/en/legislations/1972 (pin ae-pdpl-fdl-45-2021-en-uaelegislation#art31)']).

citation_vocabulary(uae_pdpl_art_1_data_breach).
citation_vocabulary(uae_pdpl_art_9_1).
citation_vocabulary(uae_pdpl_art_9_1_a).
citation_vocabulary(uae_pdpl_art_9_1_b).
citation_vocabulary(uae_pdpl_art_9_1_c).
citation_vocabulary(uae_pdpl_art_9_1_d).
citation_vocabulary(uae_pdpl_art_9_1_e).
citation_vocabulary(uae_pdpl_art_9_1_f).
citation_vocabulary(uae_pdpl_art_9_2).
citation_vocabulary(uae_pdpl_art_9_3).

implements(Key) :-
    citation(Key, _).
