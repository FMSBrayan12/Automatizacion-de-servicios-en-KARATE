Feature: Eliminar una mascota en Petstore

  Background:
    * url 'https://petstore.swagger.io/v2'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }

  Scenario: Eliminar una mascota existente (Completo)
    # Definir ID y crear la mascota primero para asegurar que existe
    * def petId = 5092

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
        "name": "Mascota a Eliminar",
        "photoUrls": ["string"],
        "tags": [
          {
            "id": 1,
            "name": "test"
          }
        ],
        "status": "available"
      }
      """
    When method POST
    Then status 200

    # Verificar que la mascota existe antes de eliminarla
    Given path 'pet/' + petId
    When method GET
    Then status 200

    # Ahora eliminar la mascota
    Given path 'pet/' + petId
    When method DELETE
    Then status 200
    * print 'Mascota eliminada exitosamente'

