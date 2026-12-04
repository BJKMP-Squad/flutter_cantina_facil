import 'venda_historico.dart';

/// Contrato de acesso às vendas realizadas.
/// Implemente usando o serviço/API/banco que o app já utiliza.
abstract class HistoricoVendasRepository {
  Future<List<VendaHistorico>> listar();
}
