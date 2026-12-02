import 'package:flutter/foundation.dart';

import '../../../../../core/utils/responsavel/formatters.dart';
import '../../data/repositories/responsavel_repository_impl.dart';
import '../../data/responsavel_mock_data.dart';
import '../../domain/models/dependente_cadastro_model.dart';
import '../../domain/models/endereco_model.dart';
import '../../domain/models/historico_compra_model.dart';
import '../../domain/models/perfil_responsavel_model.dart';

class ResponsavelController extends ChangeNotifier {
  ResponsavelController(this._repo);

  final ResponsavelRepositoryImpl _repo;

  bool carregando = true;
  PerfilResponsavelModel perfil = ResponsavelMockData.perfil;
  EnderecoModel endereco = ResponsavelMockData.endereco;
  List<DependenteCadastroModel> dependentes = const [];
  List<HistoricoCompraModel> _compras = const [];

  // Filtros do histórico
  String? dependenteFiltroId; // null = todos os filhos
  String? produtoFiltro; // null = todos os produtos
  DateTime? periodoDe;
  DateTime? periodoAte;

  Future<void> carregar() async {
    carregando = true;
    notifyListeners();
    perfil = await _repo.getPerfil();
    endereco = await _repo.getEndereco();
    dependentes = await _repo.getDependentes();
    _compras = await _repo.getCompras();
    carregando = false;
    notifyListeners();
  }

  // ---- Edição ----
  Future<void> atualizarPerfil(PerfilResponsavelModel novo) async {
    await _repo.salvarPerfil(novo);
    perfil = novo;
    notifyListeners();
  }

  Future<void> atualizarEndereco(EnderecoModel novo) async {
    await _repo.salvarEndereco(novo);
    endereco = novo;
    notifyListeners();
  }

  Future<void> atualizarDependente(DependenteCadastroModel novo) async {
    await _repo.salvarDependente(novo);
    dependentes = [for (final d in dependentes) d.id == novo.id ? novo : d];
    notifyListeners();
  }

  DependenteCadastroModel? dependentePorId(String id) {
    for (final d in dependentes) {
      if (d.id == id) return d;
    }
    return null;
  }

  // ---- Histórico ----
  List<String> get produtos =>
      (_compras.map((c) => c.produto).toSet().toList()..sort());

  bool get filtrosAtivos =>
      dependenteFiltroId != null ||
      produtoFiltro != null ||
      periodoDe != null ||
      periodoAte != null;

  DateTime get periodoDeExibicao => periodoDe ?? DateTime(2026, 11, 1);
  DateTime get periodoAteExibicao => periodoAte ?? DateTime(2026, 11, 3);

  List<HistoricoCompraModel> get comprasFiltradas {
    DateTime dia(DateTime d) => DateTime(d.year, d.month, d.day);
    final List<HistoricoCompraModel> lista = _compras.where((c) {
      if (dependenteFiltroId != null && c.dependenteId != dependenteFiltroId) {
        return false;
      }
      if (produtoFiltro != null && c.produto != produtoFiltro) return false;
      if (periodoDe != null && dia(c.data).isBefore(dia(periodoDe!))) {
        return false;
      }
      if (periodoAte != null && dia(c.data).isAfter(dia(periodoAte!))) {
        return false;
      }
      return true;
    }).toList();
    lista.sort((a, b) => b.data.compareTo(a.data));
    return lista;
  }

  double get totalGasto => filtrosAtivos
      ? comprasFiltradas.fold<double>(0, (s, c) => s + c.valor)
      : ResponsavelMockData.totalReferencia;

  int get quantidadeCompras => filtrosAtivos
      ? comprasFiltradas.length
      : ResponsavelMockData.comprasReferencia;

  String get produtoFavorito {
    if (!filtrosAtivos) return ResponsavelMockData.favoritoReferencia;
    final Map<String, int> cont = {};
    for (final c in comprasFiltradas) {
      cont[c.produto] = (cont[c.produto] ?? 0) + c.quantidade;
    }
    if (cont.isEmpty) return '-';
    final String top =
        cont.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    return Formatters.primeiroNome(top);
  }

  void selecionarDependente(String? id) {
    dependenteFiltroId = id;
    notifyListeners();
  }

  void selecionarProduto(String? produto) {
    produtoFiltro = produto;
    notifyListeners();
  }

  void definirPeriodoDe(DateTime? d) {
    periodoDe = d;
    notifyListeners();
  }

  void definirPeriodoAte(DateTime? d) {
    periodoAte = d;
    notifyListeners();
  }

  void limparFiltros() {
    dependenteFiltroId = null;
    produtoFiltro = null;
    periodoDe = null;
    periodoAte = null;
    notifyListeners();
  }
}
