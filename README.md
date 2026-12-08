# Pruebas de API con Karate DSL

Automatización de pruebas de una API REST de idiomas con Karate DSL y Java. Cubre el CRUD completo (GET, POST, PUT y DELETE) y valida las respuestas contra el contrato OpenAPI del servicio.

## Estructura del proyecto

- **src/test/java/Idiomas/**: features y runner de las pruebas del recurso idiomas.
- **src/test/java/karate-config.js**: configuración global de Karate.
- **Resource/openapi.yml**: contrato OpenAPI usado como referencia para las validaciones.
- **pom.xml**: configuración de Maven y dependencias.

## Requisitos

- Java 17 o superior
- Maven 3.6 o superior

## Ejecución

```sh
mvn test
```

Al terminar, el reporte queda en `target/karate-reports/karate-summary.html`.

## Qué se valida

- Códigos de estado según el contrato OpenAPI.
- Tipos de datos de la respuesta con marcadores de Karate (`#number`, `#string`).
- Valores exactos de la respuesta después de crear y actualizar.
- Escenarios parametrizados con `Scenario Outline`.

## Notas

- Las pruebas usan un ID fijo, por lo que dependen de que ese registro exista en el ambiente.

---

**Autor:** José Riquelme
