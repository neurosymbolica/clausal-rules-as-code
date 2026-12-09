% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_parameters, [parameter_source/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).

parameter_source(notification_period_hours, [label - 'Privacy and Electronic Communications (EC Directive) Regulations 2003 reg 5A(2) (the 72 hours for the notification to the Information Commission; also reg 5A(3A))', ref - 'https://www.legislation.gov.uk/uksi/2003/2426/regulation/5A', verbatim - 'not later than 72 hours after having become aware of it']).
