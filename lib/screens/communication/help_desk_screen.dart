import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../services/auth_service.dart';
import '../../theme/app_theme.dart';
import '../../models/help_desk_message.dart';
import '../auth/auth_screen.dart';

class HelpDeskScreen extends StatefulWidget {
  const HelpDeskScreen({super.key});

  @override
  State<HelpDeskScreen> createState() => _HelpDeskScreenState();
}

class _HelpDeskScreenState extends State<HelpDeskScreen> {
  final TextEditingController _messageController = TextEditingController();
  final AuthService _authService = AuthService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Хабарламаны енгізіңіз')),
      );
      return;
    }

    if (!_authService.isAuthenticated) {
      _showAuthRequiredDialog();
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final user = _authService.currentUser;
      if (user == null) {
        throw Exception('Пользователь не авторизован');
      }

      print('Пользователь авторизован: ${user.uid}');
      print('Email пользователя: ${user.email}');

      final userName = await _authService.getUserName() ?? user.email?.split('@').first ?? 'Пайдаланушы';
      final userEmail = user.email ?? '';

      print('Имя пользователя: $userName');
      print('Email: $userEmail');

      final message = HelpDeskMessage(
        id: '', // Будет создан автоматически Firestore
        userId: user.uid,
        userName: userName,
        userEmail: userEmail,
        message: _messageController.text.trim(),
        createdAt: DateTime.now(),
        isRead: false,
      );

      final messageData = message.toFirestore();
      print('Отправка сообщения в Firestore:');
      print('Коллекция: help_desk_messages');
      print('Данные: $messageData');
      print('Ключи данных: ${messageData.keys.toList()}');

      // Проверяем, что все обязательные поля присутствуют
      final requiredFields = ['userId', 'userName', 'userEmail', 'message', 'createdAt'];
      final missingFields = requiredFields.where((field) => !messageData.containsKey(field)).toList();
      if (missingFields.isNotEmpty) {
        throw Exception('Отсутствуют обязательные поля: $missingFields');
      }

      print('Попытка сохранения в Firestore...');
      final docRef = await _firestore.collection('help_desk_messages').add(messageData);
      
      print('✅ Сообщение успешно сохранено с ID: ${docRef.id}');

      if (mounted) {
        _messageController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Хабарлама сәтті жіберілді! ID: ${docRef.id}'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e, stackTrace) {
      print('Ошибка при отправке сообщения: $e');
      print('Stack trace: $stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Қате орын алды: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showAuthRequiredDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Авторизация қажет'),
        content: const Text(
          'Хабарлама жіберу үшін тіркелу немесе кіру қажет. Авторизациялануыңызды сұраймыз.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Болдырмау'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AuthScreen(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Кіру'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Қолдау қызметі'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppTheme.primaryColor,
                    size: 32,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Бізбен байланысыңыз',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Сұрақтарыңызбен, пікірлеріңізбен немесе мәселелеріңізбен бөлісіңіз. Біз сізбен жақын арада байланысамыз.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Text(
              'Хабарлама жазу',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textColor,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'Хабарламаңызды мұнда енгізіңіз...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              maxLines: 8,
              enabled: !_isLoading && _authService.isAuthenticated,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _sendMessage,
                icon: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(_isLoading ? 'Жіберілуде...' : 'Жіберу'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  disabledBackgroundColor: Colors.grey,
                ),
              ),
            ),
            if (!_authService.isAuthenticated) ...[
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AuthScreen(),
                      ),
                    );
                  },
                  child: const Text('Хабарлама жіберу үшін кіру қажет'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

