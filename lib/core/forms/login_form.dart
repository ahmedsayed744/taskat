import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:taskat/features/auth/widgets/auth_button.dart';
import 'package:taskat/features/auth/widgets/custom_text_field_widget.dart';
import 'package:taskat/features/auth/widgets/social_button.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginForm> {
  final _key = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _key,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                "Sign In",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Gap(40),
            Text(
              "E-mail",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Gap(8),
            CustomTextFieldWidget(
              textInputType: TextInputType.emailAddress,
              hintText: 'Enter your email',
              controller: emailController,
            ),
            Gap(10),
            Text(
              "Password",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Gap(8),
            CustomTextFieldWidget(
              textInputType: TextInputType.text,
              hintText: 'Enter your password',
              controller: passwordController,
              isPassword: true,
            ),
            Gap(20),
            AuthButton(formKey: _key,),

            Gap(15),
            SocialButton(),
            Gap(15),
            SocialButton(),
            Spacer(),

          ],
        ),
      ),
    );
  }
}
