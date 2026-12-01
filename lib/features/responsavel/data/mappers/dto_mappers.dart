import '../../domain/entities/compra.dart';
import '../../domain/entities/dependente.dart';
import '../../domain/entities/endereco.dart';
import '../../domain/entities/item_compra.dart';
import '../../domain/entities/produto_opcao.dart';
import '../../domain/entities/responsavel.dart';
import '../dto/compra_dto.dart';
import '../dto/dependente_dto.dart';
import '../dto/historico_dto.dart';
import '../dto/item_compra_dto.dart';
import '../dto/produto_opcao_dto.dart';
import '../dto/responsavel_dto.dart';

Responsavel responsavelFromDto(ResponsavelDto dto) {
  return Responsavel(
    id: dto.id,
    nome: dto.nome,
    email: dto.email,
    cpf: dto.cpf,
    celular: dto.celular,
    contatoAlternativoNome: dto.nomeContatoAlternativo,
    contatoAlternativoCelular: dto.celularContatoAlternativo,
    clienteDesde: dto.criadoEm?.toLocal(),
    endereco: dto.semEndereco
        ? null
        : Endereco(
            logradouro: dto.logradouro,
            numero: dto.numero,
            bairro: dto.bairro,
            cep: dto.cep,
            cidade: dto.cidade,
            estado: dto.estado,
            complemento: dto.complemento,
          ),
  );
}

Dependente dependenteFromDto(DependenteDto dto) {
  return Dependente(
    id: dto.idAluno,
    nome: dto.nomeAluno,
    instituicao: dto.unidade,
    anoTurma: dto.serie,
    ativo: dto.ativo,
    saldo: dto.saldo,
    meta: dto.metaSaldo,
    limiteSaldoBaixo: dto.limiteSaldoBaixo,
  );
}

ProdutoOpcao produtoOpcaoFromDto(ProdutoOpcaoDto dto) =>
    ProdutoOpcao(id: dto.id, nome: dto.nome, emoji: dto.emoji);

ItemCompra itemCompraFromDto(ItemCompraDto dto) => ItemCompra(
  produtoNome: dto.produtoNome,
  emoji: dto.emoji,
  quantidade: dto.quantidade,
  precoUnitario: dto.precoUnitario,
  total: dto.total,
);

Compra compraFromDto(CompraDto dto) => Compra(
  id: dto.id,
  dataHora: dto.dataHora.toLocal(),
  alunoId: dto.alunoId,
  alunoNome: dto.alunoNome,
  instituicao: dto.instituicao,
  total: dto.total,
  itens: dto.itens.map(itemCompraFromDto).toList(),
);

/// O resumo devolvido pelo banco não é usado como fonte de verdade — o domain
/// recalcula a partir das compras —, mas o DTO valida o payload.
List<Compra> historicoFromDto(HistoricoDto dto) =>
    dto.compras.map(compraFromDto).toList();
