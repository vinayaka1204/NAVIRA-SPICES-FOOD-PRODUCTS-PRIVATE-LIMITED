import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import 'package:url_launcher/url_launcher.dart';
import 'settings_screen.dart';
import 'orders_screen.dart';
import 'wishlist_screen.dart';
import 'addresses_screen.dart';
import 'payment_methods_screen.dart';
import 'our_story_screen.dart';
import 'sustainability_screen.dart';
import 'refer_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = 'Vinayaka';
  String _userEmail = 'vinyakakv586@gmail.com';
  String _selectedAvatarUrl = ''; // Empty = show initial letter avatar

  final List<Map<String, String>> _presetAvatars = [
    {
      'label': 'Initial Avatar',
      'url': '',
    },
    {
      'label': 'Planter',
      'url': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
    },
    {
      'label': 'Connoisseur',
      'url': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&q=80',
    },
    {
      'label': 'Barista',
      'url': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=300&q=80',
    },
  ];

  Future<void> _contactWhatsApp(BuildContext context) async {
    final Uri url = Uri.parse('https://wa.me/917975725515');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch WhatsApp')),
        );
      }
    }
  }

  Future<void> _sendEmail(BuildContext context) async {
    final Uri url = Uri.parse('mailto:$_userEmail?subject=Navira%20Coffee%20Inquiry');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open email app')),
        );
      }
    }
  }

  void _showEditProfileModal() {
    final nameController = TextEditingController(text: _userName);
    final emailController = TextEditingController(text: _userEmail);
    String tempAvatar = _selectedAvatarUrl;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: NaviraTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'EDIT PROFILE',
                    style: GoogleFonts.sourceSerif4(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: NaviraTheme.primary,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Avatar selection row
              Text(
                'SELECT PROFILE PHOTO',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: NaviraTheme.caramel,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 75,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _presetAvatars.length,
                  itemBuilder: (context, index) {
                    final avatar = _presetAvatars[index];
                    final isSelected = (avatar['url'] == tempAvatar);

                    return GestureDetector(
                      onTap: () {
                        setModalState(() {
                          tempAvatar = avatar['url']!;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 14),
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: isSelected
                                      ? NaviraTheme.caramel
                                      : NaviraTheme.primaryContainer,
                                  backgroundImage: avatar['url']!.isNotEmpty
                                      ? NetworkImage(avatar['url']!)
                                      : null,
                                  child: avatar['url']!.isEmpty
                                      ? Text(
                                          _userName.isNotEmpty ? _userName[0] : 'V',
                                          style: GoogleFonts.sourceSerif4(
                                            fontWeight: FontWeight.w700,
                                            color: isSelected
                                                ? Colors.white
                                                : NaviraTheme.onPrimaryContainer,
                                          ),
                                        )
                                      : null,
                                ),
                                if (isSelected)
                                  Positioned(
                                    right: 0,
                                    bottom: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(2),
                                      decoration: const BoxDecoration(
                                        color: NaviraTheme.forestGreen,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(Icons.check_rounded,
                                          size: 10, color: Colors.white),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              avatar['label']!,
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 10,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? NaviraTheme.caramel
                                    : NaviraTheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Name input
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline_rounded,
                      color: NaviraTheme.caramel),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Email input
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email_outlined,
                      color: NaviraTheme.caramel),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Save button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (nameController.text.trim().isNotEmpty) {
                      setState(() {
                        _userName = nameController.text.trim();
                        _userEmail = emailController.text.trim();
                        _selectedAvatarUrl = tempAvatar;
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Profile updated successfully!',
                            style: GoogleFonts.hankenGrotesk(
                                fontWeight: FontWeight.w600),
                          ),
                          backgroundColor: NaviraTheme.forestGreen,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: NaviraTheme.caramel,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.save_rounded, size: 18),
                  label: Text(
                    'SAVE PROFILE CHANGES',
                    style: GoogleFonts.hankenGrotesk(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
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
              'MY PROFILE',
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
            actions: [
              IconButton(
                icon: Icon(Icons.settings_outlined,
                    color: NaviraTheme.onSurfaceVariant),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  );
                },
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(color: NaviraTheme.outlineVariant, height: 1),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Profile Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [NaviraTheme.surface, NaviraTheme.surfaceContainer],
                    ),
                    border: Border(
                        bottom:
                            BorderSide(color: NaviraTheme.outlineVariant)),
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _showEditProfileModal,
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 48,
                              backgroundColor: NaviraTheme.primaryContainer,
                              backgroundImage: _selectedAvatarUrl.isNotEmpty
                                  ? NetworkImage(_selectedAvatarUrl)
                                  : null,
                              child: _selectedAvatarUrl.isEmpty
                                  ? Text(
                                      _userName.isNotEmpty ? _userName[0] : 'V',
                                      style: GoogleFonts.sourceSerif4(
                                        fontSize: 38,
                                        fontWeight: FontWeight.w700,
                                        color: NaviraTheme.onPrimaryContainer,
                                      ),
                                    )
                                  : null,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: NaviraTheme.caramel,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: NaviraTheme.surface, width: 2),
                                ),
                                child: const Icon(Icons.camera_alt_rounded,
                                    size: 16, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: _showEditProfileModal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _userName,
                              style: GoogleFonts.sourceSerif4(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: NaviraTheme.onSurface,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(Icons.edit_outlined,
                                size: 16, color: NaviraTheme.caramel),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _userEmail,
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: NaviraTheme.caramel,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.verified_rounded,
                              size: 14, color: NaviraTheme.forestGreen),
                          const SizedBox(width: 4),
                          Text(
                            'Verified Buyer · Kodagu, Karnataka',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 13,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Edit Profile Quick Button
                      OutlinedButton.icon(
                        onPressed: _showEditProfileModal,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: NaviraTheme.caramel,
                          side: BorderSide(color: NaviraTheme.caramel),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        icon: const Icon(Icons.edit_rounded, size: 14),
                        label: Text(
                          'Edit Profile & Photo',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),
                      // Stats row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const OrdersScreen()),
                            ),
                            child: _StatCard(label: 'Orders', value: '3'),
                          ),
                          Container(
                              width: 1,
                              height: 40,
                              color: NaviraTheme.outlineVariant),
                          _StatCard(label: 'Reviews', value: '6'),
                          Container(
                              width: 1,
                              height: 40,
                              color: NaviraTheme.outlineVariant),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const WishlistScreen()),
                            ),
                            child: _StatCard(label: 'Wishlist', value: '9'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Menu sections
                _SectionHeader('My Account'),
                _MenuItem(
                  icon: Icons.shopping_bag_outlined,
                  label: 'My Orders',
                  trailing: '3 orders',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OrdersScreen()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.favorite_border_rounded,
                  label: 'Wishlist',
                  trailing: '9 items',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WishlistScreen()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.location_on_outlined,
                  label: 'Saved Addresses',
                  trailing: 'Shanivarsanthe...',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddressesScreen()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.payment_outlined,
                  label: 'Payment Methods',
                  trailing: 'GPay / Card / COD',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const PaymentMethodsScreen()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.settings_outlined,
                  label: 'App Settings & Preferences',
                  trailing: 'Configure',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()),
                  ),
                ),

                const SizedBox(height: 16),
                _SectionHeader('Navira'),
                _MenuItem(
                  icon: Icons.local_cafe_outlined,
                  label: 'Explore Our Story',
                  trailing: '',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OurStoryScreen()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.eco_outlined,
                  label: 'Sustainability Pledge',
                  trailing: '',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SustainabilityScreen()),
                  ),
                ),
                _MenuItem(
                  icon: Icons.share_outlined,
                  label: 'Refer a Friend',
                  trailing: 'Earn ₹50',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ReferScreen()),
                  ),
                ),

                const SizedBox(height: 16),
                _SectionHeader('Support & Contact'),
                _MenuItem(
                    icon: Icons.email_outlined,
                    label: 'Email Us',
                    trailing: _userEmail,
                    onTap: () => _sendEmail(context)),
                _MenuItem(
                    icon: Icons.help_outline_rounded,
                    label: 'Help & FAQ',
                    trailing: '',
                    onTap: () => _contactWhatsApp(context)),
                _MenuItem(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'WhatsApp Support',
                    trailing: '+91 7975725515',
                    onTap: () => _contactWhatsApp(context)),

                const SizedBox(height: 24),

                // Sign out
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: NaviraTheme.error,
                      side: BorderSide(
                          color: NaviraTheme.error.withOpacity(0.4)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.logout_rounded, size: 18),
                    label: Text(
                      'Sign Out',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Navira Spices & Coffee · v1.0.0',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 11,
                    color: NaviraTheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.sourceSerif4(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: NaviraTheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 12,
            color: NaviraTheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.hankenGrotesk(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: NaviraTheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String trailing;
  final VoidCallback? onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
                color: NaviraTheme.outlineVariant.withOpacity(0.5)),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: NaviraTheme.onSurfaceVariant),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 15,
                  color: NaviraTheme.onSurface,
                ),
              ),
            ),
            if (trailing.isNotEmpty) ...[
              Text(
                trailing,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 12,
                  color: NaviraTheme.caramel,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
            ],
            Icon(Icons.chevron_right_rounded,
                size: 18, color: NaviraTheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
