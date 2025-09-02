Feature: Air Canada Flight Status Automation
  As a user, I want to check the status of Air Canada flights for specific routes and dates, so that I can stay informed about flight schedules.

  Background:
    Given I am on the Air Canada portal "https://www.aircanada.com/"

  Scenario Outline: Check flight status for a given flight number and date
    When I navigate to the "Flight status" tab
    And I enter flight number "<flight_number>"
    And I select the date "<date>"
    And I click the search button
    Then I should see the flight status for flight "<flight_number>" on "<date>"

    Examples:
      | flight_number | date       |
      | AC 792        | <3 days ago> |
      | AC 792        | <2 days ago> |
      | AC 792        | <1 day ago> |
      | AC 792        | <today>    |
      | AC 792        | <1 day ahead> |
      | AC 792        | <2 days ahead> |
      | AC 792        | <3 days ahead> |

  Scenario: Check flight status for route YYZ - YHZ
    When I navigate to the "Flight status" tab
    And I enter the route from "YYZ" to "YHZ"
    And I select the date "<today>"
    And I click the search button
    Then I should see the flight status for route "YYZ - YHZ" on "<today>"
