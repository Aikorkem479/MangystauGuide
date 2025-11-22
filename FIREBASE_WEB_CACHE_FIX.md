# Firebase Web API Key мәселесін шешу

## Мәселе
Веб-версияда регистрация кезінде `YOUR_WEB_API_KEY` көрінеді, бірақ файлда нақты API ключ бар.

## Шешу жолдары

### 1. Веб-версияны қайта құру

```bash
# Кэшті тазарту
flutter clean

# Зависимостилерді қайта жүктеу
flutter pub get

# Веб-версияны қайта құру
flutter build web --release
```

### 2. Браузер кэшін тазарту

**Chrome/Edge:**
1. F12 басыңыз (Developer Tools)
2. Network табына өтіңіз
3. "Disable cache" қосыңыз
4. Ctrl+Shift+R (жесті жаңарту)

**Немесе:**
1. Ctrl+Shift+Delete
2. "Cached images and files" таңдаңыз
3. "Clear data" басыңыз

### 3. Веб-серверді қайта іске қосу

Егер сіз веб-сервер пайдалансаңыз:
```bash
# Тоқтатыңыз (Ctrl+C)
# Қайта іске қосыңыз
cd build/web
python -m http.server 8000
```

### 4. Firebase конфигурациясын тексеру

`lib/firebase_options.dart` файлында:
```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'AIzaSyCTI7ZcezOcjQy5N0ofqj5q_FeJoSMxabo',  // ✅ Дұрыс
  appId: '1:71949620557:web:8399b4340db6c8380ed304',  // ✅ Дұрыс
  messagingSenderId: '71949620557',
  projectId: 'turizmappzerde',
  authDomain: 'turizmappzerde.firebaseapp.com',
  storageBucket: 'turizmappzerde.firebasestorage.app',
);
```

### 5. Браузер консольінде тексеру

1. F12 басыңыз
2. Console табына өтіңіз
3. Регистрацияны қайталаңыз
4. Қатені оқыңыз

Егер `YOUR_WEB_API_KEY` көрінсе, бұл кэш мәселесі.

### 6. Инкогнито режимінде тестілеу

Браузерді инкогнито режимінде ашып тестілеңіз (Ctrl+Shift+N):
- Егер инкогнито режимінде жұмыс істесе - кэш мәселесі
- Егер жұмыс істемесе - басқа мәселе

## Тестілеу

1. `flutter clean` орындаңыз
2. `flutter pub get` орындаңыз  
3. `flutter build web --release` орындаңыз
4. Браузер кэшін тазартыңыз
5. Инкогнито режимінде тестілеңіз
6. Регистрацияны қайталаңыз

## Ескерту

Егер мәселе шешілмесе:
- Firebase Console-да веб-платформа қосылғанын тексеріңіз
- Email/Password authentication қосылғанын тексеріңіз
- Браузер консольінде нақты қатені қараңыз



