% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_citations, [citation/2, implements/1, citation_vocabulary/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation_vocabulary(pdpl_right_to_information, [uae_pdpl_art_13_1, uae_pdpl_art_13_1_a, uae_pdpl_art_13_1_b, uae_pdpl_art_13_1_c, uae_pdpl_art_13_1_d, uae_pdpl_art_13_1_e, uae_pdpl_art_13_1_f, uae_pdpl_art_13_1_g, uae_pdpl_art_13_1_h, uae_pdpl_art_13_1_i, uae_pdpl_art_13_3, uae_pdpl_art_13_3_a, uae_pdpl_art_13_3_b, uae_pdpl_art_13_3_c, uae_pdpl_art_13_3_d, uae_pdpl_art_31]).
citation_vocabulary(pdpl_prior_information_duty, [uae_pdpl_art_13_1_b, uae_pdpl_art_13_1_d, uae_pdpl_art_13_1_g, uae_pdpl_art_13_2, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_portability_available, [uae_pdpl_art_14_1, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_transfer_to_controller, [uae_pdpl_art_14_2, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_correction_available, [uae_pdpl_art_15_1, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_erasure_available, [uae_pdpl_art_15_2, uae_pdpl_art_15_2_a, uae_pdpl_art_15_2_b, uae_pdpl_art_15_2_c, uae_pdpl_art_15_2_d, uae_pdpl_art_15_3, uae_pdpl_art_15_3_a, uae_pdpl_art_15_3_b, uae_pdpl_art_15_3_c, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_restriction_available, [uae_pdpl_art_16_1, uae_pdpl_art_16_1_a, uae_pdpl_art_16_1_b, uae_pdpl_art_16_1_c, uae_pdpl_art_16_3, uae_pdpl_art_16_3_a, uae_pdpl_art_16_3_b, uae_pdpl_art_16_3_c, uae_pdpl_art_16_3_d, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_retention_for_claims, [uae_pdpl_art_16_2, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_to_object, [uae_pdpl_art_17, uae_pdpl_art_17_1, uae_pdpl_art_17_2, uae_pdpl_art_17_3, uae_pdpl_art_31]).
citation_vocabulary(pdpl_right_automated_decision_objection, [uae_pdpl_art_18_1, uae_pdpl_art_18_2, uae_pdpl_art_18_2_a, uae_pdpl_art_18_2_b, uae_pdpl_art_18_2_c, uae_pdpl_art_1_automated_processing, uae_pdpl_art_1_profiling, uae_pdpl_art_31]).

citation(uae_pdpl_art_31, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 31, publication and enforcement', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art31']).
citation(uae_pdpl_art_1_automated_processing, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 1, definition of Automated Processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_automated_processing']).
citation(uae_pdpl_art_1_profiling, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 1, definition of Profiling', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art1_profiling']).
citation(uae_pdpl_art_13_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1), right to obtain information on request', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1']).
citation(uae_pdpl_art_13_1_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(a), types of personal data processed', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_a']).
citation(uae_pdpl_art_13_1_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(b), purposes of processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_b']).
citation(uae_pdpl_art_13_1_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(c), decisions based on automated processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_c']).
citation(uae_pdpl_art_13_1_d, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(d), sectors or establishments the data is shared with', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_d']).
citation(uae_pdpl_art_13_1_e, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(e), controls for the storage period', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_e']).
citation(uae_pdpl_art_13_1_f, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(f), procedures for correction, erasure, restriction and objection', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_f']).
citation(uae_pdpl_art_13_1_g, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(g), protection measures for cross-border processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_g']).
citation(uae_pdpl_art_13_1_h, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(h), actions on a breach or misuse', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_h']).
citation(uae_pdpl_art_13_1_i, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(1)(i), how to complain to the Bureau', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_1_i']).
citation(uae_pdpl_art_13_2, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(2), information before processing starts', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_2']).
citation(uae_pdpl_art_13_3, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(3), Controller may reject an information request', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_3']).
citation(uae_pdpl_art_13_3_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(3)(a), unrelated or excessively repetitive request', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_3_a']).
citation(uae_pdpl_art_13_3_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(3)(b), conflict with judicial procedures or investigations', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_3_b']).
citation(uae_pdpl_art_13_3_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(3)(c), harm to information security efforts', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_3_c']).
citation(uae_pdpl_art_13_3_d, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 13(3)(d), privacy of third parties', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art13_3_d']).
citation(uae_pdpl_art_14_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 14(1), right to receive personal data machine-readably', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art14_1']).
citation(uae_pdpl_art_14_2, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 14(2), right to request transfer to another Controller', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art14_2']).
citation(uae_pdpl_art_15_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(1), right to correction or completion', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_1']).
citation(uae_pdpl_art_15_2, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(2), right to request erasure', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_2']).
citation(uae_pdpl_art_15_2_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(2)(a), data no longer necessary', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_2_a']).
citation(uae_pdpl_art_15_2_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(2)(b), withdrawal of consent', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_2_b']).
citation(uae_pdpl_art_15_2_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(2)(c), objection or no legitimate reasons to continue', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_2_c']).
citation(uae_pdpl_art_15_2_d, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(2)(d), unlawful processing where erasure is necessary', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_2_d']).
citation(uae_pdpl_art_15_3, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(3), exceptions to the right to erasure', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_3']).
citation(uae_pdpl_art_15_3_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(3)(a), public health data in private facilities', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_3_a']).
citation(uae_pdpl_art_15_3_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(3)(b), investigation and claiming and defending rights', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_3_b']).
citation(uae_pdpl_art_15_3_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 15(3)(c), contradiction with other legislations the Controller is subject to', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art15_3_c']).
citation(uae_pdpl_art_16_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(1), right to restrict and stop processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_1']).
citation(uae_pdpl_art_16_1_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(1)(a), objection to accuracy', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_1_a']).
citation(uae_pdpl_art_16_1_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(1)(b), objection to processing against agreed purposes', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_1_b']).
citation(uae_pdpl_art_16_1_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(1)(c), processing in violation of the Decree-Law and legislations', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_1_c']).
citation(uae_pdpl_art_16_2, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(2), right to have data kept for claims', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_2']).
citation(uae_pdpl_art_16_3, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(3), Controller may proceed with processing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_3']).
citation(uae_pdpl_art_16_3_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(3)(a), processing limited to storage', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_3_a']).
citation(uae_pdpl_art_16_3_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(3)(b), claims, lawsuits or judicial proceedings', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_3_b']).
citation(uae_pdpl_art_16_3_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(3)(c), rights of third parties', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_3_c']).
citation(uae_pdpl_art_16_3_d, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 16(3)(d), public interest', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art16_3_d']).
citation(uae_pdpl_art_17, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 17, right to stop processing (lead-in)', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art17']).
citation(uae_pdpl_art_17_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 17 item 1, direct marketing', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art17_1']).
citation(uae_pdpl_art_17_2, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 17 item 2, statistical surveys unless necessary for the public interest', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art17_2']).
citation(uae_pdpl_art_17_3, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 17 item 3, processing in violation of Article 5', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art17_3']).
citation(uae_pdpl_art_18_1, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 18(1), objection to automated decisions', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art18_1']).
citation(uae_pdpl_art_18_2, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 18(2), cases with no objection to automated decisions', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art18_2']).
citation(uae_pdpl_art_18_2_a, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 18(2)(a), automated processing agreed in the contract', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art18_2_a']).
citation(uae_pdpl_art_18_2_b, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 18(2)(b), automated processing required by other legislations', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art18_2_b']).
citation(uae_pdpl_art_18_2_c, [label - 'UAE PDPL (Federal Decree by Law No. (45) of 2021) Art 18(2)(c), prior consent under Article 6', ref - 'ae-pdpl-fdl-45-2021-en-uaelegislation#art18_2_c']).

test(every_vocabulary_key_is_recorded) :-
    findall(Key, (citation_vocabulary(_, Keys), member(Key, Keys)), AllKeys),
    sort(AllKeys, DistinctKeys),
    maplist(implements, DistinctKeys).
test(the_commencement_key_is_recorded) :-
    implements(uae_pdpl_art_31).

test(a_shortened_key_is_not_recorded, fail) :-
    implements(pdpl_art_31).
