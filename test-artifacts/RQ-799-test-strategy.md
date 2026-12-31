# RQ-799 Test Strategy: Student Intake Profile Registration

- **Source requirement:** RQ-799 (User Story, High, In Progress), product "Sample Empty Product 1" (ID 2), release 1.0.0.0
- **Application analysed:** https://ui.rexjones2.com/practice-form (live DOM, probed 2026-11-18)
- **Note:** the URL in the request, `https://rexjones2.com/automation-practice-form`, returns HTTP 404. The form at `ui.rexjones2.com/practice-form` is the only matching "Student Registration Form" and was used instead.
- **Method:** requirement pulled via Spira MCP, DOM crawled and validation probed via Playwright MCP. A dedicated Playwright Test "Planner" agent was not available in this session, so the planning analysis was done directly. Re-run it through the Planner if you need its native plan format.

## Requirement as written

> As a prospective student, I want to enter my contact information and language preferences on the registration form, so that I can successfully submit my intake profile.

1. **Core Data Capture:** the system must capture First name, Last name, and Email.
2. **Skill Preference Selection:** the user must be able to select their preferred programming language (e.g. 'Java').
3. **Form Submission Execution:** a submit button must execute the operation.

Spira shows 0 coverage, 0 associations, 0 comments, and no owner.

## Observed form (DOM)

| Field | Control | Observed behaviour |
|---|---|---|
| First name (`#first_name`) | text, marked * | "First Name is a required field" on empty submit |
| Last name (`#last_name`) | text, marked * | "Last Name is a required field" on empty submit |
| Gender | 3 radios, marked * | Marked * but not probed: every probe selected Male, so enforcement is unverified (see G4) |
| Mobile (`#mobile`) | text, maxlength 10 | Accepts letters ("abc12"); only length is limited |
| Email (`#email`) | text (not type=email) | Accepts "not-an-email" and submits |
| Date of birth | text plus datepicker | Free text accepted; optional |
| Current Address (`#current_address`) | textarea | Optional |
| Programming language | 5 checkboxes, marked * | Multi-select allowed; empty selection blocks submit silently |
| Country / State / City | cascading selects | State and city are populated from the country; optional |
| Submit | button | Shows a "Thanks for submitting the form" modal with a summary table |

---

## 1. Requirement gaps and missing business logic (for the PO / BA)

| # | Gap | Evidence | Risk |
|---|---|---|---|
| G1 | **Email format validation is undefined.** The requirement says "capture" Email but not that it must be valid. | The app accepted `not-an-email` and showed the success modal. | Bad contact data is stored; the student cannot be reached. |
| G2 | **Email required or optional is undefined.** | No required marker on Email; a submit with no email succeeded. | The user story's purpose (contact information) can be defeated. |
| G3 | **"Select preferred programming language" implies a single choice**, but the UI uses checkboxes that allow several. | Java and Python submitted together and shown as "Java,Python". | Ambiguous data model: one preference or many. |
| G4 | **Mandatory field set differs from the requirement.** It lists First name, Last name, Email, language. The UI marks First name, Last name, Gender, language as mandatory and not Email. | DOM asterisks. | Acceptance criteria cannot be verified as written. |
| G5 | **Fields on the form that are not in the requirement:** Gender, Mobile, Date of birth, Address, Country, State, City. | DOM. | Scope creep or an incomplete requirement. |
| G6 | **No post-submit outcome is defined.** The requirement says the button must "execute the operation" but not what the user sees or what is persisted. | The UI shows a modal only; there is no evidence of persistence. | "Successfully submit" cannot be tested end to end. |
| G7 | **No error-handling behaviour is defined** (messages, placement, focus). | Missing language selection blocks submit with no message. | Users get no feedback; accessibility gap. |
| G8 | **No input constraints** for name (length, allowed characters, whitespace-only). | A whitespace-only last name and `<script>` text in First name were both accepted. | Data quality and security hygiene. |
| G9 | **Mobile format is undefined** (digits only, country code). | Letters accepted; only maxlength 10. | Invalid phone numbers stored. |
| G10 | **Duplicate registration handling is undefined.** | Not specified. | Duplicate student records. |
| G11 | **Non-functional criteria are missing:** accessibility, responsive layout, performance, browser support. | Not specified. | Untestable quality attributes. |
| G12 | **The requirement example ("e.g. 'Java'") implies other options but does not list the allowed set.** | The UI offers Java, Python, JavaScript, TypeScript and C#. | The list could drift from the requirement. |
| G13 | **Traceability:** no linked test cases, no owner, and the Spira task is estimated at 480 min with 0 logged. | Spira. | No coverage evidence. |

## 2. Clarifying questions for the product team

1. Is Email required? What format rules apply (RFC syntax, domain check, maximum length)?
2. Is the language choice single or multiple? If multiple, is there a maximum?
3. Should Gender, Mobile, Date of birth, Address and the location fields be in scope for RQ-799? Are they optional?
4. Should Gender be mandatory, given it is marked * on screen?
5. What message and location should show when a mandatory field is missing? Should focus move to the first invalid field?
6. Why does submit do nothing visible when no language is selected? Is that intended?
7. What are the allowed characters and the maximum length for First name and Last name? Are leading or trailing spaces trimmed?
8. Should Mobile accept digits only? Is a country code needed?
9. What happens after the success modal is closed: is the form cleared, retained or redirected? Is the data stored, and where?
10. Should the same student (matching email) be rejected on a second submission?
11. What is the Date of birth format, and are future dates or minimum ages blocked?
12. If Country is changed after a State or City is chosen, should the dependent selections reset?
13. Which browsers, viewports and accessibility level (for example WCAG 2.1 AA) must be supported?
14. How should the double-click or repeated-submit case behave?

## 3. Prioritised regression coverage

- **P0 (critical path):** Submit succeeds with valid required data; submit is blocked when First name, Last name or language is missing; the confirmation summary shows exactly what was entered.
- **P1 (functional variations):** each language option individually; multiple languages; optional fields filled and empty; the country, state and city cascade; datepicker versus typed date; gender options; field-level required messages.
- **P2 (edge and negative):** invalid email, non-numeric mobile, whitespace-only names, very long input, special characters and script text, double submit, modal close and reopen, keyboard-only use, narrow viewport, rapid country switching.

The scenario-level mapping is in the Gherkin file. Scenarios that document current behaviour that may be a defect are tagged `@gap` with the gap ID, and their expected result is marked as pending PO confirmation.

## 4. Deliverables

- `RQ-799-test-strategy.md` (this file)
- `RQ-799-test-plan.feature` (Gherkin BDD scenarios)
