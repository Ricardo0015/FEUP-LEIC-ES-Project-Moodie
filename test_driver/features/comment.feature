#Feature: Comment checks - The commenting feature should react appropriately given inputs for a comment
#
#  Background:
#    Given I tap the "loginButton" button
#    Given I wait until the "loginScreen" is present
#    Given I have "emailField" and "passwordField" and "submitLoginButton"
#    Given I fill the "emailField" field with "ricardo.pena.leite@gmail.com"
#    Given I fill the "passwordField" field with "123456"
#    Given I tap the "submitLoginButton" button
#    Given I wait until the "Homepage" is present
#    Given I fill the "searchBar" field with "Girl"
#    Given I tap the "searchButton" button
#    Given I wait until the "resultsScreen" is present
#    Given I tap the widget that contains the text "The Communion Girl"
#    Given I wait until the "movieScreen" is present
#
#  Scenario Outline: Filling the text of the comment and pressing the submit button should create a comment and display it in the movie screen
#    When I tap the "createComment" button
#    And I fill the "commentBox" field with "<validComment>"
#    And I tap the "createCommentButton" button
#    Then I have "movieScreen" on screen
#    Then I expect the text "<validComment>" to be present
#    Then I tap the "loginButton" button
#    Then I wait until the "profileScreen" is present
#    Then I tap the "settingsButton" button
#    Then I tap the "logoutButton" button
#    Examples:
#      | validComment |
#      | Good movie   |
#
#  Scenario Outline: Editing the text of the comment and pressing the submit button should change the text of the comment and display it in the movie screen
#    When I tap the widget that contains the text "Good movie"
#    And I tap the widget that contains the text "Edit"
#    And I fill the "editCommentBox" field with "<validAddition>"
#    And I tap the "editCommentButton" button
#    Then I have "movieScreen" on screen
#    Then I expect the text "<validAddition>" to be present
#    Then I tap the "loginButton" button
#    Then I wait until the "profileScreen" is present
#    Then I tap the "settingsButton" button
#    Then I tap the "logoutButton" button
#    Examples:
#      | validAddition      |
#      | I enjoyed it a lot |
#
#  Scenario Outline: Deleting a comment but then cancelling should maintain the comment in the movie page
#    When I tap the widget that contains the text "I enjoyed it a lot"
#    And I tap the widget that contains the text "Delete"
#    And I tap the widget that contains the text "No"
#    And I tap the "returnButton" button
#    Then I have "movieScreen" on screen
#    Then I expect the text "<validMaintain>" to be present
#    Then I tap the "loginButton" button
#    Then I wait until the "profileScreen" is present
#    Then I tap the "settingsButton" button
#    Then I tap the "logoutButton" button
#    Examples:
#      | validMaintain      |
#      | I enjoyed it a lot |
#
#  Scenario Outline: Deleting a comment should remove it from being displayed in the movie page
#    When I tap the widget that contains the text "I enjoyed it a lot"
#    And I tap the widget that contains the text "Delete"
#    And I tap the widget that contains the text "Yes"
#    Then I have "movieScreen" on screen
#    Then I expect the text "<validDeletion>" to be absent
#    Then I tap the "loginButton" button
#    Then I wait until the "profileScreen" is present
#    Then I tap the "settingsButton" button
#    Then I tap the "logoutButton" button
#    Examples:
#      | validDeletion      |
#      | I enjoyed it a lot |
