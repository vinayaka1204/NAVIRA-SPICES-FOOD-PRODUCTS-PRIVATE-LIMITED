import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class OurStoryScreen extends StatelessWidget {
  const OurStoryScreen({super.key});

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
          'EXPLORE OUR STORY',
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
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Story Hero Image
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                Image.network(
                  'https://images.unsplash.com/photo-1511920170033-f8396924c348?w=800&q=80',
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: NaviraTheme.surfaceContainerHigh,
                    child: Icon(Icons.local_cafe_rounded,
                        size: 48, color: NaviraTheme.caramel),
                  ),
                ),
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.8),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NAVIRA SPICES & COFFEE',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.0,
                          color: NaviraTheme.caramel,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Born in the Lush Hills of Coorg',
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Story Paragraph 1
          Text(
            'The Coorg Heritage',
            style: GoogleFonts.sourceSerif4(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: NaviraTheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Nestled high in the Western Ghats of Karnataka, Coorg (Kodagu) is renowned as India\'s coffee capital. At Navira, we source single-origin Arabica and robust Robusta beans grown under indigenous shade trees alongside aromatic cardamom, black pepper, and cinnamon plantations.',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 14,
              height: 1.6,
              color: NaviraTheme.onSurface,
            ),
          ),

          const SizedBox(height: 20),

          // Story Paragraph 2
          Text(
            'Master Artisanal Roasting',
            style: GoogleFonts.sourceSerif4(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: NaviraTheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Every batch of Navira coffee is slow-roasted in small drum roasters to release rich cocoa undertones, nutty aromas, and a velvet smooth crema. Whether you enjoy traditional South Indian 80:20 Filter Coffee or dark roasted Peaberry, Navira brings the authentic taste of Coorg to your cup.',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 14,
              height: 1.6,
              color: NaviraTheme.onSurface,
            ),
          ),

          const SizedBox(height: 24),

          // Pillars Grid
          Row(
            children: [
              Expanded(
                child: _PillarCard(
                  icon: Icons.terrain_rounded,
                  title: '100% Coorg Origin',
                  subtitle: 'Directly harvested from Kodagu estates',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _PillarCard(
                  icon: Icons.local_fire_department_rounded,
                  title: 'Artisan Roast',
                  subtitle: 'Small-batch roasted for peak freshness',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PillarCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _PillarCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NaviraTheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: NaviraTheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: NaviraTheme.caramel, size: 28),
          const SizedBox(height: 10),
          Text(
            title,
            style: GoogleFonts.sourceSerif4(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: NaviraTheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.hankenGrotesk(
              fontSize: 12,
              color: NaviraTheme.onSurfaceVariant,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}
