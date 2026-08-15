import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class NaviraSliverHeader extends SliverPersistentHeaderDelegate {
  final bool elevated;

  NaviraSliverHeader({required this.elevated});

  @override
  double get minExtent => 64.0;
  @override
  double get maxExtent => 64.0;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: NaviraTheme.surface.withOpacity(0.92),
        border: elevated
            ? Border(bottom: BorderSide(color: NaviraTheme.outlineVariant))
            : null,
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            // Menu icon
            GestureDetector(
              onTap: () {},
              child: Icon(Icons.menu_rounded,
                  color: NaviraTheme.onSurfaceVariant, size: 24),
            ),
            const Expanded(
              child: Center(
                child: _NaviraBrandTitle(),
              ),
            ),
            // Search icon
            GestureDetector(
              onTap: () {},
              child: Icon(Icons.search_rounded,
                  color: NaviraTheme.onSurfaceVariant, size: 24),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(NaviraSliverHeader oldDelegate) =>
      oldDelegate.elevated != elevated;
}

class _NaviraBrandTitle extends StatelessWidget {
  const _NaviraBrandTitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(
            'assets/images/logo.png',
            height: 28,
            width: 28,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'NAVIRA SPICES & COFFEE',
          style: GoogleFonts.sourceSerif4(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.0,
            color: NaviraTheme.primary,
          ),
        ),
      ],
    );
  }
}
