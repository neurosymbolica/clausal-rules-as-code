% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_citations, [citation/2, implements/1, outside_fact_entry/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(eu_reg_2016_679_art_6_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1) first words', ref - '02016R0679-20160504#parag_006.001', verbatim - 'Processing shall be lawful only if and to the extent that at least one of the following applies']).
citation(eu_reg_2016_679_art_6_1_a, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1)(a) consent', ref - '02016R0679-20160504#point_006.001_a', verbatim - 'the data subject has given consent to the processing of his or her personal data for one or more specific purposes']).
citation(eu_reg_2016_679_art_6_1_b, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1)(b) performance of a contract', ref - '02016R0679-20160504#point_006.001_b', verbatim - 'processing is necessary for the performance of a contract to which the data subject is party or in order to take steps at the request of the data subject prior to entering into a contract']).
citation(eu_reg_2016_679_art_6_1_c, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1)(c) legal obligation', ref - '02016R0679-20160504#point_006.001_c', verbatim - 'processing is necessary for compliance with a legal obligation to which the controller is subject']).
citation(eu_reg_2016_679_art_6_1_d, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1)(d) vital interests', ref - '02016R0679-20160504#point_006.001_d', verbatim - 'processing is necessary in order to protect the vital interests of the data subject or of another natural person']).
citation(eu_reg_2016_679_art_6_1_e, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1)(e) public interest task or official authority', ref - '02016R0679-20160504#point_006.001_e', verbatim - 'processing is necessary for the performance of a task carried out in the public interest or in the exercise of official authority vested in the controller']).
citation(eu_reg_2016_679_art_6_1_f, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1)(f) legitimate interests', ref - '02016R0679-20160504#point_006.001_f', verbatim - 'processing is necessary for the purposes of the legitimate interests pursued by the controller or by a third party, except where such interests are overridden by the interests or fundamental rights and freedoms of the data subject which require protection of personal data, in particular where the data subject is a child']).
citation(eu_reg_2016_679_art_6_1_second_subpara, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(1) last subparagraph (public authorities in the performance of their tasks)', ref - '02016R0679-20160504#parag_006.001', verbatim - 'Point (f) of the first subparagraph shall not apply to processing carried out by public authorities in the performance of their tasks.']).
citation(eu_reg_2016_679_art_6_3, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(3) first sentence (basis of points (c) and (e) laid down by law)', ref - '02016R0679-20160504#parag_006.003', verbatim - 'The basis for the processing referred to in point (c) and (e) of paragraph 1 shall be laid down by']).
citation(eu_reg_2016_679_art_6_4, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(4) first words (compatibility of processing for another purpose)', ref - '02016R0679-20160504#parag_006.004', verbatim - 'the controller shall, in order to ascertain whether processing for another purpose is compatible with the purpose for which the personal data are initially collected, take into account, inter alia']).
citation(eu_reg_2016_679_art_6_4_a, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(4)(a) link between the purposes', ref - '02016R0679-20160504#point_006.004_a', verbatim - 'any link between the purposes for which the personal data have been collected and the purposes of the intended further processing']).
citation(eu_reg_2016_679_art_6_4_b, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(4)(b) context of collection', ref - '02016R0679-20160504#point_006.004_b', verbatim - 'the context in which the personal data have been collected, in particular regarding the relationship between data subjects and the controller']).
citation(eu_reg_2016_679_art_6_4_c, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(4)(c) nature of the personal data', ref - '02016R0679-20160504#point_006.004_c', verbatim - 'the nature of the personal data, in particular whether special categories of personal data are processed, pursuant to Article 9, or whether personal data related to criminal convictions and offences are processed, pursuant to Article 10']).
citation(eu_reg_2016_679_art_6_4_d, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(4)(d) possible consequences for data subjects', ref - '02016R0679-20160504#point_006.004_d', verbatim - 'the possible consequences of the intended further processing for data subjects']).
citation(eu_reg_2016_679_art_6_4_e, [label - 'Regulation (EU) 2016/679 (GDPR) Art 6(4)(e) appropriate safeguards', ref - '02016R0679-20160504#point_006.004_e', verbatim - 'the existence of appropriate safeguards, which may include encryption or pseudonymisation']).
citation(eu_reg_2016_679_art_9_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 9(1) special categories of personal data', ref - '02016R0679-20160504#parag_009.001', verbatim - 'Processing of personal data revealing racial or ethnic origin, political opinions, religious or philosophical beliefs, or trade union membership']).

outside_fact_entry(consent_given_and_conditions_met, eu_reg_2016_679_art_6_1_a, consent_basis_statement).
outside_fact_entry(legal_obligation_laid_down_by_law, eu_reg_2016_679_art_6_3, legal_obligation_law_statement).
outside_fact_entry(public_interest_task_laid_down_by_law, eu_reg_2016_679_art_6_3, public_interest_task_law_statement).
outside_fact_entry(child_data_subject, eu_reg_2016_679_art_6_1_f, child_data_subject_statement).
outside_fact_entry(special_category, eu_reg_2016_679_art_9_1, special_category_statement).

test(every_outside_fact_citation_is_recorded) :-
    findall(Citation, outside_fact_entry(_, Citation, _), Citations),
    findall(Citation, (member(Citation, Citations), implements(Citation)), Recorded),
    Recorded == Citations.
test(implements_a_recorded_key) :-
    implements(eu_reg_2016_679_art_6_1_second_subpara).

test(implements_an_unrecorded_key_fails, fail) :-
    implements(eu_reg_2016_679_art_6_1_g).
