import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  final List<Map<String, dynamic>> _addresses = [
    {
      'id': '1',
      'name': 'Vinayaka K V',
      'tag': 'HOME',
      'line1': 'Shanivarsanthe',
      'line2': 'Somvarpet (Taluk)',
      'district': 'Kodagu (District)',
      'state': 'Karnataka - 571235',
      'phone': '+91 7975725515',
      'isDefault': true,
    },
    {
      'id': '2',
      'name': 'Vinayaka (Office)',
      'tag': 'OFFICE',
      'line1': '#42, 2nd Cross, MG Road',
      'line2': 'Indiranagar',
      'district': 'Bengaluru',
      'state': 'Karnataka - 560038',
      'phone': '+91 7975725515',
      'isDefault': false,
    },
  ];

  void _setDefault(String id) {
    setState(() {
      for (var addr in _addresses) {
        addr['isDefault'] = (addr['id'] == id);
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Default delivery address updated',
          style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w600),
        ),
        backgroundColor: NaviraTheme.forestGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showAddAddressModal() {
    final nameController = TextEditingController();
    final addressLineController = TextEditingController(text: 'Shanivarsanthe');
    final talukController = TextEditingController(text: 'Somvarpet (TQ)');
    final districtController = TextEditingController(text: 'Kodagu (District)');
    final pinController = TextEditingController(text: '571235');
    final phoneController = TextEditingController(text: '+91 7975725515');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: NaviraTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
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
                  'ADD NEW ADDRESS',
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
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: addressLineController,
              decoration: const InputDecoration(
                labelText: 'Street / Area (e.g. Shanivarsanthe)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: talukController,
                    decoration: const InputDecoration(
                      labelText: 'Taluk (e.g. Somvarpet TQ)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: districtController,
                    decoration: const InputDecoration(
                      labelText: 'District (e.g. Kodagu)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: pinController,
                    decoration: const InputDecoration(
                      labelText: 'Pincode',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  if (addressLineController.text.isNotEmpty) {
                    setState(() {
                      _addresses.add({
                        'id': DateTime.now().millisecondsSinceEpoch.toString(),
                        'name': nameController.text.isEmpty ? 'Vinayaka' : nameController.text,
                        'tag': 'OTHER',
                        'line1': addressLineController.text,
                        'line2': talukController.text,
                        'district': districtController.text,
                        'state': 'Karnataka - ${pinController.text}',
                        'phone': phoneController.text,
                        'isDefault': false,
                      });
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'New address added successfully!',
                          style: GoogleFonts.hankenGrotesk(fontWeight: FontWeight.w600),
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
                child: Text(
                  'SAVE ADDRESS',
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
          'SAVED ADDRESSES (${_addresses.length})',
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
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _addresses.length + 1,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          if (index == _addresses.length) {
            return OutlinedButton.icon(
              onPressed: _showAddAddressModal,
              style: OutlinedButton.styleFrom(
                foregroundColor: NaviraTheme.caramel,
                side: BorderSide(color: NaviraTheme.caramel, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.add_location_alt_rounded),
              label: Text(
                'ADD NEW ADDRESS',
                style: GoogleFonts.hankenGrotesk(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                ),
              ),
            );
          }

          final addr = _addresses[index];
          final isDefault = addr['isDefault'] as bool;

          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDefault
                  ? NaviraTheme.surfaceContainerLow
                  : NaviraTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDefault
                    ? NaviraTheme.caramel
                    : NaviraTheme.outlineVariant,
                width: isDefault ? 1.5 : 1.0,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: NaviraTheme.primaryContainer,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        addr['tag'] as String,
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: NaviraTheme.onPrimaryContainer,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      addr['name'] as String,
                      style: GoogleFonts.sourceSerif4(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: NaviraTheme.onSurface,
                      ),
                    ),
                    const Spacer(),
                    if (isDefault)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: NaviraTheme.forestGreen.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                              color: NaviraTheme.forestGreen.withOpacity(0.4)),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle_rounded,
                                size: 12, color: NaviraTheme.forestGreen),
                            const SizedBox(width: 4),
                            Text(
                              'DEFAULT',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: NaviraTheme.forestGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.location_on_rounded,
                        size: 18, color: NaviraTheme.caramel),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${addr['line1']}, ${addr['line2']}',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: NaviraTheme.onSurface,
                            ),
                          ),
                          Text(
                            '${addr['district']}, ${addr['state']}',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 13,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Phone: ${addr['phone']}',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: NaviraTheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (!isDefault)
                  TextButton.icon(
                    onPressed: () => _setDefault(addr['id'] as String),
                    icon: const Icon(Icons.check_rounded, size: 16),
                    label: Text(
                      'Set as Default Delivery Address',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: NaviraTheme.caramel,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
