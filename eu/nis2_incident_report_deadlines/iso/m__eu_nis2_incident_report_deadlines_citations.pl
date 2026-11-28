% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(eu_dir_2022_2555_art_23_4, [label - 'Directive (EU) 2022/2555 Art 23(4), last sentence (trust service providers: notification within 24 hours)', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (unit 32022L2555#parag_023.004)', verbatim - 'a trust service provider shall, with regard to significant incidents that have an impact on the provision of its trust services, notify the CSIRT or, where applicable, the competent authority, without undue delay and in any event within 24 hours of becoming aware of the significant incident']).
citation(eu_dir_2022_2555_art_23_4_a, [label - 'Directive (EU) 2022/2555 Art 23(4)(a) (early warning within 24 hours)', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (unit 32022L2555#point_023.004_a)', verbatim - 'without undue delay and in any event within 24 hours of becoming aware of the significant incident, an early warning']).
citation(eu_dir_2022_2555_art_23_4_b, [label - 'Directive (EU) 2022/2555 Art 23(4)(b) (incident notification within 72 hours)', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (unit 32022L2555#point_023.004_b)', verbatim - 'without undue delay and in any event within 72 hours of becoming aware of the significant incident, an incident notification']).
citation(eu_dir_2022_2555_art_23_4_d, [label - 'Directive (EU) 2022/2555 Art 23(4)(d), lead-in (final report not later than one month after the incident notification)', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (unit 32022L2555#point_023.004_d)', verbatim - 'a final report not later than one month after the submission of the incident notification under point (b)']).
citation(eu_dir_2022_2555_art_23_4_e, [label - 'Directive (EU) 2022/2555 Art 23(4)(e) (ongoing incident: progress report, and final report within one month of handling)', ref - 'https://eur-lex.europa.eu/eli/dir/2022/2555/oj (unit 32022L2555#point_023.004_e)', verbatim - 'provide a progress report at that time and a final report within one month of their handling of the incident']).
citation(eu_reg_1971_1182_art_2_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 2(1) definition of public holidays', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_002.001)', verbatim - 'public holidays means all days designated as such in the Member State or in the Community institution in which action is to be taken']).
citation(eu_reg_1971_1182_art_2_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 2(2) definition of working days', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_002.002)', verbatim - 'working days means all days other than public holidays, Sundays and Saturdays']).
citation(eu_reg_1971_1182_art_3_1, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(1), second subparagraph (the day of the event is not counted)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.001)', verbatim - 'Where a period expressed in days, weeks, months or years is to be calculated from the moment at which an event occurs or an action takes place, the day during which that event occurs or that action takes place shall not be considered as falling within the period in question']).
citation(eu_reg_1971_1182_art_3_2, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2), lead-in (subject to paragraphs 1 and 4)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.002)', verbatim - 'Subject to the provisions of paragraphs 1 and 4']).
citation(eu_reg_1971_1182_art_3_2_c, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(2)(c) (end of a period expressed in months)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#point_003.002_c)', verbatim - 'If, in a period expressed in months or in years, the day on which it should expire does not occur in the last month, the period shall end with the expiry of the last hour of the last day of that month']).
citation(eu_reg_1971_1182_art_3_3, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(3) (periods include public holidays, Sundays and Saturdays)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.003)', verbatim - 'The periods concerned shall include public holidays, Sundays and Saturdays, save where these are expressly excepted or where the periods are expressed in working days']).
citation(eu_reg_1971_1182_art_3_4, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(4), first sentence (last day on a public holiday, Sunday or Saturday)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.004)', verbatim - 'Where the last day of a period expressed otherwise than in hours is a public holiday, Sunday or Saturday, the period shall end with the expiry of the last hour of the following working day']).
citation(eu_reg_1971_1182_art_3_5, [label - 'Regulation (EEC, Euratom) No 1182/71 Art 3(5) (at least two working days)', ref - 'https://eur-lex.europa.eu/eli/reg/1971/1182/oj (unit 31971R1182#parag_003.005)', verbatim - 'Any period of two days or more shall include at least two working days']).

implements(Key) :-
    citation(Key, _).

test(every_canonical_key_is_recorded) :-
    implements(eu_dir_2022_2555_art_23_4),
    implements(eu_dir_2022_2555_art_23_4_a),
    implements(eu_dir_2022_2555_art_23_4_b),
    implements(eu_dir_2022_2555_art_23_4_d),
    implements(eu_dir_2022_2555_art_23_4_e),
    implements(eu_reg_1971_1182_art_2_1),
    implements(eu_reg_1971_1182_art_2_2),
    implements(eu_reg_1971_1182_art_3_1),
    implements(eu_reg_1971_1182_art_3_2),
    implements(eu_reg_1971_1182_art_3_2_c),
    implements(eu_reg_1971_1182_art_3_3),
    implements(eu_reg_1971_1182_art_3_4),
    implements(eu_reg_1971_1182_art_3_5).

test(a_shortened_key_is_not_recorded, fail) :-
    implements(art_23_4_a).
