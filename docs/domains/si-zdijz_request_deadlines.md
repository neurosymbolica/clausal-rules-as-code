# The dates of a request for ACCESS to public information under the Slovenian ZDIJZ (NPB 14) with the parts of ZUP (NPB 14 Arts 100, 101, 222(5), 235) and ZUP-I (Arts 64, ...

`si/zdijz_request_deadlines`

!!! warning "Disclaimer"
    These rules are drafted readings derived from the cited statutes. They were generated and tested by automated processes. They are not legal advice and have not been validated by a lawyer. Where a domain lists open questions or alternative readings, they are listed in that domain. The statute text prevails: the code is subsidiary to the statutes.

| Tests passed | Provision tracking | Citations | Parameters | Provenance |
|---|---|---|---|---|
| 233/233 | none (no provision-tracking ledger) | pass | pass | pass |

## Scope

The dates of a request for ACCESS to public information under the Slovenian ZDIJZ (NPB 14) with the parts of ZUP (NPB 14 Arts 100, 101, 222(5), 235) and ZUP-I (Arts 64, 80(2), 87) that ZDIJZ relies on, for an authority of ZDIJZ Art 1(1) and a company under the dominant influence of public-law persons of Art 1.a(1). Eight queries: the end of the 20-working-day response period (Art 23 / Art 26.a(3)), the last day for the extension resolution (Art 24(2)), the latest end of an extended period (Art 24(1)), a check of a recorded extension, the day a request counts as refused (Art 22(8) / Art 26.a(3)-(4)), the appeal window of one record (Art 26.a(2), Art 27, ZUP Arts 222(5) and 235 with the ZUP-I transition), the shortest lawful period to supplement (Art 18(1)) and a working-day count for the desk. A mixed body of Art 1.a(8) is not_in_scope. Out of scope (deferred set): re-use, museums, libraries and archives, the Art 24(4) overriding-public-interest route, the Art 20 transfer, the Art 25(4) request, costs, and whether a body is bound at all. The end of an appeal against silence and an extension that is not within the limits go to a lawyer (needs_legal_review). No answer says that ...

## Pinned sources

| Document | Version | Fetched | SHA-256 (extract) |
|---|---|---|---|
| si-zdijz-npb14 | as pinned | 2026-12-01 | `f117dae1698bbe3f...` |
| si-zup-i | as pinned | 2026-12-01 | `862f2b643c28b247...` |
| si-zup-npb14 | as pinned | 2026-12-01 | `063739e166e9987f...` |

[Source on GitHub](https://github.com/neurosymbolica/clausal-rules-as-code/blob/main/si/zdijz_request_deadlines){ .md-button }

## Provisions deferred, and what follows

??? info "who_is_bound_details"

    **Why:** ZDIJZ Art 1(2) names the EU directives the act transposes and Art 1(3) is printed as deleted ('(črtan)'); Art 1.a(2) to (4) set when a company is under the dominant influence of public-law persons (majority share, control or appointment of more than half of a board, founders of another private-law person, banks under state stability measures, and five years after the influence ends); Art 1.a(5) limits a company's duty to the information of Art 4.a that arose while it was under that influence; Art 1.a(6) states a purpose. The order takes the class of the body from the caller's key authority_class (reading (1)) and does not test these criteria.

    **Consequence for a user:** The caller states the class; a wrong class gives the periods of the other class. The order never says whether a body is bound at all.

??? info "information_of_a_company"

    **Why:** ZDIJZ Art 4.a says which information of a company under dominant influence is public information (contracts on assets and spending, and data on its managers and their pay; and, with an overriding public interest, information arising from those contracts). The order computes dates only; it does not check what information was asked (reading (1)).

    **Consequence for a user:** A request a company need not answer under Art 4.a still gets the dates of this order.

??? info "dismissal_after_no_supplement"

    **Why:** ZDIJZ Art 18(2) obliges the official to help the applicant supplement the request; Art 18(3) and Art 19 say that a request not supplemented in time, or still not meeting Art 17, is dismissed by a resolution (sklep). The order computes no date for a dismissal; a request asked to be supplemented and never supplemented has no supplemented_date, and the date queries name that key (reading (7)).

    **Consequence for a user:** No answer says that a request was dismissed or when.

??? info "form_of_the_answer"

    **Why:** ZDIJZ Art 22(1) (access granted by an official note, no decision), Art 22(3) and (4) (re-use decisions; information already online for re-use), Art 22(5) (a refusal decision gives reasons and instructions on the remedy), Art 22(6) and (7) (intellectual property holders; museums, libraries and archives). The order reads the neutral key answer and does not check the form or content of an answer (reading (11)); re-use is outside its scope (reading (1)).

    **Consequence for a user:** A defective decision or note still counts by its answer_date.

??? info "extension_rest"

    **Why:** ZDIJZ Art 24(3) says there is no appeal against the extension resolution; Art 24(4) sets 15-working-day periods for a decision under Art 21(2) (overriding public interest decided by the government, the Supreme Court, a local council or the body itself); Art 24(5) allows up to 90 working days in a re-use decision of museums and libraries. Art 24(4) and (5) are outside the scope chosen by the owner; Art 24(3) sets no date.

    **Consequence for a user:** A request decided under Art 21(2), or a re-use request of a museum or library, gets the ordinary dates of this order, which may be wrong for it.

??? info "appeal_rest"

    **Why:** ZDIJZ Art 27(2) (appeal also after Art 25(4) or where the information is not given in the form asked), Art 27(3) (the Information Commissioner decides the appeal), Art 27(5) and (6) (the Commissioner's powers in an appeal against a company's silence) and Art 27(7) (no appeal on archives re-use). None sets a period this order computes; Art 25(4) is outside the first version of the desk (owner's brief).

    **Consequence for a user:** No answer gives a date for an appeal under Art 27(2).

??? info "transfer_decision_maker_and_wrong_information"

    **Why:** ZDIJZ Art 20 (transfer of a request to the competent body within 3 working days), Art 21 (who conducts the procedure and decides; the Art 21(2) overriding public interest route), Art 25 (how access is given; the request for the right information within 3 working days in Art 25(4)), Art 26 (the authority's further duties) and the article printed with the label 'a26.a' (unit id arta26a: only the applicant is a party where data are public by law; each party bears its costs). The owner's brief does not ask for these dates (no transfer or wrong-information query in this order).

    **Consequence for a user:** No answer gives the Art 20 or Art 25(4) date.

??? info "rest_of_zdijz"

    **Why:** The other units of the pinned ZDIJZ NPB 14 (the chapter and section headings; Arts 2 to 17 other than 15(2): purpose, definitions, catalogues, exceptions, partial access, the request and its form; Arts 27.a to 46: the Commissioner, costs and charges, re-use, supervision, penalties and the transitional and final provisions, including the articles printed as repealed). They set no date that this order computes; re-use is outside the scope chosen by the owner.

    **Consequence for a user:** The order answers dates only; nothing in these units changes a date it gives.

??? info "zup_rest"

    **Why:** ZUP Art 100(1) (periods run in days, months and years) and 100(3) (an end may be a calendar day); Art 222(1) to (4) (the general two-month and one-month periods for a decision, their extension and their stop); Art 235(3) (appeal against a decision under Art 211) and 235(4) (an appeal of a person who took no part in the procedure). ZDIJZ sets its own periods for the authority (Art 23, 24, 26.a(3)), so Art 222(1) to (4) are not read; Art 100(1) and (3) add nothing to the count of reading (4).

    **Consequence for a user:** No answer applies the two-month ZUP period to an access request.

??? info "zup_i_transition_rest"

    **Why:** ZUP-I Art 80(1) (procedures begun before ZUP-I end under the amended act) and Art 80(3) (an instruction on when service counts as done, given before ZUP-I, keeps its effect). The order reads only Art 80(2) for the appeal period (reading (14)).

    **Consequence for a user:** Whether a request made before 7 February 2026 follows the amended ZUP in other respects is not answered.

??? info "zup_i_art_64_rest"

    **Why:** ZUP-I Art 64, second and third paragraphs: the fourth paragraph of ZUP Art 235 is deleted and the former fifth paragraph becomes the fourth. The consolidated ZUP NPB 14 carries the result; the order reads Art 235(1) and (2) there.

    **Consequence for a user:** None.

??? info "zup_i_other_amendments"

    **Why:** The other units of ZUP-I: Arts 1 to 79 other than Art 64 amend other articles of ZUP (their result is in the consolidated NPB 14 where pinned) or set other transitional rules; Arts 81 to 86 set service rules for particular acts, the minister's regulations and secure electronic mailboxes; the heading 'PREHODNE IN KONČNA DOLOČBA'. The pinned file's notes print a temporary suspension by the Constitutional Court for Arts 81, 82, 83 and 85 (reading (14)). None of these sets a period this order computes.

    **Consequence for a user:** Changes of the service rules may change on which day a decision counts as served; the caller states that day (answer_date).

