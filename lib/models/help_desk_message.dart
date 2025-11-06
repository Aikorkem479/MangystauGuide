import 'package:cloud_firestore/cloud_firestore.dart';

class HelpDeskMessage {
  final String id;
  final String userId;
  final String userName;
  final String userEmail;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final String? adminResponse;
  final DateTime? respondedAt;

  HelpDeskMessage({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.message,
    required this.createdAt,
    this.isRead = false,
    this.adminResponse,
    this.respondedAt,
  });

  // Создание из Firestore документа
  factory HelpDeskMessage.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return HelpDeskMessage(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      userName: data['userName'] as String? ?? '',
      userEmail: data['userEmail'] as String? ?? '',
      message: data['message'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isRead: data['isRead'] as bool? ?? false,
      adminResponse: data['adminResponse'] as String?,
      respondedAt: (data['respondedAt'] as Timestamp?)?.toDate(),
    );
  }

  // Преобразование в Map для Firestore
  Map<String, dynamic> toFirestore() {
    final result = <String, dynamic>{
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'message': message,
      'createdAt': Timestamp.fromDate(createdAt),
      'isRead': isRead,
    };
    
    if (adminResponse != null) {
      result['adminResponse'] = adminResponse;
    }
    
    final respondedAtValue = respondedAt;
    if (respondedAtValue != null) {
      result['respondedAt'] = Timestamp.fromDate(respondedAtValue);
    }
    
    return result;
  }

  // Копирование с обновлением полей
  HelpDeskMessage copyWith({
    String? id,
    String? userId,
    String? userName,
    String? userEmail,
    String? message,
    DateTime? createdAt,
    bool? isRead,
    String? adminResponse,
    DateTime? respondedAt,
  }) {
    return HelpDeskMessage(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      adminResponse: adminResponse ?? this.adminResponse,
      respondedAt: respondedAt ?? this.respondedAt,
    );
  }
}

