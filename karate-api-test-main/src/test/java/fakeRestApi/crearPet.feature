Feature: Crear una mascota en Petstore

  Background:
    * url 'https://petstore.swagger.io/v2/pet'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'

  Scenario: Crear una mascota exitosamente
    Given path ''
    And request
      """
      {
        "category": {
          "id": 1,
          "name": "Dogs"
        },
        "name": "Buddy",
        "photoUrls": ["string"],
        "tags": [
          {
            "id": 1,
            "name": "friendly"
          }
        ],
        "status": "available"
      }
      """
    When method post
    Then status 200
    And match response.name == "Buddy"
    And match response.status == "available"
    And match response.category.name == "Dogs"
    * def petId = response.id
    * print 'Mascota creada con ID:', petId
