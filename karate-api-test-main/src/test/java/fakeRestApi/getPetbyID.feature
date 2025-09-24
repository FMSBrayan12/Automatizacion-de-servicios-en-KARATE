Feature: Obtener mascota por ID en Petstore

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }

  Scenario: Obtener una mascota existente por ID
    # PASO 1: Crear la mascota primero para garantizar que existe
    * def petId = 6808

    Given path 'pet'
    And request
      """
      {
        "id": #(petId),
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
    When method POST
    Then status 200
    * print 'Mascota creada con ID:', petId

    # PASO 2: Ahora buscar la mascota que acabamos de crear
    Given path 'pet/' + petId
    When method GET
    Then status 200
    And match response.id == petId
    And match response.name == "Buddy"
    And match response.status == "available"
    * print 'Mascota obtenida:', response.name