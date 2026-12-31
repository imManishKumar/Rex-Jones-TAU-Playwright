# Source: Spira RQ-799 "Student Intake Profile Registration" (Sample Empty Product 1)
# Application: https://ui.rexjones2.com/practice-form
# Tags: @P0 critical path | @P1 functional variation | @P2 edge / negative | @gap needs Product Owner decision (see test strategy G-numbers)

@RQ-799
Feature: Student intake profile registration
  As a prospective student
  I want to enter my contact information and language preferences on the registration form
  So that I can successfully submit my intake profile

  Background:
    Given the student is on the Student Registration Form

  # ---------------- P0: critical paths ----------------

  # Scenario-001
  @P0
  Scenario: Submit with all required data succeeds
    When the student enters "Aarav" as First name
    And the student enters "Sharma" as Last name
    And the student selects the "Male" gender
    And the student enters "aarav.sharma@example.com" as Email
    And the student selects the "Java" programming language
    And the student clicks Submit
    Then a "Thanks for submitting the form" confirmation is displayed

  # Scenario-002
  @P0
  Scenario: Confirmation summary reflects the entered data
    Given the student has completed the form with valid data and "TypeScript" selected
    When the student clicks Submit
    Then the confirmation lists the student name, email, gender and "TypeScript" exactly as entered

  # Scenario-003
  @P0
  Scenario: Submit is blocked when First name is missing
    Given the student leaves First name empty and completes all other required fields
    When the student clicks Submit
    Then "First Name is a required field" is displayed
    And no confirmation is displayed

  # Scenario-004
  @P0
  Scenario: Submit is blocked when Last name is missing
    Given the student leaves Last name empty and completes all other required fields
    When the student clicks Submit
    Then "Last Name is a required field" is displayed
    And no confirmation is displayed

  # Scenario-005
  @P0
  Scenario: Submit is blocked when no programming language is selected
    Given the student completes all required fields but selects no programming language
    When the student clicks Submit
    Then no confirmation is displayed
    And a message tells the student to select a programming language

  # Scenario-006
  @P0
  Scenario: Submitting an empty form shows all required-field messages
    When the student clicks Submit without entering anything
    Then required-field messages are displayed for every mandatory field
    And no confirmation is displayed

  # ---------------- P1: functional variations ----------------

  # Scenario-007
  @P1
  Scenario Outline: Each programming language can be selected and submitted
    Given the student has completed all required fields
    When the student selects the "<language>" programming language
    And the student clicks Submit
    Then the confirmation shows "<language>" as the Programming Language

    Examples:
      | language   |
      | Java       |
      | Python     |
      | JavaScript |
      | TypeScript |
      | C#         |

  # Scenario-008
  @P1 @gap
  Scenario: Multiple programming languages can be selected
    Given the student has completed all required fields
    When the student selects "Java" and "Python"
    And the student clicks Submit
    Then the confirmation shows "Java,Python" as the Programming Language
    # PENDING PO decision G3: is a single choice intended?

  # Scenario-009
  @P1
  Scenario Outline: Each gender option can be selected
    Given the student has completed all required fields
    When the student selects the "<gender>" gender
    And the student clicks Submit
    Then the confirmation shows "<gender>" as the Gender

    Examples:
      | gender |
      | Male   |
      | Female |
      | Other  |

  # Scenario-010
  @P1
  Scenario: Optional fields are filled and shown in the confirmation
    Given the student has completed all required fields
    When the student enters a valid mobile number, date of birth and current address
    And the student selects a country, state and city
    And the student clicks Submit
    Then the confirmation shows the mobile, date of birth, address, country, state and city

  # Scenario-011
  @P1
  Scenario: Optional fields can be left empty
    Given the student has completed only the required fields
    When the student clicks Submit
    Then the confirmation is displayed
    And the optional fields are shown as empty

  # Scenario-012
  @P1
  Scenario: State list depends on the selected country
    When the student selects "India" as Country
    Then the State / Province list contains Indian states
    And the City / County list stays empty until a state is chosen

  # Scenario-013
  @P1
  Scenario: City list depends on the selected state
    Given the student has selected "India" as Country
    When the student selects "Karnataka" as State / Province
    Then the City / County list contains "Bengaluru"

  # Scenario-014
  @P1
  Scenario: Date of birth can be chosen from the datepicker
    When the student opens the Date of birth datepicker and selects 15 January 2000
    Then the Date of birth field shows "15 Jan 2000"
    And the confirmation after submit shows "15 January, 2000"

  # Scenario-015
  @P1
  Scenario: Closing the confirmation returns the student to the form
    Given the student has submitted a valid form
    When the student closes the confirmation
    Then the registration form is displayed again

  # Scenario-016
  @P1 @gap
  Scenario: Email is not required to submit
    Given the student completes all required fields and leaves Email empty
    When the student clicks Submit
    Then the confirmation is displayed with an empty Student Email
    # PENDING PO decision G2: should Email be mandatory?

  # ---------------- P2: edge cases and negative paths ----------------

  # Scenario-017
  @P2 @gap
  Scenario: Invalid email format is accepted today
    Given the student completes all required fields
    When the student enters "not-an-email" as Email
    And the student clicks Submit
    Then the confirmation is displayed
    # EXPECTED per intended behaviour (G1): an "invalid email" message and no confirmation

  # Scenario-018
  @P2 @gap
  Scenario: Non-numeric mobile number is accepted today
    Given the student completes all required fields
    When the student enters "abc12" as Mobile
    And the student clicks Submit
    Then the confirmation is displayed
    # EXPECTED per intended behaviour (G9): digits-only validation

  # Scenario-019
  @P2
  Scenario: Mobile input is limited to 10 characters
    When the student types "12345678901" into Mobile
    Then the Mobile field contains "1234567890"

  # Scenario-020
  @P2 @gap
  Scenario: Whitespace-only Last name is accepted today
    Given the student completes all required fields
    When the student enters spaces only as Last name
    And the student clicks Submit
    Then the confirmation is displayed
    # EXPECTED per intended behaviour (G8): the required-field message

  # Scenario-021
  @P2
  Scenario: Script text in a name field is displayed as plain text
    Given the student completes all required fields
    When the student enters "<script>alert(1)</script>" as First name
    And the student clicks Submit
    Then the confirmation shows the text literally
    And no script is executed

  # Scenario-022
  @P2
  Scenario: Very long names are handled without breaking the layout
    Given the student completes all required fields
    When the student enters a 500-character First name
    And the student clicks Submit
    Then the application neither crashes nor truncates the data silently

  # Scenario-023
  @P2
  Scenario: Special and non-Latin characters in names
    Given the student completes all required fields
    When the student enters "José" as First name and "Müller-Łukasz" as Last name
    And the student clicks Submit
    Then the confirmation shows both names exactly as entered

  # Scenario-024
  @P2
  Scenario: Double-clicking Submit does not create duplicate confirmations
    Given the student has completed all required fields
    When the student double-clicks Submit
    Then only one confirmation is displayed

  # Scenario-025
  @P2
  Scenario: Changing Country resets State and City
    Given the student has selected "India", "Karnataka" and "Bengaluru"
    When the student changes Country to "USA"
    Then State / Province and City / County are reset to their placeholders

  # Scenario-026
  @P2
  Scenario: Form can be completed using the keyboard only
    When the student completes and submits the form using only Tab, Space and Enter
    Then the confirmation is displayed

  # Scenario-027
  @P2
  Scenario: Form is usable on a narrow mobile viewport
    Given the viewport is 375 pixels wide
    When the student completes and submits the form
    Then no field is clipped and the confirmation is displayed

  # Scenario-028
  @P2
  Scenario: Date of birth in the future
    Given the student completes all required fields
    When the student enters a future Date of birth
    And the student clicks Submit
    Then the outcome matches the Product Owner's decision (see clarifying question 11)

  # Scenario-029
  @P2
  Scenario: Required-field messages clear once the field is corrected
    Given the student has triggered the First name required message
    When the student enters a valid First name
    Then the First name message is no longer displayed
