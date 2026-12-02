import '../../domain/models/dependente_cadastro_model.dart';
import '../../domain/models/endereco_model.dart';
import '../../domain/models/historico_compra_model.dart';
import '../../domain/models/perfil_responsavel_model.dart';
import '../responsavel_mock_data.dart';

/// Fonte de dados local em memória, inicializada com o mock.
class ResponsavelLocalDatasource {
  PerfilResponsavelModel _perfil = ResponsavelMockData.perfil;
  EnderecoModel _endereco = ResponsavelMockData.endereco;
  final List<DependenteCadastroModel> _dependentes =
  List<DependenteCadastroModel>.of(ResponsavelMockData.dependentesCadastro);
  final List<HistoricoCompraModel> _compras =
  List<HistoricoCompraModel>.of(ResponsavelMockData.historicoCompras);

  Future<PerfilResponsavelModel> getPerfil() async => _perfil;
  Future<EnderecoModel> getEndereco() async => _endereco;
  Future<List<DependenteCadastroModel>> getDependentes() async =>
      List<DependenteCadastroModel>.unmodifiable(_dependentes);
  Future<List<HistoricoCompraModel>> getCompras() async =>
      List<HistoricoCompraModel>.unmodifiable(_compras);

  Future<void> salvarPerfil(PerfilResponsavelModel p) async => _perfil = p;
  Future<void> salvarEndereco(EnderecoModel e) async => _endereco = e;
  Future<void> salvarDependente(DependenteCadastroModel d) async {
    final int i = _dependentes.indexWhere((x) => x.id == d.id);
    if (i >= 0) _dependentes[i] = d;
  }
}