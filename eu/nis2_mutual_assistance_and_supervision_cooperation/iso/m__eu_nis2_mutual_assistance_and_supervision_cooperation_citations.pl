% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_mutual_assistance_and_supervision_cooperation_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_dir_2022_2555_art_31_3, [label - 'Directive (EU) 2022/2555 (NIS 2 Directive) Art 31(3) close cooperation with supervisory authorities under Regulation (EU) 2016/679', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (32022L2555#parag_031.003)', verbatim - 'The competent authorities shall work in close cooperation with supervisory authorities under Regulation (EU) 2016/679 when addressing incidents resulting in personal data breaches']).
citation(eu_dir_2022_2555_art_37_1, [label - 'Directive (EU) 2022/2555 (NIS 2 Directive) Art 37(1) first subparagraph lead words and second subparagraph (cross-border condition, cooperation, grounds of refusal, consultation before refusal)', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (32022L2555#parag_037.001)', verbatim - 'A competent authority to which a request for assistance is addressed shall not refuse that request unless it is established that it does not have the competence to provide the requested assistance']).
citation(eu_dir_2022_2555_art_37_1_a, [label - 'Directive (EU) 2022/2555 (NIS 2 Directive) Art 37(1) first subparagraph point (a) inform and consult via the single point of contact', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (32022L2555#point_037.001_a)', verbatim - 'the competent authorities applying supervisory or enforcement measures in a Member State shall, via the single point of contact, inform and consult the competent authorities in the other Member States concerned on the supervisory and enforcement measures taken']).
citation(eu_dir_2022_2555_art_37_1_c, [label - 'Directive (EU) 2022/2555 (NIS 2 Directive) Art 37(1) first subparagraph point (c) mutual assistance upon a substantiated request', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (32022L2555#point_037.001_c)', verbatim - 'a competent authority shall, upon receipt of a substantiated request from another competent authority, provide the other competent authority with mutual assistance proportionate to its own resources']).
citation(eu_dir_2022_2555_art_37_2, [label - 'Directive (EU) 2022/2555 (NIS 2 Directive) Art 37(2) joint supervisory actions', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (32022L2555#parag_037.002)', verbatim - 'Where appropriate and with common agreement, the competent authorities of various Member States may carry out joint supervisory actions.']).

implements(Key) :-
    citation(Key, _).

test(every_lexicon_key_is_recorded) :-
    implements(eu_dir_2022_2555_art_31_3),
    implements(eu_dir_2022_2555_art_37_1),
    implements(eu_dir_2022_2555_art_37_1_a),
    implements(eu_dir_2022_2555_art_37_1_c),
    implements(eu_dir_2022_2555_art_37_2).
test(exactly_five_keys_are_recorded) :-
    findall(Key, citation(Key, _), Keys),
    length(Keys, 5).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(eu_dir_2022_2555_art_37).
