import 'package:flutter/material.dart';
import 'sing_in_screen.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  Widget build(BuildContext context) {
    final _passwordController = TextEditingController();
    final _formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Center(
        child:Form(
          key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return "Будь ласка, заповніть поле";
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Логін',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 6),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return "Будь ласка, заповніть поле";
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 6),
            TextFormField(
              controller: _passwordController,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return "Будь ласка, заповніть поле";
                }
                if (value.length < 7) {
                  return "Мінімум 7 символи";
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Пароль',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            SizedBox(height: 6),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return "Будь ласка, заповніть поле";
                }
                if (value.length < 7) {
                  return "Мінімум 7 символи";
                }
                if (value != _passwordController.text) {
                  return "Паролі не співпадають";
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Підтверження пароля',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            SizedBox(height: 6),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SingInScreen(),
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Реєстрація успішна!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: Colors.green,
                foregroundColor: Colors.black,
              ),
              child: const Text(
                'Зареєструвати',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 6,),
            OutlinedButton(
              onPressed: () => {
                Navigator.pop(context)
              },
              style: OutlinedButton.styleFrom(  // Виправлено: OutlinedButton.styleFrom
                minimumSize: Size(double.infinity, 60),
              ),
              child: const Text("Назад"),
            ),
          ],
        ),
       ),
      )
    );
  }
}
