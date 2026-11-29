Feature: The Family helper of Family Space
  As one of the people of the space
  I want to ask the Family helper things in the chat beside the page
  So that I get help without leaving what I am doing

  The test recipe answers with the Echo test model of Drupal AI.

  Background:
    Given I am a logged in user with the "Parent" user
     When I go to "/"
     Then the avatar chatbot should be ready within 60 seconds

  Scenario: The chat offers what to ask, and a quick reply gets an answer
    Then the conversation starters should be offered
     And the chat should offer "What is on this week?"
    When I press the quick reply "Yes"
    Then the avatar chatbot should answer "Input: Yes" within 30 seconds
