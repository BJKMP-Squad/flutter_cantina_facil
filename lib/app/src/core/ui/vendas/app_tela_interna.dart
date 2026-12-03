import 'package:flutter/material.dart';
import 'package:flutter_cantina_facil/app/src/core/ui/app_colors.dart';



/// Estrutura padrão das telas internas: fundo bege, seta de voltar,
/// título em grená e subtítulo opcional (igual às telas do app).
class AppTelaBase extends StatelessWidget {
  final String titulo;
  final String? subtitulo;
  final Widget child;

  const AppTelaBase({
    super.key,
    required this.titulo,
    required this.child,
    this.subtitulo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          titulo,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subtitulo != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: Text(
                      subtitulo!,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.text.withOpacity(0.75),
                      ),
                    ),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}