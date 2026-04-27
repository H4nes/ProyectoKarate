# myproject

Este proyecto es un ejemplo de automatización de pruebas de servicios REST utilizando Karate DSL y Java. Incluye pruebas para endpoints CRUD de un recurso "idiomas" siguiendo un contrato OpenAPI, así como integración con MySQL y generación de reportes automáticos.

## Estructura del proyecto

- **src/test/java/Idiomas/**: Features y runners para pruebas de endpoints de idiomas (GET, POST, PUT, DELETE).
- **src/test/java/examples/**: Ejemplos adicionales de pruebas.
- **karate-config.js**: Configuración global de Karate.
- **openapi.yml**: Contrato OpenAPI utilizado como referencia para las pruebas.
- **pom.xml**: Archivo de configuración Maven con dependencias necesarias (incluyendo MySQL y Karate).
- **target/karate-reports/**: Reportes generados automáticamente tras la ejecución de pruebas.

## Ejecución de pruebas

1. **Requisitos previos:**
   - Java 8+
   - Maven 3.6+

2. **Instalación de dependencias:**
   Ejecuta:
   ```sh
   mvn clean install
   ```

3. **Ejecución de pruebas:**
   Ejecuta:
   ```sh
   mvn test
   ```

4. **Visualización de reportes:**
   Abre el archivo `target/karate-reports/karate-summary.html` en tu navegador para ver los resultados.

## Buenas prácticas implementadas
- Validación de status codes y tipos de datos según contrato OpenAPI.
- Uso de escenarios outline para pruebas parametrizadas.
- Comentarios concisos y relevantes en los features.
- Configuración para apuntar a servidor de producción.

## Dependencias principales
- [Karate DSL](https://github.com/karatelabs/karate)
- [MySQL Connector/J](https://mvnrepository.com/artifact/mysql/mysql-connector-java)

## Notas
- Asegúrate de que los IDs utilizados en las pruebas existan en el entorno de pruebas para evitar falsos negativos.
- El archivo `openapi.yml` debe estar actualizado para reflejar los cambios en la API.

---

**Autor:** Tu nombre aquí
**Fecha:** 2026-04-26

