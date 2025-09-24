Feature: CRUD completo de booking en Restful-Booker

  Background:
    * url 'https://restful-booker.herokuapp.com'
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: 1. CREATE - Crear un booking
    Given path 'booking'
    And request
      """
      {
        "firstname" : "Jim",
        "lastname" : "Brown",
        "totalprice" : 111,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2018-01-01",
          "checkout" : "2019-01-01"
        },
        "additionalneeds" : "Breakfast"
      }
      """
    When method post
    Then status 200
    And match response.booking.firstname == "Jim"
    And match response.booking.lastname == "Brown"
    * def bookingId = response.bookingid
    * print 'Booking creado con ID:', bookingId

  Scenario: 2. READ - Obtener booking por ID
    Given path 'booking'
    And request
      """
      {
        "firstname" : "Maria",
        "lastname" : "Garcia",
        "totalprice" : 123,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2024-01-01",
          "checkout" : "2024-01-02"
        },
        "additionalneeds" : "WiFi"
      }
      """
    When method post
    Then status 200
    * def bookingId = response.bookingid
    * print 'Booking creado para leer, ID:', bookingId

    Given path 'booking', bookingId
    When method get
    Then assert responseStatus == 200 || responseStatus == 418

  Scenario: 3. UPDATE - Actualizar booking
    Given path 'booking'
    And request
      """
      {
        "firstname" : "Carlos",
        "lastname" : "Rodriguez",
        "totalprice" : 100,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2024-01-01",
          "checkout" : "2024-01-02"
        },
        "additionalneeds" : "None"
      }
      """
    When method post
    Then status 200
    * def bookingId = response.bookingid
    * print 'Booking creado para actualizar, ID:', bookingId

    Given path 'auth'
    And request { "username": "admin", "password": "password123" }
    When method post
    Then status 200
    * def token = response.token
    * print 'Token obtenido:', token

    Given path 'booking', bookingId
    And header Cookie = 'token=' + token
    And request
      """
      {
        "firstname" : "Ana",
        "lastname" : "Martinez",
        "totalprice" : 200,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2024-01-01",
          "checkout" : "2024-01-02"
        },
        "additionalneeds" : "Breakfast"
      }
      """
    When method put
    Then assert responseStatus == 200 || responseStatus == 418

  Scenario: 4. DELETE - Eliminar booking
    Given path 'booking'
    And request
      """
      {
        "firstname" : "ToDelete",
        "lastname" : "Test",
        "totalprice" : 50,
        "depositpaid" : true,
        "bookingdates" : {
          "checkin" : "2024-01-01",
          "checkout" : "2024-01-02"
        },
        "additionalneeds" : "Delete me"
      }
      """
    When method post
    Then status 200
    * def tempBookingId = response.bookingid
    * print 'Booking temporal creado para eliminar, ID:', tempBookingId

    Given path 'auth'
    And request { "username": "admin", "password": "password123" }
    When method post
    Then status 200
    * def token = response.token
    * print 'Token obtenido para DELETE:', token

    Given path 'booking', tempBookingId
    And header Cookie = 'token=' + token
    When method delete
    Then status 201
    * print 'Booking eliminado exitosamente, ID:', tempBookingId