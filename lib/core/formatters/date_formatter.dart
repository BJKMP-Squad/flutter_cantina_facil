import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

const String _locale = 'pt_BR';

/// Carrega os símbolos de data do `pt_BR`.
///
/// Precisa rodar antes do primeiro [formatDate]/[formatDateTime]/[formatMesAno]
/// — em `main()` e no `setUpAll` dos testes.
Future<void> initializeLocaleData() => initializeDateFormatting(_locale);

final DateFormat _date = DateFormat('dd/MM/yyyy', _locale);
final DateFormat _dateTime = DateFormat("dd/MM/yyyy 'às' HH:mm", _locale);
final DateFormat _mesAno = DateFormat.yMMMM(_locale);

/// `30/11/2026`
String formatDate(DateTime value) => _date.format(value);

/// `30/11/2026 às 14:05`
String formatDateTime(DateTime value) => _dateTime.format(value);

/// `novembro de 2026`
String formatMesAno(DateTime value) => _mesAno.format(value);

/// `2026-11-01` — formato de `date` aceito pelas RPCs.
String formatIsoDate(DateTime value) {
  final mes = value.month.toString().padLeft(2, '0');
  final dia = value.day.toString().padLeft(2, '0');
  return '${value.year.toString().padLeft(4, '0')}-$mes-$dia';
}
