import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';

class ReferScreen extends StatelessWidget {
  const ReferScreen({super.key});

  final String referralCode = 'NAVIRA-VINAYAKA-50';

  Future<void> _shareOnWhatsApp(BuildContext context) async {
    final message = Uri.encodeComponent(
      'Hey! Try authentic Coorg Coffee from Navira Spices & Coffee! Use my referral code *$referralCode* to get ₹50 OFF on your first order: https://chococoorgspice.com/shop/coorg-coffee',
    );
    final Uri url = Uri.parse('https://wa.me/?text=$message');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open WhatsApp')),
        );
      }
    }
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: referralCode));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Referral code copied to clipboard!',
          style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w600),
        ),
        backgroundColor: NaviraTheme.forestGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final referralHistory = [
      {
        'name': 'Arun Kumar',
        'date': '04 Aug 2026',
        'status': 'Completed',
        'reward': '+₹50',
      },
      {
        'name': 'Kavya S',
        'date': '01 Aug 2026',
        'status': 'Completed',
        'reward': '+₹50',
      },
      {
        'name': 'Praveen Gowda',
        'date': '25 Jul 2026',
        'status': 'Completed',
        'reward': '+₹50',
      },
      {
        'name': 'Sneha Rao',
        'date': '18 Jul 2026',
        'status': 'Completed',
        'reward': '+₹50',
      },
      {
        'name': 'Manjunath B',
        'date': '10 Jul 2026',
        'status': 'Completed',
        'reward': '+₹50',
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
          'REFER & EARN REWARDS',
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
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  NaviraTheme.caramel,
                  NaviraTheme.tertiaryContainer,
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: NaviraTheme.caramel.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(Icons.card_giftcard_rounded,
                    size: 48, color: Colors.white),
                const SizedBox(height: 12),
                Text(
                  'Give ₹50, Get ₹50!',
                  style: GoogleFonts.sourceSerif4(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Invite your friends to Navira. They get ₹50 OFF their 1st Coorg Coffee order & you earn ₹50 in rewards!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.95),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Total Earnings Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: NaviraTheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: NaviraTheme.outlineVariant),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: NaviraTheme.forestGreen.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.account_balance_wallet_rounded,
                      color: NaviraTheme.forestGreen, size: 24),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Rewards Earned',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 12,
                        color: NaviraTheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      '₹250.00',
                      style: GoogleFonts.sourceSerif4(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: NaviraTheme.primary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: NaviraTheme.forestGreen.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    '5 Referrals',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: NaviraTheme.forestGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Referral Code Box
          Text(
            'YOUR EXCLUSIVE REFERRAL CODE',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: NaviraTheme.caramel,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: NaviraTheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: NaviraTheme.caramel, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(Icons.qr_code_rounded, color: NaviraTheme.caramel),
                const SizedBox(width: 12),
                Text(
                  referralCode,
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: NaviraTheme.onSurface,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.copy_rounded, size: 20),
                  color: NaviraTheme.caramel,
                  onPressed: () => _copyToClipboard(context),
                  tooltip: 'Copy Code',
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Share Button
          ElevatedButton.icon(
            onPressed: () => _shareOnWhatsApp(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF25D366),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            icon: const Icon(Icons.share_rounded, size: 20),
            label: Text(
              'SHARE ON WHATSAPP & SOCIALS',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),

          const SizedBox(height: 32),

          // History Section
          Text(
            'REFERRAL HISTORY',
            style: GoogleFonts.hankenGrotesk(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: NaviraTheme.caramel,
            ),
          ),
          const SizedBox(height: 12),

          ...referralHistory.map(
            (ref) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: NaviraTheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: NaviraTheme.outlineVariant),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: NaviraTheme.primaryContainer,
                    child: Text(
                      ref['name']![0],
                      style: GoogleFonts.sourceSerif4(
                        fontWeight: FontWeight.w700,
                        color: NaviraTheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ref['name']!,
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.onSurface,
                        ),
                      ),
                      Text(
                        '1st order on ${ref['date']}',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    ref['reward']!,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: NaviraTheme.forestGreen,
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
