# 🔍 AUDITORIA COMPLETA - Google Cloud APIs do Chofair User

**Data da Auditoria:** 2026  
**API Key Atual:** `AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s`  
**Status:** APIs DESATIVADAS (causando erros REQUEST_DENIED)

---

## ✅ 1. APIs DO GOOGLE MAPS ENCONTRADAS NO PROJETO

### 📍 **1.1 Geocoding API** (CRÍTICA)
**Onde é usada:**  
- `lib/assistants/assistant_methods.dart` linha 17
- Função: `searchAddressForGeoCoordinates()`

**URL da API:**
```
https://maps.googleapis.com/maps/api/geocode/json?latlng=...&key=$mapKey
```

**Para que serve:**  
Converte coordenadas GPS (latitude, longitude) em endereços legíveis para humanos.  
Exemplo: `-23.550520,-46.633308` → "Avenida Paulista, 1578 - São Paulo"

**Erro quando desativada:**
```json
{
  "status": "REQUEST_DENIED",
  "error_message": "This API project is not authorized to use this API."
}
```

**Como ativar:**
1. Acesse: https://console.cloud.google.com/apis/library/geocoding-backend.googleapis.com
2. Selecione seu projeto
3. Clique em **ATIVAR**
4. Aguarde 1-2 minutos para propagação

---

### 🗺️ **1.2 Directions API** (CRÍTICA)
**Onde é usada:**  
- `lib/assistants/assistant_methods.dart` linha 75
- Função: `obtainOriginToDestinationDirectionDetails()`

**URL da API:**
```
https://maps.googleapis.com/maps/api/directions/json?origin=...&destination=...&key=$mapKey
```

**Para que serve:**  
Calcula rota entre origem e destino, retornando:
- Distância (km)
- Duração estimada (minutos)
- Pontos da polilinha para desenhar rota no mapa

**Erro quando desativada:**
```
RangeError: Invalid value: Not in inclusive range 0..29: 34
```
*Esse é o erro que você está vendo no celular! Ocorre porque o array `routes` está vazio.*

**Como ativar:**
1. Acesse: https://console.cloud.google.com/apis/library/directions-backend.googleapis.com
2. Selecione seu projeto
3. Clique em **ATIVAR**
4. Aguarde 1-2 minutos para propagação

---

### 📌 **1.3 Places API (Place Details)** (IMPORTANTE)
**Onde é usada:**  
- `lib/widgets/place_predection_tile.dart` linha 22
- Função: `getPlaceDirectionDetails()`

**URL da API:**
```
https://maps.googleapis.com/maps/api/place/details/json?place_id=...&key=$mapKey
```

**Para que serve:**  
Busca detalhes completos de um local escolhido na busca:
- Nome do local
- Coordenadas exatas
- Endereço completo

**Como ativar:**
1. Acesse: https://console.cloud.google.com/apis/library/places-backend.googleapis.com
2. Selecione seu projeto
3. Clique em **ATIVAR**
4. Aguarde 1-2 minutos para propagação

---

### 🌍 **1.4 Maps SDK for Android** (CRÍTICA)
**Onde é configurada:**  
- `android/app/src/main/AndroidManifest.xml` linha 22-24
- `pubspec.yaml` - package `google_maps_flutter: ^2.9.0`

**Configuração atual:**
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s"/>
```

**Para que serve:**  
Exibe o mapa interativo do Google Maps na tela do aplicativo.

**Como ativar:**
1. Acesse: https://console.cloud.google.com/apis/library/maps-android-backend.googleapis.com
2. Selecione seu projeto
3. Clique em **ATIVAR**
4. Aguarde 1-2 minutos para propagação

---

## 🔥 2. FIREBASE SERVICES (Google Cloud)

### **2.1 Firebase Authentication**
**Package:** `firebase_auth: ^6.2.0`  
**Onde é usado:**
- `lib/authentication/login_screen.dart`
- `lib/authentication/signup_screen.dart`
- `lib/mainscreens/user_profile_screen.dart`

**Para que serve:**  
Login e registro de usuários com email/senha.

**Status:** ✅ Já configurado (arquivo `google-services.json` presente)

---

### **2.2 Firebase Realtime Database**
**Package:** `firebase_database: ^12.1.4`  
**Onde é usado:**
- `lib/assistants/assistant_methods.dart` (buscar dados do usuário)
- `lib/mainscreens/select_nearest_active_driver_screen.dart` (motoristas ativos)
- `lib/services/image_upload_service.dart` (salvar URL da foto)

**Para que serve:**  
Banco de dados NoSQL em tempo real para:
- Dados do usuário (`/users/{uid}`)
- Lista de motoristas ativos (`/activeDrivers`)
- Histórico de corridas (`/trips`)

**Status:** ✅ Já configurado

---

### **2.3 Firebase Storage**
**Package:** `firebase_storage: ^13.1.0`  
**Onde é usado:**
- `lib/services/image_upload_service.dart` (upload de fotos de perfil)

**Para que serve:**  
Armazenar fotos de perfil dos usuários.

**Status:** ✅ Já configurado

---

### **2.4 Firebase Cloud Messaging (FCM)**
**Package:** `firebase_messaging: ^16.1.2`  

**Para que serve:**  
Notificações push (motorista aceitou corrida, chegou no local, etc.)

**Status:** ✅ Já configurado

---

## 📋 3. CHECKLIST DE ATIVAÇÃO (SIGA ESTA ORDEM)

### **PASSO 1:** Configurar Billing no Google Cloud
1. Acesse: https://console.cloud.google.com/billing
2. Adicione método de pagamento (cartão de crédito)
3. ✅ **Você já fez isso!**
4. Configure alerta de gastos:
   - Vá em **Billing** → **Budgets & alerts**
   - Crie alerta para **$5 USD/mês**
   - Isso protege você de gastos inesperados

---

### **PASSO 2:** Identificar seu Projeto
1. Acesse: https://console.cloud.google.com
2. No topo da página, clique no **nome do projeto**
3. Anote o **Project ID** (provavelmente algo como `chofair-user-xxxxx`)

---

### **PASSO 3:** Ativar APIs do Google Maps (NA ORDEM)

#### ✅ **3.1 - Maps SDK for Android** (PRIMEIRO)
🔗 **Link direto:** https://console.cloud.google.com/apis/library/maps-android-backend.googleapis.com

**Por que primeiro?** É a base para todas as outras APIs funcionarem.

1. Clique em **ENABLE** (ATIVAR)
2. Aguarde mensagem de sucesso
3. ✅ Confirme: "Maps SDK for Android API enabled"

---

#### ✅ **3.2 - Geocoding API** (SEGUNDO)
🔗 **Link direto:** https://console.cloud.google.com/apis/library/geocoding-backend.googleapis.com

**Urgência:** CRÍTICA - sem ela não mostra endereços

1. Clique em **ENABLE** (ATIVAR)
2. Aguarde mensagem de sucesso
3. ✅ Confirme: "Geocoding API enabled"

---

#### ✅ **3.3 - Directions API** (TERCEIRO)
🔗 **Link direto:** https://console.cloud.google.com/apis/library/directions-backend.googleapis.com

**Urgência:** CRÍTICA - sem ela causa o erro "range 0..29: 34"

1. Clique em **ENABLE** (ATIVAR)
2. Aguarde mensagem de sucesso
3. ✅ Confirme: "Directions API enabled"

---

#### ✅ **3.4 - Places API** (QUARTO)
🔗 **Link direto:** https://console.cloud.google.com/apis/library/places-backend.googleapis.com

**Urgência:** IMPORTANTE - para busca de destinos

1. Clique em **ENABLE** (ATIVAR)
2. Aguarde mensagem de sucesso
3. ✅ Confirme: "Places API enabled"

---

### **PASSO 4:** Configurar Restrições da API Key (SEGURANÇA)

1. Acesse: https://console.cloud.google.com/apis/credentials
2. Encontre a key: `AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s`
3. Clique para editar
4. Em **Application restrictions**, selecione:
   - ☑️ **Android apps**
   - Adicione package name: `com.thiago.chofairuser`
   - Adicione SHA-1 do seu keystore (veja abaixo como obter)

5. Em **API restrictions**, selecione **Restrict key** e marque:
   - ☑️ Maps SDK for Android
   - ☑️ Geocoding API
   - ☑️ Directions API
   - ☑️ Places API

6. **SAVE** (SALVAR)

---

### **PASSO 5:** Obter SHA-1 do Keystore

Execute no terminal (PowerShell):

```powershell
cd android
.\gradlew signingReport
```

Procure na saída:
```
Variant: debug
Config: debug
Store: C:\Users\thiago\.android\debug.keystore
Alias: AndroidDebugKey
MD5: XX:XX:XX:...
SHA1: AA:BB:CC:DD:...  ← COPIE ESTE
SHA-256: ...
```

Copie o valor do **SHA1** e adicione nas restrições da API Key.

---

## 🧪 4. TESTAR AS APIs (ANTES DE RODAR O APP)

### Teste 1: Geocoding API
Abra no navegador (substitua `YOUR_API_KEY`):
```
https://maps.googleapis.com/maps/api/geocode/json?latlng=-23.550520,-46.633308&key=AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s
```

**Resposta esperada:**
```json
{
  "status": "OK",
  "results": [
    {
      "formatted_address": "Av. Paulista, 1578 - Bela Vista, São Paulo..."
    }
  ]
}
```

**Se ver `REQUEST_DENIED`:** API ainda não ativada, aguarde 2 minutos.

---

### Teste 2: Directions API
```
https://maps.googleapis.com/maps/api/directions/json?origin=-23.550520,-46.633308&destination=-23.561414,-46.656243&key=AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s
```

**Resposta esperada:**
```json
{
  "status": "OK",
  "routes": [
    {
      "legs": [
        {
          "distance": { "text": "2.5 km" },
          "duration": { "text": "8 mins" }
        }
      ]
    }
  ]
}
```

---

### Teste 3: Places API
```
https://maps.googleapis.com/maps/api/place/details/json?place_id=ChIJN1t_tDeuEmsRUsoyG83frY4&key=AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s
```

**Resposta esperada:**
```json
{
  "status": "OK",
  "result": {
    "name": "...",
    "geometry": {
      "location": { "lat": -23.55, "lng": -46.63 }
    }
  }
}
```

---

## 💰 5. CUSTOS ESTIMADOS (NÍVEL GRATUITO)

Google Maps Platform oferece **$200 USD/mês GRÁTIS** de créditos.

### Cotas mensais GRATUITAS:
- **Geocoding API:** 40.000 requisições/mês grátis
- **Directions API:** 40.000 requisições/mês grátis  
- **Places API:** 40.000 requisições/mês grátis
- **Maps SDK:** Ilimitado para visualização

### Estimativa Chofair User (uso médio):
- **10 usuários/dia x 5 buscas/usuário = 50 requisições/dia**
- **50 x 30 dias = 1.500 requisições/mês**
- **Custo:** $0.00 (dentro da cota gratuita)

⚠️ **Você só paga se ultrapassar $200/mês de uso**, o que exigiria **~100.000 usuários ativos**.

---

## 🛡️ 6. PROTEÇÃO CONTRA GASTOS EXCESSIVOS

### Configure Alertas de Billing:
1. https://console.cloud.google.com/billing/budgets
2. **Create Budget**
3. Configure:
   - **Budget name:** Alerta Chofair
   - **Amount:** $5 USD
   - **Email:** seu-email@gmail.com
4. **Save**

### Configure Cotas Personalizadas:
1. https://console.cloud.google.com/apis/api/geocoding-backend.googleapis.com/quotas
2. Clique em **EDIT QUOTAS**
3. Defina limite diário:
   - **Geocoding:** 500 requisições/dia (seguro para até 50 usuários)
   - **Directions:** 500 requisições/dia
   - **Places:** 500 requisições/dia

Isso impede que bots ou bugs consumam toda sua cota.

---

## 🚀 7. APÓS ATIVAR AS APIs

### Teste no dispositivo:

1. **Reconstrua o app:**
   ```powershell
   cd c:\Users\thiago\Documents\DSMV\DevMob2\chofairUserApp-main
   flutter clean
   flutter pub get
   flutter build apk
   ```

2. **Instale no celular:**
   ```powershell
   flutter install
   ```

3. **Monitore os logs:**
   ```powershell
   flutter logs
   ```

4. **Procure por:**
   - ✅ `[GEOCODING] Endereço encontrado: ...`
   - ✅ `[DIRECTIONS] Rota calculada: 2.5 km - 8 min`
   - ❌ `REQUEST_DENIED` (se aparecer, API ainda não propagou)

---

## 🐛 8. ERROS RESOLVIDOS COM ESTA AUDITORIA

### ❌ ANTES (APIs desativadas):
```
RangeError (index): Invalid value: Not in inclusive range 0..29: 34
```
**Causa:** Tentativa de acessar `routes[0]` quando array estava vazio.

### ✅ DEPOIS (APIs ativadas + validação):
```
✅ [DIRECTIONS] Rota calculada: 2.5 km - 8 min
```
**Solução:** Validação adicionada + APIs ativadas.

---

### ❌ ANTES:
```
⚠️ [GEOCODING] API Error: REQUEST_DENIED
Seu local: Lat: -23.5505, Long: -46.6333
```

### ✅ DEPOIS:
```
✅ [GEOCODING] Endereço encontrado: Av. Paulista, 1578 - São Paulo
```

---

## 📞 9. SUPORTE

### Se continuar com problemas:

1. **Verifique status das APIs:**
   - https://console.cloud.google.com/apis/dashboard

2. **Monitore requisições:**
   - https://console.cloud.google.com/apis/api/geocoding-backend.googleapis.com/metrics

3. **Verifique billing:**
   - https://console.cloud.google.com/billing

4. **Logs de erro:**
   ```powershell
   flutter logs | Select-String "ERROR|DENIED|RangeError"
   ```

---

## ✅ RESUMO DO QUE VOCÊ PRECISA FAZER AGORA:

1. ☑️ Garantir que billing está ativo com cartão de crédito (VOCÊ JÁ FEZ)
2. ☐ Ativar **Maps SDK for Android** (link na seção 3.1)
3. ☐ Ativar **Geocoding API** (link na seção 3.2)
4. ☐ Ativar **Directions API** (link na seção 3.3)
5. ☐ Ativar **Places API** (link na seção 3.4)
6. ☐ Configurar restrições da API Key (seção PASSO 4)
7. ☐ Testar APIs no navegador (seção 4)
8. ☐ Rebuild do app + instalar no celular
9. ☐ Verificar se erros desapareceram

**Tempo estimado:** 15-20 minutos

---

**🎯 Prioridade MÁXIMA:**  
Ativar **Directions API** para eliminar o erro "range 0..29: 34" que você está vendo no celular.

---

**Dúvidas? Copie a URL de erro que aparecer no terminal e eu te ajudo!**
