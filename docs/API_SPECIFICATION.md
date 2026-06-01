# API Inventario Exceso QA

Base URL configurada en Flutter: `/api/shipping`.

## Autenticacion compartida

La app usa los mismos endpoints de `RegistroRetornoEmbarques` y `MESILSANLOCAL`:

- `POST /auth/login`
- `POST /auth/logout`
- `GET /auth/verify/<user_id>`
- `GET /users/<user_id>/permissions`

El usuario sale de `usuarios_sistema`. La sesion se conserva localmente en el dispositivo por 24 horas.

## Permisos

- `view_excess_inventory`: permite consultar historial e inventario.
- `write_excess_inventory`: permite registrar piezas.

Los departamentos de acceso total (`Sistemas`, `Gerencia`, `Administración`) siguen heredando todos los permisos.

## Registrar pieza

`POST /excess/pieces`

```json
{
  "scanCode": "QR_COMPLETO_O_IDENTIFICADOR_UNICO",
  "rawCode": "QR_COMPLETO_O_IDENTIFICADOR_UNICO",
  "partNumber": "EBR12345678",
  "quantity": 1,
  "registeredBy": "Nombre Usuario",
  "registeredById": 1249,
  "deviceId": "PDA-QA-01",
  "notes": "Entrada QA pieza por pieza",
  "scannedAt": "2026-05-29T14:30:00"
}
```

Respuestas relevantes:

- `201`: pieza registrada.
- `400`: falta QR, falta numero de parte o cantidad distinta a 1.
- `404`: el numero de parte no existe en `embarques_catalogo_partes`.
- `409`: el `scanCode` ya existe en inventario de exceso.

## Consultar piezas

`GET /excess/pieces?limit=100&q=EBR&partNumber=EBR12345678&status=active`

Devuelve:

```json
{
  "success": true,
  "pieces": [],
  "total": 0
}
```

## Estadisticas

`GET /excess/stats/today?date=2026-05-29`

Devuelve totales del dia y acumulado activo del inventario QA.
