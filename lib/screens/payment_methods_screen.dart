import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  String _selectedPaymentMethod = 'UPI';

  void _showAddUpiDialog() {
    final upiController = TextEditingController(text: 'vinyakakv586@upi');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: NaviraTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Add UPI ID',
          style: GoogleFonts.sourceSerif4(
            fontWeight: FontWeight.w600,
            color: NaviraTheme.onSurface,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Enter your Virtual Payment Address (VPA) / UPI ID:',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 13,
                color: NaviraTheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: upiController,
              decoration: const InputDecoration(
                labelText: 'UPI ID (e.g. mobile@upi)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.hankenGrotesk(color: NaviraTheme.onSurfaceVariant),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'UPI ID (${upiController.text}) verified & saved!',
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
            ),
            child: Text(
              'SAVE UPI ID',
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
          'PAYMENT METHODS',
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
        padding: const EdgeInsets.all(16),
        children: [
          // Section header
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'SAVED PAYMENT METHODS',
              style: GoogleFonts.hankenGrotesk(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
                color: NaviraTheme.caramel,
              ),
            ),
          ),

          // Google Pay / PhonePe UPI
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: _selectedPaymentMethod == 'UPI'
                  ? NaviraTheme.surfaceContainerLow
                  : NaviraTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _selectedPaymentMethod == 'UPI'
                    ? NaviraTheme.caramel
                    : NaviraTheme.outlineVariant,
                width: _selectedPaymentMethod == 'UPI' ? 1.5 : 1.0,
              ),
            ),
            child: RadioListTile<String>(
              value: 'UPI',
              groupValue: _selectedPaymentMethod,
              activeColor: NaviraTheme.caramel,
              onChanged: (val) => setState(() => _selectedPaymentMethod = val!),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4285F4).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.account_balance_wallet_rounded,
                        color: Color(0xFF4285F4), size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'UPI (GPay / PhonePe / Paytm)',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.onSurface,
                        ),
                      ),
                      Text(
                        'vinyakakv586@upi',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: NaviraTheme.forestGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Credit / Debit Cards
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: _selectedPaymentMethod == 'CARD'
                  ? NaviraTheme.surfaceContainerLow
                  : NaviraTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _selectedPaymentMethod == 'CARD'
                    ? NaviraTheme.caramel
                    : NaviraTheme.outlineVariant,
                width: _selectedPaymentMethod == 'CARD' ? 1.5 : 1.0,
              ),
            ),
            child: RadioListTile<String>(
              value: 'CARD',
              groupValue: _selectedPaymentMethod,
              activeColor: NaviraTheme.caramel,
              onChanged: (val) => setState(() => _selectedPaymentMethod = val!),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: NaviraTheme.caramel.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.credit_card_rounded,
                        color: NaviraTheme.caramel, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Credit / Debit Card',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.onSurface,
                        ),
                      ),
                      Text(
                        'HDFC Bank Visa ending in •••• 4912',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // NetBanking
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: _selectedPaymentMethod == 'NETBANKING'
                  ? NaviraTheme.surfaceContainerLow
                  : NaviraTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _selectedPaymentMethod == 'NETBANKING'
                    ? NaviraTheme.caramel
                    : NaviraTheme.outlineVariant,
                width: _selectedPaymentMethod == 'NETBANKING' ? 1.5 : 1.0,
              ),
            ),
            child: RadioListTile<String>(
              value: 'NETBANKING',
              groupValue: _selectedPaymentMethod,
              activeColor: NaviraTheme.caramel,
              onChanged: (val) => setState(() => _selectedPaymentMethod = val!),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: NaviraTheme.forestGreen.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.account_balance_rounded,
                        color: NaviraTheme.forestGreen, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Net Banking (SBI / HDFC / ICICI)',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: NaviraTheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Cash on Delivery
          Container(
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              color: _selectedPaymentMethod == 'COD'
                  ? NaviraTheme.surfaceContainerLow
                  : NaviraTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _selectedPaymentMethod == 'COD'
                    ? NaviraTheme.caramel
                    : NaviraTheme.outlineVariant,
                width: _selectedPaymentMethod == 'COD' ? 1.5 : 1.0,
              ),
            ),
            child: RadioListTile<String>(
              value: 'COD',
              groupValue: _selectedPaymentMethod,
              activeColor: NaviraTheme.caramel,
              onChanged: (val) => setState(() => _selectedPaymentMethod = val!),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: NaviraTheme.tertiaryContainer.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.payments_rounded,
                        color: NaviraTheme.tertiaryContainer, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cash / Pay on Delivery',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: NaviraTheme.onSurface,
                        ),
                      ),
                      Text(
                        'Pay cash or UPI at delivery',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 12,
                          color: NaviraTheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Action buttons
          OutlinedButton.icon(
            onPressed: _showAddUpiDialog,
            style: OutlinedButton.styleFrom(
              foregroundColor: NaviraTheme.caramel,
              side: BorderSide(color: NaviraTheme.caramel, width: 1.5),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.add_rounded),
            label: Text(
              'ADD NEW UPI ID / CARD',
              style: GoogleFonts.hankenGrotesk(
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
