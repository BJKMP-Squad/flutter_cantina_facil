import 'package:material_ui/material_ui.dart';

import 'app_empty_state.dart';
import 'app_purchase_card.dart';
import 'models/purchase_card_data.dart';

/// Lista vertical de compras, com estado vazio embutido.
///
/// Os estados de loading/erro ficam na página, que tem o `AsyncValue`.
class AppPurchaseList extends StatelessWidget {
  const AppPurchaseList({
    super.key,
    required this.items,
    this.emptyTitle = 'Nenhuma compra',
    this.emptyMessage = 'As compras aparecerão aqui.',
  });

  final List<PurchaseCardData> items;
  final String emptyTitle;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return AppEmptyState(
        icon: Icons.receipt_long_outlined,
        title: emptyTitle,
        message: emptyMessage,
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            AppPurchaseCard(data: items[index]),
            if (index < items.length - 1) const Divider(height: 1),
          ],
        );
      },
    );
  }
}
