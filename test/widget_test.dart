import 'package:flutter_test/flutter_test.dart';
import 'package:project/app/my_app.dart';

void main() {
  test('MyApp can be created', () {
    const app = MyApp();

    expect(app, isA<MyApp>());
  });
}
