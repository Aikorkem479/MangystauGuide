import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Утилита для установки прав администратора
/// 
/// ВАЖНО: Используйте эту функцию только для первоначальной настройки админа.
/// После настройки удалите вызов этой функции из кода.
class AdminSetup {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Установить текущего пользователя как администратора
  /// 
  /// Использование:
  /// ```dart
  /// await AdminSetup.setCurrentUserAsAdmin();
  /// ```
  static Future<void> setCurrentUserAsAdmin() async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Пользователь не авторизован');
    }

    try {
      // Проверяем, существует ли документ пользователя
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      
      if (userDoc.exists) {
        // Обновляем существующий документ
        await _firestore.collection('users').doc(user.uid).update({
          'isAdmin': true,
        });
      } else {
        // Создаем новый документ с правами админа
        await _firestore.collection('users').doc(user.uid).set({
          'email': user.email ?? '',
          'firstName': 'Admin',
          'lastName': 'User',
          'isAdmin': true,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }
      
      print('✅ Пользователь ${user.email} успешно установлен как администратор');
    } catch (e) {
      throw Exception('Ошибка при установке админа: $e');
    }
  }

  /// Установить пользователя по email как администратора
  /// 
  /// Использование:
  /// ```dart
  /// await AdminSetup.setUserAsAdminByEmail('admin@example.com');
  /// ```
  static Future<void> setUserAsAdminByEmail(String email) async {
    try {
      // Находим пользователя по email
      final usersQuery = await _firestore
          .collection('users')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (usersQuery.docs.isEmpty) {
        throw Exception('Пользователь с email $email не найден');
      }

      final userDoc = usersQuery.docs.first;
      await _firestore.collection('users').doc(userDoc.id).update({
        'isAdmin': true,
      });

      print('✅ Пользователь $email успешно установлен как администратор');
    } catch (e) {
      throw Exception('Ошибка при установке админа: $e');
    }
  }

  /// Установить пользователя по UID как администратора
  /// 
  /// Использование:
  /// ```dart
  /// await AdminSetup.setUserAsAdminByUid('user-uid-here');
  /// ```
  static Future<void> setUserAsAdminByUid(String uid) async {
    try {
      // Проверяем, существует ли документ
      final userDoc = await _firestore.collection('users').doc(uid).get();
      
      if (userDoc.exists) {
        // Обновляем существующий документ
        await _firestore.collection('users').doc(uid).update({
          'isAdmin': true,
        });
      } else {
        // Создаем новый документ с правами админа
        // Email нужно будет указать вручную или получить из другого источника
        await _firestore.collection('users').doc(uid).set({
          'email': 'admin@example.com', // Замените на реальный email
          'firstName': 'Admin',
          'lastName': 'User',
          'isAdmin': true,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      print('✅ Пользователь с UID $uid успешно установлен как администратор');
    } catch (e) {
      throw Exception('Ошибка при установке админа: $e');
    }
  }
}

