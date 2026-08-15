import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../models/product.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleOrders = [
      {
        'id': 'NAV-94821',
        'date': '06 Aug 2026',
        'status': 'Delivered',
        'statusColor': NaviraTheme.forestGreen,
        'items': [sampleProducts[0], sampleProducts[1]],
        'total': 735.00,
        'address': 'Shanivarsanthe, Somwarpet (TQ), Kodagu (Dist)',
      },
      {
        'id': 'NAV-88102',
        'date': '28 Jul 2026',
        'status': 'Delivered',
        'statusColor': NaviraTheme.forestGreen,
        'items': [sampleProducts[2]],
        'total': 490.00,
        'address': 'Shanivarsanthe, Somwarpet (TQ), Kodagu (Dist)',
      },
      {
        'id': 'NAV-73019',
        'date': '12 Jun 2026',
        'status': 'Delivered',
        'statusColor': NaviraTheme.forestGreen,
        'items': [sampleProducts[3], sampleProducts[4]],
        'total': 840.00,
        'address': 'Bengaluru, Karnataka',
      },
    ];

    return Scaffold(
      backgroundColor: NaviraTheme.surface,
      appBar: AppBar(
        backgroundColor: NaviraTheme.surface,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: NaviraTheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'MY ORDERS',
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
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(color: NaviraTheme.outlineVariant, height: 1),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: sampleOrders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final order = sampleOrders[index];
          final items = order['items'] as List<Product>;
          final statusColor = order['statusColor'] as Color;

          return Container(
            decoration: BoxDecoration(
              color: NaviraTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: NaviraTheme.outlineVariant),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: NaviraTheme.surfaceContainerHigh.withOpacity(0.5),
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ORDER #${order['id']}',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: NaviraTheme.onSurface,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Placed on ${order['date']}',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(100),
                          border:
                              Border.all(color: statusColor.withOpacity(0.4)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle_rounded,
                                size: 12, color: statusColor),
                            const SizedBox(width: 4),
                            Text(
                              order['status'] as String,
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Items list
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      ...items.map((prod) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    prod.imageUrl,
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 50,
                                      height: 50,
                                      color: NaviraTheme.surfaceContainer,
                                      child: Icon(Icons.local_cafe_rounded,
                                          color: NaviraTheme.caramel),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        prod.name,
                                        style: GoogleFonts.sourceSerif4(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: NaviraTheme.onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Qty: 1 · ${prod.roastLevel}',
                                        style: GoogleFonts.hankenGrotesk(
                                          fontSize: 12,
                                          color: NaviraTheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '₹${prod.price.toInt()}',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: NaviraTheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          )),
                      const Divider(height: 16),
                      // Delivery address summary
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,
                              size: 14, color: NaviraTheme.onSurfaceVariant),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Delivered to: ${order['address']}',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                color: NaviraTheme.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Total & Action button
                      Row(
                        children: [
                          Text(
                            'Total Amount: ',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 13,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            '₹${(order['total'] as double).toStringAsFixed(0)}',
                            style: GoogleFonts.sourceSerif4(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: NaviraTheme.primary,
                            ),
                          ),
                          const Spacer(),
                          OutlinedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Items re-added to cart!',
                                    style: GoogleFonts.hankenGrotesk(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  backgroundColor: NaviraTheme.forestGreen,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor: NaviraTheme.caramel,
                              side: BorderSide(color: NaviraTheme.caramel),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            icon: const Icon(Icons.refresh_rounded, size: 14),
                            label: Text(
                              'Reorder',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
