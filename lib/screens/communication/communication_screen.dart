import 'package:flutter/material.dart';
import '../../widgets/communication_option_card.dart';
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
        padding: const EdgeInsets.all(16),
        children: [
          CommunicationOptionCard(
            title: 'Онлайн-чат',
            description: 'Онлайн-чат пен хабарламалар',
            icon: Icons.chat_bubble_outline,
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ChatScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          CommunicationOptionCard(
            title: 'Қолдау қызметі',
            description: 'Help Desk - қолдау қызметі',
            icon: Icons.support_agent,
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HelpDeskScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          CommunicationOptionCard(
            title: 'Пікір алмасу',
            description: 'Туристер арасындағы пікір алмасу',
            icon: Icons.forum,
            color: Colors.orange,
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

