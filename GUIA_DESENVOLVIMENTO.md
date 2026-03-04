# 🚀 CHOFAIR USER APP - GUIA RÁPIDO DE DESENVOLVIMENTO

## 📱 Informações do Projeto

**Nome:** Chofair User App (Aplicativo do Passageiro)  
**Versão:** 2.0.0 (Modernizado 2026)  
**Flutter:** 3.41.0+  
**Dart:** 3.11.0+  
**Android SDK:** 36  
**Status:** ✅ Pronto para desenvolvimento

---

## ⚡ Comandos Essenciais

### Setup Inicial

```bash
# 1. Instalar dependências
flutter pub get

# 2. Limpar build anterior (se necessário)
flutter clean

# 3. Verificar ambiente
flutter doctor -v

# 4. Listar devices disponíveis
flutter devices
```

### Desenvolvimento

```bash
# Rodar em modo debug (hot reload ativado)
flutter run

# Rodar em device específico
flutter run -d <device-id>

# Rodar com verbose
flutter run -v

# Hot reload manual
# Pressione 'r' no terminal durante execução

# Hot restart
# Pressione 'R' no terminal durante execução
```

### Build

```bash
# Build APK Debug (para testes)
flutter build apk --debug

# Build APK Release (para produção)
flutter build apk --release

# Build App Bundle (para Google Play)
flutter build appbundle --release

# Build com análise de tamanho
flutter build apk --analyze-size
```

### Testes e Qualidade

```bash
# Analisar código (linter)
flutter analyze

# Formatar código automaticamente
dart format lib/

# Rodar testes
flutter test

# Rodar testes com coverage
flutter test --coverage

# Ver coverage HTML
# Windows PowerShell:
genhtml coverage/lcov.info -o coverage/html
```

### Debugging

```bash
# Limpar cache e rebuild
flutter clean && flutter pub get && flutter run

# Ver logs do device
flutter logs

# Ver performance
flutter run --profile

# DevTools (abrir navegador)
flutter pub global activate devtools
flutter pub global run devtools
```

### Dependências

```bash
# Ver pacotes desatualizados
flutter pub outdated

# Atualizar pacotes (respeita constraints)
flutter pub upgrade

# Atualizar versões major (cuidado!)
flutter pub upgrade --major-versions

# Adicionar novo pacote
flutter pub add nome_do_pacote

# Remover pacote
flutter pub remove nome_do_pacote
```

---

## 📂 Estrutura do Projeto

```
lib/
├── main.dart                      # Entry point do app
├── my_colors.dart                 # Cores antigas (deprecated)
├── assistants/                    # Helpers e métodos auxiliares
│   ├── assistant_methods.dart     # Métodos gerais
│   ├── geofire_assistant.dart     # GeoFire queries
│   └── request_assistant.dart     # HTTP requests
├── authentication/                # Telas de autenticação
│   ├── login_screen.dart          # ✅ Modernizado
│   ├── signup_screen.dart         # ✅ Modernizado
│   └── password_recover.dart      # ✅ Modernizado
├── global/                        # Variáveis e configs globais
│   ├── global.dart                # User data, Firebase instances
│   └── map_key.dart               # Google Maps API key
├── info_handler/                  # Gerenciamento de informações
│   └── app_info.dart              # Provider para dados do app
├── mainscreens/                   # Telas principais
│   ├── main_screen.dart           # Tela principal com mapa
│   ├── search_places_screen.dart  # Busca de lugares
│   └── select_nearest_active_driver_screen.dart
├── models/                        # Modelos de dados
│   ├── active_nearby_available_drivers.dart
│   ├── direction_details_info.dart
│   ├── directions.dart
│   ├── predicted_places.dart
│   └── user_model.dart
├── services/                      # ✅ Novo - Serviços
│   └── image_upload_service.dart  # Upload de fotos
├── splashScreen/
│   └── splash_screen.dart         # Splash inicial
└── widgets/                       # Componentes reutilizáveis
    ├── design_system.dart         # ✅ Novo - Design System
    ├── my_drawer.dart             # Menu lateral
    ├── place_predection_tile.dart # Item de autocomplete
    ├── progress_dialog.dart       # Dialog de loading
    └── snack_bar.dart             # ✅ Modernizado
```

---

## 🎨 Usando o Design System

### Importar

```dart
import 'package:chofair_user/widgets/design_system.dart';
```

### Componentes Disponíveis

1. **AppCard** - Card padronizado
2. **AppTextField** - Campo de texto
3. **AppPrimaryButton** - Botão principal
4. **AppSecondaryButton** - Botão secundário
5. **AppLoadingIndicator** - Loading
6. **AppEmptyState** - Estado vazio
7. **AppDividerWithText** - Divisor
8. **AppBadge** - Badge
9. **AppAvatar** - Avatar
10. **AppSectionTitle** - Título de seção

### Exemplo Completo

```dart
import 'package:flutter/material.dart';
import 'package:chofair_user/widgets/design_system.dart';

class MinhaTelaScreen extends StatefulWidget {
  const MinhaTelaScreen({super.key});

  @override
  State<MinhaTelaScreen> createState() => _MinhaTelaScreenState();
}

class _MinhaTelaScreenState extends State<MinhaTelaScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Minha Tela'),
        backgroundColor: AppColors.primary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.spacingLarge),
          child: Column(
            children: [
              AppCard(
                child: Column(
                  children: [
                    AppSectionTitle(
                      title: 'Dados',
                      subtitle: 'Preencha os campos',
                    ),
                    
                    AppTextField(
                      controller: _controller,
                      labelText: 'Nome',
                      prefixIcon: Icons.person,
                    ),
                    
                    SizedBox(height: AppSizes.spacingMedium),
                    
                    AppPrimaryButton(
                      text: 'SALVAR',
                      icon: Icons.save,
                      isLoading: _isLoading,
                      onPressed: () => _handleSave(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleSave() async {
    setState(() => _isLoading = true);
    
    // Lógica de salvamento
    await Future.delayed(Duration(seconds: 2));
    
    setState(() => _isLoading = false);
    
    if (mounted) {
      showGreenSnackBar(context, 'Salvo com sucesso!');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

---

## 🔥 Firebase - Configuração

### Estrutura do Realtime Database

```json
{
  "users": {
    "user_id_123": {
      "id": "user_id_123",
      "name": "João Silva",
      "email": "joao@email.com",
      "phone": "+55 11 99999-9999",
      "photoUrl": "https://firebasestorage.../user_id_123.jpg"
    }
  },
  "rideRequests": {
    "request_id_456": {
      "userId": "user_id_123",
      "origin": {...},
      "destination": {...},
      "status": "waiting",
      "timestamp": 1234567890
    }
  }
}
```

### Regras de Segurança (Database Rules)

```json
{
  "rules": {
    "users": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    },
    "rideRequests": {
      "$requestId": {
        ".read": "data.child('userId').val() === auth.uid",
        ".write": "data.child('userId').val() === auth.uid"
      }
    }
  }
}
```

### Storage Rules

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /user_profile_photos/{userId}.jpg {
      allow read: if true;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

---

## 🗺️ Google Maps - Configuração

### Android (android/app/src/main/AndroidManifest.xml)

```xml
<manifest>
    <application>
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
    </application>
</manifest>
```

### Código (lib/global/map_key.dart)

```dart
String mapKey = "YOUR_GOOGLE_MAPS_API_KEY";
```

### Habilitar APIs no Google Cloud Console

1. Maps SDK for Android
2. Maps SDK for iOS
3. Directions API
4. Places API
5. Geocoding API

---

## 📱 Permissões Android

### Necessárias (já configuradas)

```xml
<!-- Localização -->
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>

<!-- Internet -->
<uses-permission android:name="android.permission.INTERNET"/>

<!-- Mídia (Android 13+) -->
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
<uses-permission android:name="android.permission.READ_MEDIA_VIDEO"/>

<!-- Câmera -->
<uses-permission android:name="android.permission.CAMERA"/>
```

### Solicitar em Runtime

```dart
import 'package:geolocator/geolocator.dart';

Future<void> requestLocationPermission() async {
  LocationPermission permission = await Geolocator.checkPermission();
  
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }
  
  if (permission == LocationPermission.deniedForever) {
    // Abrir configurações
    await Geolocator.openLocationSettings();
  }
}
```

---

## 🐛 Troubleshooting

### Problema: Erro ao rodar flutter run

**Solução:**
```bash
flutter clean
flutter pub get
flutter run
```

### Problema: Gradle build failed

**Solução:**
```bash
cd android
./gradlew clean
cd ..
flutter run
```

### Problema: Firebase não conecta

**Verificar:**
1. google-services.json está em `android/app/`
2. ApplicationId no build.gradle corresponde ao Firebase
3. SHA-1 cadastrado no Firebase Console

### Problema: Google Maps não aparece

**Verificar:**
1. API Key configurada
2. APIs habilitadas no Google Cloud Console
3. Billing ativado no projeto

### Problema: Hot reload não funciona

**Solução:**
```bash
# No terminal do flutter run, pressione:
R  # Restart completo
q  # Quit
```

---

## 📊 Performance Tips

### 1. Usar const sempre que possível

```dart
// ✅ Bom
const Text('Hello');
const SizedBox(height: 16);

// ❌ Ruim
Text('Hello');
SizedBox(height: 16);
```

### 2. Evitar rebuilds desnecessários

```dart
// Use ValueListenableBuilder ou Provider
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: counter,
      builder: (context, value, child) {
        return Text('$value'); // Só reconstrói este Text
      },
    );
  }
}
```

### 3. Lazy loading de imagens

```dart
import 'package:cached_network_image/cached_network_image.dart';

CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
```

---

## 🔐 Segurança - Boas Práticas

### 1. Nunca commitar chaves de API

```gitignore
# .gitignore
lib/global/map_key.dart
android/app/google-services.json
ios/Runner/GoogleService-Info.plist
.env
```

### 2. Validar inputs

```dart
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Campo obrigatório';
  }
  if (!value.contains('@')) {
    return 'E-mail inválido';
  }
  return null;
}
```

### 3. Usar HTTPS sempre

```dart
// ✅ Bom
final url = Uri.parse('https://api.example.com/data');

// ❌ Ruim
final url = Uri.parse('http://api.example.com/data');
```

---

## 📚 Recursos Úteis

### Documentação Oficial
- [Flutter Docs](https://flutter.dev/docs)
- [Dart Docs](https://dart.dev/guides)
- [Firebase Docs](https://firebase.google.com/docs)

### Packages Úteis
- [pub.dev/packages/provider](https://pub.dev/packages/provider)
- [pub.dev/packages/google_maps_flutter](https://pub.dev/packages/google_maps_flutter)
- [pub.dev/packages/firebase_auth](https://pub.dev/packages/firebase_auth)

### Comunidade
- [Flutter Brasil no Discord](https://discord.gg/flutter-brasil)
- [Stack Overflow Flutter Tag](https://stackoverflow.com/questions/tagged/flutter)
- [r/FlutterDev](https://reddit.com/r/FlutterDev)

---

## ✅ Checklist Antes de Release

- [ ] Remover todos os `print()` e debugs
- [ ] Atualizar versão em `pubspec.yaml`
- [ ] Rodar `flutter analyze` sem erros
- [ ] Testar em múltiplos dispositivos
- [ ] Verificar permissões necessárias
- [ ] Testar fluxo completo de usuário
- [ ] Build release sem warnings
- [ ] Verificar Firebase Rules
- [ ] Testar modo offline
- [ ] Validar tratamento de erros

---

**Última atualização:** 03/03/2026  
**Versão do documento:** 1.0  
**Mantenedor:** Thiago
