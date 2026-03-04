# 🔧 Guia: Configuração Google Cloud APIs

## ⚠️ Problema Atual
O app não está puxando endereços ("Seu local" fica em branco) porque a **Google Geocoding API** não está habilitada ou configurada corretamente no Google Cloud Console.

## 📋 APIs Necessárias para o App Funcionar

### Obrigatórias:
1. **Geocoding API** - Converte coordenadas em endereços (reverse geocoding)
2. **Maps SDK for Android** - Exibe o mapa no app
3. **Directions API** - Calcula rotas entre origem e destino
4. **Places API** - Busca de locais e autocomplete
5. **Geolocation API** - Localização precisa do dispositivo

### Opcionais (mas recomendadas):
6. **Distance Matrix API** - Calcula distância e tempo entre pontos
7. **Roads API** - Ajuste de coordenadas para estradas
8. **Maps Static API** - Mapas estáticos (para previews)

---

## 🚀 Passo a Passo Completo

### 1️⃣ Acessar Google Cloud Console
1. Acesse: https://console.cloud.google.com
2. Entre com: `contatothiagofigueredo@gmail.com`
3. Selecione o projeto: **"Chofair app"** (ID: `chofair-app`)

### 2️⃣ Habilitar Billing (Necessário mesmo no plano gratuito)
1. No menu lateral, clique em **Faturamento**
2. Clique em **Vincular conta de faturamento**
3. Crie uma nova conta de faturamento
4. Cadastre um cartão de crédito
   
   **⚠️ IMPORTANTE:** 
   - Google oferece **$300 USD de crédito grátis** para novos usuários
   - **Quota gratuita permanente:**
     - Geocoding API: 40.000 requisições/mês
     - Maps SDK: Ilimitado (só paga acima de 100.000 carregamentos/mês)
     - Directions API: 40.000 requisições/mês
   - **Você NÃO será cobrado** se ficar dentro desses limites
   - Configure alertas de orçamento em $5 para segurança

### 3️⃣ Habilitar as APIs

#### Por comando (mais rápido):
```bash
# Se tiver gcloud CLI instalado:
gcloud services enable geocoding-backend.googleapis.com
gcloud services enable maps-android-backend.googleapis.com
gcloud services enable directions-backend.googleapis.com
gcloud services enable places-backend.googleapis.com
gcloud services enable geolocation.googleapis.com
gcloud services enable distance-matrix-backend.googleapis.com
```

#### Pela interface (método visual):
1. No Google Cloud Console, vá em **APIs & Serviços** > **Biblioteca**
2. Para cada API listada abaixo:
   - Digite o nome na busca
   - Clique na API
   - Clique em **ATIVAR**

**Lista de APIs para ativar:**
- ✅ Geocoding API
- ✅ Maps SDK for Android
- ✅ Directions API
- ✅ Places API
- ✅ Geolocation API
- ✅ Distance Matrix API (opcional)
- ✅ Roads API (opcional)

### 4️⃣ Verificar/Criar API Key

1. Vá em **APIs & Serviços** > **Credenciais**
2. Localize sua API Key: `AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s`
3. Clique em **Editar API Key** (ícone de lápis)

#### Configurar Restrições (Segurança):
**⚠️ CRÍTICO para evitar cobranças inesperadas!**

**Restrições de API:**
- Selecione: **Restringir chave**
- Marque TODAS as APIs habilitadas acima
- Salve

**Restrições de aplicativo:**
- Tipo: **Aplicativos Android**
- Adicione o SHA-1 do seu app:
  ```
  # Para obter SHA-1:
  cd android
  ./gradlew signingReport
  ```
- Nome do pacote: `com.thiago.chofairuser`

### 5️⃣ Configurar Alertas de Orçamento

1. Vá em **Faturamento** > **Orçamentos e alertas**
2. Clique em **Criar orçamento**
3. Configure:
   - Nome: "Alerta Chofair User App"
   - Valor do orçamento: $5 USD/mês
   - Alertas em: 50%, 90%, 100%
   - Email: `contatothiagofigueredo@gmail.com`

---

## 🧪 Testar se APIs Estão Funcionando

### Teste 1: Geocoding API
```bash
# Substitua YOUR_API_KEY pela sua chave
curl "https://maps.googleapis.com/maps/api/geocode/json?latlng=-22.2963,-48.5587&key=AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s"
```

**Resposta esperada:**
```json
{
  "results": [
    {
      "formatted_address": "Nome da Rua, Cidade - Estado, Brasil",
      ...
    }
  ],
  "status": "OK"
}
```

**Se retornar erro:**
- `REQUEST_DENIED` - API não habilitada ou key sem permissão
- `OVER_QUERY_LIMIT` - Excedeu quota (improvável no início)
- `ZERO_RESULTS` - Coordenadas inválidas
- `INVALID_REQUEST` - Parâmetros incorretos

### Teste 2: No App Flutter
1. Rode o app: `flutter run -d RQ8R9008WSE`
2. Observe o console para mensagens:
   ```
   ⚠️ [GEOCODING] API Error: REQUEST_DENIED
   ⚠️ [GEOCODING] Error message: This API project is not authorized...
   ```
3. Se mostrar essas mensagens, APIs não estão habilitadas

---

## 💰 Custos Estimados (Uso Normal)

### Cenário: 100 usuários/dia fazendo 2 corridas cada

| API | Requisições/Dia | Requisições/Mês | Custo |
|-----|----------------|----------------|--------|
| Geocoding | 400 | 12.000 | **$0** (dentro da quota gratuita) |
| Directions | 400 | 12.000 | **$0** (dentro da quota gratuita) |
| Maps SDK | 400 carregamentos | 12.000 | **$0** (ilimitado grátis) |
| Places | 200 buscas | 6.000 | **$0** (dentro da quota gratuita) |
| **TOTAL** | - | - | **$0/mês** |

### Quando você começará a pagar:
- **Geocoding/Directions:** Após 40.000 requisições/mês = $5 por 1.000 extras
- **Places:** Após quota grátis variável por tipo de request
- **Maps SDK:** Após 100.000 carregamentos/mês

**Para 1.000 usuários ativos/mês:**
- Custo estimado: $3-8/mês (ainda muito baixo)

---

## 🔧 Resolução de Problemas Comuns

### "Seu local" não aparece mesmo após habilitar APIs
**Solução:**
1. Aguarde 5-10 minutos após habilitar APIs
2. Feche e reabra o app completamente
3. Limpe cache: `flutter clean && flutter pub get`
4. Recompile: `flutter build apk --debug`
5. Verifique logs: Deve mostrar `[GEOCODING] API Error: OK` ou endereço correto

### API retorna "REQUEST_DENIED"
**Causas:**
1. Billing não configurado
2. API não habilitada no projeto correto
3. API Key sem permissão para a API específica

**Solução:**
1. Verifique se billing está ativo
2. Confirme projeto: `chofair-app` (ID: chofair-app)
3. Edite API Key > Restrições de API > Adicione todas as APIs

### Cobrança inesperada
**Prevenção:**
1. Configure alertas de orçamento (Passo 5)
2. Monitore uso em: **APIs & Serviços** > **Painel**
3. Ative quotas personalizadas:
   - Limite diário: 1.000 requisições/dia por API
   - Evita uso excessivo por bugs

---

## 📱 Informações do Seu Projeto

```yaml
Nome do Projeto: Chofair app
Project ID: chofair-app
Project Number: 406157064347
```

```yaml
Firebase:
  Database URL: https://chofair-app-default-rtdb.firebaseio.com
  Storage Bucket: chofair-app.firebasestorage.app
```

```yaml
App Android:
  Package Name: com.thiago.chofairuser
  App ID: 1:406157064347:android:547c8ee224f68c07e6ae3e
```

```yaml
Google Maps:
  API Key: AIzaSyBNy4XI5eRXv7WXPFlkx45p5SIfxvU6N5s
```

---

## ✅ Checklist Completo

### Configuração Inicial:
- [ ] Acessar Google Cloud Console
- [ ] Selecionar projeto "Chofair app"
- [ ] Vincular conta de faturamento (cartão cadastrado)
- [ ] Configurar alerta de orçamento ($5/mês)

### APIs Obrigatórias:
- [ ] Geocoding API
- [ ] Maps SDK for Android
- [ ] Directions API
- [ ] Places API
- [ ] Geolocation API

### Segurança:
- [ ] Restringir API Key para APIs específicas
- [ ] Adicionar restrição de aplicativo Android
- [ ] Configurar quotas diárias (1.000/dia por API)
- [ ] Testar com curl/Postman

### Validação:
- [ ] Testar Geocoding API por curl
- [ ] Rodar app e verificar "Seu local" com endereço
- [ ] Verificar logs do console (sem erros de API)
- [ ] Fazer corrida de teste completa

---

## 🆘 Suporte

Se após seguir todos os passos ainda não funcionar:

1. **Verifique logs do app:**
   ```bash
   flutter run -d RQ8R9008WSE -v | grep GEOCODING
   ```

2. **Status da API no Cloud Console:**
   - APIs & Serviços > Painel
   - Deve mostrar gráfico de requisições

3. **Teste direto da API:**
   - Use Postman ou curl com sua API Key
   - Se funcionar no teste mas não no app = problema no código
   - Se não funcionar no teste = problema na configuração da API

---

**Última atualização:** 04/03/2026  
**Versão do App:** 1.0.0  
**Flutter:** 3.41.0
