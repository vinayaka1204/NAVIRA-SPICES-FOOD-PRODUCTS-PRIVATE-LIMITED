import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  late List<Product> _wishlistItems;

  @override
  void initState() {
    super.initState();
    _wishlistItems = [
      sampleProducts[0],
      sampleProducts[2],
      sampleProducts[4],
      sampleProducts[6],
      sampleProducts[8],
      sampleProducts[10],
      sampleProducts[12],
      sampleProducts[14],
      sampleProducts[16],
    ];
  }

  void _removeItem(int index) {
    final removed = _wishlistItems.removeAt(index);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removed.name} removed from wishlist'),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: NaviraTheme.caramel,
          onPressed: () {
            setState(() => _wishlistItems.insert(index, removed));
          },
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NaviraTheme.surface,
      appBar: AppBar(
        backgroundColor: NaviraTheme.surface,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: NaviraTheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'WISHLIST (${_wishlistItems.length})',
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
      body: _wishlistItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border_rounded,
                      size: 64, color: NaviraTheme.outlineVariant),
                  const SizedBox(height: 16),
                  Text(
                    'Your wishlist is empty',
                    style: GoogleFonts.sourceSerif4(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: NaviraTheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Save your favorite Coorg blends to order later',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      color: NaviraTheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.52,
              ),
              itemCount: _wishlistItems.length,
              itemBuilder: (context, index) {
                final product = _wishlistItems[index];
                return Stack(
                  children: [
                    ProductCard(
                      product: product,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailScreen(product: product),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: GestureDetector(
                        onTap: () => _removeItem(index),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            size: 16,
                            color: Color(0xFFE53935),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
