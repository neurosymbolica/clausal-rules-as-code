% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_citations, [citation/2, citation_vocabulary/1, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_dir_2022_2555_art_23_1, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(1), first subparagraph (duty to notify significant incidents)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'essential and important entities notify, without undue delay, its CSIRT or, where applicable, its competent authority']).
citation(eu_dir_2022_2555_art_23_3, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(3) (test of a significant incident)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'An incident shall be considered to be significant if']).
citation(eu_dir_2022_2555_art_23_3_a, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(3)(a) (severe operational disruption or financial loss)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'it has caused or is capable of causing severe operational disruption of the services or financial loss for the entity concerned']).
citation(eu_dir_2022_2555_art_23_3_b, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(3)(b) (considerable damage to other persons)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'it has affected or is capable of affecting other natural or legal persons by causing considerable material or non-material damage']).
citation(eu_dir_2022_2555_art_23_4, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(4), last sentence (trust service provider 24-hour notification)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'a trust service provider shall, with regard to significant incidents that have an impact on the provision of its trust services, notify the CSIRT or, where applicable, the competent authority, without undue delay and in any event within 24 hours of becoming aware of the significant incident']).
citation(eu_dir_2022_2555_art_23_4_a, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(4)(a) (early warning within 24 hours)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'without undue delay and in any event within 24 hours of becoming aware of the significant incident, an early warning']).
citation(eu_dir_2022_2555_art_23_4_b, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(4)(b) (incident notification within 72 hours)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'without undue delay and in any event within 72 hours of becoming aware of the significant incident, an incident notification']).
citation(eu_dir_2022_2555_art_23_4_c, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(4)(c) (intermediate report on request)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'upon the request of a CSIRT or, where applicable, the competent authority, an intermediate report on relevant status updates']).
citation(eu_dir_2022_2555_art_23_4_d, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(4)(d) (final report within one month of the incident notification)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'a final report not later than one month after the submission of the incident notification under point (b)']).
citation(eu_dir_2022_2555_art_23_4_e, [label - 'Directive (EU) 2022/2555 (NIS 2) Art 23(4)(e) (ongoing incident: progress report and later final report)', ref - 'https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555', verbatim - 'in the event of an ongoing incident at the time of the submission of the final report referred to in point (d)']).

citation_vocabulary(eu_dir_2022_2555_art_23_3).
citation_vocabulary(eu_dir_2022_2555_art_23_3_a).
citation_vocabulary(eu_dir_2022_2555_art_23_3_b).
citation_vocabulary(eu_dir_2022_2555_art_23_4).
citation_vocabulary(eu_dir_2022_2555_art_23_4_a).
citation_vocabulary(eu_dir_2022_2555_art_23_4_b).
citation_vocabulary(eu_dir_2022_2555_art_23_4_c).
citation_vocabulary(eu_dir_2022_2555_art_23_4_d).
citation_vocabulary(eu_dir_2022_2555_art_23_4_e).

implements(Key) :-
    citation(Key, _).

test(every_vocabulary_key_is_recorded) :-
    findall(Key, (citation_vocabulary(Key), citation(Key, _)), Recorded),
    length(Recorded, 9).
test(the_marker_key_is_recorded) :-
    implements(eu_dir_2022_2555_art_23_1).
test(a_canonical_key_implements) :-
    implements(eu_dir_2022_2555_art_23_3_a).

test(the_marker_key_is_not_an_answer_key, fail) :-
    citation_vocabulary(eu_dir_2022_2555_art_23_1).
test(a_shortened_key_is_not_recorded, fail) :-
    implements(art_23_3_a).
