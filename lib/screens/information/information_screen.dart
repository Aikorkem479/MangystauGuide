import 'package:flutter/material.dart';
import '../../widgets/info_item_card.dart';
import 'destinations_screen.dart';
import 'reviews_screen.dart';

class InformationScreen extends StatelessWidget {
  const InformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ақпараттық функция'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          InfoItemCard(
            title: 'Туристік бағыттар мен нысандар',
            description: 'Туристік бағыттар, нысандар туралы мәлімет',
            icon: Icons.place,
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DestinationsScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          InfoItemCard(
            title: 'Климат, виза және көлік',
            description: 'Климат, визалық режим, көлік кестесі',
            icon: Icons.wb_sunny,
            color: Colors.orange,
            onTap: () {
              _showClimateInfo(context);
            },
          ),
          const SizedBox(height: 16),
          InfoItemCard(
            title: 'Пікірлер мен рейтингтер',
            description: 'Пайдаланушылар пікірлері мен рейтингтер',
            icon: Icons.star,
            color: Colors.amber,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ReviewsScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showClimateInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Климат, виза және көлік ақпараты'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Климат:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Қазақстан континенттік климатқа ие. Жазда ыстық, қыста суық.'),
              SizedBox(height: 16),
              Text(
                'Визалық режим:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Көптеген елдер үшін визасыз режим бар.'),
              SizedBox(height: 16),
              Text(
                'Көлік:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Ұшақ, пойыз, автобус, такси қолжетімді.'),
            ],
          ),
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
}

