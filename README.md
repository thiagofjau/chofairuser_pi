# 🚗 Chofair User App

Aplicativo mobile para usuários solicitarem corridas de transporte particular. Desenvolvido em Flutter com Firebase e Google Maps.

![Flutter](https://img.shields.io/badge/Flutter-3.41.0-blue)
![Dart](https://img.shields.io/badge/Dart-3.11.0-blue)
![Android](https://img.shields.io/badge/Android-SDK%2036-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

---

## 📋 Índice

- [Sobre o Projeto](#sobre-o-projeto)
- [Funcionalidades](#funcionalidades)
- [Tecnologias](#tecnologias)
- [Pré-requisitos](#pré-requisitos)
- [Instalação](#instalação)
- [Configuração](#configuração)
- [Como Executar](#como-executar)
- [Build e Deploy](#build-e-deploy)
- [Estrutura do Projeto](#estrutura-do-projeto)
- [Melhorias Implementadas](#melhorias-implementadas)
- [Problemas Conhecidos](#problemas-conhecidos)
- [Contribuindo](#contribuindo)

---

## 📖 Sobre o Projeto

O **Chofair User App** é um aplicativo de transporte particular onde usuários podem:
- Solicitar corridas com motoristas disponíveis na região
- Visualizar rotas no mapa em tempo real
- Calcular preço estimado da corrida
- Gerenciar locais favoritos
- Visualizar histórico de viagens
- Gerenciar perfil e configurações

---

## ✨ Funcionalidades

### 🗺️ Mapa e Navegação
- ✅ Localização em tempo real do usuário
- ✅ Busca de endereços com autocomplete (Google Places API)
- ✅ Seleção de origem e destino
- ✅ Desenho de rota no mapa (Polyline)
- ✅ Marcadores de origem e destino
- ✅ Edição de endereços (origem e destino)

### 💰 Cálculo de Corrida
- ✅ Distância em quilômetros
- ✅ Tempo estimado da viagem
- ✅ Cálculo de preço dinâmico:
  - Bandeirada: R$ 5,00
  - Por km: R$ 2,50/km
  - Taxa mínima: R$ 8,00

### 👤 Perfil do Usuário
- ✅ Tela "Minha Conta" com botão voltar
- ✅ Edição de informações pessoais
- ✅ Métodos de pagamento
- ✅ Locais favoritos (casa, trabalho, etc.)
- ✅ Preferências de notificações

### 📜 Histórico
- ✅ Visualização de corridas anteriores
- ✅ Filtros por período
- ✅ Detalhes de cada viagem

### 🔥 Firebase
- ✅ Firebase Authentication (login/registro)
- ✅ Firebase Realtime Database (dados em tempo real)
- ✅ Firebase Storage (fotos de perfil)
- ✅ Firebase Cloud Messaging (notificações push)

---

## 🛠️ Tecnologias

### Core
| Tecnologia | Versão |
|-----------|--------|
| **Flutter** | 3.41.0 |
| **Dart** | 3.11.0 |
| **Android SDK** | 36 |
| **Gradle** | 8.12 |
| **Android Gradle Plugin** | 8.9.1 |
| **Kotlin** | 2.3.0 |
| **Java** | OpenJDK 21.0.9 |

### Firebase
| Package | Versão |
|---------|--------|
| `firebase_core` | 4.5.0 |
| `firebase_auth` | 6.2.0 |
| `firebase_database` | 12.1.4 |
| `firebase_storage` | 13.1.0 |
| `firebase_messaging` | 16.1.2 |

### Google Maps & Localização
| Package | Versão |
|---------|--------|
| `google_maps_flutter` | 2.9.0 |
| `geolocator` | 14.0.2 |
| `flutter_geofire` | 2.0.7 |
| `flutter_polyline_points` | 3.1.0 |

### Gerenciamento de Estado & HTTP
| Package | Versão |
|---------|--------|
| `provider` | 6.1.2 |
| `http` | 1.2.2 |

### UI/UX
| Package | Versão |
|---------|--------|
| `fluttertoast` | 9.0.0 |
| `smooth_star_rating_nsafe` | 1.0.0+1 |
| `cached_network_image` | 3.4.1 |

### Upload de Arquivos
| Package | Versão |
|---------|--------|
| `image_picker` | 1.1.2 |
| `flutter_image_compress` | 2.3.0 |
| `file_picker` | 8.1.6 |
| `path_provider` | 2.1.5 |

---

## ⚙️ Pré-requisitos

### Software Necessário

1. **Flutter SDK 3.41.0+**
   ```bash
   # Verificar instalação
   flutter --version
   ```

2. **Android Studio** (ou VS Code com extensões Flutter/Dart)
   - Android SDK 36
   - Android SDK Command-line Tools
   - Android SDK Build-Tools
   - Android Emulator (opcional)

3. **Git**
   ```bash
   git --version
   ```

4. **Java JDK 21+**
   ```bash
   java --version
   ```

### Contas Necessárias

1. **Google Cloud Platform**
   - Billing ativo (Free Tier: $200/mês gratuito)
   - APIs ativadas:
     - Maps SDK for Android
     - Geocoding API
     - Directions API
     - Places API

2. **Firebase**
   - Projeto criado no [Firebase Console](https://console.firebase.google.com)
   - `google-services.json` baixado

---

## 📦 Instalação

### 1. Clonar o Repositório

```bash
git clone https://github.com/thiagofjau/chofairuser_pi.git
cd chofairuser_pi
```

### 2. Instalar Dependências

```bash
flutter pub get
```

### 3. Verificar Configuração do Flutter

```bash
flutter doctor -v
```

Garanta que todos os checks estejam ✅ (exceto opcionais como iOS se estiver no Windows).

---

## 🔧 Configuração

### 1. Google Maps API

#### Obter API Key

1. Acesse [Google Cloud Console](https://console.cloud.google.com)
2. Crie um projeto ou selecione existente
3. Vá em **APIs & Services** > **Credentials**
4. Crie uma **API Key**
5. Configure restrições:
   - **Application restrictions**: Android apps
   - **Package name**: `com.thiago.chofairuser`
   - **SHA-1**: Obtenha com `cd android && ./gradlew signingReport`

#### Ativar APIs (OBRIGATÓRIO)

No [Google Cloud Console](https://console.cloud.google.com/apis/library):

1. **Maps SDK for Android**: https://console.cloud.google.com/apis/library/maps-android-backend.googleapis.com
2. **Geocoding API**: https://console.cloud.google.com/apis/library/geocoding-backend.googleapis.com
3. **Directions API**: https://console.cloud.google.com/apis/library/directions-backend.googleapis.com
4. **Places API**: https://console.cloud.google.com/apis/library/places-backend.googleapis.com

Clique em **ENABLE** para cada uma.

#### Adicionar no Projeto

Edite `lib/global/map_key.dart`:

```dart
String mapKey = "SUA_API_KEY_AQUI";
```

Também está configurado em `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="SUA_API_KEY_AQUI"/>
```

### 2. Firebase

#### Criar Projeto Firebase

1. Acesse [Firebase Console](https://console.firebase.google.com)
2. Crie um novo projeto
3. Ative o modo de teste no Realtime Database
4. Configure Authentication (Email/Password)

#### Baixar `google-services.json`

1. No Firebase Console, vá em **Project Settings**
2. Na aba **General**, role até **Your apps**
3. Clique no ícone Android
4. Registre o app com package name: `com.thiago.chofairuser`
5. Baixe `google-services.json`
6. Coloque em `android/app/google-services.json`

#### Configurar Regras do Realtime Database

```json
{
  "rules": {
    ".read": "auth != null",
    ".write": "auth != null",
    "users": {
      "$uid": {
        ".read": "$uid === auth.uid",
        ".write": "$uid === auth.uid"
      }
    },
    "drivers": {
      ".read": true,
      ".write": "auth != null"
    },
    "All Ride Requests": {
      ".read": "auth != null",
      ".write": "auth != null"
    },
    "activeDrivers": {
      ".read": true,
      ".write": "auth != null"
    }
  }
}
```

### 3. Configurações Adicionais

#### Permissões Android

Já configuradas em `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
```

---

## 🚀 Como Executar

### Modo Debug (Desenvolvimento)

#### Com Dispositivo Físico Conectado

1. Ative **Depuração USB** no celular:
   - Configurações > Sobre o telefone
   - Toque 7x em "Número da versão"
   - Volte > Opções do desenvolvedor > Depuração USB

2. Conecte o cabo USB

3. Execute:
   ```bash
   flutter devices  # Verificar dispositivo conectado
   flutter run
   ```

#### Com Emulador Android

1. Abra Android Studio > AVD Manager
2. Crie/Inicie um emulador
3. Execute:
   ```bash
   flutter run
   ```

### Modo Release (Produção)

```bash
flutter run --release
```

### Hot Reload Durante Desenvolvimento

Após `flutter run`, pressione:
- `r` → Hot reload (rápido, mantém estado)
- `R` → Hot restart (reinicia o app)
- `q` → Quit

---

## 📱 Build e Deploy

### Build APK (Debug)

```bash
flutter build apk --debug
```

Localização: `build/app/outputs/flutter-apk/app-debug.apk`

### Build APK (Release)

```bash
flutter build apk --release
```

Localização: `build/app/outputs/flutter-apk/app-release.apk`

### Build App Bundle (Google Play)

```bash
flutter build appbundle --release
```

Localização: `build/app/outputs/bundle/release/app-release.aab`

### Instalar APK Manualmente

```bash
# Via ADB
adb install build/app/outputs/flutter-apk/app-debug.apk

# Via Flutter
flutter install
```

---

## 📂 Estrutura do Projeto

```
chofairUserApp-main/
├── android/                    # Configurações Android
│   ├── app/
│   │   ├── build.gradle       # Dependências Android
│   │   ├── google-services.json  # Firebase config
│   │   └── src/main/
│   │       ├── AndroidManifest.xml
│   │       └── kotlin/com/thiago/chofairuser/
│   │           └── MainActivity.kt
│   └── build.gradle           # Gradle raiz
│
├── lib/                       # Código Dart/Flutter
│   ├── main.dart             # Entry point
│   │
│   ├── assistants/           # Helpers para APIs
│   │   ├── assistant_methods.dart  # Geocoding, Directions
│   │   ├── geofire_assistant.dart  # Geolocalização
│   │   └── request_assistant.dart  # HTTP requests
│   │
│   ├── authentication/       # Telas de autenticação
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   └── password_recover.dart
│   │
│   ├── global/               # Variáveis globais
│   │   ├── global.dart       # User, Firebase instances
│   │   └── map_key.dart      # Google Maps API Key
│   │
│   ├── info_handler/         # Provider state management
│   │   └── app_info.dart     # Origem/destino state
│   │
│   ├── mainscreens/          # Telas principais
│   │   ├── main_screen.dart  # Tela do mapa
│   │   ├── search_places_screen.dart  # Busca de lugares
│   │   ├── select_nearest_active_driver_screen.dart  # Lista motoristas
│   │   ├── user_profile_screen.dart  # Minha Conta
│   │   ├── trip_history_screen.dart  # Histórico
│   │   └── favorite_locations_screen.dart  # Favoritos
│   │
│   ├── models/               # Modelos de dados
│   │   ├── active_nearby_available_drivers.dart
│   │   ├── direction_details_info.dart  # Distância/duração
│   │   ├── directions.dart              # Origem/destino
│   │   ├── predicted_places.dart        # Autocomplete
│   │   └── user_model.dart
│   │
│   ├── services/             # Serviços
│   │   └── image_upload_service.dart  # Upload Firebase Storage
│   │
│   ├── splashScreen/
│   │   └── splash_screen.dart
│   │
│   ├── widgets/              # Componentes reutilizáveis
│   │   ├── my_drawer.dart    # Menu lateral
│   │   ├── place_predection_tile.dart  # Item de busca
│   │   ├── progress_dialog.dart
│   │   ├── snack_bar.dart
│   │   ├── modern_ui_components.dart   # 5 componentes
│   │   └── user_profile_components.dart # 6 componentes
│   │
│   └── my_colors/
│       └── my_colors.dart
│
├── images/                   # Assets de imagens
├── pubspec.yaml             # Dependências Flutter
├── analysis_options.yaml    # Lint rules
└── README.md               # Este arquivo
```

---

## 🎨 Melhorias Implementadas (2026)

### ✅ Correções Críticas

1. **MainActivity Package Fix**
   - **❌ Antes**: `com.example.chofair_user` (crash imediato)
   - **✅ Depois**: `com.thiago.chofairuser` (package correto)

2. **RangeError Elimination**
   - **❌ Antes**: `Invalid value: Not in inclusive range 0..29: 34`
   - **✅ Depois**: Validação completa de arrays antes de acessar índices
   - Arquivos corrigidos:
     - `lib/assistants/assistant_methods.dart` (Geocoding + Directions)
     - `lib/mainscreens/main_screen.dart` (substring validations)

3. **Layout Overflow Fix**
   - **❌ Antes**: Container transbordava 107px, botão fora da tela
   - **✅ Depois**: Altura ajustada, botão sempre visível

### ✅ UI/UX Modernização

#### Tela de Corrida (Main Screen)
- ✅ **Detalhes da corrida** após traçar rota:
  - Distância em km (ex: "2.5 km")
  - Tempo estimado (ex: "8 min")
  - Preço calculado (ex: "R$ 11,25")
- ✅ Container animado com informações
- ✅ Botão "CONFIRMAR CORRIDA" destacado
- ✅ Cálculo de preço dinâmico:
  ```
  Bandeirada: R$ 5,00
  Por km: R$ 2,50
  Mínimo: R$ 8,00
  ```
- ✅ Botão "Buscar Corrida" sempre visível (sem scroll)

#### Minha Conta
- ✅ Título alterado de "Meu Perfil" → "Minha Conta"
- ✅ AppBar com botão voltar
- ✅ Design consistente com outras telas

#### Edição de Endereços
- ✅ **Origem editável**: Toque em "Seu local" para corrigir
- ✅ **Destino persistente**: Mantém texto ao reabrir busca
- ✅ Botão "X" no campo de busca para limpar
- ✅ Ícone de edição visual no "Seu local"
- ✅ `SearchPlacesScreen` com parâmetros:
  - `initialText`: Texto pré-preenchido
  - `isOrigin`: Edita origem ou destino
- ✅ `PlacePredictionTileDesign` atualiza origem OU destino conforme contexto

#### Novas Telas

**User Profile Screen**
- ProfileHeader com avatar e estatísticas
- UsageStatsCard (total de viagens, gasto, etc.)
- Menu de configurações organizado
- Navegação para Favoritos e Histórico

**Trip History Screen**
- Lista de viagens anteriores
- Filtros por período (Semana, Mês, Ano)
- Card timeline para cada viagem
- Bottom sheet com detalhes completos
- Opções: "Repetir Viagem", "Pedir Ajuda"

**Favorite Locations Screen**
- CRUD de locais favoritos
- Ícones customizados (casa, trabalho, gym, etc.)
- Dialog para adicionar/editar
- Integração futura com Firebase

#### Componentes Reutilizáveis

**ModernUIComponents.dart (5 componentes)**
1. `LocationSelectionCard` - Seleção origem/destino
2. `QuickActionCard` - Ações rápidas
3. `PrimaryButton` - Botão padrão com loading
4. `TripInfoCard` - Info de distância/duração/preço
5. `RideConfirmationSheet` - Bottom sheet confirmação

**UserProfileComponents.dart (6 componentes)**
6. `FavoriteLocationCard` - Card de favorito
7. `TripHistoryCard` - Item de histórico
8. `ProfileMenuCard` - Item de menu
9. `ProfileHeader` - Cabeçalho do perfil
10. `UsageStatsCard` - Estatísticas
11. `ProfileMenuCard` (variations)

### ✅ Validações e Segurança

1. **Google API Response Validation**
   ```dart
   // Geocoding API
   if (response["status"] == "OK" && 
       response["results"] != null && 
       response["results"].length > 0) {
     // Safe access
   }
   
   // Directions API
   if (responseDirectionApi["status"] != "OK") {
     print("❌ [DIRECTIONS] API Error: ${responseDirectionApi["status"]}");
     return null;
   }
   ```

2. **Substring Safety**
   ```dart
   // Antes
   text.substring(0, 34)
   
   // Depois
   text.length > 34 
     ? "${text.substring(0, 34)}..." 
     : text
   ```

3. **Try-Catch nas APIs**
   ```dart
   try {
     directionDetailsInfo.distance_text = leg["distance"]?["text"] ?? "N/A";
   } catch (e) {
     print("❌ [DIRECTIONS] Erro: $e");
     return null;
   }
   ```

### ✅ Google Cloud APIs Configuration

**APIs Requeridas (com links diretos):**

1. [Maps SDK for Android](https://console.cloud.google.com/apis/library/maps-android-backend.googleapis.com)
2. [Geocoding API](https://console.cloud.google.com/apis/library/geocoding-backend.googleapis.com)
3. [Directions API](https://console.cloud.google.com/apis/library/directions-backend.googleapis.com)
4. [Places API](https://console.cloud.google.com/apis/library/places-backend.googleapis.com)

**Documentação Criada:**
- `AUDITORIA_GOOGLE_CLOUD_APIs.md` - Guia completo de ativação
- `CORRECOES_RANGEERROR_FINALIZADAS.md` - Bugs corrigidos
- `RESUMO_MELHORIAS_UIUX.md` - Resumo das melhorias

### ✅ Configurações Android Atualizadas

```gradle
// android/app/build.gradle
android {
    compileSdkVersion 36
    defaultConfig {
        minSdkVersion 24  // ← Atualizado de 21
        targetSdkVersion 36
        multiDexEnabled true
    }
}

dependencies {
    implementation 'androidx.multidex:multidex:2.0.1'  // ← AndroidX
}
```

---

## 🐛 Problemas Conhecidos

### ⚠️ WARNING: Não são erros críticos

1. **Flogger logs**: `Too many Flogger logs received before configuration`
   - **Causa**: Google Maps SDK log interno
   - **Impacto**: Nenhum, apenas warnings
   - **Solução**: Ignore

2. **`avoid_print` warnings**
   - **Causa**: Uso de `print()` para debug
   - **Solução**: Substituir por logging adequado em produção
   - **Exemplo**: Usar `debugPrint()` ou `logger` package

3. **Deprecated warnings**
   - `setMapStyle` → Use `GoogleMap.style`
   - `withOpacity` → Use `.withValues()`
   - `fromAssetImage` → Use `BitmapDescriptor.asset`
   - **Impacto**: Mínimo, funciona mas será removido em versões futuras
   - **Solução**: Atualizar quando migrações estiverem disponíveis

### ❌ Erros que podem ocorrer

1. **"REQUEST_DENIED" nas APIs do Google**
   - **Causa**: APIs não ativadas no Google Cloud Console
   - **Solução**: Veja seção [Configuração > Google Maps API](#1-google-maps-api)

2. **"Permission denied" no Firebase**
   - **Causa**: Regras do Realtime Database muito restritivas
   - **Solução**: Configure as regras conforme [Firebase > Configurar Regras](#configurar-regras-do-realtime-database)

3. **Location Permission Denied**
   - **Causa**: Usuário negou permissão de localização
   - **Solução**: App pede permissão novamente no próximo acesso
   - Configurar em: Configurações > Apps > Chofair User > Permissões

4. **Build falha com "Execution failed for task ':app:processDebugGoogleServices'"**
   - **Causa**: `google-services.json` ausente ou inválido
   - **Solução**: Baixe novamente do Firebase Console

---

## 🧪 Como Testar

### Teste Completo do Fluxo

1. **Instalação e Primeiro Acesso**
   ```bash
   flutter run
   ```
   - ✅ Splash screen deve aparecer
   - ✅ Tela de login deve carregar
   - ✅ Criar nova conta ou fazer login

2. **Teste do Mapa**
   - ✅ Mapa carrega com localização do usuário
   - ✅ "Seu local" exibe endereço real (se APIs ativadas)
   - ✅ Se exibir "Lat: -22.28, Long: -48.57" → APIs não ativadas ainda

3. **Teste de Busca de Destino**
   - ✅ Toque em "Para onde deseja ir?"
   - ✅ Digite nome de rua/local
   - ✅ Autocomplete deve aparecer (requer Places API)
   - ✅ Selecione um destino

4. **Teste de Rota e Preço**
   - ✅ Rota deve ser desenhada no mapa
   - ✅ Container branco aparece com:
     - Distância: "X.X km"
     - Tempo: "XX min"
     - Valor: "R$ XX,XX"
   - ✅ Botão "CONFIRMAR CORRIDA" deve estar visível

5. **Teste de Edição de Origem**
   - ✅ Toque no ícone de edição ao lado de "Seu local"
   - ✅ Campo de busca abre com endereço atual
   - ✅ Edite e selecione novo endereço
   - ✅ Origem deve atualizar

6. **Teste de Edição de Destino**
   - ✅ Após selecionar destino, toque nele novamente
   - ✅ Campo de busca abre PRÉ-PREENCHIDO com destino atual
   - ✅ Botão "X" limpa o campo
   - ✅ Edite e confirme

7. **Teste de Perfil**
   - ✅ Abra menu lateral (hambúrguer)
   - ✅ Toque em "Minha Conta"
   - ✅ AppBar com botão voltar deve aparecer
   - ✅ Navegue para "Histórico" e "Locais Favoritos"

8. **Teste de Cancelamento**
   - ✅ Com rota traçada, toque no botão "X" (close)
   - ✅ Rota deve limpar
   - ✅ Container de informações desaparece
   - ✅ Volta ao estado inicial de busca

### Verificar Logs

```bash
flutter logs -d <device_id>
```

**Procure por:**
- ✅ `[GEOCODING] Endereço encontrado: ...`
- ✅ `[DIRECTIONS] Rota calculada: 2.5 km - 8 min`
- ❌ `REQUEST_DENIED` → APIs não ativadas
- ❌ `RangeError` → Bug, reporte no Issues

---

## 🤝 Contribuindo

### Como Contribuir

1. **Fork** o projeto
2. Crie uma **branch** para sua feature:
   ```bash
   git checkout -b feature/MinhaNovaFeature
   ```
3. **Commit** suas mudanças:
   ```bash
   git commit -m "feat: Adiciona nova feature X"
   ```
4. **Push** para a branch:
   ```bash
   git push origin feature/MinhaNovaFeature
   ```
5. Abra um **Pull Request**

### Padrão de Commits

Siga [Conventional Commits](https://www.conventionalcommits.org/):

- `feat:` Nova funcionalidade
- `fix:` Correção de bug
- `docs:` Documentação
- `style:` Formatação
- `refactor:` Refatoração
- `test:` Testes
- `chore:` Manutenção

**Exemplos:**
```
feat: Adiciona cálculo de preço dinâmico
fix: Corrige RangeError ao acessar routes[0]
docs: Atualiza README com instruções de instalação
```

---

## 📄 Licença

Este projeto está sob a licença **MIT**. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

## 👨‍💻 Autor

**Thiago Figueiredo**  
📧 Email: thiago.figueredo@fatec.sp.gov.br  
🔗 GitHub: [@thiagofjau](https://github.com/thiagofjau)

---

## 📞 Suporte

### Problemas com APIs do Google?

Consulte a documentação completa:
- [AUDITORIA_GOOGLE_CLOUD_APIs.md](AUDITORIA_GOOGLE_CLOUD_APIs.md)
- [Google Maps Platform](https://cloud.google.com/maps-platform)

### Erros no Build?

Consulte:
- [DIAGNOSTICO_INSTALACAO.md](DIAGNOSTICO_INSTALACAO.md)
- [Flutter Issues](https://github.com/flutter/flutter/issues)

### Issues do Projeto

Reporte bugs ou sugira melhorias:
- [GitHub Issues](https://github.com/thiagofjau/chofairuser_pi/issues)

---

## 🎯 Roadmap

### Próximas Implementações

- [ ] Modo escuro
- [ ] Internacionalização (i18n)
- [ ] Pagamento in-app (Stripe/PayPal)
- [ ] Chat com motorista em tempo real
- [ ] Avaliação de motoristas
- [ ] Cupons de desconto
- [ ] Corridas agendadas
- [ ] Múltiplas paradas
- [ ] Compartilhamento de corrida
- [ ] Integração com Waze/Google Maps externo

---

**⭐ Se este projeto te ajudou, deixe uma estrela no GitHub!**

**📱 Download APK:** [Releases](https://github.com/thiagofjau/chofairuser_pi/releases)

---

*Última atualização: Março de 2026*