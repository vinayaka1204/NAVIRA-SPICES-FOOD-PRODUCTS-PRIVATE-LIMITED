import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Notification settings
  bool _orderNotifications = true;
  bool _promotionalAlerts = true;
  bool _priceDropAlerts = false;

  // Preferences
  String _selectedWeightUnit = '250g';
  String _selectedLanguage = 'English';

  // App settings
  bool _darkMode = false;
  bool _hapticFeedback = true;

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: NaviraTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Clear App Cache?',
          style: GoogleFonts.sourceSerif4(
            fontWeight: FontWeight.w600,
            color: NaviraTheme.onSurface,
          ),
        ),
        content: Text(
          'This will clear temporary images and cached product data. Your cart and order history will not be affected.',
          style: GoogleFonts.hankenGrotesk(
            fontSize: 14,
            color: NaviraTheme.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.hankenGrotesk(
                color: NaviraTheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Cache cleared successfully (24.5 MB freed)',
                    style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w600),
                  ),
                  backgroundColor: NaviraTheme.forestGreen,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: NaviraTheme.caramel,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Clear Cache',
              style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w700),
            ),
          ),
        ],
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
          'SETTINGS',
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
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          // Section 1: Notifications
          _buildSectionHeader('Notifications & Alerts'),
          SwitchListTile(
            activeColor: NaviraTheme.caramel,
            title: Text(
              'Order Status Updates',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Get live WhatsApp & push updates on delivery',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            value: _orderNotifications,
            onChanged: (val) => setState(() => _orderNotifications = val),
          ),
          SwitchListTile(
            activeColor: NaviraTheme.caramel,
            title: Text(
              'Special Offers & Discounts',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Exclusive festive discounts on Coorg Coffee',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            value: _promotionalAlerts,
            onChanged: (val) => setState(() => _promotionalAlerts = val),
          ),
          SwitchListTile(
            activeColor: NaviraTheme.caramel,
            title: Text(
              'Price Drop Alerts',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Notify when items in wishlist go on sale',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            value: _priceDropAlerts,
            onChanged: (val) => setState(() => _priceDropAlerts = val),
          ),

          const Divider(height: 32),

          // Section 2: Product & Order Preferences
          _buildSectionHeader('Product & Shopping Preferences'),
          ListTile(
            title: Text(
              'Default Weight Package',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Selected: $_selectedWeightUnit',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            trailing: DropdownButton<String>(
              value: _selectedWeightUnit,
              underline: const SizedBox(),
              items: ['250g', '500g', '1kg']
                  .map((unit) => DropdownMenuItem(
                        value: unit,
                        child: Text(
                          unit,
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w600,
                            color: NaviraTheme.caramel,
                          ),
                        ),
                      ))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedWeightUnit = val);
              },
            ),
          ),
          ListTile(
            title: Text(
              'Language',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'App display language',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            trailing: DropdownButton<String>(
              value: _selectedLanguage,
              underline: const SizedBox(),
              items: ['English', 'Kannada (ಕನ್ನಡ)', 'Hindi (हिंदी)']
                  .map((lang) => DropdownMenuItem(
                        value: lang,
                        child: Text(
                          lang,
                          style: GoogleFonts.hankenGrotesk(
                            fontWeight: FontWeight.w600,
                            color: NaviraTheme.caramel,
                          ),
                        ),
                      ))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedLanguage = val);
              },
            ),
          ),

          const Divider(height: 32),

          // Section 3: App Experience
          _buildSectionHeader('App Experience'),
          SwitchListTile(
            activeColor: NaviraTheme.caramel,
            title: Text(
              'Dark Mode',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Sleek dark theme for night browsing',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            value: _darkMode,
            onChanged: (val) {
              setState(() => _darkMode = val);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    val ? 'Dark mode enabled' : 'Light mode enabled',
                    style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w600),
                  ),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          SwitchListTile(
            activeColor: NaviraTheme.caramel,
            title: Text(
              'Haptic Touch Feedback',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Tactile vibration on buttons & filters',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            value: _hapticFeedback,
            onChanged: (val) => setState(() => _hapticFeedback = val),
          ),

          const Divider(height: 32),

          // Section 4: Data & Privacy
          _buildSectionHeader('Data & Privacy'),
          ListTile(
            leading: Icon(Icons.cleaning_services_outlined,
                color: NaviraTheme.onSurfaceVariant),
            title: Text(
              'Clear App Cache',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Free up storage space (24.5 MB cache)',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            onTap: _showClearCacheDialog,
          ),
          ListTile(
            leading: Icon(Icons.security_outlined,
                color: NaviraTheme.onSurfaceVariant),
            title: Text(
              'Privacy Policy',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Read Navira\'s data usage policy',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Navira respects your privacy. No personal data sold.',
                    style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w600),
                  ),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.info_outline_rounded,
                color: NaviraTheme.onSurfaceVariant),
            title: Text(
              'About Navira Spices & Coffee',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: NaviraTheme.onSurface,
              ),
            ),
            subtitle: Text(
              'Version 1.0.0 (Build 1002)',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 12,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.hankenGrotesk(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: NaviraTheme.caramel,
        ),
      ),
    );
  }
}
