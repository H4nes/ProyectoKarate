# language: es

Feature: Pruebas de eliminación de idiomas vía DELETE /idiomas/{id}
# Pruebas automáticas para el endpoint DELETE /idiomas/{id} según contrato OpenAPI.

Background:
    # Base URL del servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def endpoint = '/idiomas/'
    * configure headers = { 'Content-Type': 'application/json' }

Scenario: Eliminar idioma por ID y validar status 204 y body vacío (no null)
    * def idEliminar = 1
    Given path endpoint + idEliminar
    When method delete
    Then status 204
    # Validar que el body esté vacío pero no sea null
    And match response == ''

# Nota: Se recomienda que el ID utilizado exista y sea válido en el entorno de pruebas para evitar falsos negativos.
