import 'package:flutter/material.dart';
import '../../widgets/marketing_card.dart';

class MarketingScreen extends StatelessWidget {
  const MarketingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Маркетинг және жарнама'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Туроператорлар мен қонақ үйлерге',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          MarketingCard(
            title: 'Реклама орналастыру',
            description: 'Сіздің қызметтеріңізді рекламалау',
            icon: Icons.campaign,
            color: Colors.blue,
            onTap: () {
              _showAdvertisingDialog(context);
            },
          ),
          const SizedBox(height: 16),
          MarketingCard(
            title: 'Арнайы ұсыныстар',
            description: 'Арнайы ұсыныстар мен жеңілдіктер',
            icon: Icons.local_offer,
            color: Colors.orange,
            onTap: () {
              _showSpecialOffers(context);
            },
          ),
          const SizedBox(height: 16),
          MarketingCard(
            title: 'Статистика және аналитика',
            description: 'Сіздің бизнес статистикасы',
            icon: Icons.analytics,
            color: Colors.green,
            onTap: () {
              _showAnalytics(context);
            },
          ),
        ],
      ),
    );
  }

  void _showAdvertisingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Реклама орналастыру'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Реклама опциялары:'),
              SizedBox(height: 16),
              Text('• Баннер рекламасы'),
              Text('• Басты бетте орналастыру'),
              Text('• Поиск нәтижелерінде көрсету'),
              Text('• Email маркетинг'),
              SizedBox(height: 16),
              Text('Байланыс:'),
              Text('marketing@turizm.kz'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Жабу'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Сізбен байланысамыз')),
              );
            },
            child: const Text('Байланысу'),
          ),
        ],
      ),
    );
  }

  void _showSpecialOffers(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Арнайы ұсыныстар'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Қолжетімді ұсыныстар:'),
              SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: Icon(Icons.hotel, color: Colors.blue),
                  title: Text('Қонақ үйлер'),
                  subtitle: Text('20% жеңілдік'),
                ),
              ),
              SizedBox(height: 8),
              Card(
                child: ListTile(
                  leading: Icon(Icons.flight, color: Colors.green),
                  title: Text('Ұшақ билеттері'),
                  subtitle: Text('15% жеңілдік'),
                ),
              ),
              SizedBox(height: 8),
              Card(
                child: ListTile(
                  leading: Icon(Icons.tour, color: Colors.orange),
                  title: Text('Тур пакеттері'),
                  subtitle: Text('25% жеңілдік'),
                ),
              ),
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

  void _showAnalytics(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Статистика және аналитика'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Қолжетімді статистика:'),
              SizedBox(height: 16),
              Text('• Көрулер саны'),
              Text('• Брондаулар саны'),
              Text('• Конверсия коэффициенті'),
              Text('• Пайдаланушылар пікірлері'),
              Text('• Табыс статистикасы'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Жабу'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Статистика ашылады')),
              );
            },
            child: const Text('Көру'),
          ),
        ],
      ),
    );
  }
}

