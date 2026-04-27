Feature: Pruebas de creación de idiomas vía POST /idiomas
# Pruebas automáticas para el endpoint POST /idiomas según contrato OpenAPI.

  Background:
    # Base URL del servidor de producción
  * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1/idiomas'
  * def endpoint = '/idiomas'
  * configure headers = { 'Content-Type': 'application/json' }

  Scenario: Crear idioma exitosamente y validar status 201 y tipo de datos en la respuesta
  Given request { idioma: 'Francés', descripcion: 'Idioma hablado en Francia' }
  When method post
  Then status 201
    # Validar tipos de datos en la respuesta
  And match response.id == '#number'
  And match response.idioma == '#string'
  And match response.descripcion == '#string'

  Scenario Outline: Crear idioma y validar status 201 y valores completos de la respuesta <idioma>
  Given request { idioma: '<idioma>', descripcion: '<descripcion>' }
  When method post
  Then status 201
    # Validar tipo de dato para id y valores exactos para idioma y descripcion
  And match response.id == '#number'
  And match response.idioma == '<idioma>'
  And match response.descripcion == '<descripcion>'

  Examples:
  | idioma   | descripcion                        |
  | Aleman   | Idioma hablado principalmente en Alemania |
  | Portugues| Idioma hablado en Brasil           |

# Nota: Se recomienda limpiar los datos de prueba en un entorno real para evitar duplicados.
