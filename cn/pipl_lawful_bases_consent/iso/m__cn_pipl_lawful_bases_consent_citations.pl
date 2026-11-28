% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_citations, [citation/2, implements/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

citation(cn_pipl_art_13_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) lead-in: processing only in one of the listed cases', ref - 'cn-pipl-2021#art_13_p1']).
citation(cn_pipl_art_13_p1_i1, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (1): consent of the individual obtained', ref - 'cn-pipl-2021#art_13_p1_i1']).
citation(cn_pipl_art_13_p1_i2, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (2): necessary for a contract or for human resources management', ref - 'cn-pipl-2021#art_13_p1_i2']).
citation(cn_pipl_art_13_p1_i3, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (3): necessary for statutory duties or obligations', ref - 'cn-pipl-2021#art_13_p1_i3']).
citation(cn_pipl_art_13_p1_i4, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (4): necessary for a sudden public health event or emergency protection', ref - 'cn-pipl-2021#art_13_p1_i4']).
citation(cn_pipl_art_13_p1_i5, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (5): news reporting and supervision by public opinion within a reasonable scope', ref - 'cn-pipl-2021#art_13_p1_i5']).
citation(cn_pipl_art_13_p1_i6, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (6): disclosed information processed within a reasonable scope', ref - 'cn-pipl-2021#art_13_p1_i6']).
citation(cn_pipl_art_13_p1_i7, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(1) item (7): other cases prescribed by laws or administrative regulations', ref - 'cn-pipl-2021#art_13_p1_i7']).
citation(cn_pipl_art_13_p2, [label - 'Personal Information Protection Law of the PRC (2021) Art 13(2): consent not needed in the cases of items (2) to (7)', ref - 'cn-pipl-2021#art_13_p2']).
citation(cn_pipl_art_14_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 14(1): consent with full knowledge, voluntary and explicit', ref - 'cn-pipl-2021#art_14_p1']).
citation(cn_pipl_art_14_p2, [label - 'Personal Information Protection Law of the PRC (2021) Art 14(2): consent obtained again after a change of purpose, method or categories', ref - 'cn-pipl-2021#art_14_p2']).
citation(cn_pipl_art_15_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 15(1): right to withdraw consent and a convenient way to withdraw', ref - 'cn-pipl-2021#art_15_p1']).
citation(cn_pipl_art_16_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 16: no refusal of products or services over consent unless necessary', ref - 'cn-pipl-2021#art_16_p1']).
citation(cn_pipl_art_17_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(1) lead-in: notice before processing, prominent, clear, truthful, accurate and complete', ref - 'cn-pipl-2021#art_17_p1']).
citation(cn_pipl_art_17_p1_i1, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(1) item (1): name and contact details of the handler', ref - 'cn-pipl-2021#art_17_p1_i1']).
citation(cn_pipl_art_17_p1_i2, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(1) item (2): purpose, method, categories and retention period', ref - 'cn-pipl-2021#art_17_p1_i2']).
citation(cn_pipl_art_17_p1_i3, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(1) item (3): ways and procedures for exercising rights', ref - 'cn-pipl-2021#art_17_p1_i3']).
citation(cn_pipl_art_17_p1_i4, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(1) item (4): other matters laws or administrative regulations require', ref - 'cn-pipl-2021#art_17_p1_i4']).
citation(cn_pipl_art_17_p2, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(2): the changed part of a notified matter is notified', ref - 'cn-pipl-2021#art_17_p2']).
citation(cn_pipl_art_17_p3, [label - 'Personal Information Protection Law of the PRC (2021) Art 17(3): processing rules public and easy to consult and keep', ref - 'cn-pipl-2021#art_17_p3']).
citation(cn_pipl_art_18_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 18(1): no notice where confidentiality or no notice is prescribed by law', ref - 'cn-pipl-2021#art_18_p1']).
citation(cn_pipl_art_18_p2, [label - 'Personal Information Protection Law of the PRC (2021) Art 18(2): notice promptly after an emergency is removed', ref - 'cn-pipl-2021#art_18_p2']).
citation(cn_pipl_art_28_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 28(1) definition of sensitive personal information (including minors under fourteen)', ref - 'cn-pipl-2021#art_28_p1']).
citation(cn_pipl_art_28_p2, [label - 'Personal Information Protection Law of the PRC (2021) Art 28(2): specific purpose, sufficient necessity and strict protection measures', ref - 'cn-pipl-2021#art_28_p2']).
citation(cn_pipl_art_29_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 29: separate consent, and written consent where prescribed, for sensitive information', ref - 'cn-pipl-2021#art_29_p1']).
citation(cn_pipl_art_30_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 30: added notice of necessity and impact for sensitive information', ref - 'cn-pipl-2021#art_30_p1']).
citation(cn_pipl_art_31_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 31(1): consent of a parent or other guardian for minors under fourteen', ref - 'cn-pipl-2021#art_31_p1']).
citation(cn_pipl_art_31_p2, [label - 'Personal Information Protection Law of the PRC (2021) Art 31(2): dedicated processing rules for minors under fourteen', ref - 'cn-pipl-2021#art_31_p2']).
citation(cn_pipl_art_74_p1, [label - 'Personal Information Protection Law of the PRC (2021) Art 74: entry into force on 1 November 2021', ref - 'cn-pipl-2021#art_74_p1']).

implements(Key) :-
    citation(Key, _).

test(a_recorded_key_is_implemented) :-
    implements(cn_pipl_art_29_p1).
test(the_gate_key_is_recorded) :-
    implements(cn_pipl_art_74_p1).
test(each_record_has_label_and_reference) :-
    RecordKey = cn_pipl_art_31_p2,
    citation(RecordKey, Record),
    Record = [label - Label, ref - Reference],
    atom(Label),
    atom(Reference).

test(an_unrecorded_key_is_not_implemented, fail) :-
    implements(cn_pipl_art_29).
test(the_placeholder_key_is_gone, fail) :-
    citation(cn_todo_primary_source, _).
