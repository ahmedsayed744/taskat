
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required GlobalKey<FormState> formKey,
  }) : _key = formKey;

  final GlobalKey<FormState> _key;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 44,
      decoration: BoxDecoration(
        color: Color(0xff0560FD),
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextButton(
        onPressed: () {
          if (_key.currentState!.validate()) {
            // Perform login action

            context.go('/homeScreen');
          } else {
            showAboutDialog(
              context: context,
              children: [Text("Please fill in all fields")],
            );
          }
        },
        child: Text(
          "Sign in",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
