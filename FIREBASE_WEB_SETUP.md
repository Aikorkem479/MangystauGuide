# Firebase Web конфигурацияны орнату нұсқаулығы

## Мәселе
Веб-платформада регистрация жұмыс істемейді, себебі Firebase конфигурациясында плейсхолдерлер (`YOUR_WEB_API_KEY`) қолданылады.

## Шешу жолы

### 1-қадам: Firebase Console-да веб-платформаны қосу

1. [Firebase Console](https://console.firebase.google.com/) сайтына өтіңіз
2. Өз проектіңізді таңдаңыз (`turizmappzerde`)
3. Проект баптауларына өтіңіз (⚙️ Settings → Project settings)
4. "Your apps" бөлімінде веб-платформаны қосыңыз (егер жоқ болса)
   - "Add app" → Web (</>) батырмасын басыңыз
   - App nickname енгізіңіз (мысалы: "turizm-web")
   - "Register app" батырмасын басыңыз

### 2-қадам: Firebase конфигурациясын алу

Firebase Console-да веб-платформаны қосқаннан кейін, сізге конфигурация коды беріледі:

```javascript
const firebaseConfig = {
  apiKey: "AIzaSy...",  // Бұл сіздің нақты API ключіңіз
  authDomain: "turizmappzerde.firebaseapp.com",
  projectId: "turizmappzerde",
  storageBucket: "turizmappzerde.firebasestorage.app",
  messagingSenderId: "71949620557",
  appId: "1:71949620557:web:..."
};
```

### 3-қадам: firebase_options.dart файлын жаңарту

`lib/firebase_options.dart` файлында веб конфигурациясын жаңартыңыз:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIzaSy...',  // Firebase Console-дан алынған нақты API ключ
  appId: '1:71949620557:web:...',  // Нақты App ID
  messagingSenderId: '71949620557',
  projectId: 'turizmappzerde',
  authDomain: 'turizmappzerde.firebaseapp.com',
  storageBucket: 'turizmappzerde.firebasestorage.app',
);
```

### 4-қадам: Firebase Authentication-ды қосу

1. Firebase Console → Authentication
2. "Get started" батырмасын басыңыз (егер бірінші рет болса)
3. "Sign-in method" табына өтіңіз
4. "Email/Password" опциясын қосыңыз
   - Enable → Save

### 5-қадам: Firestore Rules тексеру

Firebase Console → Firestore Database → Rules табында:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow create: if request.auth != null 
        && request.auth.uid == userId
        && request.resource.data.keys().hasAll(['firstName', 'lastName', 'email']);
      allow update: if request.auth != null && request.auth.uid == userId;
      allow delete: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### 6-қадам: CORS баптаулары (егер қажет болса)

Егер веб-версияны браузерде тестілесеңіз, CORS мәселелері болуы мүмкін. Бұл жағдайда:
- Веб-сервер арқылы іске қосыңыз (мысалы, `flutter run -d chrome`)
- Немесе Firebase Hosting пайдаланыңыз

## Тестілеу

1. Қосымшаны веб-режимде іске қосыңыз:
   ```bash
   flutter run -d chrome
   ```

2. Регистрацияны тестілеңіз:
   - Email енгізіңіз
   - Пароль енгізіңіз (кемінде 6 символ)
   - "Тіркелу" батырмасын басыңыз

3. Егер қате пайда болса, браузер консольінде қатені тексеріңіз (F12)

## Ескертулер

- **API ключ қауіпсіздігі**: API ключ клиент-жағында көрінеді, бұл қалыпты. Firebase Security Rules арқылы қорғау жүргізіледі.
- **Auth Domain**: `turizmappzerde.firebaseapp.com` дұрыс болуы керек
- **Project ID**: `turizmappzerde` барлық платформаларда бірдей болуы керек

## Көмек керек пе?

Егер мәселелер туындаса:
1. Firebase Console-да веб-платформа қосылғанын тексеріңіз
2. Authentication → Sign-in methods → Email/Password қосылғанын тексеріңіз
3. Браузер консольінде қатені тексеріңіз (F12)
4. `firebase_options.dart` файлында нақты мәндердің енгізілгенін тексеріңіз



