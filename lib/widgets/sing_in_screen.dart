import 'package:flutter/material.dart';
import 'singup_scrren.dart';
import 'reset_password_screen.dart';
class SingInScreen extends StatelessWidget {
  const SingInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    return Scaffold(
      body: Center(
        child: Form(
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
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Вхід успішний!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.black,

                ),
                child: Text(
                  'Увійти',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 6),
              OutlinedButton(
                  onPressed:(){Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignupScreen(),
                    ),
                  );},
                  style: ElevatedButton.styleFrom(
                     minimumSize: Size(double.infinity, 60),
                  ),
                  child: Text("Реєстрація"),
              ),
              SizedBox(height: 6),
              TextButton(onPressed: (){Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ResetPasswordScreen(),
                ),
              );},
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 60),
                  ),
                  child: Text("Відновлення паролю")
              ),
            ],
          ),
        ),
      )
    );
  }
}
