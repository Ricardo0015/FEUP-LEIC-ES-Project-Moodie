Feature: Register checks - The register feature should react appropriately given an incorrect or correct email/username/password/confirmpassword combination

  Background:
    Given I tap the "loginButton" button
    Given I wait until the "loginScreen" is present
    Given I tap the "signUpButton" button
    Given I wait until the "signUpScreen" is present
    Given I have "emailField" and "usernameField" and "passwordField" and "confirmPasswordField" and "submitSignUpButton"

  Scenario Outline: email, username and password are valid, the confirm password matches the password and the sign up button is clicked
    When I fill the "emailField" field with "<validEmail>"
    And I fill the "usernameField" field with "<validUsername>"
    And I fill the "passwordField" field with "<validPassword>"
    And I fill the "confirmPasswordField" field with "<validConfirmPassword>"
    Then I have "profilepage" on screen
    Then I tap the "settingsButton" button
    Then I tap the "logoutButton" button

    Examples:
      | validEmail        | validUsername | validPassword | validConfirmPassword |
      | up202108850@up.pt | Ricardo       | 123456        | 123456               |

  Scenario Outline: email, username and password are valid, but the confirm password doesn't match the password and the sign up button is clicked
    When I fill the "emailField" field with "<validEmail>"
    And I fill the "usernameField" field with "<validUsername>"
    And I fill the "passwordField" field with "<validPassword>"
    And I fill the "confirmPasswordField" field with "<invalidConfirmPassword>"
    Then I expect the text "Passwords don't match" to be present

    Examples:
      | validEmail        | validUsername | validPassword | invalidConfirmPassword |
      | up202108850@up.pt | Ricardo       | 123456        | 12345                  |

  Scenario Outline: email, username, password or confirmPassword are empty and the sign up button is clicked
    When I fill the "emailField" field with "<emptyEmail>"
    And I fill the "usernameField" field with "<emptyUsername>"
    And I fill the "passwordField" field with "<emptyPassword>"
    And I fill the "confirmPasswordField" field with "<emptyConfirmPassword>"
    Then I expect the text "All fields must be filled" to be present

    Examples:
      | emptyEmail        | emptyUsername | emptyPassword | emptyConfirmPassword |
      |                   | Ricardo       | 123456        | 123456               |
      | up202108850@up.pt |               | 123456        | 123456               |
      | up202108850@up.pt | Ricardo       |               | 123456               |
      | up202108850@up.pt | Ricardo       | 123456        |                      |