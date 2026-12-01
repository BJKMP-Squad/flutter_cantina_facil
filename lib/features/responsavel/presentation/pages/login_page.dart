import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/ui/app_help_link.dart';

/// Tela de acesso por CPF e senha.
///
/// O login está fora do escopo original da feature, mas foi adicionado para
/// viabilizar testes com uma sessão real do Supabase. O CPF é convertido para o
/// e-mail sintético usado no banco.
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _cpfController = TextEditingController();
  final _senhaController = TextEditingController();

  bool _mostrarSenha = false;
  bool _lembrarMe = false;
  bool _carregando = false;

  @override
  void dispose() {
    _cpfController.dispose();
    _senhaController.dispose();
    super.dispose();
  }

  String _apenasDigitos(String value) => value.replaceAll(RegExp(r'\D'), '');

  bool _cpfValido(String cpf) {
    final digitos = _apenasDigitos(cpf);
    if (digitos.length != 11 || RegExp(r'^(\d)\1{10}$').hasMatch(digitos)) {
      return false;
    }

    int soma = 0;
    for (var i = 0; i < 9; i++) {
      soma += int.parse(digitos[i]) * (10 - i);
    }
    var resto = soma % 11;
    var digito = resto < 2 ? 0 : 11 - resto;
    if (digito != int.parse(digitos[9])) return false;

    soma = 0;
    for (var i = 0; i < 10; i++) {
      soma += int.parse(digitos[i]) * (11 - i);
    }
    resto = soma % 11;
    digito = resto < 2 ? 0 : 11 - resto;
    return digito == int.parse(digitos[10]);
  }

  Future<void> _entrar() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _carregando = true);
    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: '${_apenasDigitos(_cpfController.text)}@cpf.cantinafacil.app',
        password: _senhaController.text,
      );
    } on AuthException catch (erro) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erro.message)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível entrar. Tente novamente.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  Future<void> _esqueciSenha() async {
    final cpf = _apenasDigitos(_cpfController.text);
    if (cpf.length != 11) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Informe um CPF válido para recuperar a senha.'),
        ),
      );
      return;
    }

    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(
        '$cpf@cpf.cantinafacil.app',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enviamos as instruções de recuperação.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível enviar a recuperação.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screen,
            vertical: AppSpacing.xxxl,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/logo_cantina_facil.png',
                    width: 205,
                    height: 179,
                    fit: BoxFit.contain,
                    excludeFromSemantics: true,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Cantina\nFácil',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.displaySmall?.copyWith(
                    fontSize: 74,
                    height: 0.88,
                    letterSpacing: -3.7,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Acesse sua conta para continuar',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.section),
                Text(
                  'CPF',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                TextFormField(
                  controller: _cpfController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (!_cpfValido(value ?? '')) {
                      return 'Informe um CPF válido.';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Digite seu CPF ou 000.000.000-00',
                    prefixIcon: const Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Senha',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                TextFormField(
                  controller: _senhaController,
                  obscureText: !_mostrarSenha,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _entrar(),
                  validator: (value) {
                    if ((value ?? '').isEmpty) return 'Informe a senha.';
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Digite sua senha',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip: _mostrarSenha
                          ? 'Ocultar senha'
                          : 'Mostrar senha',
                      onPressed: () =>
                          setState(() => _mostrarSenha = !_mostrarSenha),
                      icon: Icon(
                        _mostrarSenha ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: _carregando ? null : _entrar,
                  child: _carregando
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Entrar'),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Checkbox(
                      value: _lembrarMe,
                      onChanged: (value) =>
                          setState(() => _lembrarMe = value ?? false),
                    ),
                    Flexible(
                      child: Text(
                        'Lembrar de mim',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Flexible(
                      child: TextButton(
                        onPressed: _esqueciSenha,
                        child: const Text('Esqueci minha senha'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                AppHelpLink(onPressed: () => mostrarAjudaPadrao(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
