Feature: DELETE /idiomas/{id}

  Background:
    * url baseUrl

  Scenario: Eliminar un idioma devuelve 204 y después ya no existe
    * def creado = call read('crear-idioma.feature') { idioma: 'Coreano', descripcion: 'Idioma hablado en Corea' }
    Given path 'idiomas', creado.id
    When method delete
    Then status 204

    Given path 'idiomas', creado.id
    When method get
    Then status 404

  Scenario: Eliminar un idioma que no existe devuelve 404
    Given path 'idiomas', 999999
    When method delete
    Then status 404
