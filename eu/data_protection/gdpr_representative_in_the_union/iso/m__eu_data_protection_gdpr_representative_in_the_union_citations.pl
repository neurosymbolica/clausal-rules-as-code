% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_reg_2016_679_art_27_3, [label - 'Regulation (EU) 2016/679 (GDPR) Art 27(3): the Member State in which the representative is established', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (parag_027.003)', verbatim - 'The representative shall be established in one of the Member States where the data subjects, whose personal data are processed in relation to the offering of goods or services to them, or whose behaviour is monitored, are.']).
citation(eu_reg_2016_679_art_27_4, [label - 'Regulation (EU) 2016/679 (GDPR) Art 27(4): the mandate of the representative to be addressed by supervisory authorities and data subjects on all issues related to processing', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (parag_027.004)', verbatim - 'The representative shall be mandated by the controller or processor to be addressed in addition to or instead of the controller or the processor by, in particular, supervisory authorities and data subjects, on all issues related to processing, for the purposes of ensuring compliance with this Regulation.']).
citation(eu_reg_2016_679_art_27_5, [label - 'Regulation (EU) 2016/679 (GDPR) Art 27(5): designation without prejudice to legal actions against the controller or the processor', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (parag_027.005)', verbatim - 'The designation of a representative by the controller or processor shall be without prejudice to legal actions which could be initiated against the controller or the processor themselves.']).
citation(eu_reg_2016_679_art_27_1, [label - 'Regulation (EU) 2016/679 (GDPR) Art 27(1): the duty to designate in writing a representative in the Union (deferred; decided in gdpr-territorial-material-scope)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (parag_027.001)', verbatim - 'Where Article 3(2) applies, the controller or the processor shall designate in writing a representative in the Union.']).
citation(eu_reg_2016_679_art_4_17, [label - 'Regulation (EU) 2016/679 (GDPR) Art 4(17) definition of representative (deferred; readings only)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504 (point_004_17)', verbatim - 'means a natural or legal person established in the Union who, designated by the controller or processor in writing pursuant to Article 27, represents the controller or processor with regard to their respective obligations under this Regulation;']).

implements(Key) :-
    citation(Key, _).

test(the_establishment_provision_is_recorded) :-
    implements(eu_reg_2016_679_art_27_3).
test(the_mandate_provision_is_recorded) :-
    implements(eu_reg_2016_679_art_27_4).
test(the_legal_action_provision_is_recorded) :-
    implements(eu_reg_2016_679_art_27_5).
test(the_designation_provision_is_recorded) :-
    implements(eu_reg_2016_679_art_27_1).

test(a_shortened_key_is_not_recorded, fail) :-
    implements(gdpr_art_27_3).
