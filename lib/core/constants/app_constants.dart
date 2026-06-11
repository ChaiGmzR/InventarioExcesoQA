/// Constantes de la aplicacion.
abstract class AppConstants {
  static const String appName = 'Inventario Exceso QA';
  static const String appVersion =
      '0.0.1'; // Debe coincidir con UpdateConfig.currentVersion
  static const String appDescription =
      'Registro pieza por pieza del inventario de exceso gestionado por QA';

  // Rutas de navegacion
  static const String loginRoute = '/login';
  static const String homeRoute = '/home';
  static const String scanRoute = '/scan';
  static const String scanResultRoute = '/scan-result';
  static const String historyRoute = '/history';
  static const String settingsRoute = '/settings';
}
