Feature:

  Background: Pets store background
    * url pagePath
    * header api_key = apiKey

  Scenario: Full Scenario post, get, put, delete
    * def newPet =
    """
      {
        "id": 0,
        "category": {
          "id": 0,
          "name": "DogBeryAwesome"
        },
        "name": "doggie cool",
        "photoUrls": [
          "https://prnt.sc/02W52K6hu5eR"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "sold"
      }
    """

    Given path '/pet'
    And request newPet
    When method post
    Then status 200

    * def petId = response.id
    * print 'My new pet is: ', petId

    Given path '/pet/',petId
    When method get
    Then  status 200
    And match response.id == petId

    * def updatePet = response
    * updatePet.status = "pending"

    Given path '/pet'
    And request updatePet
    When method put
    Then status 200

    * print response

    Given path '/pet/',petId
    When method Delete
