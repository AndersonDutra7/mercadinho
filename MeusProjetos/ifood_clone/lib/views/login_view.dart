import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/login_viewmodel.dart';
import '../widgets/custom_input.dart';
import '../widgets/primary_button.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<LoginViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 80),
              const Text(
                'Entrar no iFood',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFEA1D2C),
                ),
              ),
              const SizedBox(height: 32),
              CustomInput(hintText: 'E-mail', onChanged: viewModel.setEmail),
              const SizedBox(height: 16),
              CustomInput(
                hintText: 'Senha',
                obscureText: true,
                onChanged: viewModel.setPassword,
              ),
              const SizedBox(height: 16),
              if (viewModel.error != null)
                Text(viewModel.error!, style: TextStyle(color: Colors.red)),
              const SizedBox(height: 16),
              viewModel.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : PrimaryButton(
                      label: 'Entrar',
                      onPressed: () async {
                        final success = await viewModel.login();
                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Login realizado')),
                          );
                          // Navegar para próxima tela
                        }
                      },
                    ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  // Navegar para cadastro
                },
                child: const Text(
                  'Criar uma conta',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
