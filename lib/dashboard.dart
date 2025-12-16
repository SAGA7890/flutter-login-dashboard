import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  final String username;
  const DashboardPage({super.key, required this.username});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("No new notifications")),
              );
            },
          ),
          Switch(
            value: darkMode,
            onChanged: (v) => setState(() => darkMode = v),
          ),
        ],
      ),
      body: Container(
        color: darkMode ? Colors.black12 : Colors.grey.shade100,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // 🔹 Welcome Header
            Text(
              "Welcome back 👋",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              widget.username,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search dashboard...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 KPI Cards
            Row(
              children: [
                Expanded(child: _kpiCard("Logins", "12", Icons.login)),
                const SizedBox(width: 12),
                Expanded(child: _kpiCard("Tasks", "7", Icons.task)),
                const SizedBox(width: 12),
                Expanded(child: _kpiCard("Status", "Active", Icons.verified)),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Progress Section
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Profile Completion",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    LinearProgressIndicator(value: 0.75),
                    SizedBox(height: 6),
                    Text("75% completed"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Chart Section
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Weekly Activity",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _bar(40),
                        _bar(60),
                        _bar(80),
                        _bar(55),
                        _bar(70),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Quick Actions
            const Text(
              "Quick Actions",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _actionTile(Icons.person, "Profile"),
                _actionTile(Icons.settings, "Settings"),
                _actionTile(Icons.analytics, "Analytics"),
                _actionTile(Icons.help, "Help"),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Expandable Activity Log
            ExpansionTile(
              title: const Text("Recent Activity"),
              children: const [
                ListTile(
                  leading: Icon(Icons.check_circle, color: Colors.green),
                  title: Text("Login successful"),
                  subtitle: Text("Today"),
                ),
                ListTile(
                  leading: Icon(Icons.edit, color: Colors.orange),
                  title: Text("Profile updated"),
                  subtitle: Text("Yesterday"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 KPI Card
  Widget _kpiCard(String title, String value, IconData icon) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: Colors.indigo),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(value),
          ],
        ),
      ),
    );
  }

  // 🔹 Action Tile
  Widget _actionTile(IconData icon, String label) {
    return Card(
      elevation: 3,
      child: InkWell(
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34, color: Colors.indigo),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
      ),
    );
  }

  // 🔹 Chart Bar
  Widget _bar(double height) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      width: 20,
      height: height,
      color: Colors.indigo,
    );
  }
}
