Feature: Mood ratings checks - The rating feature should originate a comment with the top 3 highest moods visible

  Background:
    Given I tap the "loginButton" button
    Given I wait until the "loginScreen" is present
    Given I have "emailField" and "passwordField" and "submitLoginButton"
    Given I fill the "emailField" field with "ritalopes443@gmail.com"
    Given I fill the "passwordField" field with "123456"
    Given I tap the "submitLoginButton" button
    Given I wait until the "Homepage" is present
    Given I fill the "searchBar" field with "movie"
    Given I tap the "searchButton" button
    Given I wait until the "resultsScreen" is present
    Given I swipe down by 700 pixels on the "resultsList"
    Given I tap the widget that contains the text "The Last: Naruto the Movie"
    Given I wait until the "movieScreen" is present
    Given I tap the "addCommentButton" button
    Given I have "writeCommentPage" on screen
    Given I have "moodSlider" on screen

  Scenario Outline: Testing if a slider interacts when the user swipes on it
    When I fill the "commentBox" field with "<validComment>"
    When I swipe right by 200 pixels on the "moodSlider"
    And I tap the "createCommentButton" button
    Then I have "movieScreen" on screen
    Then I expect the text "<validComment>" to be present
    Then I tap the widget that contains the text "<validComment>"
    Then I tap the widget that contains the text "Delete"
    Then I tap the widget that contains the text "Yes"
    Then I have "movieScreen" on screen
    Then I tap the "loginButton" button
    Then I wait until the "profileScreen" is present
    Then I tap the "settingsButton" button
    Then I tap the "logoutButton" button

    Examples:
      | validComment | validMood |
      | test         | Sad       |
