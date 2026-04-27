# language: es

Feature: Pruebas de actualización de idiomas vía PUT /idiomas/{id}
# Pruebas automáticas para el endpoint PUT /idiomas/{id} según contrato OpenAPI.

Background:
    # Base URL del servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def endpoint = '/idiomas/'
    * configure headers = { 'Content-Type': 'application/json' }

Scenario: Actualizar idioma y validar status 200 y tipos de datos en la respuesta
    * def idActualizar = 1
    Given path endpoint + idActualizar
    And request { idioma: 'Inglés', descripcion: 'Idioma hablado en varios países' }
    When method put
    Then status 200
    # Validar tipos de datos en la respuesta
    And match response.id == '#number'
    And match response.idioma == '#string'
    And match response.descripcion == '#string'

Scenario: Actualizar idioma y validar status 200 y valores completos en la respuesta
    * def idActualizar = 1
    * def idiomaNuevo = 'Italiano'
    * def descripcionNueva = 'Idioma hablado en Italia'
    Given path endpoint + idActualizar
    And request { idioma: #(idiomaNuevo), descripcion: #(descripcionNueva) }
    When method put
    Then status 200
    # Validar valores exactos en la respuesta
    And match response.id == idActualizar
    And match response.idioma == idiomaNuevo
    And match response.descripcion == descripcionNueva

# Nota: Se recomienda que el ID utilizado exista y sea válido en el entorno de pruebas para evitar falsos negativos.
