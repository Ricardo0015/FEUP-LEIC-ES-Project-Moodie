#Feature: Login checks - The login feature should react appropriately given an incorrect or correct email/password combination
#
#  Background:
#    Given I tap the "loginButton" button
#    Given I wait until the "loginScreen" is present
#    Given I have "emailField" and "passwordField" and "submitLoginButton"
#
#  Scenario Outline: Email and password are valid and match up to an account, and login button is clicked
#    When I fill the "emailField" field with "<validEmail>"
#    And I fill the "passwordField" field with "<validPassword>"
#    And I tap the "submitLoginButton" button
#    Then I have "Homepage" on screen
#    Then I tap the "loginButton" button
#    Then I wait until the "profileScreen" is present
#    Then I tap the "settingsButton" button
#    Then I tap the "logoutButton" button
#
#    Examples:
#      | validEmail             | validPassword |
#      | myemail@gmail.com      | mypassword    |
#      | ritalopes443@gmail.com | 123456        |
#
#  Scenario Outline: Email and password are valid but don't match up to an account, and login button is clicked
#    When I fill the "emailField" field with "<validEmail>"
#    And I fill the "passwordField" field with "<validPassword>"
#    And I tap the "submitLoginButton" button
#    Then I expect the text "No user was found for the specified email" to be present
#    Examples:
#      | validEmail        | validPassword |
#      | noemail@gmail.com | mypassword    |
#      | rita@gmail.com    | nopassword    |
#
#  Scenario Outline: Email or password are empty, and login button is clicked
#    When I fill the "emailField" field with "<emptyEmail>"
#    And I fill the "passwordField" field with "<emptyPassword>"
#    And I tap the "submitLoginButton" button
#    Then I expect the text "All the fields must be filled" to be present
#    Examples:
#      | emptyEmail        | emptyPassword |
#      | noemail@gmail.com |               |
#      |                   | 123456        |
#      |                   |               |
#
#  Scenario Outline: Email is invalid, and login button is clicked
#    When I fill the "emailField" field with "<invalidEmail>"
#    And I fill the "passwordField" field with "<password>"
#    And I tap the "submitLoginButton" button
#    Then I expect the text "Enter a valid email address" to be present
#    Examples:
#      | invalidEmail     | password     |
#      | noemailgmail.com | lalalala     |
#      | 1\13tyf4gt       | 1234         |
#      | Iamanemail       | Iamapassword |
