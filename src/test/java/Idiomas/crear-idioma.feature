@ignore
Feature: Crea un idioma de prueba y devuelve su id

  Scenario:
    Given url baseUrl
    And path 'idiomas'
    And request { idioma: '#(idioma)', descripcion: '#(descripcion)' }
    When method post
    Then status 201
    * def id = response.id
