#Feature: Register checks - The register feature should react appropriately given an incorrect or correct email/username/password/confirmPassword combination
#
#  Background:
#    Given I tap the "loginButton" button
#    Given I wait until the "loginScreen" is present
#    Given I tap the "signUpButton" button
#    Given I wait until the "signUpScreen" is present
#    Given I have "signupEmailField" and "signupUsernameField" and "signupPasswordField"
#
#  Scenario Outline: email, username and password are valid, the confirm password matches the password and the sign up button is clicked
#    When I fill the "signupEmailField" field with "<validEmail>"
#    And I fill the "signupUsernameField" field with "<validUsername>"
#    And I fill the "signupPasswordField" field with "<validPassword>"
#    And I fill the "confirmPasswordField" field with "<validConfirmPassword>"
#    And I tap the "submitSignUpButton" button
#    Then I have "profileScreen" on screen
#    Then I tap the "settingsButton" button
#    Then I tap the "logoutButton" button
#
#    Examples:
#      | validEmail      | validUsername | validPassword | validConfirmPassword |
#      | abcde@gmail.com | Ricardo       | 123456        | 123456               |
#
#  Scenario Outline: email, username and password are valid, but the confirm password doesn't match the password and the sign up button is clicked
#    When I fill the "signupEmailField" field with "<validEmail>"
#    And I fill the "signupUsernameField" field with "<validUsername>"
#    And I fill the "signupPasswordField" field with "<validPassword>"
#    And I fill the "confirmPasswordField" field with "<invalidConfirmPassword>"
#    And I tap the "submitSignUpButton" button
#    Then I expect the text "Passwords don't match" to be present
#
#    Examples:
#      | validEmail        | validUsername | validPassword | invalidConfirmPassword |
#      | up202108850@up.pt | Ricardo       | 123456        | 12345                  |
#
#  Scenario Outline: email, username, password or confirmPassword are empty and the sign up button is clicked
#    When I fill the "signupEmailField" field with "<emptyEmail>"
#    And I fill the "signupUsernameField" field with "<emptyUsername>"
#    And I fill the "signupPasswordField" field with "<emptyPassword>"
#    And I fill the "confirmPasswordField" field with "<emptyConfirmPassword>"
#    And I tap the "submitSignUpButton" button
#    Then I expect the text "All the fields must be filled" to be present
#
#    Examples:
#      | emptyEmail        | emptyUsername | emptyPassword | emptyConfirmPassword |
#      |                   | Ricardo       | 123456        | 123456               |
#      | up202108850@up.pt |               | 123456        | 123456               |
#      | up202108850@up.pt | Ricardo       |               | 123456               |
#      | up202108850@up.pt | Ricardo       | 123456        |                      |
#
#  Scenario Outline: email belongs to an already existing user and submit button is clicked
#    When I fill the "signupEmailField" field with "<existingEmail>"
#    And I fill the "signupUsernameField" field with "<username>"
#    And I fill the "signupPasswordField" field with "<password>"
#    And I fill the "confirmPasswordField" field with "<confirmPassword>"
#    And I tap the "submitSignUpButton" button
#    Then I expect the text "An account with that email already exists" to be present
#
#    Examples:
#      | existingEmail          | username | password | confirmPassword |
#      | up202108850@up.pt      | Ricardo1 | 123456   | 123456          |
#      | ritalopes443@gmail.com | rita     | 123456   | 123456          |
#
#
#  Scenario Outline: email format is invalid and submit button is clicked
#    When I fill the "signupEmailField" field with "<invalidEmail>"
#    And I fill the "signupUsernameField" field with "<username>"
#    And I fill the "signupPasswordField" field with "<password>"
#    And I fill the "confirmPasswordField" field with "<confirmPassword>"
#    And I tap the "submitSignUpButton" button
#    And I tap the "submitLoginButton" button
#    Then I expect the text "Enter a valid email address" to be present
#    Examples:
#      | invalidEmail     | username | password     | confirmPassword |
#      | noemailgmail.com | username | lalalala     | lalalala        |
#      | 1\13tyf4gt       | 123456   | 1234         | 1234            |
#      | Iamanemail       | test     | Iamapassword | Iamapassword    |
#
#  Scenario Outline: password isn't more than six characters long and the sign up button is clicked
#    When I fill the "signupEmailField" field with "<validEmail>"
#    And I fill the "signupUsernameField" field with "<validUsername>"
#    And I fill the "signupPasswordField" field with "<invalidPassword>"
#    And I fill the "confirmPasswordField" field with "<invalidConfirmPassword>"
#    And I tap the "submitSignUpButton" button
#    Then I expect the text "Enter a password at least 6 characters long" to be present
#
#    Examples:
#      | validEmail      | validUsername | invalidPassword | invalidConfirmPassword |
#      | upajgirg@up.pt  | Ricardo       | 12345           | 12345                  |
#      | 12345@gmail.com | rita443       | Ab1_4           | Ab1_4                  |