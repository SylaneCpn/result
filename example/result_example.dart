import 'package:result/result.dart';

void main() {
  final stringAsResult = Result.ok("A random String");
  final String? maybeValue = switch(stringAsResult) {
    Ok ok => ok.value,
    Err _ => null
  };
  print(maybeValue);
}
