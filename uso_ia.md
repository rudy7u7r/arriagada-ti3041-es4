# Registro de Uso de Inteligencia Artificial (IA)

---

## 1. ¿Qué hice contigo? (Resumen de Trabajo Colaborativo)
La IA se utilizó como apoyo técnico para continuar las etapas de la Evaluación Sumativa 4 y para actualizar la documentación del repositorio. A continuación se registran las consultas realizadas durante la conversación actual.

### Consulta inicial: Validación de la rúbrica adjunta

**Prompt textual:**
> [Adjunté el documento "Evaluacion n°4.docx" y solicité continuar con la etapa 1 después de haber realizado la etapa 0.]

**Resumen de la respuesta:**
La IA revisó el documento adjunto y explicó su contenido, incluyendo las cinco etapas de la evaluación, los criterios de evaluación, los commits requeridos, el uso obligatorio de IA y los puntos de la escala de apreciación. También se indicó que debía verificarse el avance de cada etapa y mantener la trazabilidad de GitHub.

**Qué se usó o modificó:**
- Se consideró la rúbrica para implementar y validar las etapas 1, 2 y 3.
- Se verificaron los requisitos de endpoints GET, CRUD, JWT, commits y documentación.
- Se revisaron los criterios 3.1.1, 3.1.2, 3.1.3 y 3.1.4.
- Se mantuvo el nombre de commit correspondiente a cada etapa.
- El documento adjunto sirvió como referencia para definir qué debía incluir el desarrollo y cómo debía registrarse el uso de IA.

### Consulta 1: Etapa 1 - Endpoints de lectura

**Prompt textual:**
> necesito que sigas con la etapa 1 ya hice la etapa 0

**Resumen de la respuesta:**
Se indicó revisar el proyecto, el modelo `Producto`, la configuración de DRF y las rutas existentes. Luego se creó un serializer y vistas para el listado y el detalle de productos. También se añadieron pruebas para las respuestas `200` y `404`.

**Qué se usó o modificó:**
- Se creó `catalogo/serializers.py`.
- Se creó `catalogo/api_views.py` con `ProductoListAPIView` y `ProductoDetailAPIView`.
- Se añadieron las rutas `GET /api/productos/` y `GET /api/productos/<id>/`.
- Se incorporaron pruebas de lectura a `catalogo/tests.py`.
- Las pruebas se ejecutaron y pasaron.
- Se creó el commit `etapa-1-lectura` y se subió a GitHub.

### Consulta 2: Etapa 2 - Endpoints de escritura

**Prompt textual:**
> ahora etapa 2

**Resumen de la respuesta:**
Se modificaron las vistas para aceptar creación, actualización completa, actualización parcial y eliminación. Se agregaron validaciones para nombre, categoría, precio y stock, y se incorporaron pruebas para `POST`, `PUT`, `PATCH`, `DELETE`, `201`, `200`, `204` y `400`.

**Qué se usó o modificó:**
- `ProductoListAPIView` pasó de solo lectura a listado y creación.
- `ProductoDetailAPIView` pasó a soporte de lectura, actualización y eliminación.
- Se validaron campos vacíos, longitud mínima, precio negativo y stock negativo.
- Se añadieron 5 pruebas de escritura.
- Las 7 pruebas de lectura y escritura pasaron.
- Se creó el commit `etapa-2-escritura` y se subió a GitHub.

### Consulta 3: Etapa 3 - Autenticación JWT

**Prompt textual:**
> etapa 3

**Resumen de la respuesta:**
Se configuró Simple JWT con endpoints de obtención y refresco de tokens. Se protegieron únicamente los métodos de escritura y se mantuvo pública la lectura. Se añadieron pruebas de token, refresco, acceso autenticado, acceso sin token y lectura pública.

**Qué se usó o modificó:**
- Se configuraron `/api/token/` y `/api/token/refresh/`.
- Se añadió el permiso `IsAuthenticated` a los métodos que no sean `GET`.
- Se configuró el access token con una duración de 30 minutos y el refresh token con una duración de 1 día.
- Se añadió autenticación `Bearer` en las pruebas de escritura.
- Las 11 pruebas enfocadas de lectura, escritura y JWT pasaron.
- Se creó el commit `etapa-3-jwt` y se subió a GitHub.

### Consulta 4: Mejorar el README sin subir cambios

**Prompt textual:**
> necesito que apliques las diferentes cosas pero no lo subas aun, mejora el readme aplicando las nuevas mejoras de esta version

**Resumen de la respuesta:**
Se recomendó reemplazar el README anterior, centrado en la Evaluación 3, por una documentación correspondiente a la Evaluación 4. La explicación debía incluir instalación, API, JWT, validaciones, pruebas y etapas.

**Qué se usó o modificó:**
- Se reemplazó el contenido de `README.md`.
- Se documentaron los endpoints, códigos de respuesta y ejemplos PowerShell con `curl`.
- Se documentaron las duraciones de access y refresh tokens.
- Se agregó la estructura principal y el historial de etapas.
- Se dejó el cambio sin `commit` y sin `push`, según lo solicitado.

### Consulta 5: Actualizar únicamente el registro de uso de IA

**Prompt textual:**
> en el apartado de 1. de uso de ia quiero que elistes igual como sale todo lo que te pedi PERO, no toques el punto 2.

**Resumen de la respuesta:**
Se revisó `uso_ia.md` y se decidió reemplazar solamente el contenido de la Parte 1 por un registro ordenado de las consultas realizadas. Se mantuvo sin cambios el texto de la Parte 2.

**Qué se usó o modificó:**
- Se registraron las consultas sobre las etapas 1, 2 y 3.
- Se añadió la consulta sobre la mejora del README y esta consulta de actualización.
- Se conservaron íntegros el título y el texto de la Parte 2.

### Consulta 6: Recomendaciones de seguridad para JWT

**Prompt textual:**
> Recomiéndame buenas prácticas de seguridad para implementar autenticación JWT en Django REST Framework: expiración y refresco de tokens, permisos por método y manejo de respuestas de autenticación. Valida las recomendaciones con la documentación oficial y aplica las que correspondan.

**Resumen de la respuesta:**
Se revisaron las guías oficiales de Simple JWT y Django REST Framework. Las recomendaciones aplicadas fueron definir duraciones para access y refresh tokens, usar el prefijo Bearer, aplicar `IsAuthenticated` a las operaciones de escritura, mantener `GET` público y comprobar que una autenticación fallida responda `401`.

**Qué se usó o modificó:**
- Se configuró el access token con 30 minutos.
- Se configuró el refresh token con 1 día.
- Se indicó el tipo de encabezado Bearer.
- Se protegieron únicamente los métodos distintos de `GET`.
- Se verificaron token válido, token ausente y refresco mediante pruebas.
- La configuración se validó contra la documentación oficial de Simple JWT y permisos de Django REST Framework.

### Consulta 7: Generar y ejecutar la colección de pruebas

**Prompt textual:**
> ahora hace la ultima etapa y agrega tambien esa solicitud al uso de ia Y al readme tambien

**Prompt de colección generado para la API:**
> Genera una colección de requests curl para probar una API DRF en http://127.0.0.1:8000/api/productos/ con JWT en /api/token/. Cubre listado, detalle existente e inexistente, POST válido e inválido, actualización parcial, eliminación y POST sin token. Incluye el código de respuesta esperado en cada caso.

**Resumen de la respuesta:**
Se creó una colección PowerShell basada en `curl.exe` que obtiene tokens, realiza las operaciones requeridas y compara cada código esperado. También se creó `pruebas_api.md` para dejar registrados los resultados reales.

**Qué se usó o modificó:**
- Se creó `coleccion_pruebas_api.ps1`.
- Se añadió documentación de ejecución a `README.md`.
- Se creó `pruebas_api.md` con esperado, obtenido y resultado.
- Se cubrieron token, refresco, listado, detalle existente e inexistente, creación válida e inválida, escritura sin token, PATCH y DELETE.
- La primera ejecución obtuvo `400` al crear el token por un problema de formato del cuerpo JSON.
- Se corrigió usando archivos temporales JSON y `--data-binary "@archivo.json"`.
- La segunda ejecución completa obtuvo todos los códigos esperados.


## 2. ¿Explicacion del proceso? 


* Comienzo adjuntando la rubrica a copilot, en este proceso en crucial solo indicar que se necesita implementar y no simplemente pedir todo de una, ya que puede ocurrir errores notorios, luego de cada etapa intregada al sistema se hace una prueba manual si todo concurre correctamente, y al finalizar el desarrollo se hace una revision completa 