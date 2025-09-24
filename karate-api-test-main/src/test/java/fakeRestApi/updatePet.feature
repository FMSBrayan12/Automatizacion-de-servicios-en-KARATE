Feature: Actualizar una mascota en Petstore

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }

  Scenario: Actualizar una mascota existente (Opción 1: Crear y luego actualizar)
    # Primero crear una mascota para asegurar que existe
    * def petId =  1293

    # Crear la mascota primero
    Given path 'pet'
    And request
      """
      {
        "id": #(petId),
        "category": {
          "id": 1,
          "name": "Dogs"
        },
        "name": "Felix Original",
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

    # Ahora actualizar la mascota
    Given path 'pet'
    And request
      """
      {
        "id": #(petId),
        "category": {
          "id": 2,
          "name": "Cats"
        },
        "name": "Felix Updated",
        "photoUrls": ["string"],
        "tags": [
          {
            "id": 2,
            "name": "playful"
          }
        ],
        "status": "sold"
      }
      """
    When method PUT
    Then status 200
    And match response.id == petId
    And match response.name == "Felix Updated"
    And match response.status == "sold"
