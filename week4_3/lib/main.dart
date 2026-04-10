import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/reservation_new.dart';
import 'screens/mobile_ticket_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/reservation',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/reservation': (context) => const ReservationScreenNew(),
        '/ticket': (context) => const MobileTicketScreen(),
      },
    );
  }
}
