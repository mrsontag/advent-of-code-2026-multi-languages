import 'dart:io';

void main() {
  final path = File('input.txt').existsSync() ? 'input.txt' : 'example.txt';
  final lines = File(path).readAsLinesSync();
  print('Dart: read ${lines.length} lines from $path');
  print('Part 1: TODO');
  print('Part 2: TODO');
}
