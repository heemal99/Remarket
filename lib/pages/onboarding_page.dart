import 'package:material_ui/material_ui.dart';
import 'package:remarket/pages/login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const Color darkGreen = Color(0xFF145A35);
  static const Color mintGreen = Color(0xFF7CE8A5);
  static const Color backgroundColor = Color(0xFFF7F7F3);

  int currentIndex = 0;

  final List<IconData> icons = [
    Icons.storefront_outlined,
    Icons.handshake_outlined,
    Icons.eco_outlined,
  ];

  final List<String> titles = [
    'Discover Pre-Loved Finds',
    'Safe Community Handoffs',
    'Track Your Eco Impact',
  ];

  final List<String> descriptions = [
    'Browse verified jackets, tech, furniture, and more across Kathmandu Valley.',
    'Chat directly with buyers and sellers in Pulchowk, Thamel, Patan, and Baneshwor.',
    'Every item you reuse saves money and avoids unnecessary CO₂ emissions.',
  ];

  @override
  Widget build(BuildContext context) {
    final bool isLast = currentIndex == titles.length - 1;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Skip button
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: darkGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              // Icon card
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F1E8),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Icon(
                  icons[currentIndex],
                  size: 76,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 36),
              Text(
                titles[currentIndex],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                descriptions[currentIndex],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 32),
              // Progress dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(titles.length, (index) {
                  final bool active = index == currentIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: active ? 26 : 8,
                    decoration: BoxDecoration(
                      color: active
                          ? darkGreen
                          : mintGreen.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),
              const Spacer(),
              // Next / Get Started button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    if (!isLast) {
                      setState(() {
                        currentIndex++;
                      });
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    }
                  },
                  child: Text(
                    isLast ? 'Get Started' : 'Next',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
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
