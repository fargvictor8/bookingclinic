import 'package:bookingclinic/features/auth/sign_up/sign_up_cubit/sign_up_cubit.dart';
import 'package:bookingclinic/features/auth/widgets/custom_button.dart';
import 'package:bookingclinic/features/auth/widgets/custom_text.dart';
import 'package:bookingclinic/features/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookingclinic/core/theme.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignUpCubit(),
      child: BlocConsumer<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("✅ Account Created Successfully")),
            );
            Navigator.pop(context); // يرجع لشاشة Login
          } else if (state is SignUpFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ ${state.error}")),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<SignUpCubit>();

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
                      text: "Create Account 📝",
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 5),
                    CustomText(
                      text: "Sign up to book your appointments",
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(height: 40),

                    /// Email
                    CustomTextField(
                      controller: cubit.emailController,
                      hint: "Email Address",
                      type: TextInputType.emailAddress,
                      prefix: const Icon(Icons.email, color: AppTheme.primary),
                    ),
                    const SizedBox(height: 15),

                    /// Password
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
                            cubit.togglePassword();
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    /// Sign Up Button
                    state is SignUpLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                      onTap: () {
                        cubit.signUp();
                      },
                      color: AppTheme.primary,
                      radius: 12,
                      width: double.infinity,
                      height: 50,
                      child: const Center(
                        child: CustomText(
                          text: "Sign Up",
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    /// Back to Login
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Already have an account? ",
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Login",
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
