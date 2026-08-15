import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class SustainabilityScreen extends StatelessWidget {
  const SustainabilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pledges = [
      {
        'icon': Icons.eco_rounded,
        'title': 'Shade-Grown Forest Coffee',
        'desc':
            'Our coffee beans are cultivated under native canopy trees, protecting bird biodiversity and rainforest ecosystems in the Western Ghats.',
      },
      {
        'icon': Icons.volunteer_activism_rounded,
        'title': 'Fair Trade & Farmer Well-being',
        'desc':
            'We eliminate middlemen, paying small-holder coffee planters in Kodagu 20% above market rates for their premium harvests.',
      },
      {
        'icon': Icons.recycling_rounded,
        'title': '100% Biodegradable Packaging',
        'desc':
            'Our coffee bags use plant-derived PLA lining and recycled kraft paper with degassing valves that decompose naturally within 180 days.',
      },
      {
        'icon': Icons.nature_people_rounded,
        'title': 'Zero-Waste Water Washing',
        'desc':
            'Wet processing units recycle 90% of processing water back into organic compost for local cardamom and pepper vines.',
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
          'SUSTAINABILITY PLEDGE',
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
          // Banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: NaviraTheme.forestGreen.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: NaviraTheme.forestGreen.withOpacity(0.4)),
            ),
            child: Row(
              children: [
                Icon(Icons.park_rounded,
                    size: 40, color: NaviraTheme.forestGreen),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Committed to Nature',
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: NaviraTheme.forestGreen,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Every pack of Navira Coffee purchased contributes to reforestation and fair trade in Coorg.',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: NaviraTheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'OUR 4 ECO PLEDGES',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: NaviraTheme.caramel,
            ),
          ),
          const SizedBox(height: 12),

          ...pledges.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: NaviraTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: NaviraTheme.outlineVariant),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: NaviraTheme.forestGreen.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      color: NaviraTheme.forestGreen,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          style: GoogleFonts.sourceSerif4(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: NaviraTheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['desc'] as String,
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 13,
                            height: 1.4,
                            color: NaviraTheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
