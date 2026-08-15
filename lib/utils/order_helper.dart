import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';

class OrderHelper {
  static const String whatsappNumber = '917975725515';
  static const String contactEmail = 'vinyakakv586@gmail.com';

  static void showOrderOptionsModal({
    required BuildContext context,
    required String orderTitle,
    required String itemDetails,
    required String totalPrice,
    String deliveryAddress = 'Shanivarsanthe, Somvarpet (TQ), Kodagu (District), Karnataka - 571235',
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: NaviraTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'PLACE ORDER VIA',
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
            const SizedBox(height: 6),
            Text(
              'Select your preferred channel to confirm order & delivery details:',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 13,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),

            // Option 1: WhatsApp
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                _sendWhatsAppOrder(
                  context: context,
                  orderTitle: orderTitle,
                  itemDetails: itemDetails,
                  totalPrice: totalPrice,
                  deliveryAddress: deliveryAddress,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF25D366).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF25D366).withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Color(0xFF25D366),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.chat_rounded,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order via WhatsApp',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: NaviraTheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Instant confirmation on +91 7975725515',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: const Color(0xFF1B8A44),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded,
                        color: Color(0xFF25D366)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Option 2: Email
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                _sendEmailOrder(
                  context: context,
                  orderTitle: orderTitle,
                  itemDetails: itemDetails,
                  totalPrice: totalPrice,
                  deliveryAddress: deliveryAddress,
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: NaviraTheme.caramel.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: NaviraTheme.caramel.withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: NaviraTheme.caramel,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.email_rounded,
                          color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order via Email',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: NaviraTheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Send order specs to vinyakakv586@gmail.com',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 12,
                              color: NaviraTheme.caramel,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded,
                        color: NaviraTheme.caramel),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  static Future<void> _sendWhatsAppOrder({
    required BuildContext context,
    required String orderTitle,
    required String itemDetails,
    required String totalPrice,
    required String deliveryAddress,
  }) async {
    final text = '''
☕ *NAVIRA SPICES & COFFEE - NEW ORDER*

*Order Items:*
$itemDetails

*Total Amount:* ₹$totalPrice
*Delivery Address:* $deliveryAddress

Please confirm my order and send payment details!
''';

    final Uri url = Uri.parse(
      'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(text)}',
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch WhatsApp')),
        );
      }
    }
  }

  static Future<void> _sendEmailOrder({
    required BuildContext context,
    required String orderTitle,
    required String itemDetails,
    required String totalPrice,
    required String deliveryAddress,
  }) async {
    final subject = Uri.encodeComponent('Navira Coffee Order - $orderTitle');
    final body = Uri.encodeComponent('''
Hello Navira Team,

I would like to place an order for:

Order Items:
$itemDetails

Total Amount: ₹$totalPrice
Delivery Address: $deliveryAddress

Please confirm order receipt and send payment link.

Best regards,
Vinayaka
''');

    final Uri url = Uri.parse('mailto:$contactEmail?subject=$subject&body=$body');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open email app')),
        );
      }
    }
  }
}
