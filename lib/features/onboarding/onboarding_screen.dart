import 'package:bookingclinic/core/routing/routes.dart';
import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../auth/log_in/widgets/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {"title": "Book Appointments", "desc": "Easily book appointments with doctors."},
    {"title": "Find Specialists", "desc": "Search doctors by speciality and expertise."},
    {"title": "Stay Organised", "desc": "Track all appointments in one place."},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        itemCount: _pages.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.local_hospital, size: 120, color: AppTheme.primary),
                const SizedBox(height: 30),
                Text(_pages[index]["title"]!,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                Text(_pages[index]["desc"]!,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700])),
              ],
            ),
          );
        },
      ),
      bottomSheet: _currentPage == _pages.length - 1
          ? TextButton(
        style: TextButton.styleFrom(
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 60),
        ),
        child: const Text("Get Started"),
        onPressed: () {
          Navigator.pushReplacementNamed(context, Routes.loginscreen);
        },
      )
          : Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Routes.loginscreen);
                },
                child: const Text("Skip")),
            Row(
              children: List.generate(
                _pages.length,
                    (index) => Container(
                  margin: const EdgeInsets.all(4),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? AppTheme.primary
                        : Colors.grey,
                  ),
                ),
              ),
            ),
            TextButton(
              child: const Text("Next"),
              onPressed: () => _controller.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
