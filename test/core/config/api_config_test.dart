import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_exceso/core/config/api_config.dart';

void main() {
  test('production usa el puerto del backend MES', () {
    expect(
      ApiConfig.baseUrl,
      'http://192.168.1.10:81/api/shipping',
    );
    expect(ApiConfig.healthCheckUrl, 'http://192.168.1.10:81/api/health');
  });
}
