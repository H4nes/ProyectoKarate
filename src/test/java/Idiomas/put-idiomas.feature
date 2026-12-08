Feature: PUT /idiomas/{id}

  Background:
    * url baseUrl

  Scenario: Actualizar un idioma devuelve 200 y los datos nuevos
    * def creado = call read('crear-idioma.feature') { idioma: 'Italiano', descripcion: 'Descripción inicial' }
    Given path 'idiomas', creado.id
    And request { idioma: 'Italiano', descripcion: 'Idioma hablado en Italia' }
    When method put
    Then status 200
    And match response.id == creado.id
    And match response.descripcion == 'Idioma hablado en Italia'

  Scenario: Actualizar un idioma que no existe devuelve 404
    Given path 'idiomas', 999999
    And request { idioma: 'Inexistente', descripcion: 'No debería actualizarse' }
    When method put
    Then status 404
