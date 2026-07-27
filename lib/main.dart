import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:taskat/firebase_options.dart';
import 'package:taskat/taskat.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const Taskat());
}


