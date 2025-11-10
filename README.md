# Online Ta'lim Platformasi

Online o'qitish uchun interaktiv ta'lim platformasi. Flutter framework yordamida qurilgan mobile ilova.

## 🚀 Xususiyatlar

### Asosiy funksiyalar:
1. **Student Account Tizimi** - Foydalanuvchilar ro'yxatdan o'tishi va kirishi
2. **Video Darsliklar** - Video darsliklarni ko'rish va o'rganish
3. **Daraja Tizimi** - Testlar va videolar orqali daraja oshirish
4. **Turnirlar** - O'qituvchilar tomonidan uyushtiriladigan turnirlar
5. **Reyting Tizimi** - Barcha o'quvchilarning umumiy reytingi
6. **Premium Kodlar** - Yuqori ball olgan o'quvchilar uchun premium kodlar
7. **Mashq va Topshiriqlar** - Sinf bo'yicha topshiriqlar

## 📱 Ekranlar

### Authentication
- Splash Screen
- Login Screen
- Register Screen
- Forgot Password Screen

### Main Screens
- Home Screen (Bottom Navigation)
- Videos Screen
- Tests Screen
- Levels Screen
- Tournaments Screen
- Ranking Screen
- Premium/Promocodes Screen
- Assignments Screen
- Profile Screen

## 🛠 Texnologiyalar

- **Flutter** - Cross-platform mobile framework
- **Go Router** - Navigation
- **Provider** - State management (keyinroq qo'shiladi)
- **Material Design 3** - UI/UX

## 📦 Paketlar

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1
  go_router: ^13.0.0
  cached_network_image: ^3.3.1
  flutter_svg: ^2.0.9
  shimmer: ^3.0.0
  video_player: ^2.8.2
  chewie: ^1.7.4
  shared_preferences: ^2.2.2
  intl: ^0.19.0
  uuid: ^4.3.3
  font_awesome_flutter: ^10.6.0
```

## 🏗 Loyiha Strukturasi

```
lib/
├── constants/          # Konstanta qiymatlar
│   ├── app_constants.dart
│   └── app_routes.dart
├── models/            # Data modellar
│   ├── user_model.dart
│   ├── video_model.dart
│   ├── test_model.dart
│   ├── level_model.dart
│   ├── tournament_model.dart
│   └── ranking_model.dart
├── screens/           # Ekranlar
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── videos/
│   │   └── videos_screen.dart
│   ├── tests/
│   │   └── tests_screen.dart
│   ├── levels/
│   │   └── levels_screen.dart
│   ├── tournaments/
│   │   └── tournaments_screen.dart
│   ├── ranking/
│   │   └── ranking_screen.dart
│   ├── premium/
│   │   └── promocodes_screen.dart
│   ├── assignments/
│   │   └── assignments_screen.dart
│   ├── home_screen.dart
│   └── splash_screen.dart
├── widgets/           # Reusable widgetlar
│   ├── custom_button.dart
│   ├── custom_text_field.dart
│   ├── level_card.dart
│   └── video_card.dart
├── services/          # Servislar
│   └── app_router.dart
├── theme/             # Theme va dizayn
│   └── app_theme.dart
└── main.dart          # Entry point
```

## 🚦 Ishlatish

### Talablar
- Flutter SDK (3.9.2 yoki yuqori)
- Dart SDK
- Android Studio / VS Code
- Android SDK yoki iOS SDK

### O'rnatish

1. Repositoryni klonlang:
```bash
git clone https://github.com/Thedarik/upgrade.git
cd upgrade
```

2. Paketlarni o'rnating:
```bash
flutter pub get
```

3. Ilovani ishga tushiring:
```bash
flutter run
```

## 📝 Izohlar

- Hozircha frontend qismi to'liq tayyor
- Backend integratsiya keyinroq qo'shiladi
- Mock data ishlatilgan (backend bilan almashtiriladi)
- Ba'zi ekranlar placeholder sifatida qoldirilgan

## 🔜 Keyingi qadamlar

- [ ] Backend integratsiya (Firebase)
- [ ] State management (Provider/Riverpod)
- [ ] Video player to'liq funksiyasi
- [ ] Test bajarish ekrani
- [ ] Real-time reyting
- [ ] Push notifications
- [ ] Offline rejim
- [ ] Multi-language support

## 👥 Mualliflar

Development Team

## 📄 Litsenziya

Bu loyiha shaxsiy loyiha sifatida yaratilgan.
