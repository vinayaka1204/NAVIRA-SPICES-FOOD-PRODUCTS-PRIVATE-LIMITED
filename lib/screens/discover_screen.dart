import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class DiscoverScreen extends StatefulWidget {
  final VoidCallback? onExploreCollection;

  const DiscoverScreen({super.key, this.onExploreCollection});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  Future<void> _openGoogleMaps(String regionName, String query) async {
    final Uri url = Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Could not open Google Maps for $regionName')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NaviraTheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: NaviraTheme.surface,
            title: Text(
              'DISCOVER BLENDS',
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
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Feature banner with rich coffee background image & no overflow
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Stack(
                      children: [
                        // Background image: Rich Coorg Coffee Beans
                        Positioned.fill(
                          child: Image.network(
                            'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?w=800&q=80',
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              'assets/images/hero_banner.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // Gradient Overlay for ultra contrast and text legibility
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withOpacity(0.35),
                                  Colors.black.withOpacity(0.85),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Content Container with responsive padding
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: NaviraTheme.caramel.withOpacity(0.35),
                                  borderRadius: BorderRadius.circular(100),
                                  border: Border.all(
                                      color: NaviraTheme.caramel
                                          .withOpacity(0.7)),
                                ),
                                child: Text(
                                  'EDITOR\'S PICK',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.5,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'The Art of\nFilter Coffee',
                                style: GoogleFonts.sourceSerif4(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  height: 1.15,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Explore our curated South Indian blends for traditional brass filter.',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.9),
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 14),
                              ElevatedButton.icon(
                                onPressed: () {
                                  if (widget.onExploreCollection != null) {
                                    widget.onExploreCollection!();
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Opening South Indian Filter Coffee Collection!',
                                          style: GoogleFonts.hankenGrotesk(
                                              fontWeight: FontWeight.w600),
                                        ),
                                        backgroundColor:
                                            NaviraTheme.forestGreen,
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  }
                                },
                                icon: const Icon(Icons.explore_rounded,
                                    size: 16),
                                label: Text(
                                  'Explore Collection',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: NaviraTheme.caramel,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  elevation: 0,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Categories / Region Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                  child: Row(
                    children: [
                      Text(
                        'Browse by Region',
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.primary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.map_rounded,
                          size: 18, color: NaviraTheme.caramel),
                      const Spacer(),
                      Text(
                        'Tap for Google Maps',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.caramel,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Explore authentic origin locations on Google Maps',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      color: NaviraTheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 115,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _RegionChip(
                        name: 'Coorg',
                        icon: Icons.terrain_rounded,
                        mapQuery: 'Coorg Coffee Plantations, Kodagu, Karnataka',
                        onTap: (query) => _openGoogleMaps('Coorg', query),
                      ),
                      _RegionChip(
                        name: 'Chikmagalur',
                        icon: Icons.forest_rounded,
                        mapQuery: 'Chikmagalur Coffee Estates, Karnataka',
                        onTap: (query) => _openGoogleMaps('Chikmagalur', query),
                      ),
                      _RegionChip(
                        name: 'Nilgiris',
                        icon: Icons.cloud_rounded,
                        mapQuery: 'Nilgiris Coffee Estates, Tamil Nadu',
                        onTap: (query) => _openGoogleMaps('Nilgiris', query),
                      ),
                      _RegionChip(
                        name: 'Malabar',
                        icon: Icons.waves_rounded,
                        mapQuery: 'Malabar Coast Coffee Region, Kerala',
                        onTap: (query) => _openGoogleMaps('Malabar', query),
                      ),
                      _RegionChip(
                        name: 'Wayanad',
                        icon: Icons.spa_rounded,
                        mapQuery: 'Wayanad Coffee Plantations, Kerala',
                        onTap: (query) => _openGoogleMaps('Wayanad', query),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Trending
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: Row(
                    children: [
                      Text(
                        'Trending Now',
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 20,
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
                ),
              ],
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.52,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = sampleProducts[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailScreen(product: product),
                      ),
                    ),
                  );
                },
                childCount: 4,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _RegionChip extends StatelessWidget {
  final String name;
  final IconData icon;
  final String mapQuery;
  final Function(String query) onTap;

  const _RegionChip({
    required this.name,
    required this.icon,
    required this.mapQuery,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(mapQuery),
      child: Container(
        width: 92,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: NaviraTheme.surfaceContainer,
                    shape: BoxShape.circle,
                    border: Border.all(color: NaviraTheme.outlineVariant),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(icon,
                      color: NaviraTheme.tertiaryContainer, size: 28),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Color(0xFF4285F4),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.place_rounded,
                        size: 11, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: NaviraTheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
