import 'package:flutter/material.dart';
import '../../widgets/communication_option_card.dart';
import '../../theme/app_theme.dart';
import 'chat_screen.dart';
import 'help_desk_screen.dart';

class CommunicationScreen extends StatelessWidget {
  const CommunicationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Коммуникация және қолдау'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CommunicationOptionCard(
            title: 'Онлайн-чат',
            description: 'Онлайн-чат пен хабарламалар',
            icon: Icons.chat_bubble_outline_rounded,
            color: AppTheme.primaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChatScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          CommunicationOptionCard(
            title: 'Қолдау қызметі',
            description: 'Help Desk - қолдау қызметі',
            icon: Icons.support_agent_rounded,
            color: AppTheme.secondaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelpDeskScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          CommunicationOptionCard(
            title: 'Пікір алмасу',
            description: 'Туристер арасындағы пікір алмасу',
            icon: Icons.forum_rounded,
            color: AppTheme.accentColor,
            onTap: () {
              _showForumDialog(context);
            },
          ),
        ],
      ),
    );
  }


  void _showForumDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Пікір алмасу'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Туристер арасындағы пікір алмасу платформасы:'),
              SizedBox(height: 16),
              Text('• Тәжірибелерді бөлісу'),
              Text('• Кеңестер беру'),
              Text('• Сұрақтар қою'),
              Text('• Фотосуреттермен бөлісу'),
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
                const SnackBar(content: Text('Форумға өту')),
              );
            },
            child: const Text('Ашу'),
          ),
        ],
      ),
    );
  }
}

