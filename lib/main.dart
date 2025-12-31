import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const LockAndKeyApp());
}

class LockAndKeyApp extends StatelessWidget {
  const LockAndKeyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LockAndKeyHome(),
    );
  }
}

class LockAndKeyHome extends StatelessWidget {
  const LockAndKeyHome({super.key});

  @override
  Widget build(BuildContext context) {
    String low = PasswordUtils.generateLow(6);
    String mid = PasswordUtils.generateIntermediate(8);
    String strong = PasswordUtils.generateStrong(12);

    return Scaffold(
      appBar: AppBar(title: const Text('Lock and Key 🔐')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Low Password: $low'),
            Text('Intermediate Password: $mid'),
            Text('Strong Password: $strong'),
            const SizedBox(height: 20),
            Text('Strength Check:'),
            Text('abc123 → ${PasswordUtils.validateStrength("abc123")}'),
            Text('Abc12345 → ${PasswordUtils.validateStrength("Abc12345")}'),
            Text(
                'Abc@12345! → ${PasswordUtils.validateStrength("Abc@12345!")}'),
          ],
        ),
      ),
    );
  }
}

/* ==============================
   PASSWORD UTILITY CLASS
   ============================== */

class PasswordUtils {
  static const String _lower = 'abcdefghijklmnopqrstuvwxyz';
  static const String _upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const String _digits = '0123456789';
  static const String _symbols = '!@#\$%^&*()_+-=[]{}|;:,.<>?';

  // Low strength
  static String generateLow(int length) {
    return _generate(_lower, length);
  }

  // Intermediate strength
  static String generateIntermediate(int length) {
    return _generate(_lower + _digits, length);
  }

  // Strong password
  static String generateStrong(int length) {
    return _generate(_lower + _upper + _digits + _symbols, length);
  }

  static String _generate(String chars, int length) {
    final random = Random.secure();
    return List.generate(
      length,
      (_) => chars[random.nextInt(chars.length)],
    ).join();
  }

  // Strength validation
  static String validateStrength(String password) {
    bool hasLower = password.contains(RegExp(r'[a-z]'));
    bool hasUpper = password.contains(RegExp(r'[A-Z]'));
    bool hasDigit = password.contains(RegExp(r'[0-9]'));
    bool hasSymbol = password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));

    if (password.length >= 10 &&
        hasLower &&
        hasUpper &&
        hasDigit &&
        hasSymbol) {
      return 'Strong';
    } else if (password.length >= 8 && hasLower && hasDigit) {
      return 'Intermediate';
    } else {
      return 'Low';
    }
  }
}
