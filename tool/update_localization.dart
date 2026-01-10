import 'dart:convert';
import 'dart:io';

void main() {
  final enFile = File('lib/i18n/en.i18n.json');
  if (!enFile.existsSync()) {
    print('Error: en.i18n.json not found');
    exit(1);
  }

  final enMap = jsonDecode(enFile.readAsStringSync()) as Map<String, dynamic>;

  final dir = Directory('lib/i18n');
  final files = dir.listSync().whereType<File>().where(
    (f) => f.path.endsWith('.i18n.json') && !f.path.endsWith('en.i18n.json'),
  );

  for (final file in files) {
    print('Processing ${file.path}...');
    final content = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;

    _mergeMaps(enMap, content);

    // Write back with 4 spaces indent
    const indent = JsonEncoder.withIndent('    ');
    file.writeAsStringSync(indent.convert(content));
    print('Saved ${file.path}');
  }
  print('All files processed.');
}

void _mergeMaps(Map<String, dynamic> source, Map<String, dynamic> target) {
  for (final key in source.keys) {
    final sourceValue = source[key];

    if (!target.containsKey(key)) {
      target[key] = sourceValue;
      print('  Added missing key: $key');
    } else {
      final targetValue = target[key];
      if (sourceValue is Map<String, dynamic> &&
          targetValue is Map<String, dynamic>) {
        _mergeMaps(sourceValue, targetValue);
      }
    }
  }
}
