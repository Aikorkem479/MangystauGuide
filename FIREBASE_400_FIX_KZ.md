# Firebase 400 Bad Request - Жедел шешу

## ⚠️ Мәселе
API ключ дұрыс (`AIzaSyCTI7ZcezOcjQy5N0ofqj5q_FeJoSMxabo`), бірақ Firebase 400 қайтарады.

## ✅ Ең маңызды: Email/Password Authentication қосу

**Бұл ең жиі себеп!**

1. [Firebase Console](https://console.firebase.google.com/project/turizmappzerde/authentication/providers) өтіңіз
2. **Authentication** → **Sign-in method** табына өтіңіз
3. **Email/Password** опциясын табыңыз
4. Егер "Not enabled" болса:
   - "Enable" қосыңыз
   - "Save" басыңыз

## 🔍 Қатені тексеру

### Браузер консольінде (F12):

1. **Network** табына өтіңіз
2. Регистрацияны қайталаңыз
3. `signInWithPassword` немесе `signUp` запросын басыңыз
4. **Response** табына өтіңіз
5. Қате мәтінін оқыңыз

**Мысал қателер:**
```json
{
  "error": {
    "code": 400,
    "message": "OPERATION_NOT_ALLOWED",
    "errors": [...]
  }
}
```

## 📋 Мүмкін қателер және шешулері

### 1. OPERATION_NOT_ALLOWED ⚠️ ЕҢ ЖИІ!
**Себебі:** Email/Password Authentication қосылмаған
**Шешу:** Firebase Console → Authentication → Sign-in method → Email/Password → Enable

### 2. INVALID_EMAIL
**Себебі:** Email форматы дұрыс емес
**Шешу:** Дұрыс формат: `example@email.com`

### 3. WEAK_PASSWORD
**Себебі:** Пароль 6 символдан кем
**Шешу:** Кемінде 6 символ енгізіңіз

### 4. EMAIL_EXISTS
**Себебі:** Email бұрыннан тіркелген
**Шешу:** Басқа email пайдаланыңыз немесе кіруге өтіңіз

### 5. INVALID_CREDENTIAL
**Себебі:** Email немесе пароль дұрыс емес
**Шешу:** Деректерді тексеріңіз

## 🔧 Authorized Domains тексеру

1. Firebase Console → **Project Settings** → **General**
2. **Authorized domains** бөлімін табыңыз
3. Тексеріңіз:
   - ✅ `localhost` (дамыту үшін)
   - ✅ `sapatour.vercel.app` (Vercel домені)
   - ✅ `vercel.app` (барлық Vercel домендері)

Егер домен жоқ болса - "Add domain" батырмасын басып қосыңыз.

## ✅ Тестілеу алгоритмі

1. ✅ Firebase Console → Authentication → Sign-in method → Email/Password → **Enable**
2. ✅ Firebase Console → Project Settings → Authorized domains → домен қосылғанын тексеру
3. ✅ Браузер консольінде (F12) Network → Response → қатені оқу
4. ✅ Регистрацияны қайталау

## 💡 Ескерту

400 қатесі - бұл клиент қатесі:
- ✅ Запрос дұрыс жіберілген
- ✅ Firebase оны алып тұр
- ❌ Бірақ деректер дұрыс емес **немесе** баптаулар дұрыс емес

**Ең жиі себеп - Email/Password Authentication қосылмаған!**

---

## 🚀 Жедел тестілеу

1. Firebase Console → Authentication → Sign-in method
2. Email/Password → Enable → Save
3. Браузер кэшін тазарту
4. Регистрацияны қайталау

Егер бәрі дұрыс болса - регистрация жұмыс істей бастайды!



