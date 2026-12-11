
import 'package:flutter/material.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();
  int currentPage = 0;

  final green = const Color(0xFF176B40);
  final cream = const Color(0xFFF7F8F2);

  void next() {
    if (currentPage < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      openLogin();
    }
  }

  void openLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${currentPage + 1} of 3',
                    style: const TextStyle(fontSize: 11),
                  ),
                  TextButton(
                    onPressed: openLogin,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: green,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (index) {
                  setState(() => currentPage = index);
                },
                children: [
                  _trackingPage(),
                  _pausePage(),
                  _focusPage(),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  height: 5,
                  width: currentPage == index ? 16 : 5,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? green
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(),
                      ),
                      child: Text(
                        currentPage == 2 ? 'Get Started' : 'Next  →',
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  if (currentPage == 2)
                    SizedBox(
                      height: 40,
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: openLogin,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: green,
                          side: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                          shape: const RoundedRectangleBorder(),
                        ),
                        child: const Text('Sign In'),
                      ),
                    ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PAGE 1: TRACK YOUR USAGE

  Widget _trackingPage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 35, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Monitored apps',
                      style: TextStyle(fontSize: 11),
                    ),
                    Text(
                      '3 selected',
                      style: TextStyle(
                        color: Color(0xFF176B40),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _appRow(Icons.camera_alt, 'Instagram', '45m / day'),
                _appRow(Icons.music_note, 'TikTok', '30m / day'),
                _appRow(Icons.play_circle_outline, 'YouTube', '45m / day'),
              ],
            ),
          ),

          const SizedBox(height: 35),

          const Text(
            'See where your\nminutes actually go.',
            style: TextStyle(
              fontSize: 25,
              height: 1.2,
              fontFamily: 'Georgia',
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Pick the feed apps you want to watch and set honest daily and session limits.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _appRow(IconData icon, String name, String time) {
    return Container(
      margin: const EdgeInsets.only(top: 7),
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 9,
      ),
      color: const Color(0xFFF3F5EF),
      child: Row(
        children: [
          Icon(icon, size: 15, color: green),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // PAGE 2: MINDFUL PAUSE

  Widget _pausePage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 35, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 25),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Container(
                  height: 82,
                  width: 82,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFD5EBD9),
                    border: Border.all(
                      color: green,
                      width: 8,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      '00:13',
                      style: TextStyle(
                        color: Color(0xFF176B40),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Time for a Mindful Pause',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Take a breath, then choose to close or snooze.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          const Text(
            'A gentle pause before\nthe next scroll.',
            style: TextStyle(
              fontSize: 25,
              height: 1.2,
              fontFamily: 'Georgia',
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'When you hit a session limit, UNSCROLL steps in with a short breathing prompt instead of a harsh lock.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // PAGE 3: FOCUS MODE

  Widget _focusPage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 35, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Night-time wind-down',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        '10:30 PM – 7:00 AM',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: true,
                  onChanged: (_) {},
                  activeThumbColor: Colors.white,
                  activeTrackColor: green,
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.all(13),
            color: Colors.white,
            child: const Row(
              children: [
                Icon(
                  Icons.lock_outline,
                  size: 15,
                  color: Color(0xFF176B40),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Usage data stays private on your phone.',
                    style: TextStyle(fontSize: 10),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          const Text(
            'Protect your focus and\nwind-down hours.',
            style: TextStyle(
              fontSize: 25,
              height: 1.2,
              fontFamily: 'Georgia',
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Turn on Focus Mode when studying or resting and track your weekly streak at your own pace.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
