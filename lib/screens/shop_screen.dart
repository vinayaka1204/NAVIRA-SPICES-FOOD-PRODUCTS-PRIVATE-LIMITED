import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';
import '../models/product.dart';
import 'product_detail_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _selectedFilter = 0;
  bool _isGridView = true;
  String _searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _headerElevated = false;

  final List<String> _filters = [
    'All Products',
    'Arabica Beans',
    'Robusta Beans',
    'Filter Coffee',
    'Whole Beans',
    'Green Coffee',
    'Spices',
    'Below ₹500',
  ];

  List<Product> get _filteredProducts {
    List<Product> products = List.from(sampleProducts);
    if (_searchQuery.isNotEmpty) {
      products = products
          .where((p) =>
              p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.origin.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    switch (_selectedFilter) {
      case 1: // Arabica
        return products.where((p) => p.chicory == '0%').toList();
      case 2: // Robusta
        return products.where((p) => p.roastLevel == 'Medium').toList();
      case 3: // Filter Coffee
        return products.where((p) => p.chicory != '0%').toList();
      case 4: // Whole Beans
        return products.where((p) => p.grinds.contains('Whole Bean')).toList();
      case 5: // Green Coffee
        return products.where((p) => p.roastLevel == 'Light').toList();
      case 7: // Below ₹500
        return products.where((p) => p.price < 500).toList();
      default:
        return products;
    }
  }

  Future<void> _contactWhatsApp() async {
    final Uri url = Uri.parse('https://wa.me/917975725515');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch WhatsApp')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final elevated = _scrollController.offset > 10;
      if (elevated != _headerElevated) {
        setState(() => _headerElevated = elevated);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // App Bar with Logo
          SliverAppBar(
            pinned: true,
            backgroundColor: NaviraTheme.surface,
            elevation: _headerElevated ? 2 : 0,
            surfaceTintColor: Colors.transparent,
            expandedHeight: 0,
            title: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: 36,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      controller: _searchCtrl,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      style: GoogleFonts.hankenGrotesk(
                          fontSize: 13, color: NaviraTheme.onSurface),
                      decoration: InputDecoration(
                        hintText: 'Search coffee, spices...',
                        hintStyle: GoogleFonts.hankenGrotesk(
                          fontSize: 13,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                        prefixIcon: Icon(Icons.search_rounded,
                            color: NaviraTheme.onSurfaceVariant, size: 18),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _contactWhatsApp,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF25D366),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.chat_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(color: NaviraTheme.outlineVariant, height: 1),
            ),
          ),

          // Hero Banner
          SliverToBoxAdapter(child: _HeroBanner()),

          // Location strip + product count
          SliverToBoxAdapter(
            child: Container(
              color: NaviraTheme.surface,
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      final Uri url = Uri.parse(
                          'https://www.google.com/maps/search/?api=1&query=Bengaluru+Karnataka+Coffee+Market');
                      await launchUrl(url, mode: LaunchMode.externalApplication);
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.location_on_rounded,
                            size: 15, color: Color(0xFFEA4335)),
                        const SizedBox(width: 4),
                        Text(
                          'Bengaluru, Karnataka',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: NaviraTheme.onSurface,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.open_in_new_rounded,
                            size: 11, color: NaviraTheme.onSurfaceVariant),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_filteredProducts.length} products',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      color: NaviraTheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Filter Bar
          SliverPersistentHeader(
            pinned: true,
            delegate: _FilterBarDelegate(
              filters: _filters,
              selectedFilter: _selectedFilter,
              isGridView: _isGridView,
              onFilterChanged: (i) =>
                  setState(() => _selectedFilter = i),
              onToggleView: () =>
                  setState(() => _isGridView = !_isGridView),
            ),
          ),

          // Products
          if (_filteredProducts.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off_rounded,
                        size: 64, color: NaviraTheme.outlineVariant),
                    const SizedBox(height: 16),
                    Text(
                      'No products found',
                      style: GoogleFonts.sourceSerif4(
                        fontSize: 20,
                        color: NaviraTheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else if (_isGridView)
            SliverPadding(
              padding: const EdgeInsets.all(12),
              sliver: SliverGrid(
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.58,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = _filteredProducts[index];
                    return _GridProductCard(
                      product: product,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductDetailScreen(product: product),
                        ),
                      ),
                      onWhatsApp: _contactWhatsApp,
                    );
                  },
                  childCount: _filteredProducts.length,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.all(12),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = _filteredProducts[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ListProductCard(
                        product: product,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product),
                          ),
                        ),
                        onWhatsApp: _contactWhatsApp,
                      ),
                    );
                  },
                  childCount: _filteredProducts.length,
                ),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ─────────────── Filter Bar Persistent Header ───────────────

class _FilterBarDelegate extends SliverPersistentHeaderDelegate {
  final List<String> filters;
  final int selectedFilter;
  final bool isGridView;
  final ValueChanged<int> onFilterChanged;
  final VoidCallback onToggleView;

  _FilterBarDelegate({
    required this.filters,
    required this.selectedFilter,
    required this.isGridView,
    required this.onFilterChanged,
    required this.onToggleView,
  });

  @override
  double get minExtent => 52;
  @override
  double get maxExtent => 52;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      height: 52,
      color: NaviraTheme.surface,
      child: Row(
        children: [
          // Filter icon
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Icon(Icons.tune_rounded,
                size: 20, color: NaviraTheme.onSurfaceVariant),
          ),
          // Scrollable filter chips
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              itemCount: filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final selected = i == selectedFilter;
                return GestureDetector(
                  onTap: () => onFilterChanged(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: selected
                          ? NaviraTheme.primary
                          : const Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: selected
                            ? NaviraTheme.primary
                            : const Color(0xFFDDDDDD),
                      ),
                    ),
                    child: Text(
                      filters[i],
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : NaviraTheme.onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Grid/List toggle
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: onToggleView,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded,
                  size: 20,
                  color: NaviraTheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_FilterBarDelegate oldDelegate) => true;
}

// ─────────────── Grid Product Card ───────────────

class _GridProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onWhatsApp;

  const _GridProductCard({
    required this.product,
    required this.onTap,
    required this.onWhatsApp,
  });

  @override
  State<_GridProductCard> createState() => _GridProductCardState();
}

class _GridProductCardState extends State<_GridProductCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.97).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final discount = p.originalPrice > 0
        ? ((p.originalPrice - p.price) / p.originalPrice * 100).round()
        : 0;

    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        p.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: NaviraTheme.surfaceContainerHigh,
                          child: Icon(Icons.local_cafe_rounded,
                              size: 40, color: NaviraTheme.outlineVariant),
                        ),
                      ),
                      // Badge row
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (p.isArtisanal)
                              _Badge('✦ ARTISANAL',
                                  NaviraTheme.forestGreen),
                            if (p.rating >= 4.8) ...[
                              const SizedBox(height: 4),
                              _Badge('BEST SELLER', NaviraTheme.caramel),
                            ],
                          ],
                        ),
                      ),
                      if (discount > 0)
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE53935),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '-$discount%',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      // Rating
                      Row(
                        children: [
                          ...List.generate(
                            5,
                            (i) => Icon(
                              i < p.rating.floor()
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              size: 11,
                              color: NaviraTheme.caramel,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${p.rating} (${p.reviewCount})',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 10,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Specs
                      _SpecChip('${p.origin} · ${p.roastLevel}'),
                      const SizedBox(height: 6),
                      // Price
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '₹${p.price.toStringAsFixed(0)}',
                            style: GoogleFonts.sourceSerif4(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: NaviraTheme.tertiaryContainer,
                            ),
                          ),
                          if (p.originalPrice > 0) ...[
                            const SizedBox(width: 4),
                            Text(
                              '₹${p.originalPrice.toStringAsFixed(0)}',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 11,
                                color: NaviraTheme.onSurfaceVariant,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(
                        'per 250g pack',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 10,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      // Trust row
                      Row(
                        children: [
                          Icon(Icons.verified_rounded,
                              size: 12, color: NaviraTheme.forestGreen),
                          const SizedBox(width: 3),
                          Text(
                            'Verified Seller',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: NaviraTheme.forestGreen,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '98% response',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 9,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Contact button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: widget.onWhatsApp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF25D366),
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Contact Supplier',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────── List Product Card ───────────────

class _ListProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onWhatsApp;

  const _ListProductCard({
    required this.product,
    required this.onTap,
    required this.onWhatsApp,
  });

  @override
  Widget build(BuildContext context) {
    final p = product;
    final discount = p.originalPrice > 0
        ? ((p.originalPrice - p.price) / p.originalPrice * 100).round()
        : 0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  child: SizedBox(
                    width: 130,
                    height: 130,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          p.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: NaviraTheme.surfaceContainerHigh,
                            child: Icon(Icons.local_cafe_rounded,
                                size: 40,
                                color: NaviraTheme.outlineVariant),
                          ),
                        ),
                        if (discount > 0)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE53935),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '-$discount%',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                // Content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Badges
                        Row(
                          children: [
                            if (p.isArtisanal)
                              _Badge('ARTISANAL', NaviraTheme.forestGreen),
                            if (p.rating >= 4.8) ...[
                              const SizedBox(width: 4),
                              _Badge('BEST SELLER', NaviraTheme.caramel),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          p.name,
                          style: GoogleFonts.sourceSerif4(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: NaviraTheme.onSurface,
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: 4),
                        // Specs table
                        _SpecTableRow('Origin', p.origin),
                        _SpecTableRow('Roast', p.roastLevel),
                        _SpecTableRow('Notes', p.notes),
                        const SizedBox(height: 6),
                        // Price
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '₹${p.price.toStringAsFixed(0)}',
                              style: GoogleFonts.sourceSerif4(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: NaviraTheme.tertiaryContainer,
                              ),
                            ),
                            if (p.originalPrice > 0) ...[
                              const SizedBox(width: 6),
                              Text(
                                '₹${p.originalPrice.toStringAsFixed(0)}',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: NaviraTheme.onSurfaceVariant,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          ],
                        ),
                        Text(
                          'per 250g pack',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 10,
                            color: NaviraTheme.onSurfaceVariant,
                          ),
                        ),
                        // Rating
                        Row(
                          children: [
                            ...List.generate(
                              5,
                              (i) => Icon(
                                i < p.rating.floor()
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                size: 12,
                                color: NaviraTheme.caramel,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${p.rating} (${p.reviewCount})',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 11,
                                color: NaviraTheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Bottom action row
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8F8),
                borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(12)),
                border: Border(
                  top: BorderSide(
                      color: NaviraTheme.outlineVariant.withOpacity(0.5)),
                ),
              ),
              child: Row(
                children: [
                  // Seller info
                  Icon(Icons.storefront_rounded,
                      size: 13, color: NaviraTheme.onSurfaceVariant),
                  const SizedBox(width: 4),
                  Text(
                    'Navira Spices & Coffee, Bengaluru',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 11,
                      color: NaviraTheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  // WhatsApp button
                  GestureDetector(
                    onTap: onWhatsApp,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.chat_rounded,
                              size: 13, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(
                            'Contact',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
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

// ─────────────── Hero Banner ───────────────

class _HeroBanner extends StatefulWidget {
  @override
  State<_HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends State<_HeroBanner> {
  final PageController _pageCtrl = PageController();
  int _page = 0;

  final List<Map<String, dynamic>> _banners = [
    {
      'title': 'Pure Coorg Arabica',
      'subtitle': 'Freshly Roasted · Single Origin',
      'tag': 'NEW HARVEST 2026',
      'colors': [const Color(0xFF1A0A05), const Color(0xFF3D2005)],
    },
    {
      'title': 'Traditional Filter Coffee',
      'subtitle': '100% Natural · No Preservatives',
      'tag': 'ARTISANAL BLEND',
      'colors': [const Color(0xFF1C2B1E), const Color(0xFF2E4A35)],
    },
    {
      'title': 'Price: ₹200–₹720/kg',
      'subtitle': 'Wholesale & Retail Available',
      'tag': 'BEST PRICE BENGALURU',
      'colors': [const Color(0xFF2F1500), const Color(0xFF5C3010)],
    },
  ];

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (p) => setState(() => _page = p),
            itemCount: _banners.length,
            itemBuilder: (context, i) {
              final b = _banners[i];
              return Container(
                margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: b['colors'] as List<Color>,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    // Logo watermark
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Opacity(
                        opacity: 0.15,
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 60,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: NaviraTheme.caramel.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                  color:
                                      NaviraTheme.caramel.withOpacity(0.5)),
                            ),
                            child: Text(
                              b['tag'] as String,
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                color: NaviraTheme.caramel,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            b['title'] as String,
                            style: GoogleFonts.sourceSerif4(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            b['subtitle'] as String,
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _page ? 20 : 6,
              height: 4,
              decoration: BoxDecoration(
                color: i == _page
                    ? NaviraTheme.caramel
                    : NaviraTheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────── Helper widgets ───────────────

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: GoogleFonts.hankenGrotesk(
          fontSize: 8,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _SpecChip extends StatelessWidget {
  final String text;
  const _SpecChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: GoogleFonts.hankenGrotesk(
          fontSize: 10,
          color: NaviraTheme.onSurfaceVariant,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _SpecTableRow extends StatelessWidget {
  final String label;
  final String value;
  const _SpecTableRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: Text(
              label,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(': ', style: GoogleFonts.hankenGrotesk(fontSize: 10, color: NaviraTheme.onSurfaceVariant)),
          Text(
            value,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 10,
              color: NaviraTheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
