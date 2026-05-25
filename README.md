# 📱 Contatos & Bloco de Notas — Flutter + SQLite

Projeto Flutter com banco de dados local (SQLite via sqflite), incluindo:
- **Contatos**: listagem, adição, **edição (update)** e exclusão
- **Bloco de Notas**: criação, edição, exclusão e **anexo de imagens**
- Interface estilizada com cores, cards, gradientes e navegação por abas

---

## 🗂️ Estrutura do projeto

```
lib/
├── main.dart                     # Entry point + navegação por abas
├── models/
│   ├── contato.dart              # Modelo Contato
│   └── nota.dart                 # Modelo Nota
├── database/
│   └── database_helper.dart      # CRUD SQLite (contatos + notas)
└── pages/
    ├── contatos_page.dart        # Tela de contatos (add/edit/delete)
    └── notas_page.dart           # Bloco de notas (add/edit/delete/imagem)
```

---

## 🚀 Como rodar

### 1. Pré-requisito
- Flutter SDK instalado (`flutter --version`)
- Android Studio ou VS Code com extensão Flutter

### 2. Instalar dependências
```bash
flutter pub get
```

### 3. Rodar no emulador ou dispositivo
```bash
flutter run
```

---

## 📦 Dependências (pubspec.yaml)

| Pacote | Versão | Uso |
|--------|--------|-----|
| `sqflite` | ^2.3.2 | Banco de dados SQLite local |
| `path` | ^1.9.0 | Localização do banco no dispositivo |
| `image_picker` | ^1.0.7 | Selecionar imagens da galeria/câmera |

---

## ✅ Funcionalidades implementadas

### Contatos
- [x] Listar contatos ordenados por nome
- [x] Adicionar novo contato (nome + telefone)
- [x] **Editar contato existente (UPDATE no banco)**
- [x] Excluir contato com confirmação
- [x] Interface com cards, avatar com inicial do nome

### Bloco de Notas
- [x] Listar notas com data/hora de criação
- [x] Criar nota com título e texto livre
- [x] **Anexar imagem** (câmera ou galeria)
- [x] Editar nota existente
- [x] Excluir nota com confirmação

### Interface
- [x] Navegação por abas (BottomNavigationBar)
- [x] AppBar com gradiente (azul para contatos, roxo para notas)
- [x] Formulários em BottomSheet com campos estilizados
- [x] Cards com elevação e bordas arredondadas
- [x] FAB estendido (FloatingActionButton)
- [x] Cores distintas por seção

---

## 🔧 Configuração extra para image_picker (Android)

No arquivo `android/app/src/main/AndroidManifest.xml`, dentro de `<application>`:

```xml
<provider
    android:name="androidx.core.content.FileProvider"
    android:authorities="${applicationId}.fileprovider"
    android:exported="false"
    android:grantUriPermissions="true">
    <meta-data
        android:name="android.support.FILE_PROVIDER_PATHS"
        android:resource="@xml/file_paths" />
</provider>
```

E criar `android/app/src/main/res/xml/file_paths.xml`:
```xml
<?xml version="1.0" encoding="utf-8"?>
<paths>
    <external-path name="external_files" path="." />
</paths>
```
