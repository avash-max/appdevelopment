
import 'dart:async';

import 'package:flutter/material.dart';


const Color primaryGreen = Color(0xFF176B40);
const Color backgroundColor = Color(0xFFF7F8F2);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Stores the currently selected navigation page.
  int selectedIndex = 0;

  // Dummy screen-time data.
  final List<Map<String, dynamic>> apps = [
    {
      'name': 'Instagram',
      'time': '45 min',
      'progress': 0.75,
      'icon': Icons.camera_alt,
    },
    {
      'name': 'YouTube',
      'time': '32 min',
      'progress': 0.53,
      'icon': Icons.play_circle_fill,
    },
    {
      'name': 'TikTok',
      'time': '25 min',
      'progress': 0.42,
      'icon': Icons.music_note,
    },
    {
      'name': 'Facebook',
      'time': '20 min',
      'progress': 0.33,
      'icon': Icons.facebook,
    },
  ];

  // All four navigation pages.
  late final List<Widget> pages = [
    buildHomePage(),
    const InsightsPage(),
    const FocusPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // Displays the currently selected page.
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      // Bottom navigation.
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFDCEDE2),
        selectedIndex: selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Insights',
          ),
          NavigationDestination(
            icon: Icon(Icons.self_improvement_outlined),
            selectedIcon: Icon(Icons.self_improvement),
            label: 'Focus',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Home dashboard.
  Widget buildHomePage() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'UNSCROLL',
                      style: TextStyle(
                        color: primaryGreen,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Your digital wellness companion',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const CircleAvatar(
                  backgroundColor: Color(0xFFDCEDE2),
                  child: Icon(
                    Icons.notifications_none,
                    color: primaryGreen,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              'Good evening! 👋',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Take control of your digital habits.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            // Screen time card.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.circular(22),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Today's screen time",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    '2h 42m',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Your daily goal is 3 hours',
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 15),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.90,
                      minHeight: 9,
                      backgroundColor: Colors.white30,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    '90% of your daily goal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // Daily statistics.
            const Text(
              'Your daily activity',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    Icons.phone_android,
                    '48',
                    'Phone pickups',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statCard(
                    Icons.timer_outlined,
                    '3h',
                    'Daily target',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // App usage heading.
            Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      'App usage',
      style: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    ),
    TextButton(
      onPressed: () {},
      child: const Text(
        'See all',
        style: TextStyle(
          color: primaryGreen,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  ],
),

            const SizedBox(height: 15),

            // Display app data using ListView.builder.
            
...apps.map((app) {
  return _appUsageCard(
    app['name'],
    app['time'],
    app['progress'],
    app['icon'],
  );
}),

// ADD THIS NEW SECTION BELOW
const SizedBox(height: 20),

Container(
  width: double.infinity,
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: const Color(0xFFDCEDE2),
    borderRadius: BorderRadius.circular(20),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Icon(
        Icons.spa_outlined,
        color: primaryGreen,
        size: 32,
      ),
      const SizedBox(height: 12),
      const Text(
        'Time for a mindful break?',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: primaryGreen,
        ),
      ),
      const SizedBox(height: 8),
      const Text(
        'Take a moment away from your screen '
        'and reconnect with yourself.',
        style: TextStyle(
          color: Color(0xFF52745E),
          fontSize: 13,
        ),
      ),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: () {
          setState(() {
            selectedIndex = 2;
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
        ),
        child: const Text('Start Focus Mode'),
      ),
    ],
  ),
),

          ],
        ),
      ),
    );
  }

  // Small statistics card.
  Widget _statCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryGreen, size: 25),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // Individual app usage card.
  Widget _appUsageCard(
    String name,
    String time,
    double progress,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE6F0E9),
            child: Icon(icon, color: primaryGreen),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: Colors.grey.shade200,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(primaryGreen),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Text(
            time,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// Insights page.


class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final weeklyData = [
      {'day': 'Mon', 'hours': 2.0},
      {'day': 'Tue', 'hours': 3.0},
      {'day': 'Wed', 'hours': 2.4},
      {'day': 'Thu', 'hours': 3.5},
      {'day': 'Fri', 'hours': 2.7},
      {'day': 'Sat', 'hours': 4.0},
      {'day': 'Sun', 'hours': 1.8},
    ];

    final appUsage = [
      {'name': 'Instagram', 'time': '4h 20m', 'progress': 0.85},
      {'name': 'YouTube', 'time': '3h 15m', 'progress': 0.65},
      {'name': 'TikTok', 'time': '2h 40m', 'progress': 0.50},
    ];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Insights 📊',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Understand your digital habits.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 25),

            // Weekly screen time.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total screen time this week',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '18h 35m',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '↓ 12% less than last week',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Daily screen time',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            // Weekly chart.
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: SizedBox(
                height: 180,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: weeklyData.map((data) {
                    final double hours = data['hours'] as double;

                    return Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${hours.toStringAsFixed(1)}h',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: hours * 25,
                            width: 18,
                            decoration: BoxDecoration(
                              color: primaryGreen,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            data['day'] as String,
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Weekly summary',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _insightCard(
                    Icons.access_time,
                    '2h 39m',
                    'Daily average',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _insightCard(
                    Icons.phone_android,
                    '48',
                    'Phone pickups',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              'Most-used applications',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: appUsage.map((app) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              app['name'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              app['time'] as String,
                              style: const TextStyle(
                                color: primaryGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 9),
                        LinearProgressIndicator(
                          value: app['progress'] as double,
                          minHeight: 8,
                          backgroundColor:
                              const Color(0xFFE8EEE9),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(
                            primaryGreen,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Healthy habit tip.
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFDCEDE2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: primaryGreen,
                    size: 30,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Small improvements every day create '
                      'healthier digital habits. Keep going!',
                      style: TextStyle(
                        color: primaryGreen,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _insightCard(
    IconData icon,
    String value,
    String label,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryGreen, size: 25),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}


// Focus page.


class FocusPage extends StatefulWidget {
  const FocusPage({super.key});

  @override
  State<FocusPage> createState() => _FocusPageState();
}

class _FocusPageState extends State<FocusPage> {
  int selectedDuration = 10;
  int remainingSeconds = 10 * 60;

  bool isRunning = false;
  Timer? _timer;

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  double get progress {
    final totalSeconds = selectedDuration * 60;
    return 1 - (remainingSeconds / totalSeconds);
  }

  void startTimer() {
    if (remainingSeconds == 0) {
      resetTimer();
    }

    setState(() {
      isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds <= 1) {
        timer.cancel();

        setState(() {
          remainingSeconds = 0;
          isRunning = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Amazing! You completed your focus session 🌿'),
          ),
        );
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();

    setState(() {
      isRunning = false;
    });
  }

  void resetTimer() {
    _timer?.cancel();

    setState(() {
      isRunning = false;
      remainingSeconds = selectedDuration * 60;
    });
  }

  void changeDuration(int minutes) {
    _timer?.cancel();

    setState(() {
      selectedDuration = minutes;
      remainingSeconds = minutes * 60;
      isRunning = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mindful Focus 🌿',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Take a break and reconnect with yourself.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Focus timer card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.self_improvement,
                    size: 55,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'Mindful Moment',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 155,
                    width: 155,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox.expand(
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 8,
                            backgroundColor: Colors.white24,
                            valueColor:
                                const AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),

                        Text(
                          formattedTime,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    remainingSeconds == 0
                        ? 'Session completed! Great job!'
                        : isRunning
                            ? 'Stay present. Keep breathing.'
                            : 'A little time for yourself.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Choose your focus duration',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [5, 10, 15].map((minutes) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('$minutes min'),
                      selected: selectedDuration == minutes,
                      selectedColor: const Color(0xFFDCEDE2),
                      onSelected: isRunning
                          ? null
                          : (_) => changeDuration(minutes),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // Start / Pause button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isRunning ? pauseTimer : startTimer,
                icon: Icon(
                  isRunning ? Icons.pause : Icons.play_arrow,
                ),
                label: Text(
                  isRunning ? 'Pause Session' : 'Start Focus Session',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Reset button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: resetTimer,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Timer'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryGreen,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Daily reminder
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Today's reminder 🌱",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "You don't have to be online all the time. "
                    "Take a breath and enjoy the present moment.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Profile page.

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'My Profile',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            ),

            const SizedBox(height: 25),

            // Profile information.
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Color(0xFFDCEDE2),
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: primaryGreen,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'UNSCROLL User',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'user@example.com',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCEDE2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Mindful User 🌱',
                      style: TextStyle(
                        color: primaryGreen,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'Account Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _profileOption(
              Icons.person_outline,
              'Personal Information',
            ),

            _profileOption(
              Icons.notifications_none,
              'Notifications',
            ),

            _profileOption(
              Icons.track_changes,
              'Screen Time Goals',
            ),

            _profileOption(
              Icons.security,
              'Privacy & Security',
            ),

            const SizedBox(height: 25),

            const Text(
              'More',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _profileOption(
              Icons.info_outline,
              'About UNSCROLL',
            ),

            _profileOption(
              Icons.help_outline,
              'Help & Support',
            ),

            const SizedBox(height: 25),

            Center(
              child: Text(
                'UNSCROLL Version 1.0.0',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable profile setting card.
  Widget _profileOption(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: primaryGreen,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {
          // Settings functionality will be added later.
        },
      ),
    );
  }
}


// Reusable page for the three secondary destinations.
class SimplePage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const SimplePage({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 65, color: primaryGreen),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
