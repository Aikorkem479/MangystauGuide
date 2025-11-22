# Firebase 400 Bad Request мәселесін шешу

## Мәселе
API ключ дұрыс, бірақ Firebase 400 (Bad Request) қайтарады.

## Мүмкін себептер

### 1. Email/Password Authentication қосылмаған ⚠️ ЕҢ МАҢЫЗДЫ!

**Тексеру:**
1. [Firebase Console](https://console.firebase.google.com/project/turizmappzerde/authentication/providers) өтіңіз
2. Authentication → Sign-in method табына өтіңіз
3. "Email/Password" опциясын табыңыз
4. Егер "Not enabled" болса - "Enable" батырмасын басыңыз
5. "Save" батырмасын басыңыз

### 2. Email форматы дұрыс емес

**Тексеру:**
- Email дұрыс форматта болуы керек: `example@email.com`
- Бос орындар болмауы керек
- @ белгісі болуы керек

### 3. Пароль талаптары

**Тексеру:**
- Пароль кемінде 6 символ болуы керек
- Пароль бос болмауы керек

### 4. CORS мәселесі

**Тексеру:**
- Браузер консольінде (F12) CORS қатесі бар ма?
- Егер бар - Firebase Console-да домен қосылғанын тексеріңіз

### 5. Firebase проект баптаулары

**Тексеру:**
1. Firebase Console → Project Settings
2. "Authorized domains" бөлімін тексеріңіз
3. Сіздің доменіңіз (`sapatour.vercel.app`) қосылғанын тексеріңіз
4. Егер жоқ - "Add domain" батырмасын басып қосыңыз

## Шешу жолдары

### 1-қадам: Email/Password Authentication қосу

**МАҢЫЗДЫ!** Бұл ең жиі себеп:

1. Firebase Console → Authentication → Sign-in method
2. "Email/Password" табын ашыңыз
3. "Enable" қосыңыз
4. "Save" басыңыз

### 2-қадам: Authorized domains тексеру

1. Firebase Console → Project Settings → General
2. "Authorized domains" бөлімін табыңыз
3. Тексеріңіз:
   - `localhost` (дамыту үшін)
   - `sapatour.vercel.app` (Vercel домені)
   - `vercel.app` (барлық Vercel домендері)

### 3-қадам: Браузер консольінде қатені тексеру

1. F12 басыңыз
2. Network табына өтіңіз
3. Регистрацияны қайталаңыз
4. `signInWithPassword` запросын басыңыз
5. "Response" табына өтіңіз
6. Қате мәтінін оқыңыз

**Мысал қателер:**
- `INVALID_EMAIL` - Email дұрыс емес
- `WEAK_PASSWORD` - Пароль әлсіз
- `EMAIL_EXISTS` - Email бұрыннан бар
- `OPERATION_NOT_ALLOWED` - Authentication әдісі қосылмаған

### 4-қадам: Тестілеу

1. Email/Password Authentication қосыңыз
2. Authorized domains тексеріңіз
3. Браузер кэшін тазартыңыз
4. Регистрацияны қайталаңыз

## Жиі кездесетін қателер

### "OPERATION_NOT_ALLOWED"
**Себебі:** Email/Password Authentication қосылмаған
**Шешу:** Firebase Console → Authentication → Sign-in method → Email/Password → Enable

### "INVALID_EMAIL"
**Себебі:** Email форматы дұрыс емес
**Шешу:** Email дұрыс форматта енгізіңіз

### "WEAK_PASSWORD"
**Себебі:** Пароль 6 символдан кем
**Шешу:** Кемінде 6 символ енгізіңіз

### "EMAIL_EXISTS"
**Себебі:** Бұл email бұрыннан тіркелген
**Шешу:** Басқа email пайдаланыңыз немесе кіруге өтіңіз

## Тестілеу алгоритмі

1. ✅ Firebase Console → Authentication → Sign-in method → Email/Password → Enable
2. ✅ Firebase Console → Project Settings → Authorized domains → домен қосылғанын тексеру
3. ✅ Браузер консольінде (F12) Network → Response → қатені оқу
4. ✅ Регистрацияны қайталау

## Ескерту

400 қатесі - бұл клиент қатесі, яғни:
- Запрос дұрыс жіберілген
- Firebase оны алып тұр
- Бірақ деректер дұрыс емес немесе баптаулар дұрыс емес

Ең жиі себеп - **Email/Password Authentication қосылмаған**!



