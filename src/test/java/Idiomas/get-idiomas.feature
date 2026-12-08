Feature: GET /idiomas/{id}

  Background:
    * url baseUrl

  Scenario: Obtener un idioma existente devuelve 200 y sus datos
    * def creado = call read('crear-idioma.feature') { idioma: 'Japonés', descripcion: 'Idioma hablado en Japón' }
    Given path 'idiomas', creado.id
    When method get
    Then status 200
    And match response.id == creado.id
    And match response contains { idioma: 'Japonés', descripcion: 'Idioma hablado en Japón' }

  Scenario: Obtener un idioma que no existe devuelve 404
    Given path 'idiomas', 999999
    When method get
    Then status 404
    And match response.message == 'NOT FOUND'

  Scenario: Obtener un idioma con un id no numérico devuelve 400
    Given path 'idiomas', 'abc'
    When method get
    Then status 400
