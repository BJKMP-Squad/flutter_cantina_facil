import '../../domain/models/dependente_cadastro_model.dart';
import '../../domain/models/endereco_model.dart';
import '../../domain/models/historico_compra_model.dart';
import '../../domain/models/perfil_responsavel_model.dart';
import '../datasources/responsavel_local_datasource.dart';

class ResponsavelRepositoryImpl {
  ResponsavelRepositoryImpl(this._local);

  final ResponsavelLocalDatasource _local;

  Future<PerfilResponsavelModel> getPerfil() => _local.getPerfil();
  Future<EnderecoModel> getEndereco() => _local.getEndereco();
  Future<List<DependenteCadastroModel>> getDependentes() =>
      _local.getDependentes();
  Future<List<HistoricoCompraModel>> getCompras() => _local.getCompras();

  Future<void> salvarPerfil(PerfilResponsavelModel p) => _local.salvarPerfil(p);
  Future<void> salvarEndereco(EnderecoModel e) => _local.salvarEndereco(e);
  Future<void> salvarDependente(DependenteCadastroModel d) =>
      _local.salvarDependente(d);
}
