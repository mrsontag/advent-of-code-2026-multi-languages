import 'dart:io';

String greeting() => 'Hello World!';

void main() {
  if (greeting() != 'Hello World!') {
    stderr.writeln('FAIL: unexpected greeting: ${greeting()}');
    exit(1);
  }
  print('ok');
}
