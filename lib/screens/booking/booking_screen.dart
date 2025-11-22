import 'package:flutter/material.dart';
import '../../widgets/booking_option_card.dart';
import '../../theme/app_theme.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Брондау және төлем'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          BookingOptionCard(
            title: 'Онлайн брондау',
            description: 'Қонақ үй, билет, тур брондау',
            icon: Icons.book_online_rounded,
            color: AppTheme.primaryColor,
            onTap: () {
              _showBookingDialog(context);
            },
          ),
          const SizedBox(height: 20),
          BookingOptionCard(
            title: 'Төлем жүйелері',
            description: 'Электронды төлем жүйелері',
            icon: Icons.payment_rounded,
            color: AppTheme.secondaryColor,
            onTap: () {
              _showPaymentMethods(context);
            },
          ),
          const SizedBox(height: 20),
          BookingOptionCard(
            title: 'Төлем түбіртегі',
            description: 'Төлем түбіртегін генерациялау',
            icon: Icons.receipt_rounded,
            color: AppTheme.accentColor,
            onTap: () {
              _showReceiptDialog(context);
            },
          ),
        ],
      ),
    );
  }

  void _showBookingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Онлайн брондау',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Аты-жөні',
                ),
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Телефон',
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Күні',
                ),
                readOnly: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Болдырмау'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Брондау сәтті аяқталды')),
              );
            },
            child: const Text('Брондау'),
          ),
        ],
      ),
    );
  }

  void _showPaymentMethods(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Төлем жүйелері',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.credit_card, color: Colors.blue),
              title: const Text('Банк картасы'),
              onTap: () {
                Navigator.pop(context);
                _processPayment(context, 'Банк картасы');
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet, color: Colors.green),
              title: const Text('Kaspi.kz'),
              onTap: () {
                Navigator.pop(context);
                _processPayment(context, 'Kaspi.kz');
              },
            ),
            ListTile(
              leading: const Icon(Icons.phone_android, color: Colors.orange),
              title: const Text('Ұялы төлем'),
              onTap: () {
                Navigator.pop(context);
                _processPayment(context, 'Ұялы төлем');
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Жабу'),
          ),
        ],
      ),
    );
  }

  void _processPayment(BuildContext context, String method) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          '$method арқылы төлем',
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        content: const Text('Төлем сәтті аяқталды'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showReceiptDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Төлем түбіртегі',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Түбіртек №: 12345'),
              SizedBox(height: 8),
              Text('Күні: 15.01.2024'),
              SizedBox(height: 8),
              Text('Сома: 25,000 ₸'),
              SizedBox(height: 8),
              Text('Төлем түрі: Банк картасы'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Жабу'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              // Print or save receipt
              Navigator.pop(context);
            },
            icon: const Icon(Icons.print),
            label: const Text('Басып шығару'),
          ),
        ],
      ),
    );
  }
}

