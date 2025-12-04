# CRUD Flutter com Firebase

Exemplo mínimo de aplicação Flutter que implementa operações CRUD (Create, Read, Update, Delete).

Observação: o Firebase foi removido temporariamente para facilitar desenvolvimento local. O app atualmente usa um serviço em memória para armazenar itens. Para re-integrar o Firebase, restaure as dependências em `pubspec.yaml` e implemente as configurações do Firebase conforme descrito anteriormente.

## Estrutura criada

- `pubspec.yaml` : dependências do projeto.
- `lib/main.dart` : inicializa o Firebase e inicia o app.
- `lib/models/item.dart` : modelo simples `Item`.
- `lib/services/firestore_service.dart` : funções de acesso ao Firestore (create/read/update/delete).
- `lib/screens/home_screen.dart` : lista de itens com opções de editar/deletar.
- `lib/screens/add_edit_screen.dart` : formulário para adicionar/editar itens.

## Requisitos

- Flutter instalado (stable) e configurado.
- Conta Firebase e projeto criado no console do Firebase.

## Passos de configuração (resumo)

1. Instale as dependências do Flutter:

```bash
flutter pub get
```

2. Configure o Firebase para seu app. Recomenda-se usar o `FlutterFire CLI`:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Esse comando orienta a conectar seu projeto local ao projeto Firebase e gera os arquivos de configuração (por exemplo `google-services.json` para Android e `GoogleService-Info.plist` para iOS).

3. Caso não use o `flutterfire configure`, adicione manualmente os arquivos baixados do Firebase:

- Android: coloque `google-services.json` em `android/app/`
- iOS: adicione `GoogleService-Info.plist` no Xcode e em `Runner`.

4. Execute o app:

```bash
flutter run
```

## Observações

- Este projeto fornece apenas a camada cliente e presume que o Firestore está com regras que permitam leitura/escrita para seu ambiente de desenvolvimento. Ajuste regras de segurança antes de publicar.
- Para autenticação, integre `firebase_auth` e ajuste as regras do Firestore conforme necessário.

Se quiser, eu posso:

- configurar `firebase_auth` junto com exemplos de login/registro;
- adicionar `flutter_localizations` para PT-BR;
- gerar templates do Android/iOS configurados com os arquivos de serviço (se você fornecer os arquivos `google-services.json` e `GoogleService-Info.plist`).

---

Arquivos principais criados em `lib/` — veja `lib/` para inspecionar o código.
