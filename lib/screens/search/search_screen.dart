import 'package:flutter/material.dart';
import '../../widgets/search_filter_card.dart';
import '../../theme/app_theme.dart';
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
        padding: const EdgeInsets.all(20),
        children: [
          SearchFilterCard(
            title: 'Қонақ үйлерді іздеу',
            description: 'Қонақ үйлерді іздеу және салыстыру',
            icon: Icons.hotel_rounded,
            color: AppTheme.primaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HotelsScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          SearchFilterCard(
            title: 'Билеттерді іздеу',
            description: 'Ұшақ, пойыз билеттерін іздеу',
            icon: Icons.flight_rounded,
            color: AppTheme.secondaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TicketsScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          SearchFilterCard(
            title: 'Баға мен сапаны салыстыру',
            description: 'Әртүрлі опцияларды салыстыру',
            icon: Icons.compare_arrows_rounded,
            color: AppTheme.accentColor,
            onTap: () {
              _showComparisonDialog(context);
            },
          ),
          const SizedBox(height: 20),
          SearchFilterCard(
            title: 'Фильтрлер мен рейтингтер',
            description: 'Фильтрлер мен рейтингтер бойынша сұрыптау',
            icon: Icons.filter_list_rounded,
            color: AppTheme.primaryDark,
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Баға мен сапаны салыстыру',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Салыстыру функциясы:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text(
          'Фильтрлер',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Баға диапазоны',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 12),
              Text('Рейтинг'),
              SizedBox(height: 12),
              Text('Орналасқан жері'),
              SizedBox(height: 12),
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

