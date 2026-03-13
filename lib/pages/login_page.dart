import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final  _usernameController = TextEditingController();
  final  _passwordController = TextEditingController();

  static const Color mainGreen = Color.fromARGB(255, 30, 163, 0);

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
      // //Logika kosong
      // if (_usernameController.text.isEmpty || _passwordController.text.isEmpty){
      //   ScaffoldMessenger.of(
      //     context,
      //     ).showSnackBar(SnackBar(content: Text('Field tidak boleh kosong!'))
      //   );
      // }
      //Logika benar
      if (_usernameController.text == 'priska' && _passwordController.text == '12345678'){
        // Tampilkan pesan sukses
        ScaffoldMessenger.of(
          context,
          ).showSnackBar(SnackBar(content: Text('Login Berhasil!'))
        );

        Navigator.pushReplacement (
          context,
          MaterialPageRoute(builder: (context) => HomePage(username: _usernameController.text))
        );
      } else {
        // Tampilkan pesan error
        ScaffoldMessenger.of(
          context,
          ).showSnackBar(SnackBar(
            backgroundColor: Colors.red,
            content: Text('Login Gagal! Periksa username dan password.'))
        );
      }
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/upnLogo.png',
                    width: 130,
                    height: 130,
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Login untuk mengakses lebih banyak fitur.',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),

                  TextField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      hintText: 'Username',
                      prefixIcon: const Icon(Icons.person),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: mainGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}