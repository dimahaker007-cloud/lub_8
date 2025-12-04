import 'package:flutter/material.dart';
import 'sing_in_screen.dart';
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});
  Widget build(BuildContext context) {
    final _formkey = GlobalKey<FormState>();
    return Scaffold(
      body: Center(
        child: Form(
          key: _formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (String? value) {
                if (value == null || value.isEmpty) {
                  return "Будь ласка, заповніть поле";
                }
                if (!value.contains('@')) {
                  return "Невірний email";
                }

                if (!value.contains('.')) {
                  return "Невірний email";
                }

                if (value.indexOf('@') > value.lastIndexOf('.')) {
                  return "Невірний email";
                }
                return null;
              },
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 6),
            ElevatedButton(
              onPressed: () {
                if (_formkey.currentState!.validate()) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SingInScreen(),
                    ),
                  );
              showDialog(
                  context: context,
                  builder: (BuildContext ctx) {
                    return const AlertDialog(
                      title: Text('Message'),
                      content: Text("ваш пароль відправлено на email"),
                    );
                  }
              );}
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 60),
                backgroundColor: Colors.green,
                foregroundColor: Colors.black,

              ),
              child: Text(
                'Відновити',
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