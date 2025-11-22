# Firebase Web конфигурацияны аяқтау

## ⚠️ Маңызды!

Мен `firebase_options.dart` файлын жаңарттым, бірақ сізге **веб App ID** алу керек.

## Қалай алуға болады?

### 1. Firebase Console-ға өтіңіз
https://console.firebase.google.com/project/turizmappzerde/settings/general

### 2. Веб-платформаны қосыңыз
- "Your apps" бөлімінде "Add app" → Web (</>) батырмасын басыңыз
- Егер веб-платформа қосылған болса, оны басыңыз

### 3. App ID-ді көшіріңіз
Конфигурацияда көрсетілген `appId` мәнін көшіріңіз:
```
1:71949620557:web:XXXXXXXXX
```

### 4. Файлды жаңартыңыз
`lib/firebase_options.dart` файлында:
```dart
appId: '1:71949620557:web:your-web-app-id',  // ← Бұл жерге нақты App ID енгізіңіз
```

### 5. Authentication-ды қосыңыз
Firebase Console → Authentication → Sign-in method → Email/Password → Enable

## Дайын!

Осыдан кейін веб-версияда регистрация жұмыс істей бастайды.



