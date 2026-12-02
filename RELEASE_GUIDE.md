# Guia de publicacion - Inventario Exceso QA

Esta guia pertenece a la app movil **Inventario Exceso QA**.

Repositorio: `https://github.com/ChaiGmzR/InventarioExcesoQA.git`

La app registra inventario de exceso pieza por pieza para QA y consume el backend de `MESILSANLOCAL` mediante `/api/shipping`.

## Configuracion inicial del repositorio

Si el proyecto aun no esta inicializado con Git:

```bash
cd C:\Users\jesus\OneDrive\Documents\Desarrollo\InventarioExceso
git init
git branch -M main
git remote add origin https://github.com/ChaiGmzR/InventarioExcesoQA.git
git add .
git commit -m "Release v0.0.0"
git push -u origin main
```

## Archivos de version

Antes de publicar una version, actualiza estos tres archivos con el mismo `X.Y.Z`:

1. `pubspec.yaml`

```yaml
version: 0.0.0+1
```

El valor despues de `+` es `versionCode` de Android. Debe incrementar en cada APK publicado.

2. `lib/core/constants/app_constants.dart`

```dart
static const String appVersion = '0.0.0';
```

3. `lib/core/config/update_config.dart`

```dart
static const String repoName = 'InventarioExcesoQA';
static const String currentVersion = '0.0.0';
```

## Entorno de API

Antes de compilar release, confirma que `lib/core/config/api_config.dart` apunte a produccion:

```dart
static const ApiEnvironment environment = ApiEnvironment.production;
```

La URL base actual es:

```text
http://192.168.1.10:5000/api/shipping
```

## Validacion previa

Ejecuta:

```bash
flutter pub get
dart format lib test
flutter analyze
flutter test
```

## Compilar APK

```bash
flutter build apk --release
```

El APK se genera en:

```text
build\app\outputs\flutter-apk\app-release.apk
```

Renombrar el APK:

```bash
copy build\app\outputs\flutter-apk\app-release.apk InventarioExcesoQA_0.0.0.apk
```

## Commit, tag y push

```bash
git add .
git restore --staged build/
git restore --staged *.apk
git commit -m "Release v0.0.0"
git tag v0.0.0
git push origin main --tags
```

## Crear release en GitHub

Con GitHub CLI:

```bash
gh release create v0.0.0 InventarioExcesoQA_0.0.0.apk ^
  --repo ChaiGmzR/InventarioExcesoQA ^
  --title "Version 0.0.0 - Inventario Exceso QA" ^
  --notes "Version inicial de la app movil de inventario de exceso QA."
```

Desde la web:

1. Abre `https://github.com/ChaiGmzR/InventarioExcesoQA/releases/new`.
2. Selecciona el tag `v0.0.0`.
3. Titulo: `Version 0.0.0 - Inventario Exceso QA`.
4. Adjunta `InventarioExcesoQA_0.0.0.apk`.
5. Publica el release.

## Auto-actualizacion

La app consulta GitHub Releases usando:

```dart
githubUser = 'ChaiGmzR'
repoName = 'InventarioExcesoQA'
assetFilePattern = '.apk'
```

Para que el update funcione:

- El release debe tener tag `vX.Y.Z`.
- El release debe incluir un asset `.apk`.
- `UpdateConfig.currentVersion` debe ser menor que la version publicada.
- El repositorio debe ser publico o el dispositivo debe poder consultar GitHub con credenciales.

## Checklist de release

- [ ] Version actualizada en `pubspec.yaml`.
- [ ] Version actualizada en `app_constants.dart`.
- [ ] Version actualizada en `update_config.dart`.
- [ ] `ApiConfig.environment` apunta a `production`.
- [ ] `flutter analyze` sin errores.
- [ ] `flutter test` aprobado.
- [ ] APK release compilado.
- [ ] APK probado en dispositivo Zebra/Android.
- [ ] Commit creado.
- [ ] Tag `vX.Y.Z` creado y empujado.
- [ ] GitHub Release publicado con APK adjunto.

## Notas

- No subas `build/`, `.dart_tool/`, `.apk`, `.codegraph/` ni `.cursor/`.
- No subas `android/key.properties` ni archivos `.jks`.
- Si se cambia la firma del APK, Android podria rechazar actualizaciones sobre instalaciones previas.
