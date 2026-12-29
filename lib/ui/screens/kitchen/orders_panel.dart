import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/components/themable_scrollview.dart';
import 'package:cake_baker/ui/screens/kitchen/order_item.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:material_ui/material_ui.dart';

class OrdersPanel extends StatelessWidget {
  final Map<int, Cake> cakes;
  final List<CakeOrder> orders;
  final double? remainingTimeUntilNextOrder;
  final Function(CakeOrder) fulfillOrder;

  const OrdersPanel({
    super.key,
    required this.cakes,
    required this.orders,
    required this.remainingTimeUntilNextOrder,
    required this.fulfillOrder,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    return Expanded(
      child: ThemableContainer(
        containerTheme: theme.containers.primaryLargeScaled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: theme.spacing.large,
          children: [
            Text(
              "Orders",
              style: theme.typography.subtitle.merge(
                const TextStyle(decoration: TextDecoration.underline),
              ),
              textAlign: TextAlign.center,
            ),
            Expanded(
              child: Align(
                alignment: orders.isNotEmpty
                    ? Alignment.topCenter
                    : Alignment.center,
                child: orders.isNotEmpty
                    ? ThemableScrollView(
                        scrollDirection: Axis.vertical,
                        sideSpace:
                            theme.containers.primaryLargeScaled.padding.right,
                        child: Column(
                          spacing: theme.spacing.large,
                          children: orders.map((order) {
                            return OrderItem(
                              order: order,
                              cake: cakes[order.cakeTier],
                              fulfill: () => fulfillOrder(order),
                            );
                          }).toList(),
                        ),
                      )
                    : Text(
                        remainingTimeUntilNextOrder == null
                            ? "Bake a cake to get orders"
                            : "${secondsToString(remainingTimeUntilNextOrder!)} until next order",
                        style: theme.typography.mediumBody,
                        textAlign: TextAlign.center,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
