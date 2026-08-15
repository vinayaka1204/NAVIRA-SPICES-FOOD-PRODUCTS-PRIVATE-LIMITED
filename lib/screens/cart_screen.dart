import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../utils/cart_manager.dart';
import '../utils/order_helper.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    CartManager.instance.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    CartManager.instance.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartManager.instance;
    final items = cart.items;

    return Scaffold(
      backgroundColor: NaviraTheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: NaviraTheme.surface,
            title: Text(
              'MY CART',
              style: GoogleFonts.sourceSerif4(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.0,
                color: NaviraTheme.primary,
              ),
            ),
            centerTitle: true,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            actions: [
              if (items.isNotEmpty)
                TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        backgroundColor: NaviraTheme.surface,
                        title: Text('Clear Cart',
                            style: GoogleFonts.sourceSerif4(
                                color: NaviraTheme.onSurface)),
                        content: Text('Remove all items from cart?',
                            style: GoogleFonts.hankenGrotesk(
                                color: NaviraTheme.onSurfaceVariant)),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Cancel',
                                style: GoogleFonts.hankenGrotesk(
                                    color: NaviraTheme.onSurfaceVariant)),
                          ),
                          TextButton(
                            onPressed: () {
                              cart.clear();
                              Navigator.pop(context);
                            },
                            child: Text('Clear',
                                style: GoogleFonts.hankenGrotesk(
                                    color: NaviraTheme.error,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text(
                    'Clear',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      color: NaviraTheme.onSurfaceVariant,
                    ),
                  ),
                ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(color: NaviraTheme.outlineVariant, height: 1),
            ),
          ),

          if (items.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag_outlined,
                        size: 64, color: NaviraTheme.outlineVariant),
                    const SizedBox(height: 16),
                    Text(
                      'Your cart is empty',
                      style: GoogleFonts.sourceSerif4(
                        fontSize: 20,
                        color: NaviraTheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add some coffee to get started',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 14,
                        color: NaviraTheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final item = items[i];
                  return _CartItemCard(
                    item: item,
                    onQtyChanged: (qty) {
                      cart.updateQty(i, qty);
                    },
                  );
                },
                childCount: items.length,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Promo code
                    Container(
                      decoration: BoxDecoration(
                        color: NaviraTheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: NaviraTheme.outlineVariant),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              style: GoogleFonts.hankenGrotesk(
                                  fontSize: 14, color: NaviraTheme.onSurface),
                              decoration: InputDecoration(
                                hintText: 'Enter promo code',
                                hintStyle: GoogleFonts.hankenGrotesk(
                                  fontSize: 14,
                                  color: NaviraTheme.onSurfaceVariant,
                                ),
                                prefixIcon: Icon(Icons.discount_outlined,
                                    color: NaviraTheme.onSurfaceVariant,
                                    size: 18),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 14),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Try code: NAVIRA-VINAYAKA-50')),
                              );
                            },
                            child: Text(
                              'Apply',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: NaviraTheme.caramel,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Order Summary
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: NaviraTheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: NaviraTheme.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          _SummaryRow('Subtotal',
                              '₹${cart.subtotal.toStringAsFixed(0)}'),
                          const SizedBox(height: 8),
                          _SummaryRow(
                              'Delivery', '₹${cart.delivery.toStringAsFixed(0)}'),
                          const SizedBox(height: 12),
                          Divider(
                              color: NaviraTheme.outlineVariant, height: 1),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Text(
                                'Total',
                                style: GoogleFonts.sourceSerif4(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: NaviraTheme.onSurface,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '₹${cart.total.toStringAsFixed(0)}',
                                style: GoogleFonts.sourceSerif4(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: NaviraTheme.tertiaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          OrderHelper.showOrderOptionsModal(
                            context: context,
                            orderTitle:
                                'Cart Checkout (${items.length} items)',
                            itemDetails: cart.itemSummary,
                            totalPrice: cart.total.toStringAsFixed(0),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: NaviraTheme.caramel,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'PROCEED TO CHECKOUT',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock_rounded,
                            size: 12, color: NaviraTheme.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          'Secure checkout',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 12,
                            color: NaviraTheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  final ValueChanged<int> onQtyChanged;

  const _CartItemCard({required this.item, required this.onQtyChanged});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.key),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        color: NaviraTheme.error.withOpacity(0.1),
        child: Icon(Icons.delete_outline_rounded,
            color: NaviraTheme.error, size: 28),
      ),
      onDismissed: (_) => onQtyChanged(0),
      child: Container(
        margin: const EdgeInsets.fromLTRB(24, 12, 24, 0),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: NaviraTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: NaviraTheme.outlineVariant),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 72,
                height: 72,
                child: Image.network(
                  item.product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: NaviraTheme.surfaceContainerHigh,
                    child: Icon(Icons.local_cafe_rounded,
                        color: NaviraTheme.outlineVariant),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    style: GoogleFonts.sourceSerif4(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: NaviraTheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item.size} · ${item.grind}',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      color: NaviraTheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        '₹${item.product.price.toStringAsFixed(0)}',
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.tertiaryContainer,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: NaviraTheme.outlineVariant),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            GestureDetector(
                              onTap: () => onQtyChanged(item.qty - 1),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                child: Icon(
                                  item.qty == 1
                                      ? Icons.delete_outline_rounded
                                      : Icons.remove_rounded,
                                  size: 16,
                                  color: item.qty == 1
                                      ? NaviraTheme.error
                                      : NaviraTheme.onSurface,
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '${item.qty}',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: NaviraTheme.onSurface,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => onQtyChanged(item.qty + 1),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                child: Icon(Icons.add_rounded,
                                    size: 16, color: NaviraTheme.onSurface),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 14,
            color: NaviraTheme.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: NaviraTheme.onSurface,
          ),
        ),
      ],
    );
  }
}
