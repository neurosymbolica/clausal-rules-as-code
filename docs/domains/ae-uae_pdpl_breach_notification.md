# UAE Federal Decree by Law No. (45) of 2021 Concerning the Protection of Personal Data (PDPL), Art 9(1), 9(2) and 9(3) read with the Art 1 definition of Data Breach. (a) ...

`ae/uae_pdpl_breach_notification`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 202/202 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

UAE Federal Decree by Law No. (45) of 2021 Concerning the Protection of Personal Data (PDPL), Art 9(1), 9(2) and 9(3) read with the Art 1 definition of Data Breach. (a) pdpl_breach_notifications_due/3: for one actor (a controller or a processor) and one breach, which of the three Art 9 notices it must give (processor to controller, Art 9(3); controller to the Bureau, Art 9(1); controller to the data subject, Art 9(2)), or none_required. (b) pdpl_breach_notice_content/3: whether a notice to the Bureau gives the Art 9(1) items a to f, naming the first item lacking. The unsure judgements (the breach and the two prejudice tests) are handed to the user as needs_legal_review; a missing key is named one at a time. Out of scope (named gaps, never guessed): the period, measures and requirements of the notices (left to the Executive Regulations, Art 28, not known to be issued); the Bureau's verification and penalties (Art 9(4), Art 26); commencement and scope (Arts 2, 3, 31); the controller's and processor's other duties (Arts 7, 8, 10 to 12, 20, 21); the rest of the Decree-Law; the Arabic text; the free-zone regimes (DIFC, ADGM).

## Sources

The statute text is not reproduced here. Read it at UAE Legislation portal (uaelegislation.gov.ae):

| Instrument | Link | Last read |
|---|---|---|
| download | <https://uaelegislation.gov.ae/en/legislations/1972/download> | 2026-11-25 |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/ae/uae_pdpl_breach_notification){ .md-button }

## Provisions deferred, and what follows

??? info "bureau_verification_and_penalties"

    **Why:** Art 9(4) (after the controller's notice the Bureau verifies the reasons for the violation and imposes the administrative penalties of Art 26 where a violation is proven) and Art 26 (the Council of Ministers decides the violations and the administrative penalties) are a NAMED GAP: the Council of Ministers decision is not known (reading (13), Q12). Not formalised here; penalties are left to a later order.

    **Consequence for a user:** No answer of this order says whether the Bureau will verify, whether a violation is proven, or what penalty applies.

??? info "executive_regulations_period"

    **Why:** Art 28 (the Executive Regulations, due within six months of promulgation). Art 9(1) and (2) leave the period, measures and requirements of the controller's notices to the Executive Regulations, which are not known to have been issued: a NAMED GAP, see the Executive Regulations (reading (9), Q4). No period is supplied and no deadline is computed.

    **Consequence for a user:** notices_due never says by when a notice must be given, and complete never says that the measures and requirements of the Executive Regulations are met.

??? info "commencement_not_read"

    **Why:** Art 31 (in force as of 02 January 2022) is quoted; no query reads a date, and every answer is about an awareness on or after that day (reading (2), Q5).

    **Consequence for a user:** A caller asking about a breach of which the actor became aware before 2 January 2022 gets an answer that does not speak to it.

??? info "scope_and_bureau_exemption"

    **Why:** Art 2 (the scope of the Decree-Law and the cases it does not apply to) and Art 3 (the Bureau's power to exempt [quotation omitted] [quotation omitted]) are left to a sibling order on scope and exclusions (drafted on its own branch, not in this tree), not read here (reading (2), Q5).

    **Consequence for a user:** Every answer assumes that the Decree-Law applies to the actor and that no Bureau exemption covers it.

