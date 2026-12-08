Feature: POST /idiomas

  Background:
    * url baseUrl
    * path 'idiomas'

  Scenario: Crear un idioma devuelve 201 y los tipos de datos del contrato
    Given request { idioma: 'Francés', descripcion: 'Idioma hablado en Francia' }
    When method post
    Then status 201
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }

  Scenario Outline: Crear el idioma <idioma> devuelve los valores enviados
    Given request { idioma: '<idioma>', descripcion: '<descripcion>' }
    When method post
    Then status 201
    And match response.id == '#number'
    And match response.idioma == '<idioma>'
    And match response.descripcion == '<descripcion>'

    Examples:
      | idioma    | descripcion                               |
      | Alemán    | Idioma hablado principalmente en Alemania |
      | Portugués | Idioma hablado en Brasil                  |

  Scenario: Crear un idioma sin el campo obligatorio devuelve 400
    Given request { descripcion: 'Sin nombre de idioma' }
    When method post
    Then status 400
