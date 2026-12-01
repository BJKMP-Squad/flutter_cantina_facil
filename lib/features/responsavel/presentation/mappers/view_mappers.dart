import '../../../../core/formatters/date_formatter.dart';
import '../../../../core/formatters/input_formatter.dart';
import '../../../../core/ui/models/child_selector_item.dart';
import '../../../../core/ui/models/filter_option.dart';
import '../../../../core/ui/models/purchase_card_data.dart';
import '../../../../core/ui/models/read_only_field_data.dart';
import '../../../../core/ui/models/status_badge_data.dart';
import '../../domain/entities/compra.dart';
import '../../domain/entities/dependente.dart';
import '../../domain/entities/endereco.dart';
import '../../domain/entities/produto_opcao.dart';
import '../../domain/entities/responsavel.dart';
import '../../domain/entities/resumo_consumo.dart';
import '../../domain/value_objects/status_dependente.dart';
import '../view_models/dashboard_data.dart';

/// Tradução domínio → view models da UI. Sem Flutter e sem `WidgetRef`.
StatusBadgeData statusBadgeFrom(StatusDependente status) {
  return switch (status) {
    StatusDependente.ativo => const StatusBadgeData(
      label: 'Ativo',
      tone: StatusTone.ativo,
    ),
    StatusDependente.saldoBaixo => const StatusBadgeData(
      label: 'Saldo baixo',
      tone: StatusTone.saldoBaixo,
    ),
    StatusDependente.inativo => const StatusBadgeData(
      label: 'Inativo',
      tone: StatusTone.inativo,
    ),
  };
}

ChildSelectorItem childSelectorItemFrom(
  Dependente dependente, {
  required bool selecionado,
}) {
  return ChildSelectorItem(
    id: dependente.id,
    nome: dependente.nome,
    saldoFormatado: dependente.saldo.formatBrl(),
    status: statusBadgeFrom(dependente.status),
    selecionado: selecionado,
  );
}

List<ChildSelectorItem> childSelectorItemsFrom(
  List<Dependente> dependentes, {
  String? selecionadoId,
}) {
  return [
    for (final dependente in dependentes)
      childSelectorItemFrom(
        dependente,
        selecionado: dependente.id == selecionadoId,
      ),
  ];
}

ChildCardData childCardFrom(Dependente dependente) {
  return ChildCardData(
    nome: dependente.nome,
    instituicao: dependente.instituicao,
    anoTurma: dependente.anoTurma,
    status: statusBadgeFrom(dependente.status),
    saldoFormatado: dependente.saldo.formatBrl(),
    metaFormatada: dependente.meta.formatBrl(),
    progresso: dependente.progressoMeta,
    saldoBaixo: dependente.saldoBaixo && dependente.ativo,
  );
}

ResponsavelSummaryData responsavelSummaryFrom(Responsavel responsavel) {
  return ResponsavelSummaryData(
    nome: responsavel.nome,
    telefone: _formatarTelefoneExibicao(responsavel.celular),
    contatoAlternativo: _contatoAlternativoExibicao(
      responsavel.contatoAlternativoNome,
      responsavel.contatoAlternativoCelular,
    ),
    clienteDesde: responsavel.clienteDesde == null
        ? null
        : 'Cliente desde ${formatMesAno(responsavel.clienteDesde!)}',
  );
}

ConsumoResumoData consumoResumoFrom(ResumoConsumo resumo) {
  return ConsumoResumoData(
    totalGastoFormatado: resumo.totalGasto.formatBrl(),
    quantidadeCompras: resumo.quantidadeCompras,
    contagemCompras: resumo.contagemExibida,
    produtoFavorito: resumo.produtoFavorito,
  );
}

/// Cada item da compra vira uma linha; compra sem itens vira uma linha única
/// com o total para não desaparecer da lista.
List<PurchaseCardData> purchaseCardsFrom(List<Compra> compras) {
  final cards = <PurchaseCardData>[];
  for (final compra in compras) {
    if (compra.itens.isEmpty) {
      cards.add(
        PurchaseCardData(
          produto: 'Compra',
          aluno: compra.alunoNome,
          instituicao: compra.instituicao,
          dataFormatada: formatDateTime(compra.dataHora),
          quantidade: 1,
          valorFormatado: compra.total.formatBrl(),
        ),
      );
      continue;
    }

    for (final item in compra.itens) {
      cards.add(
        PurchaseCardData(
          produto: item.produtoNome,
          emoji: item.emoji,
          aluno: compra.alunoNome,
          instituicao: compra.instituicao,
          dataFormatada: formatDateTime(compra.dataHora),
          quantidade: item.quantidade,
          valorFormatado: item.total.formatBrl(),
        ),
      );
    }
  }
  return cards;
}

FilterOption filterOptionFrom(ProdutoOpcao produto) =>
    FilterOption(id: produto.id, label: produto.nome);

List<FilterOption> filterOptionsFrom(List<ProdutoOpcao> produtos) =>
    produtos.map(filterOptionFrom).toList();

ReadOnlyFieldData emailFieldFrom(Responsavel responsavel) =>
    ReadOnlyFieldData(label: 'E-mail', value: responsavel.email);

ReadOnlyFieldData cpfFieldFrom(Responsavel responsavel) =>
    ReadOnlyFieldData(label: 'CPF', value: _mascararCpf(responsavel.cpf));

ReadOnlyFieldData clienteDesdeFieldFrom(Responsavel responsavel) =>
    ReadOnlyFieldData(
      label: 'Cliente desde',
      value: responsavel.clienteDesde == null
          ? null
          : formatMesAno(responsavel.clienteDesde!),
    );

DependenteResumoData dependenteResumoFrom(Dependente dependente) {
  return DependenteResumoData(
    id: dependente.id,
    nome: dependente.nome,
    instituicao: dependente.instituicao,
    anoTurma: dependente.anoTurma,
    status: statusBadgeFrom(dependente.status),
    saldoFormatado: dependente.saldo.formatBrl(),
  );
}

/// Campos somente leitura do card de responsável.
List<ReadOnlyFieldData> responsavelFieldsFrom(Responsavel responsavel) {
  return [
    ReadOnlyFieldData(label: 'Nome', value: responsavel.nome),
    emailFieldFrom(responsavel),
    cpfFieldFrom(responsavel),
    ReadOnlyFieldData(
      label: 'Celular',
      value: _telefoneField(responsavel.celular),
    ),
    ReadOnlyFieldData(
      label: 'Contato alternativo',
      value: responsavel.contatoAlternativoNome,
    ),
    ReadOnlyFieldData(
      label: 'Celular do contato',
      value: _telefoneField(responsavel.contatoAlternativoCelular),
    ),
    clienteDesdeFieldFrom(responsavel),
  ];
}

/// Campos somente leitura do card de endereço.
List<ReadOnlyFieldData> enderecoFieldsFrom(Endereco? endereco) {
  if (endereco == null) return const [];

  return [
    ReadOnlyFieldData(label: 'Logradouro', value: endereco.logradouro),
    ReadOnlyFieldData(label: 'Número', value: endereco.numero),
    ReadOnlyFieldData(label: 'Complemento', value: endereco.complemento),
    ReadOnlyFieldData(label: 'Bairro', value: endereco.bairro),
    ReadOnlyFieldData(
      label: 'CEP',
      value: endereco.cep == null ? null : formatarCep(endereco.cep!),
    ),
    ReadOnlyFieldData(label: 'Cidade', value: endereco.cidade),
    ReadOnlyFieldData(label: 'UF', value: endereco.estado),
  ];
}

/// Telefone vazio vira `null` para o [ReadOnlyFieldData] mostrar o placeholder.
String? _telefoneField(String? telefone) {
  if (somenteDigitos(telefone ?? '').isEmpty) return null;
  return _formatarTelefoneExibicao(telefone);
}

/// Telefone armazenado só com dígitos; exibição com máscara.
String _formatarTelefoneExibicao(String? telefone) {
  final digitos = (telefone ?? '').replaceAll(RegExp(r'\D'), '');
  return switch (digitos.length) {
    11 =>
      '(${digitos.substring(0, 2)}) '
          '${digitos.substring(2, 7)}-${digitos.substring(7)}',
    10 =>
      '(${digitos.substring(0, 2)}) '
          '${digitos.substring(2, 6)}-${digitos.substring(6)}',
    _ => telefone?.trim() ?? 'Não informado',
  };
}

/// Formata o contato alternativo com nome e telefone, quando disponível.
String? _contatoAlternativoExibicao(String? nome, String? telefone) {
  final nomeLimpo = nome?.trim();
  final telefoneFormatado = _formatarTelefoneExibicao(telefone);
  final temNome = nomeLimpo != null && nomeLimpo.isNotEmpty;
  final temTelefone = telefoneFormatado != 'Não informado';

  if (!temNome && !temTelefone) return null;
  if (temNome && temTelefone) return '$nomeLimpo · $telefoneFormatado';
  return temNome ? nomeLimpo : telefoneFormatado;
}

String? _mascararCpf(String? cpf) {
  final digitos = (cpf ?? '').replaceAll(RegExp(r'\D'), '');
  if (digitos.length != 11) return cpf;
  return '***.***.***-${digitos.substring(9)}';
}
