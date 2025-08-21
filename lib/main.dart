import 'package:flutter/material.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:google_lense_2/views/screens/splash_screens/welcome_screen.dart';
import 'package:google_lense_2/views/screens/starting_screens/home_screen.dart';
import 'package:google_lense_2/views/screens/starting_screens/sign_up_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'helpers/colors.dart';
import 'helpers/constants.dart';
 void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://cjvzerlozxzbjplsbakb.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNqdnplcmxvenh6YmpwbHNiYWtiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzEzMjE4OTYsImV4cCI6MjA0Njg5Nzg5Nn0.OZYAYQwZGAM5x_jkNZdiUGZZrw2MrvvPAaWAe58VhC0',
  );
  initialBinding:
  BindingsBuilder(() {});
  runApp(MyApp())
  ;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: primaryColor, // Example: Light Blue
        ),
        home:

        supabase.auth.currentUser!.id != null
? WelcomeScreen():SignUpScreen());

  }
}
