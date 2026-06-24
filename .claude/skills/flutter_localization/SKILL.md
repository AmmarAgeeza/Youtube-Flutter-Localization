# Flutter Localization Skill

## Purpose

Add Flutter localization using the official ARB-based approach.

Supported by default:

- English (`en`)
- Arabic (`ar`)
- Automatic RTL support

---

# When To Use

Use this skill when the user wants to:

- Add localization to a Flutter project
- Support multiple languages
- Add Arabic translations
- Configure `flutter_localizations`
- Create ARB files
- Generate `AppLocalizations`
- Localize existing hardcoded strings

---

# Step 1: Configure Dependencies

Update `pubspec.yaml`:

```yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: ^0.20.2

flutter:
  generate: true
```

---

# Step 2: Create l10n.yaml

Create:

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
```

---

# Step 3: Create Translation Files

Create:

`lib/l10n/app_en.arb`

```json
{
  "@@locale": "en",
  "hello": "Hello",
  "welcome": "Welcome"
}
```

Create:

`lib/l10n/app_ar.arb`

```json
{
  "@@locale": "ar",
  "hello": "مرحبا",
  "welcome": "أهلاً بك"
}
```

---

# Step 4: Configure MaterialApp

```dart
MaterialApp(
  localizationsDelegates:
      AppLocalizations.localizationsDelegates,
  supportedLocales:
      AppLocalizations.supportedLocales,
);
```

---

# Step 5: Generate Localization Files

Run:

```bash
flutter gen-l10n
```

---

# Step 6: Use Translations

Import:

```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

Usage:

```dart
Text(
  AppLocalizations.of(context)!.hello,
)
```

Optional extension:

```dart
extension LocalizationExt on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.of(this)!;
}
```

Usage:

```dart
Text(context.l10n.hello)
```

---

# Language Switching

```dart
MaterialApp(
  locale: currentLocale,
  localizationsDelegates:
      AppLocalizations.localizationsDelegates,
  supportedLocales:
      AppLocalizations.supportedLocales,
);
```

Manage locale state using your preferred solution:

- Bloc / Cubit
- Riverpod
- Provider
- GetX

---

# RTL Support

Flutter automatically switches between LTR and RTL when the current locale is an RTL language.

To ensure layouts adapt correctly, always use directional widgets and properties.

## Preferred Widgets

Use:

```dart
EdgeInsetsDirectional
```

instead of:

```dart
EdgeInsets
```

when the layout depends on left/right direction.

Use:

```dart
AlignmentDirectional
```

instead of:

```dart
Alignment.topLeft
Alignment.topRight
```

Use:

```dart
BorderRadiusDirectional
```

instead of fixed left/right border radius values.

Use:

```dart
PositionedDirectional
```

instead of:

```dart
Positioned(
  left: ...
)
```

Use:

```dart
TextAlign.start
TextAlign.end
```

instead of:

```dart
TextAlign.left
TextAlign.right
```

---

## Example

```dart
Center(
  child: SizedBox(
    height: 200,
    width: 200,
    child: Stack(
      children: [
        Container(
          color: Colors.blueGrey,
          child: const FlutterLogo(size: 200),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(
            top: 10,
            start: 20,
          ),
          child: Align(
            alignment: AlignmentDirectional.topStart,
            child: Text(
              AppLocalizations.of(context)!.hello,
            ),
          ),
        ),
      ],
    ),
  ),
)
```

When locale is English:

- `start` = left
- `topStart` = top-left

When locale is Arabic:

- `start` = right
- `topStart` = top-right

No custom `Directionality` widget is required.

---

# Hardcoded String Localization

When localizing an existing project, scan the entire `lib/` directory and replace user-facing hardcoded strings with localized keys.

## Scan For

- Text widgets
- AppBar titles
- Button labels
- TextField hints
- TextField labels
- Dialog titles
- Dialog messages
- Bottom sheets
- SnackBars
- Dropdown labels
- Validation messages
- Error messages shown to users
- Empty states
- Success messages

---

## Ignore

Do not localize:

- API URLs
- Endpoints
- Route names
- Asset paths
- IDs
- Keys
- Logger messages
- `print()`
- `debugPrint()`
- Generated files
- `.g.dart`
- `.freezed.dart`
- `.gr.dart`

---

## Create Localization Keys

Examples:

```dart
Text('Login')
```

↓

```json
{
  "login": "Login"
}
```

```dart
Text('Forgot Password?')
```

↓

```json
{
  "forgotPassword": "Forgot Password?"
}
```

```dart
Text('Create Account')
```

↓

```json
{
  "createAccount": "Create Account"
}
```

Use meaningful camelCase names.

---

## Update ARB Files

`app_en.arb`

```json
{
  "login": "Login",
  "forgotPassword": "Forgot Password?",
  "createAccount": "Create Account"
}
```

`app_ar.arb`

```json
{
  "login": "تسجيل الدخول",
  "forgotPassword": "نسيت كلمة المرور؟",
  "createAccount": "إنشاء حساب"
}
```

---

## Replace Source Code

Before:

```dart
Text('Login')
```

After:

```dart
Text(
  AppLocalizations.of(context)!.login,
)
```

Before:

```dart
TextField(
  hintText: 'Enter your email',
)
```

After:

```dart
TextField(
  hintText:
      AppLocalizations.of(context)!.enterYourEmail,
)
```

---

## Import Localization

Add if missing:

```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

---

## Verify Localization

Run:

```bash
flutter gen-l10n
```

Then:

```bash
flutter analyze
```

Ensure:

- No user-facing hardcoded strings remain.
- All keys exist in ARB files.
- The project builds successfully.
- English translations work.
- Arabic translations work.
- RTL layouts display correctly.

---

# Adding New Languages

Create a new ARB file:

```text
lib/l10n/app_fr.arb
```

Example:

```json
{
  "@@locale": "fr",
  "hello": "Bonjour"
}
```

Run:

```bash
flutter gen-l10n
```

No additional code changes are required.

---

# Best Practices

- Use meaningful keys.
- Keep English as the template language.
- Never edit generated localization files.
- Use ARB metadata for descriptions when needed.
- Prefer directional widgets over fixed left/right positioning.
- Keep all user-facing text localized.
- Test every supported language before release.

---

# Final Checklist

- Localization dependencies added.
- `l10n.yaml` created.
- ARB files created.
- `flutter gen-l10n` executed.
- MaterialApp configured.
- RTL-safe widgets used.
- Hardcoded strings localized.
- App builds successfully.
- English works.
- Arabic works.
- RTL layouts render correctly.

```

```
