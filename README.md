# Catálogo Online - API REST con Django REST Framework

**Estudiante:** Rudy Arriagada
**Asignatura:** Programación Back End (TI3041)
**Evaluación:** Sumativa 4 - API REST con autenticación JWT

## Descripción

Proyecto Django para la gestión de una ferretería con catálogo público, administración interna, reportes y una API REST para integraciones externas.

La API expone los productos en formato JSON. Las operaciones de lectura son públicas y las operaciones de escritura requieren un token JWT válido.

## Tecnologías

- Python 3.11
- Django 5.2
- Django REST Framework 3.16
- Simple JWT 5.5
- SQLite
- Pillow
- Git y GitHub

## Instalación local

1. Crear y activar un entorno virtual:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

2. Instalar las dependencias:

```powershell
python -m pip install -r requirements.txt
```

3. Aplicar migraciones y poblar los productos:

```powershell
python manage.py migrate
python poblar.py
```

4. Crear un superusuario para obtener el token JWT:

```powershell
python manage.py createsuperuser
```

5. Ejecutar el servidor:

```powershell
python manage.py runserver
```

La aplicación estará disponible en `http://127.0.0.1:8000/`.

## Funcionalidades existentes

- Catálogo público agrupado por categorías.
- Búsqueda y filtros por categoría.
- Ordenamiento por nombre y precio.
- Administración de productos, imágenes y stock.
- Registro e inicio de sesión de usuarios.
- Reportes por categorías y stock crítico.
- Formulario de consultas de clientes.
- API REST para listar y gestionar productos.

## Endpoints de la API

| Recurso | Método | Acceso | Respuesta |
|---|---|---|---|
| `/api/productos/` | `GET` | Público | `200` - listado |
| `/api/productos/<id>/` | `GET` | Público | `200` - detalle; `404` si no existe |
| `/api/productos/` | `POST` | JWT requerido | `201` al crear; `400` si los datos son inválidos |
| `/api/productos/<id>/` | `PUT` | JWT requerido | `200` al actualizar |
| `/api/productos/<id>/` | `PATCH` | JWT requerido | `200` al actualizar parcialmente |
| `/api/productos/<id>/` | `DELETE` | JWT requerido | `204` al eliminar |
| `/api/token/` | `POST` | Público | `200` - access y refresh token |
| `/api/token/refresh/` | `POST` | Público | `200` - nuevo access token |

Los datos del producto incluyen `id`, `nombre`, `categoria`, `precio`, `stock` e `imagen`.

## Uso de JWT

Obtener el par de tokens:

```powershell
curl -X POST http://127.0.0.1:8000/api/token/ `
  -H "Content-Type: application/json" `
  -d '{\"username\":\"USUARIO\",\"password\":\"CLAVE\"}'
```

Refrescar el access token:

```powershell
curl -X POST http://127.0.0.1:8000/api/token/refresh/ `
  -H "Content-Type: application/json" `
  -d '{\"refresh\":\"REFRESH_TOKEN\"}'
```

Realizar una operación protegida:

```powershell
curl -X POST http://127.0.0.1:8000/api/productos/ `
  -H "Content-Type: application/json" `
  -H "Authorization: Bearer ACCESS_TOKEN" `
  -d '{\"nombre\":\"Taladro nuevo\",\"categoria\":\"Herramientas Eléctricas\",\"precio\":50000,\"stock\":10}'
```

Sin un token válido, las operaciones de escritura responden `401 Unauthorized`. Los permisos se evaluan por método: `GET` permanece público y el resto requiere autenticación.

Los tokens se configuran en `mi_proyecto/settings.py` con una duración de 30 minutos para el access token y 1 día para el refresh token.

## Validaciones del serializer

- Nombre y categoría tienen al menos 3 caracteres.
- Nombre y categoría no pueden quedar vacíos.
- Precio y stock deben ser iguales o mayores a cero.
- Los datos inválidos producen una respuesta `400 Bad Request`.

## Pruebas

Ejecutar las pruebas del proyecto:

```powershell
python manage.py test
```

Las pruebas específicas de la API cubren listado, detalle existente e inexistente, creación válida e inválida, actualización, eliminación, obtención y refresco de tokens, escritura sin token y lectura pública.

### Colección de pruebas externas

La colección de requests curl para Windows está incluida en `coleccion_pruebas_api.ps1`. Antes de ejecutarla, levanta el servidor:

```powershell
python manage.py runserver
```

Luego, en otra terminal:

```powershell
powershell -ExecutionPolicy Bypass -File .\coleccion_pruebas_api.ps1
```

La colección prueba token, refresco, listado, detalle existente e inexistente, creación válida e inválida, escritura sin token, actualización parcial y eliminación.

Los resultados esperados y obtenidos durante la ejecución manual quedan registrados en `pruebas_api.md`.

## Estructura principal

- `catalogo/models.py`: modelo `Producto` y demás entidades.
- `catalogo/serializers.py`: serialización y validaciones de productos.
- `catalogo/api_views.py`: vistas públicas y protegidas de la API.
- `catalogo/urls.py`: rutas web y API.
- `mi_proyecto/urls.py`: rutas generales y endpoints JWT.
- `mi_proyecto/settings.py`: configuración DRF y Simple JWT.
- `catalogo/tests.py`: pruebas del sitio y de la API.

## Historial de etapas

1. **Etapa 0:** configuración de Django REST Framework y Simple JWT.
2. **Etapa 1:** serializer y endpoints `GET` de listado y detalle.
3. **Etapa 2:** endpoints `POST`, `PUT`, `PATCH` y `DELETE` con validaciones.
4. **Etapa 3:** obtención y refresco de JWT y protección de operaciones de escritura.
5. **Etapa 4:** colección de pruebas curl, ejecución documentada y entrega final.