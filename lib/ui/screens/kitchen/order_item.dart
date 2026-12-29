import 'package:cake_baker/core/cake_baker_controller.dart';
import 'package:cake_baker/core/item/item.dart';
import 'package:cake_baker/core/order/cake_order.dart';
import 'package:cake_baker/ui/components/themable_button.dart';
import 'package:cake_baker/ui/components/themable_container.dart';
import 'package:cake_baker/ui/components/themable_progressbar.dart';
import 'package:cake_baker/ui/theme/app_theme_provider.dart';
import 'package:cake_baker/utils/format.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

class OrderItem extends StatelessWidget {
  final CakeOrder order;
  final Cake? cake;
  final VoidCallback fulfill;

  const OrderItem({super.key, required this.order, required this.cake, required this.fulfill});

  @override
  Widget build(BuildContext context) {
    final theme = AppThemeProvider.of(context);
    return ThemableContainer(
      containerTheme: theme.containers.secondarySmallScaled,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: theme.spacing.mediumLarge,
              children: [
                Text("Order For", style: theme.typography.smallBody),
                Text(
                  "${formatEng(order.amount.toDecimal())} ${cake?.name ?? "${order.cakeTier} Tier Cake"}",
                  style: theme.typography.smallBody,
                  textAlign: TextAlign.center,
                ),
                Text("Buying For", style: theme.typography.smallBody),
                Text(
                  "\$${formatEng(order.salePrice * order.amount.toDecimal())}",
                  style: theme.typography.largeBody,
                  textAlign: TextAlign.center,
                ),
                Text("Remaining Time", style: theme.typography.smallBody),
                Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: theme.sizes.orderProgressBarWidth,
                    child: ThemableProgressbar(
                      progress: order.remainingTime / order.totalTime,
                      label:
                          "${secondsToString(order.remainingTime)} remaining",
                      progressbarTheme: theme.progressbarTheme,
                      progressAnimationDuration:
                          CakeBakerLogicController.tickRate,
                      running: true,
                    ),
                  ),
                ),
                Text(
                  "Order ${order.id}",
                  style: theme.typography.verySmallBody,
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: ThemableButton(
              onPressed: fulfill,
              buttonTheme: theme.buttons.secondarySmallScaled,
              enabled: (cake?.amount ?? Decimal.zero) >= order.amount.toDecimal(),
              child: Text("Fulfill"),
            ),
          ),
        ],
      ),
    );
  }
}
