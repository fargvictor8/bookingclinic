import 'package:bookingclinic/core/routing/routes.dart';
import 'package:bookingclinic/core/theme.dart';
import 'package:bookingclinic/features/auth/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../log_in/log_in_cubit/log_in_cubit.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text.dart';
import '../../widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LogInCubit(), // ✅ Cubit متغلف بالشاشة
      child: BlocConsumer<LogInCubit, LogInState>(
        listener: (context, state) {
          if (state is LogInSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("✅ Login Successful")),
            );
            Navigator.pushReplacementNamed(context, Routes.homescreen);
          } else if (state is LogInFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ ${state.error}")),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<LogInCubit>();

          return Scaffold(
            backgroundColor: Colors.white,
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 80),

                    /// Logo
                    Icon(Icons.local_hospital,
                        size: 90, color: AppTheme.primary),
                    const SizedBox(height: 15),

                    /// Title
                    const CustomText(
                      text: "Welcome Back 👋",
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 5),
                    CustomText(
                      text: "Login to book your appointments easily",
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(height: 40),

                    /// Email field
                    CustomTextField(
                      controller: cubit.emilController,
                      hint: "Email Address",
                      type: TextInputType.emailAddress,
                      prefix: const Icon(Icons.email, color: AppTheme.primary),
                    ),
                    const SizedBox(height: 15),

                    /// Password field with eye toggle
                    TextField(
                      controller: cubit.passwordController,
                      obscureText: cubit.obscureText,
                      decoration: InputDecoration(
                        hintText: "Password",
                        prefixIcon:
                        const Icon(Icons.lock, color: AppTheme.primary),
                        suffixIcon: IconButton(
                          icon: Icon(
                            cubit.obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: AppTheme.primary,
                          ),
                          onPressed: () {
                            cubit.toggleobscureText();
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    /// Login button
                    state is LogInLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                      onTap: () {
                        cubit.login();
                      },
                      color: AppTheme.primary,
                      radius: 12,
                      width: double.infinity,
                      height: 50,
                      child: const Center(
                        child: CustomText(
                          text: "Login",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    /// Signup redirect
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Don't have an account? ",
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const SignupScreen()),
                            );
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primary),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
