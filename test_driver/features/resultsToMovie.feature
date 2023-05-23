#Feature: When making a search and being presented with a list of results, clicking one of them will redirect to the corresponding movie's page
#
#  Background:
#    Given I fill the "searchBar" field with "movie"
#    Given I tap the "searchButton" button
#    Given I wait until the "resultsScreen" is present
#    Given I swipe down by 700 pixels on the "resultsList"
#
#  Scenario Outline: Clicking a movie from the results list should lead to its movie page
#    When I tap the widget that contains the text "<validMovie>"
#    And I wait until the "movieScreen" is present
#    Then I have "movieScreen" on screen
#    Then I expect the text "<validMovie>" to be present
#    Examples:
#      | validMovie               |
#      | The Last: Naruto the Movie |
#      | Boruto: Naruto the Movie |