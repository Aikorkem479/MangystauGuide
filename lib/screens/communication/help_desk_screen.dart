import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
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
  String? _lastError;
  String? _lastSuccess;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    debugPrint('🔵 ========== НАЧАЛО ОТПРАВКИ СООБЩЕНИЯ ==========');
    debugPrint('🔵 Текст сообщения: "${_messageController.text.trim()}"');
    
    if (_messageController.text.trim().isEmpty) {
      debugPrint('🔴 Сообщение пустое, выход');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Хабарламаны енгізіңіз')),
      );
      return;
    }

    debugPrint('🔵 Проверка авторизации...');
    debugPrint('🔵 isAuthenticated: ${_authService.isAuthenticated}');
    debugPrint('🔵 currentUser: ${_authService.currentUser?.uid}');
    
    if (!_authService.isAuthenticated) {
      debugPrint('🔴 Пользователь не авторизован');
      _showAuthRequiredDialog();
      return;
    }

    debugPrint('🔵 Установка состояния загрузки...');
    setState(() {
      _isLoading = true;
    });

    try {
      final user = _authService.currentUser;
      if (user == null) {
        throw Exception('Пользователь не авторизован');
      }

      debugPrint('Пользователь авторизован: ${user.uid}');
      debugPrint('Email пользователя: ${user.email}');

      final userName = await _authService.getUserName() ?? user.email?.split('@').first ?? 'Пайдаланушы';
      final userEmail = user.email ?? '';

      debugPrint('Имя пользователя: $userName');
      debugPrint('Email: $userEmail');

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
      debugPrint('Отправка сообщения в Firestore:');
      debugPrint('Коллекция: help_desk_messages');
      debugPrint('Данные: $messageData');
      debugPrint('Ключи данных: ${messageData.keys.toList()}');

      // Проверяем, что все обязательные поля присутствуют
      final requiredFields = ['userId', 'userName', 'userEmail', 'message', 'createdAt'];
      final missingFields = requiredFields.where((field) => !messageData.containsKey(field)).toList();
      if (missingFields.isNotEmpty) {
        throw Exception('Отсутствуют обязательные поля: $missingFields');
      }

      debugPrint('Попытка сохранения в Firestore...');
      debugPrint('Текущий пользователь UID: ${user.uid}');
      debugPrint('userId в данных: ${messageData['userId']}');
      debugPrint('Совпадают ли UID: ${user.uid == messageData['userId']}');
      
      // Проверяем подключение к Firebase
      try {
        await _firestore.enableNetwork();
        debugPrint('Сеть Firebase активна');
      } catch (e) {
        debugPrint('Предупреждение при проверке сети: $e');
      }
      
      debugPrint('🔵 ========== СОХРАНЕНИЕ В FIRESTORE ==========');
      debugPrint('🔵 Коллекция: help_desk_messages');
      debugPrint('🔵 Данные для сохранения:');
      messageData.forEach((key, value) {
        debugPrint('🔵   $key: $value (${value.runtimeType})');
      });
      
      // Явная проверка перед сохранением
      debugPrint('🔵 Вызов Firestore.add()...');
      final docRef = await _firestore.collection('help_desk_messages').add(messageData);
      
      debugPrint('✅ ========== УСПЕХ! ==========');
      debugPrint('✅ Сообщение успешно сохранено!');
      debugPrint('✅ Document ID: ${docRef.id}');
      debugPrint('✅ Путь: help_desk_messages/${docRef.id}');
      
      // Проверяем, что документ действительно создан
      final verifyDoc = await docRef.get();
      debugPrint('✅ Проверка документа: существует = ${verifyDoc.exists}');
      if (verifyDoc.exists) {
        debugPrint('✅ Данные документа: ${verifyDoc.data()}');
      }

      if (mounted) {
        setState(() {
          _lastSuccess = 'Сообщение отправлено! ID: ${docRef.id}';
          _lastError = null;
        });
        _messageController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Хабарлама сәтті жіберілді! ID: ${docRef.id}'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } catch (e, stackTrace) {
      debugPrint('❌ ========== ОШИБКА! ==========');
      debugPrint('❌ Тип ошибки: ${e.runtimeType}');
      debugPrint('❌ Ошибка: $e');
      debugPrint('❌ Stack trace: $stackTrace');
      
      String errorMessage = 'Қате орын алды';
      
      // Детальная обработка ошибок Firebase
      if (e is FirebaseException) {
        debugPrint('Firebase Exception Code: ${e.code}');
        debugPrint('Firebase Exception Message: ${e.message}');
        
        switch (e.code) {
          case 'permission-denied':
            errorMessage = 'Доступ запрещен. Проверьте правила Firestore или авторизацию.';
            break;
          case 'unavailable':
            errorMessage = 'Firebase недоступен. Проверьте интернет соединение.';
            break;
          case 'unauthenticated':
            errorMessage = 'Вы не авторизованы. Пожалуйста, войдите в систему.';
            break;
          case 'invalid-argument':
            errorMessage = 'Неверные данные сообщения.';
            break;
          default:
            errorMessage = 'Firebase ошибка: ${e.message ?? e.code}';
        }
      } else if (e.toString().contains('permission')) {
        errorMessage = 'Нет прав на запись. Проверьте правила Firestore.';
      }
      
      if (mounted) {
        setState(() {
          _lastError = '$errorMessage\n\nКод: ${e is FirebaseException ? e.code : 'N/A'}\nДетали: $e';
          _lastSuccess = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 10),
            action: SnackBarAction(
              label: 'Детали',
              textColor: Colors.white,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Детали ошибки'),
                    content: SingleChildScrollView(
                      child: Text('$e\n\n$stackTrace'),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
            ),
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
    debugPrint('🔵 HelpDeskScreen build() вызван');
    debugPrint('🔵 isAuthenticated: ${_authService.isAuthenticated}');
    debugPrint('🔵 _isLoading: $_isLoading');
    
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
                onPressed: _isLoading 
                    ? null 
                    : () {
                        debugPrint('🔵 ========== КНОПКА НАЖАТА! ==========');
                        debugPrint('🔵 _isLoading: $_isLoading');
                        debugPrint('🔵 isAuthenticated: ${_authService.isAuthenticated}');
                        debugPrint('🔵 Текст в контроллере: "${_messageController.text}"');
                        _sendMessage();
                      },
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
            // Визуальная индикация ошибок и успеха
            if (_lastError != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  border: Border.all(color: Colors.red.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.error, color: Colors.red),
                        const SizedBox(width: 8),
                        const Text(
                          'Ошибка отправки:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _lastError!,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
            if (_lastSuccess != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  border: Border.all(color: Colors.green.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _lastSuccess!,
                        style: const TextStyle(color: Colors.green, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

