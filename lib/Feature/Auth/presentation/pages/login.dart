import 'package:flutter/material.dart';
import 'package:runnerapp/Feature/Auth/presentation/widgets/page_field_login.dart';

import '../../../../core/Thems/Spacing/spacing_extension.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  100.vh,
                  Image.asset('assets/images/beyti.png', width: 200),
                  40.vh,
                  PageFieldLogin(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
