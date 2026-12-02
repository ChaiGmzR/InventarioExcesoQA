# Inventario Exceso QA

App movil Flutter para registrar pieza por pieza el inventario de exceso gestionado por QA.

## Relacion con las apps existentes

- Reutiliza la autenticacion de `MESILSANLOCAL` por medio de `/api/shipping/auth/login`, `/api/shipping/auth/verify/<id>` y `/api/shipping/users/<id>/permissions`.
- Reutiliza `usuarios_sistema` y los permisos efectivos de `user_permissions_materiales`/roles del panel central.
- Se basa en los patrones moviles de `RegistroRetornoEmbarques`: sesion local con `SharedPreferences`, `ApiService`, `AuthService`, cache local y reintento optimista.
- Se relaciona con embarques por catalogo y retornos de tipo `Exceso`, pero el inventario operativo de QA vive en tablas propias para poder registrar cada pieza escaneada.

## Flujo de negocio

1. QA inicia sesion con el mismo usuario del MES.
2. La app valida permisos `view_excess_inventory` y `write_excess_inventory`.
3. Cada QR escaneado se parsea para detectar `partNumber`.
4. Cada escaneo registra exactamente una pieza.
5. El backend rechaza duplicados por `scan_code`.
6. El backend guarda la pieza en `qa_exceso_inventario_piezas` y audita la entrada en `qa_exceso_movimientos`.
7. Si existe un retorno reciente de embarques con `reason` que contiene `Exceso` para el mismo numero de parte, la pieza queda relacionada por `source_return_id`.

## Endpoints backend

Base URL predeterminada de la app: `http://192.168.1.10:5000/api/shipping`

El origen del backend puede cambiarse sin editar el codigo:

```powershell
flutter build apk --dart-define=MES_API_ORIGIN=http://192.168.1.10:5000
```

- `POST /excess/pieces`: registra una pieza de exceso.
- `GET /excess/pieces`: consulta historial/inventario.
- `GET /excess/stats/today`: resumen del dia e inventario activo.

Las tablas se crean desde `MESILSANLOCAL` en `app.api.pda.excess_inventory.init_excess_inventory_tables()` durante el startup del servidor.
