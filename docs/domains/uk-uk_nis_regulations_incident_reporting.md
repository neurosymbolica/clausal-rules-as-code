# The duty to notify incidents under The Network and Information Systems Regulations 2018 (S.I. 2018/506), as revised and valid from 30 September 2026: for an operator of ...

`uk/uk_nis_regulations_incident_reporting`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 180/180 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The duty to notify incidents under The Network and Information Systems Regulations 2018 (S.I. 2018/506), as revised and valid from 30 September 2026: for an operator of essential services, reg 11(1), (2), (3) lead-in and (3)(b)(i); for a relevant digital service provider, reg 12(3), (4), (6)(a) and (7), read with the definitions in reg 1(2) and reg 1(3)(d) and (e). Decided here: whether an incident meets the class's impact test (incident_significance/3), which notification is due, to whom and within what limit (incident_reporting_steps/2), and whether a notification made a given whole number of hours after awareness (a part of an hour rounded up) was on time (reporting_step_timeliness/4). Not decided: the entity class, the impact judgements, the reg 12(4) information condition and undue delay are the caller's facts and judgements; the content and form of a notification, reg 12(9), the RDSP security duties and the authority-side paragraphs are deferred; designation under reg 8, the competent authority under reg 3(1) and Article 3 of Regulation (EU) 2018/151 are excluded. An unsure judgement that decides goes to a lawyer as needs_legal_review. Not lawyer-reviewed. Not legal advice.

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| uksi-2018-506 | as pinned | 2026-11-25 | `944a73a4a425954b...` |
| uksi-2018-506 | as pinned | 2026-11-25 | `64ce6f515dfedcc5...` |
| uksi-2018-506 | as pinned | 2026-11-25 | `98ee41138386e587...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/uk/uk_nis_regulations_incident_reporting){ .md-button }

## Provisions deferred, and what follows

??? info "other_parts_of_regulation_1"

    **Why:** Reg 1(1) (citation and commencement), the lead-in of reg 1(3) and its points (a) to (c), (f) and (g) (how references are read; the relevant authorities in a Member State; the NIS enforcement authorities; the meaning of security of network and information systems), reg 1(4) (expressions used in Directive 2016/1148 have the meaning given there), reg 1(5) (actions to safeguard essential State functions) and reg 1(6) (territorial application) are not read by any limb.

    **Consequence for a user:** The answers do not apply these rules of interpretation and application; in particular they do not check that the incident falls within the territorial application of reg 1(6), or that an action is one reg 1(5) allows; the caller checks them.

??? info "content_and_form"

    **Why:** What a notification must provide (reg 11(3)(a), reg 12(5), reg 12(6)(b)), the form and manner the competent authority determines (reg 11(3)(b)(ii)) and the limit of reg 11(4) to information within the OES's knowledge are not checked: this order lists the notification, its recipient and its hour limit, and judges timeliness only.

    **Consequence for a user:** The answers do not say whether a notification contains what regs 11(3)(a), 12(5) and 12(6)(b) require, or is in the required form; the caller checks the content itself.

??? info "digital_service_provider_security_duties"

    **Why:** Reg 12(1) and (2) set the RDSP's duty to identify and take appropriate and proportionate measures to manage risks to its network and information systems; that duty is not about reporting and is not formalised. The lead-in of reg 12(1) is quoted because its points (a) to (c) name the digital services that reg 12(3) refers to; only that list is read (reading (4)).

    **Consequence for a user:** The answers do not say whether a RDSP has taken the measures reg 12(1) and (2) require.

??? info "operator_reliant_on_digital_service_provider"

    **Why:** Reg 12(9) (an OES reliant on a RDSP to provide an essential service notifies its designated competent authority, in writing and without undue delay, of any significant impact on the continuity of the service it provides caused by an incident affecting the RDSP) is a third notification with no hour limit; it is not formalised here (reading (17), Q6).

    **Consequence for a user:** An OES that relies on a RDSP checks reg 12(9) itself; no answer shows that notification.

