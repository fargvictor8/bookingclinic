import 'package:flutter/material.dart';
import 'package:bookingclinic/core/theme.dart';
import '../auth/widgets/custom_button.dart';
import '../auth/widgets/custom_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Logo
              Icon(Icons.local_hospital,
                  size: 90, color: AppTheme.primary),
              const SizedBox(height: 15),

              /// Title
              const CustomText(
                text: "🏥 Home Screen",
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(height: 10),

              CustomText(
                text: "Welcome to the Clinic App",
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
              const SizedBox(height: 40),

              /// Button (Logout for example)
              CustomButton(
                onTap: () {
                  Navigator.pop(context); // يرجع لـ Login
                },
                color: AppTheme.primary,
                radius: 12,
                width: double.infinity,
                height: 50,
                child: const Center(
                  child: CustomText(
                    text: "Log Out",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
