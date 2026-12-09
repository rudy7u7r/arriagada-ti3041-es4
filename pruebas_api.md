# Pruebas ejecutadas de la API

Fecha de ejecución: 8 de diciembre de 2026
Servidor: `http://127.0.0.1:8000`
Colección: `coleccion_pruebas_api.ps1`

| Prueba | Método y ruta | Esperado | Obtenido | Resultado |
|---|---|---:|---:|---|
| Obtener token JWT | `POST /api/token/` | `200` | `200` | OK |
| Refrescar token JWT | `POST /api/token/refresh/` | `200` | `200` | OK |
| Listado público | `GET /api/productos/` | `200` | `200` | OK |
| Detalle existente | `GET /api/productos/<id>/` | `200` | `200` | OK |
| Detalle inexistente | `GET /api/productos/999999/` | `404` | `404` | OK |
| Creación válida con JWT | `POST /api/productos/` | `201` | `201` | OK |
| Creación inválida con JWT | `POST /api/productos/` | `400` | `400` | OK |
| Escritura sin token | `POST /api/productos/` | `401` | `401` | OK |
| Actualización parcial con JWT | `PATCH /api/productos/<id>/` | `200` | `200` | OK |
| Eliminación con JWT | `DELETE /api/productos/<id>/` | `204` | `204` | OK |

## Prueba inicial fallida y corrección

La primera ejecución de la colección falló al obtener el token: respondió `400` en vez de `200`. La respuesta indicaba un error de análisis JSON.

El problema estaba en el envío del cuerpo de `curl.exe` desde PowerShell. Se corrigió escribiendo los cuerpos JSON en archivos temporales y enviándolos con `--data-binary "@archivo.json"` y `Content-Type: application/json`.

Después de esta corrección se volvió a ejecutar toda la colección y las 10 pruebas terminaron con el código esperado.
