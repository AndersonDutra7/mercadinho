# ifood_clone

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Arquitetura MVVM

```

lib/
├── models/                    # Model: estruturas de dados, como User, Product, etc.
├── services/                  # Serviços que acessam APIs, bancos, etc.
│   └── auth_service.dart
├── viewmodels/                # ViewModel: lógica de apresentação e ligação entre model e view.
│   └── login_viewmodel.dart
├── views/                     # View: telas (widgets) que exibem dados (UI).
│   └── login_view.dart
├── widgets/                   # Widgets reutilizáveis.
│   └── primary_button.dart
│   └── custom_input.dart
├── firebase_options.dart
└── main.dart

```
