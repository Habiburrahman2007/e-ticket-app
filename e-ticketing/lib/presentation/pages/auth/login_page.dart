import 'package:flutter_project/models/request/login_request_model.dart';
import 'package:flutter_project/bloc/login/login_bloc.dart';
import 'package:flutter_project/bloc/login/login_event.dart';
import 'package:flutter_project/bloc/login/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil nilai input dari form.
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin(BuildContext context) {
    // Ambil nilai terbaru dari input user.
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    // Validasi sederhana: username dan password wajib diisi.
    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username dan password wajib diisi')),
      );
      return;
    }

    // Kirim event login ke BLoC agar diproses (API call, state update, dll).
    context.read<LoginBloc>().add(
      LoginSubmitted(LoginRequestModel(username: username, password: password)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _usernameController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            BlocConsumer<LoginBloc, LoginState>(
              listener: (context, state) {
                // Jika login berhasil, pindah ke halaman home.
                if (state is LoginSuccess) {
                  Navigator.pushReplacementNamed(context, '/home');
                  // Jika gagal, tampilkan pesan error dari state.
                } else if (state is LoginFailure) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                // Saat loading, tombol dinonaktifkan untuk mencegah submit berulang.
                final isLoading = state is LoginLoading;
                return ElevatedButton(
                  onPressed: isLoading ? null : () => _submitLogin(context),
                  child: isLoading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Login'),
                );
              },
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/register'),
              child: const Text('Belum punya akun? Register'),
            ),
          ],
        ),
      ),
    );
  }
}
