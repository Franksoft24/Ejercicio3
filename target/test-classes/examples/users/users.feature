Feature: sample karate test script
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url "https://reqres.in"
    * header x-api-key = "reqres-free-v1"

  Scenario: get all users and then get the first user by id
    Given path '/api/users?page=2'
    When method get
    Then status 200

  Scenario: create a user and then get it by id
    * def newUser =
      """
      {
        "name": "Testson",
        "job": "QA"
      }
      """

    Given path "/api/users/2"
    And request newUser
    When method post
    Then status 201