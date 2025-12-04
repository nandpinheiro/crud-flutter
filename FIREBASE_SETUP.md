# Configurando Firebase Firestore para a Aplicação

## ✅ Passo 1: Firebase já está configurado!

O arquivo `lib/firebase_options.dart` foi criado com as credenciais:
- **Project ID**: notepad-11b8a
- **API Key**: AIzaSyBtU4AA4pkOhloe_eUgmeNoCpzoFQj1bb0

## 🔐 Passo 2: Configurar Regras de Segurança no Firestore

1. Acesse o [Firebase Console](https://console.firebase.google.com/)
2. Selecione seu projeto **notepad-11b8a**
3. Vá para **Firestore Database** no menu lateral
4. Clique em **Regras** (aba)
5. Substitua as regras padrão por:

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Permitir leitura e escrita para todos (desenvolvimento)
    // ⚠️ IMPORTANTE: Alterar para regras mais restritivas em produção
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

6. Clique em **Publicar**

## 📋 Passo 3: Criar Índices (se necessário)

Se receber erro sobre índices ao filtrar/ordenar:
1. Clique no link de erro que aparecerá no console
2. Confirme para criar o índice automaticamente

## 🗂️ Estrutura da Coleção

A aplicação usa a coleção `notes` com a seguinte estrutura:

```
notes/
├── {noteId}
│   ├── title: string
│   ├── description: string
│   ├── category: string
│   └── createdAt: timestamp
```

## ✨ Dados de Teste

Você pode adicionar manualmente uma nota de teste no Firestore:
1. Clique em **+ Criar Documento** na coleção `notes`
2. ID do documento: (deixe gerar automaticamente)
3. Campos:
   - `title`: "Bem-vindo ao Firebase"
   - `description`: "Esta nota foi criada no Firestore"
   - `category`: "Geral"
   - `createdAt`: (clique em **Servidor** para usar horário atual)

## 🚀 Status da Aplicação

- ✅ Firebase inicializado
- ✅ Credenciais configuradas
- ✅ Firestore conectado
- ⏳ Aguardando regras de segurança (acesse o console acima)

## 🐛 Troubleshooting

**Erro: "Missing or insufficient permissions"**
- Verifique se as regras de segurança foram publicadas corretamente

**Erro: "Cannot access property 'toDate' of undefined"**
- Certifique-se de que o campo `createdAt` é um timestamp válido

**Dados não aparecem**
- Abra o DevTools (F12) e verifique o console para mensagens de erro
- Verifique se há documentos na coleção `notes` no Firestore
