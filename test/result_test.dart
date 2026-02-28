import 'package:result/result.dart';
import 'package:test/test.dart';

void main() {
  group('Base init', () {
    final somethingWentWrongException = Exception("Something went wrong!");
    final okFactory = Result<int, Exception>.ok(42);

    // setUp(() {
    //   // Additional setup goes here.
    // });

    final okFactoryUnwrapped = switch (okFactory) {
      final Ok ok => ok.value,
      Err _ => 0,
    };

    test('Ok init from factory constructor', () {
      expect(okFactoryUnwrapped, 42);
    });

    final errFactory = Result.err(somethingWentWrongException);
    final errFactoryUnwrapped = switch (errFactory) {
      Ok _ => Exception("Was an Ok"),
      final Err e => e.error,
    };

    test('Err init from factory constructor', () {
      expect(errFactoryUnwrapped, somethingWentWrongException);
    });

    final Result<int, Exception> ok = Ok(42);
    final okUnwrapped = switch (ok) {
      Ok(:final value)=> value,
      Err _ => 0,
    };

    test('Ok init from its constructor', () {
      expect(okUnwrapped, 42);
    });

    final Result<int, Exception> err = Err(somethingWentWrongException);
    final errUnwrapped = switch (err) {
      Ok _ => Exception("Was an Ok"),
      Err(:final error) => error,
    };

    test('Err init from its constructor', () {
      expect(errUnwrapped, somethingWentWrongException);
    });
  });
}
