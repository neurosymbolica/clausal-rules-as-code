% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2022_2065_chapter_3_section_3, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Chapter III Section 3 title (Articles 19 to 28)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'Additional provisions applicable to providers of online platforms']).
citation(eu_reg_2022_2065_art_19_1, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 19(1)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'This Section, with the exception of Article 24(3) thereof, shall not apply to providers of online platforms that qualify as micro or small enterprises as defined in Recommendation 2003/361/EC.']).
citation(eu_reg_2022_2065_art_19_2, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 19(2)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'By derogation from paragraph 1 of this Article, this Section shall apply to providers of online platforms that have been designated as very large online platforms in accordance with Article 33, irrespective of whether they qualify as micro or small enterprises.']).
citation(eu_reg_2022_2065_art_25_1, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 25(1)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'Providers of online platforms shall not design, organise or operate their online interfaces in a way that deceives or manipulates the recipients of their service or in a way that otherwise materially distorts or impairs the ability of the recipients of their service to make free and informed decisions.']).
citation(eu_reg_2022_2065_art_25_2, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 25(2)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'The prohibition in paragraph 1 shall not apply to practices covered by Directive 2005/29/EC or Regulation (EU) 2016/679.']).
citation(eu_reg_2022_2065_art_26_1, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(1) lead-in', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'Providers of online platforms that present advertisements on their online interfaces shall ensure that, for each specific advertisement presented to each individual recipient, the recipients of the service are able to identify, in a clear, concise and unambiguous manner and in real time, the following:']).
citation(eu_reg_2022_2065_art_26_1_a, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(1)(a)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'that the information is an advertisement, including through prominent markings, which might follow standards pursuant to Article 44;']).
citation(eu_reg_2022_2065_art_26_1_b, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(1)(b)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'the natural or legal person on whose behalf the advertisement is presented;']).
citation(eu_reg_2022_2065_art_26_1_c, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(1)(c)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'the natural or legal person who paid for the advertisement if that person is different from the natural or legal person referred to in point (b);']).
citation(eu_reg_2022_2065_art_26_1_d, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(1)(d)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'meaningful information directly and easily accessible from the advertisement about the main parameters used to determine the recipient to whom the advertisement is presented and, where applicable, about how to change those parameters.']).
citation(eu_reg_2022_2065_art_26_2, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(2)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'Providers of online platforms shall provide recipients of the service with a functionality to declare whether the content they provide is or contains commercial communications.']).
citation(eu_reg_2022_2065_art_26_3, [label - 'Regulation (EU) 2022/2065 (Digital Services Act) Art 26(3)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R2065', verbatim - 'Providers of online platforms shall not present advertisements to recipients of the service based on profiling as defined in Article 4, point (4), of Regulation (EU) 2016/679 using special categories of personal data referred to in Article 9(1) of Regulation (EU) 2016/679.']).
citation(commission_vlop_designation_decision, [label - 'Commission decision designating a very large online platform under Regulation (EU) 2022/2065 Art 33', ref - 'https://digital-strategy.ec.europa.eu/en/policies/list-designated-vlops-and-vloses']).

implements(Key) :-
    citation(Key, _).

test(article_19_paragraph_1_is_recorded) :-
    implements(eu_reg_2022_2065_art_19_1).
test(article_26_point_c_is_recorded) :-
    implements(eu_reg_2022_2065_art_26_1_c).
test(designation_target_is_recorded) :-
    implements(commission_vlop_designation_decision).

test(scaffold_placeholder_is_gone, fail) :-
    implements(eu_todo_primary_source).
test(shortened_key_is_not_recorded, fail) :-
    implements(dsa_art_25_1).
