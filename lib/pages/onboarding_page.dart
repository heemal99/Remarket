import 'package:material_ui/material_ui.dart';
import 'package:remarket/pages/login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // Keeps track of which onboarding screen (0, 1, or 2)
  int currentIndex = 0;

  // Simple lists holding the content for our 3 onboarding screens
  final List<IconData> icons = [
    Icons.storefront,
    Icons.sell,
    Icons.handshake,
  ];

  final List<String> titles = [
    'Welcome to Re Market',
    'Sell your pre loved items',
    'Buy Smart and save Money',
  ];

  final List<String> descriptions = [
    'Re-Market is a community marketplace where you can buy and sell second-hand items easily.',
    'Take a photo of items you no longer use, set a fair price, and list them in seconds.',
    'Browse affordable pre-owned products near you and give them a second life.',
  ];

  void goToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //1. top skip button (hidden on the last screen )
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (currentIndex < 2)
                    TextButton(
                      onPressed: goToLogin,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          color: Color(0xFF145A35),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  else
                    const SizedBox(height: 48),
                ],
              ),

              //2.centre Icon Title and description
              Column(
                children: [
                  Container(
                    height: 160,
                    width: 160,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(80),
                    ),

                    child: Icon(
                      icons[currentIndex],
                      size: 80,
                      color: const Color(0xFF145A35),
                    ),
                  ),

                  const SizedBox(height: 30),
                  Text(
                    titles[currentIndex],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF145A35),
                    ),
                  ),

                  const SizedBox(height: 14),
                  Text(
                    descriptions[currentIndex],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),

              //3. page dots + next/get started BUttons
              Column(
                children: [
                  //smple 3 dot progress indictor
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 10,
                        width: currentIndex == 0 ? 24 : 10,
                        decoration: BoxDecoration(
                          color: currentIndex == 0
                              ? const Color(0xFF145A35)
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 10,
                        width: currentIndex == 1 ? 24 : 10,
                        decoration: BoxDecoration(
                          color: currentIndex == 1
                              ? const Color(0xFF145A35)
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 10,
                        width: currentIndex == 2 ? 24 : 10,
                        decoration: BoxDecoration(
                          color: currentIndex == 2
                              ? const Color(0xFF145A35)
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Next Button (screens 1 & 2) or Get Started Button (screen 3)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF145A35),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        if (currentIndex < 2) {
                          setState(() {
                            currentIndex++;
                          });
                        } else {
                          goToLogin();
                        }
                      },
                      child: Text(
                        currentIndex < 2 ? 'Next' : 'Getstarted',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
