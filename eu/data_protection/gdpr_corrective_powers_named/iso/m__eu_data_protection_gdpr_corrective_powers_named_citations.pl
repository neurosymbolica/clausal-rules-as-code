% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

implements(Key) :-
    citation(Key, _).

citation(eu_reg_2016_679_art_58_2, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2) chapeau, the corrective powers of every supervisory authority', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit parag_058.002)', verbatim - 'Each supervisory authority shall have all of the following corrective powers:']).
citation(eu_reg_2016_679_art_58_2_a, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(a), warnings on intended processing likely to infringe', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_a)', verbatim - 'to issue warnings to a controller or processor that intended processing operations are likely to infringe provisions of this Regulation']).
citation(eu_reg_2016_679_art_58_2_b, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(b), reprimands where processing has infringed', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_b)', verbatim - 'to issue reprimands to a controller or a processor where processing operations have infringed provisions of this Regulation']).
citation(eu_reg_2016_679_art_58_2_c, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(c), order to comply with data subject requests to exercise rights', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_c)', verbatim - 'to order the controller or the processor to comply with the data subject']).
citation(eu_reg_2016_679_art_58_2_d, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(d), order to bring processing operations into compliance', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_d)', verbatim - 'to order the controller or processor to bring processing operations into compliance with the provisions of this Regulation, where appropriate, in a specified manner and within a specified period']).
citation(eu_reg_2016_679_art_58_2_e, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(e), order to communicate a personal data breach to the data subject', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_e)', verbatim - 'to order the controller to communicate a personal data breach to the data subject']).
citation(eu_reg_2016_679_art_58_2_f, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(f), temporary or definitive limitation including a ban on processing', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_f)', verbatim - 'to impose a temporary or definitive limitation including a ban on processing']).
citation(eu_reg_2016_679_art_58_2_g, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(g), order of rectification, erasure or restriction under Articles 16 to 18', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_g)', verbatim - 'to order the rectification or erasure of personal data or restriction of processing pursuant to Articles 16, 17 and 18 and the notification of such actions to recipients to whom the personal data have been disclosed pursuant to Article 17(2) and Article 19']).
citation(eu_reg_2016_679_art_58_2_h, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(h), withdrawal or refusal of a certification whose requirements are not or no longer met', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_h)', verbatim - 'to withdraw a certification or to order the certification body to withdraw a certification issued pursuant to Articles 42 and 43, or to order the certification body not to issue certification if the requirements for the certification are not or are no longer met']).
citation(eu_reg_2016_679_art_58_2_i, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(i), administrative fine pursuant to Article 83', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_i)', verbatim - 'to impose an administrative fine pursuant to Article 83, in addition to, or instead of measures referred to in this paragraph, depending on the circumstances of each individual case']).
citation(eu_reg_2016_679_art_58_2_j, [label - 'Regulation (EU) 2016/679 (GDPR) Art 58(2)(j), suspension of data flows to a third country or an international organisation', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (unit point_058.002_j)', verbatim - 'to order the suspension of data flows to a recipient in a third country or to an international organisation']).

test(every_point_is_recorded) :-
    findall(Key, citation(Key, _), Keys),
    length(Keys, 11).
test(implements_a_recorded_key) :-
    implements(eu_reg_2016_679_art_58_2_h).

test(implements_refuses_a_shortened_key, fail) :-
    implements(art_58_2_h).
