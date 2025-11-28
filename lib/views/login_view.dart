import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view_models/auth_vm.dart';

class LoginView extends StatelessWidget {
  final vm = Get.find<AuthViewModel>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: vm.usernameController, decoration: InputDecoration(labelText: 'Username')),
            TextField(controller: vm.passwordController, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
            SizedBox(height: 20),
            Obx(() => ElevatedButton(
              onPressed: vm.isLoading.value ? null : vm.login,
              child: vm.isLoading.value ? CircularProgressIndicator(color: Colors.white) : Text('Login'),
            )),
            SizedBox(height: 10),
            Text('Use username: test, password: password'),
          ],
        ),
      ),
    );
  }
}
