import 'package:flutter/material.dart';
import '../../widgets/search_filter_card.dart';
import 'hotels_screen.dart';
import 'tickets_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Іздеу және салыстыру'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SearchFilterCard(
            title: 'Қонақ үйлерді іздеу',
            description: 'Қонақ үйлерді іздеу және салыстыру',
            icon: Icons.hotel,
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HotelsScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          SearchFilterCard(
            title: 'Билеттерді іздеу',
            description: 'Ұшақ, пойыз билеттерін іздеу',
            icon: Icons.flight,
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TicketsScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          SearchFilterCard(
            title: 'Баға мен сапаны салыстыру',
            description: 'Әртүрлі опцияларды салыстыру',
            icon: Icons.compare_arrows,
            color: Colors.orange,
            onTap: () {
              _showComparisonDialog(context);
            },
          ),
          const SizedBox(height: 16),
          SearchFilterCard(
            title: 'Фильтрлер мен рейтингтер',
            description: 'Фильтрлер мен рейтингтер бойынша сұрыптау',
            icon: Icons.filter_list,
            color: Colors.purple,
            onTap: () {
              _showFiltersDialog(context);
            },
          ),
        ],
      ),
    );
  }

  void _showComparisonDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Баға мен сапаны салыстыру'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Салыстыру функциясы:'),
              SizedBox(height: 8),
              Text('• Баға салыстыру'),
              Text('• Сапа көрсеткіштері'),
              Text('• Сервис деңгейі'),
              Text('• Пайдаланушылар пікірлері'),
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

  void _showFiltersDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Фильтрлер'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Баға диапазоны'),
              SizedBox(height: 8),
              Text('Рейтинг'),
              SizedBox(height: 8),
              Text('Орналасқан жері'),
              SizedBox(height: 8),
              Text('Қосымша сервистер'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Жабу'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Қолдану'),
          ),
        ],
      ),
    );
  }
}

