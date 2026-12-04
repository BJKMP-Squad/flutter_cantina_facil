import 'package:flutter/material.dart';

import 'venda_cores.dart';

class BotaoTrocarCliente extends StatelessWidget {
  const BotaoTrocarCliente({
    super.key,
    required this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.sync_alt, size: 18),
        label: const Text('Trocar cliente'),
        style: TextButton.styleFrom(
          foregroundColor: VendaCores.primary,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}