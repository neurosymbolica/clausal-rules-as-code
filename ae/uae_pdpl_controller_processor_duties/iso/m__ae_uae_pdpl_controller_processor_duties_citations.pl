% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_controller_processor_duties_citations, [citation/2, implements/1, citation_vocabulary/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation_vocabulary([uae_pdpl_art_10_1, uae_pdpl_art_10_1_a, uae_pdpl_art_10_1_b, uae_pdpl_art_10_1_c, uae_pdpl_art_10_3, uae_pdpl_art_21_1, uae_pdpl_art_21_2, uae_pdpl_art_21_2_a, uae_pdpl_art_21_2_b, uae_pdpl_art_21_3, uae_pdpl_art_21_3_a, uae_pdpl_art_21_3_b, uae_pdpl_art_21_3_c, uae_pdpl_art_21_3_d, uae_pdpl_art_7_4, uae_pdpl_art_8_7, uae_pdpl_art_20_1, uae_pdpl_art_20_1_a, uae_pdpl_art_20_1_b, uae_pdpl_art_20_1_c, uae_pdpl_art_20_1_d]).

citation(uae_pdpl_art_10_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 10(1) lead-in: the cases in which a Data Protection Officer shall be appointed', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art10_1']).
citation(uae_pdpl_art_10_1_a, [label - 'UAE PDPL Art 10(1)(a): high-level risk from new technologies or the volume of data', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art10_1_a']).
citation(uae_pdpl_art_10_1_b, [label - 'UAE PDPL Art 10(1)(b): [quotation omitted]', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art10_1_b']).
citation(uae_pdpl_art_10_1_c, [label - 'UAE PDPL Art 10(1)(c): large volume of Sensitive Personal Data', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art10_1_c']).
citation(uae_pdpl_art_10_3, [label - 'UAE PDPL Art 10(3): the officer\'s contact details and the notice to the Bureau', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art10_3']).
citation(uae_pdpl_art_21_1, [label - 'UAE PDPL Art 21(1): impact assessment before processing using modern technologies posing a high risk', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_1']).
citation(uae_pdpl_art_21_2, [label - 'UAE PDPL Art 21(2) lead-in: the cases in which the impact assessment shall be required', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_2']).
citation(uae_pdpl_art_21_2_a, [label - 'UAE PDPL Art 21(2)(a): systematic automated assessment of personal aspects with legal consequences or serious impact', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_2_a']).
citation(uae_pdpl_art_21_2_b, [label - 'UAE PDPL Art 21(2)(b): large volume of Sensitive Personal Data', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_2_b']).
citation(uae_pdpl_art_21_3, [label - 'UAE PDPL Art 21(3) lead-in: the minimum content of the impact assessment', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_3']).
citation(uae_pdpl_art_21_3_a, [label - 'UAE PDPL Art 21(3)(a): explanation of the suggested processing operations and the purpose', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_3_a']).
citation(uae_pdpl_art_21_3_b, [label - 'UAE PDPL Art 21(3)(b): evaluation of necessity and suitability for the purpose', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_3_b']).
citation(uae_pdpl_art_21_3_c, [label - 'UAE PDPL Art 21(3)(c): evaluation of potential risks to privacy and confidentiality', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_3_c']).
citation(uae_pdpl_art_21_3_d, [label - 'UAE PDPL Art 21(3)(d): suggested procedures and measures to reduce the potential risks', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21_3_d']).
citation(uae_pdpl_art_7_4, [label - 'UAE PDPL Art 7 item 4: the controller\'s special record of Personal Data and its contents', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art7_4']).
citation(uae_pdpl_art_8_7, [label - 'UAE PDPL Art 8 item 7: the processor\'s special record of Personal Data processed on behalf of the Controller and its contents', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art8_7']).
citation(uae_pdpl_art_20_1, [label - 'UAE PDPL Art 20(1) lead-in: measures ensuring the highest standard of information security suitable for the risks', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art20_1']).
citation(uae_pdpl_art_20_1_a, [label - 'UAE PDPL Art 20(1)(a): encryption and pseudonymisation', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art20_1_a']).
citation(uae_pdpl_art_20_1_b, [label - 'UAE PDPL Art 20(1)(b): continuous confidentiality, safety, accuracy and flexibility of systems and services', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art20_1_b']).
citation(uae_pdpl_art_20_1_c, [label - 'UAE PDPL Art 20(1)(c): [quotation omitted] after a failure', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art20_1_c']).
citation(uae_pdpl_art_20_1_d, [label - 'UAE PDPL Art 20(1)(d): [quotation omitted] security measures', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art20_1_d']).
citation(uae_pdpl_art_1, [label - 'UAE PDPL Art 1 Definitions, lead-in', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1']).
citation(uae_pdpl_art_1_office, [label - 'UAE PDPL Art 1 definition of Office (the Bureau)', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_office']).
citation(uae_pdpl_art_1_personal_data, [label - 'UAE PDPL Art 1 definition of Personal Data', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_personal_data']).
citation(uae_pdpl_art_1_sensitive_personal_data, [label - 'UAE PDPL Art 1 definition of Sensitive Personal Data', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_sensitive_personal_data']).
citation(uae_pdpl_art_1_data_subject, [label - 'UAE PDPL Art 1 definition of Data Subject', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_data_subject']).
citation(uae_pdpl_art_1_controller, [label - 'UAE PDPL Art 1 definition of Controller', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_controller']).
citation(uae_pdpl_art_1_processor, [label - 'UAE PDPL Art 1 definition of Processor', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_processor']).
citation(uae_pdpl_art_1_data_protection_officer, [label - 'UAE PDPL Art 1 definition of Data Protection Officer', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_data_protection_officer']).
citation(uae_pdpl_art_1_automated_processing, [label - 'UAE PDPL Art 1 definition of Automated Processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_automated_processing']).
citation(uae_pdpl_art_1_pseudonymisation, [label - 'UAE PDPL Art 1 definition of Pseudonymisation', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_pseudonymisation']).
citation(uae_pdpl_art_1_profiling, [label - 'UAE PDPL Art 1 definition of Profiling', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_profiling']).
citation(uae_pdpl_art_7, [label - 'UAE PDPL Art 7 The Controller\'s General Obligations, lead-in', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art7']).
citation(uae_pdpl_art_8, [label - 'UAE PDPL Art 8 The Processor\'s General Obligations, lead-in', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art8']).
citation(uae_pdpl_art_10, [label - 'UAE PDPL Art 10 Appointing Data Protection Officer, heading', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art10']).
citation(uae_pdpl_art_20, [label - 'UAE PDPL Art 20 Personal Data Security, heading', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art20']).
citation(uae_pdpl_art_21, [label - 'UAE PDPL Art [quotation omitted], heading', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art21']).

test(every_vocabulary_key_is_recorded) :-
    citation_vocabulary(Keys),
    maplist(implements, Keys).
test(the_vocabulary_has_twenty_one_keys) :-
    citation_vocabulary(Keys),
    length(Keys, 21).

test(an_unrecorded_key_does_not_implement, fail) :-
    implements(uae_pdpl_art_10_9).
