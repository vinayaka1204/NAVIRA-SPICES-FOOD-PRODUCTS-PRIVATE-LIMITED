import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../models/product.dart';
import '../utils/cart_manager.dart';
import '../utils/order_helper.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with TickerProviderStateMixin {
  String _selectedSize = '250g';
  String _selectedGrind = 'Fine Grind';
  int _quantity = 1;

  late AnimationController _cartBtnCtrl;
  late Animation<double> _cartBtnScale;
  bool _addedToCart = false;

  // Accordion state
  bool _sourcing = true;
  bool _organic = false;
  bool _grinding = false;

  @override
  void initState() {
    super.initState();
    _selectedSize = widget.product.sizes.first;
    _selectedGrind = widget.product.grinds.first;

    _cartBtnCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _cartBtnScale = Tween<double>(begin: 1.0, end: 0.95).animate(
        CurvedAnimation(parent: _cartBtnCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _cartBtnCtrl.dispose();
    super.dispose();
  }

  void _addToCart() async {
    _cartBtnCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 150));
    _cartBtnCtrl.reverse();
    // Actually add to the global cart
    CartManager.instance.addItem(
      product: widget.product,
      size: _selectedSize,
      grind: _selectedGrind,
      qty: _quantity,
    );
    setState(() => _addedToCart = true);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.product.name} added to cart!',
              style: const TextStyle(color: Colors.white)),
          backgroundColor: NaviraTheme.forestGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          duration: const Duration(seconds: 2),
        ),
      );
    }
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _addedToCart = false);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final discount = p.originalPrice > 0
        ? ((p.originalPrice - p.price) / p.originalPrice * 100).round()
        : 0;

    return Scaffold(
      backgroundColor: NaviraTheme.surface,
      body: CustomScrollView(
        slivers: [
          // App Bar with product image
          SliverAppBar(
            expandedHeight: 340,
            pinned: true,
            backgroundColor: NaviraTheme.surface,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: NaviraTheme.surface.withOpacity(0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: NaviraTheme.outlineVariant),
                ),
                child: const Icon(Icons.arrow_back_rounded,
                    color: NaviraTheme.onSurface, size: 20),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: NaviraTheme.surface.withOpacity(0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: NaviraTheme.outlineVariant),
                ),
                child: IconButton(
                  icon: const Icon(Icons.favorite_border_rounded,
                      color: NaviraTheme.onSurface, size: 20),
                  onPressed: () {},
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: NaviraTheme.surfaceContainerLow,
                child: Image.network(
                  p.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: NaviraTheme.surfaceContainerHigh,
                    child: Icon(Icons.local_cafe_rounded,
                        size: 80, color: NaviraTheme.outlineVariant),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Origin badge
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: NaviraTheme.outlineVariant),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.eco_outlined,
                                    size: 12,
                                    color: NaviraTheme.onSurfaceVariant),
                                const SizedBox(width: 4),
                                Text(
                                  'SINGLE ORIGIN · ${p.origin.toUpperCase()}',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.8,
                                    color: NaviraTheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (discount > 0) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: NaviraTheme.caramel.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '$discount% OFF',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: NaviraTheme.caramel,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        p.name,
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.primary,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        p.description,
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 15,
                          color: NaviraTheme.onSurfaceVariant,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Price row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '₹${p.price.toStringAsFixed(0)}',
                            style: GoogleFonts.sourceSerif4(
                              fontSize: 28,
                              fontWeight: FontWeight.w600,
                              color: NaviraTheme.tertiaryContainer,
                            ),
                          ),
                          if (p.originalPrice > 0) ...[
                            const SizedBox(width: 10),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 2),
                              child: Text(
                                '₹${p.originalPrice.toStringAsFixed(0)}',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 16,
                                  color: NaviraTheme.onSurfaceVariant,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ),
                          ],
                          const Spacer(),
                          // Rating
                          Row(
                            children: [
                              Icon(Icons.star_rounded,
                                  size: 18, color: NaviraTheme.caramel),
                              const SizedBox(width: 3),
                              Text(
                                '${p.rating}',
                                style: GoogleFonts.hankenGrotesk(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: NaviraTheme.onSurface),
                              ),
                              Text(
                                ' (${p.reviewCount})',
                                style: GoogleFonts.hankenGrotesk(
                                    fontSize: 13,
                                    color: NaviraTheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Divider(color: NaviraTheme.outlineVariant, height: 1),

                // Spec Grid
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 32,
                    mainAxisSpacing: 16,
                    childAspectRatio: 3.5,
                    children: [
                      _SpecCell('ROAST LEVEL', p.roastLevel),
                      _SpecCell('ORIGIN', p.origin),
                      _SpecCell('CHICORY', p.chicory),
                      _SpecCell('TASTING NOTES', p.notes.isEmpty ? 'Classic' : p.notes),
                    ],
                  ),
                ),

                Divider(color: NaviraTheme.outlineVariant, height: 1),

                // Size Selector
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SELECT SIZE',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: p.sizes.map((size) {
                          final selected = size == _selectedSize;
                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedSize = size),
                              child: AnimatedContainer(
                                duration:
                                    const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? NaviraTheme.primary
                                      : NaviraTheme.surface,
                                  borderRadius:
                                      BorderRadius.circular(100),
                                  border: Border.all(
                                    color: selected
                                        ? NaviraTheme.primary
                                        : NaviraTheme.outlineVariant,
                                  ),
                                ),
                                child: Text(
                                  size,
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: selected
                                        ? NaviraTheme.onPrimary
                                        : NaviraTheme.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'GRIND TYPE',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: p.grinds.map((grind) {
                          final selected = grind == _selectedGrind;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedGrind = grind),
                            child: AnimatedContainer(
                              duration:
                                  const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: selected
                                    ? NaviraTheme.primaryContainer
                                    : NaviraTheme.surfaceContainer,
                                borderRadius:
                                    BorderRadius.circular(100),
                                border: Border.all(
                                  color: selected
                                      ? NaviraTheme.primaryContainer
                                      : NaviraTheme.outlineVariant,
                                ),
                              ),
                              child: Text(
                                grind,
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: selected
                                      ? NaviraTheme.onPrimaryContainer
                                      : NaviraTheme.onSurface,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Divider(color: NaviraTheme.outlineVariant, height: 1),

                // Accordion
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      _AccordionItem(
                        title: 'Sourcing Transparency',
                        isOpen: _sourcing,
                        onToggle: () =>
                            setState(() => _sourcing = !_sourcing),
                        content:
                            'Sourced directly from the shade-grown estates of Coorg. We maintain a direct-trade relationship ensuring fair compensation and sustainable practices. The beans are hand-picked during peak harvest.',
                      ),
                      _AccordionItem(
                        title: 'Organic Cultivation',
                        isOpen: _organic,
                        onToggle: () =>
                            setState(() => _organic = !_organic),
                        content:
                            'Cultivated without synthetic fertilizers or pesticides. The estate utilizes natural compost and intercropping with pepper and cardamom plants to naturally enrich the soil.',
                      ),
                      _AccordionItem(
                        title: 'Homemade Grinding Methods',
                        isOpen: _grinding,
                        onToggle: () =>
                            setState(() => _grinding = !_grinding),
                        content:
                            'For the authentic experience, we recommend using a traditional brass filter. The 80/20 blend is optimized for slow extraction. The chicory adds body and deep color.',
                        hasDivider: false,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                Divider(color: NaviraTheme.outlineVariant, height: 1),

                // Reviews Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Customer Reviews',
                            style: GoogleFonts.sourceSerif4(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: NaviraTheme.primary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'See all',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: NaviraTheme.caramel,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Rating Summary
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: NaviraTheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: NaviraTheme.outlineVariant),
                        ),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  '${p.rating}',
                                  style: GoogleFonts.sourceSerif4(
                                    fontSize: 44,
                                    fontWeight: FontWeight.w700,
                                    color: NaviraTheme.tertiaryContainer,
                                  ),
                                ),
                                Row(
                                  children: List.generate(
                                    5,
                                    (i) => Icon(
                                      i < p.rating.floor()
                                          ? Icons.star_rounded
                                          : (i < p.rating
                                              ? Icons.star_half_rounded
                                              : Icons.star_outline_rounded),
                                      size: 16,
                                      color: NaviraTheme.caramel,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${p.reviewCount} REVIEWS',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                    color: NaviraTheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 24),
                            Container(
                                width: 1,
                                height: 80,
                                color: NaviraTheme.outlineVariant),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Column(
                                children: [
                                  _RatingBar(stars: 5, percent: 0.88),
                                  _RatingBar(stars: 4, percent: 0.08),
                                  _RatingBar(stars: 3, percent: 0.03),
                                  _RatingBar(stars: 2, percent: 0.01),
                                  _RatingBar(stars: 1, percent: 0.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Review Cards
                      _ReviewCard(
                        name: 'Priya S.',
                        location: 'Bengaluru',
                        rating: 5,
                        isVerified: true,
                        text:
                            'Absolutely incredible. This is the exact flavor I remember from my grandmother\'s kitchen. The aroma when you open the bag is potent, and the decoction comes out thick and rich every single time.',
                        helpful: 12,
                      ),
                      const SizedBox(height: 16),
                      _ReviewCard(
                        name: 'Rahul Menon',
                        location: 'Chennai',
                        rating: 4,
                        isVerified: true,
                        text:
                            'Solid coffee. Good packaging that keeps it fresh. It\'s a bit finer grind than I usually get, so it takes a little longer to drip, but the resulting cup is very strong and satisfying.',
                        helpful: 4,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // Bottom CTA
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        decoration: BoxDecoration(
          color: NaviraTheme.surface,
          border: Border(
              top: BorderSide(color: NaviraTheme.outlineVariant)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Quantity
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: NaviraTheme.outlineVariant),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      if (_quantity > 1)
                        setState(() => _quantity--);
                    },
                    icon: const Icon(Icons.remove_rounded, size: 16),
                    color: NaviraTheme.onSurface,
                  ),
                  Text(
                    '$_quantity',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: NaviraTheme.onSurface,
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() => _quantity++),
                    icon: const Icon(Icons.add_rounded, size: 16),
                    color: NaviraTheme.onSurface,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ScaleTransition(
                scale: _cartBtnScale,
                child: ElevatedButton.icon(
                  onPressed: _addToCart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _addedToCart
                        ? NaviraTheme.forestGreen
                        : NaviraTheme.caramel,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  icon: Icon(_addedToCart
                      ? Icons.check_rounded
                      : Icons.shopping_cart_outlined,
                      size: 18),
                  label: Text(
                    _addedToCart
                        ? 'ADDED!'
                        : 'ADD TO CART · $_selectedSize',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  final total = (p.price * _quantity).toStringAsFixed(0);
                  final details = '• ${p.name}\n• Size: $_selectedSize | Grind: $_selectedGrind\n• Qty: $_quantity\n• Price per pack: ₹${p.price.toStringAsFixed(0)}';
                  OrderHelper.showOrderOptionsModal(
                    context: context,
                    orderTitle: p.name,
                    itemDetails: details,
                    totalPrice: total,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: NaviraTheme.forestGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                icon: const Icon(Icons.flash_on_rounded, size: 18),
                label: Text(
                  'ORDER NOW',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecCell extends StatelessWidget {
  final String label;
  final String value;

  const _SpecCell(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: NaviraTheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 3),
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

class _AccordionItem extends StatelessWidget {
  final String title;
  final bool isOpen;
  final VoidCallback onToggle;
  final String content;
  final bool hasDivider;

  const _AccordionItem({
    required this.title,
    required this.isOpen,
    required this.onToggle,
    required this.content,
    this.hasDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onToggle,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.sourceSerif4(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: NaviraTheme.primary,
                    ),
                  ),
                ),
                AnimatedRotation(
                  duration: const Duration(milliseconds: 250),
                  turns: isOpen ? 0.5 : 0.0,
                  child: Icon(Icons.expand_more_rounded,
                      color: NaviraTheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              content,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 14,
                color: NaviraTheme.onSurfaceVariant,
                height: 1.6,
              ),
            ),
          ),
          secondChild: const SizedBox(height: 0),
          crossFadeState:
              isOpen ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: const Duration(milliseconds: 250),
        ),
        if (hasDivider)
          Divider(color: NaviraTheme.outlineVariant, height: 1),
      ],
    );
  }
}

class _RatingBar extends StatelessWidget {
  final int stars;
  final double percent;

  const _RatingBar({required this.stars, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(
            '$stars',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: NaviraTheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percent,
                backgroundColor: NaviraTheme.outlineVariant,
                color: NaviraTheme.caramel,
                minHeight: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String location;
  final int rating;
  final bool isVerified;
  final String text;
  final int helpful;

  const _ReviewCard({
    required this.name,
    required this.location,
    required this.rating,
    required this.isVerified,
    required this.text,
    required this.helpful,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NaviraTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: NaviraTheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: NaviraTheme.secondaryContainer,
                child: Text(
                  name[0],
                  style: GoogleFonts.sourceSerif4(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: NaviraTheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: NaviraTheme.onSurface,
                      ),
                    ),
                    if (isVerified)
                      Row(
                        children: [
                          Icon(Icons.verified_rounded,
                              size: 11, color: NaviraTheme.surfaceTint),
                          const SizedBox(width: 3),
                          Text(
                            'Verified $location Buyer',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: NaviraTheme.surfaceTint,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < rating ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 14,
                    color: NaviraTheme.caramel,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 13,
              color: NaviraTheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 12),
          Divider(
              color: NaviraTheme.outlineVariant,
              height: 1,
              thickness: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: Row(
                  children: [
                    Icon(Icons.thumb_up_outlined,
                        size: 14, color: NaviraTheme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Text(
                      'Helpful ($helpful)',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: NaviraTheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                'Reply',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: NaviraTheme.caramel,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
