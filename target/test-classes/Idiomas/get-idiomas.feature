# language: es

Feature: Pruebas de obtención de idiomas vía GET /idiomas/{id}
# Pruebas automáticas para el endpoint GET /idiomas/{id} según contrato OpenAPI.

Background:
    # Base URL del servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1/'
    * def endpoint = '/idiomas/'
    * configure headers = { 'Content-Type': 'application/json' }

Scenario: Obtener idioma por ID y validar status 200 y tipos de datos en la respuesta
    Given path endpoint + 1
    When method get
    Then status 200
    # Validar tipos de datos en la respuesta
    And match response.id == '#number'
    And match response.idioma == '#string'
    And match response.descripcion == '#string'

Scenario: Obtener idioma por ID y validar status 200 y valor del id en la respuesta
    * def idEsperado = 1
    Given path endpoint + idEsperado
    When method get
    Then status 200
    # Validar solo el valor del id
    And match response.id == idEsperado

# Nota: Se recomienda que el ID utilizado exista en el entorno de pruebas para evitar falsos negativos.
