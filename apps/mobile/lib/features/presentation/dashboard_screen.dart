
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../assistant/assistant_screen.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  final List<String> menuItems = [
    'Overview',
    'AI Assistant',
    'AI Agents',
    'Projects',
    'Devices',
    'Memory',
    'Settings',
  ];

  final List<IconData> menuIcons = [
    Icons.grid_view_rounded,
    Icons.chat_bubble_outline,
    Icons.smart_toy_outlined,
    Icons.folder_open_outlined,
    Icons.devices_outlined,
    Icons.psychology_outlined,
    Icons.settings_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 800;

          return Row(
            children: [
              if (isDesktop) _buildSidebar(),

              Expanded(
                child: Column(
                  children: [
                    _buildTopBar(isDesktop),
                    Expanded(
                      child: selectedIndex == 0
                          ? _buildDashboard(isDesktop)
                          : selectedIndex == 1
                              ? const AssistantScreen()
                              : _buildPlaceholder(),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar:
          MediaQuery.of(context).size.width < 800
              ? _buildMobileNavigation()
              : null,
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 245,
      color: AppTheme.surface,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.blur_on,
                color: AppTheme.primary,
                size: 34,
              ),
              SizedBox(width: 10),
              Text(
                'NEXIS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
            ],
          ),

          const SizedBox(height: 35),

          const Text(
            'WORKSPACE',
            style: TextStyle(
              color: AppTheme.secondary,
              fontSize: 11,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 18),

          ...List.generate(menuItems.length, (index) {
            final selected = selectedIndex == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppTheme.primary.withValues(alpha: 0.12)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        menuIcons[index],
                        color: selected
                            ? AppTheme.primary
                            : AppTheme.secondary,
                        size: 20,
                      ),
                      const SizedBox(width: 13),
                    Expanded(
  child: Text(
    menuItems[index],
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      color: selected
          ? AppTheme.primary
          : Colors.white70,
      fontWeight: selected
          ? FontWeight.bold
          : FontWeight.normal,
    ),
  ),
),
                    ],
                  ),
                ),
              ),
            );
          }),

          const Spacer(),

          const Divider(color: Color(0xFF29332C)),

          const SizedBox(height: 12),

          const Row(
            children: [
              Icon(
                Icons.circle,
                color: AppTheme.primary,
                size: 9,
              ),
              SizedBox(width: 10),
            Expanded(
  child: Text(
    'System operational',
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      color: AppTheme.secondary,
      fontSize: 12,
    ),
  ),
),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar(bool isDesktop) {
    return Container(
      height: 75,
      padding: EdgeInsets.symmetric(
  horizontal: isDesktop ? 25 : 12,
),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFF29332C)),
        ),
      ),
      child: Row(
        children: [
          if (!isDesktop)
            const Icon(
              Icons.blur_on,
              color: AppTheme.primary,
              size: 28,
            ),

          if (!isDesktop) const SizedBox(width: 10),

          Text(
            menuItems[selectedIndex],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: AppTheme.secondary,
            ),
          ),

          const SizedBox(width: 10),

          const CircleAvatar(
            radius: 18,
            backgroundColor: AppTheme.surface,
            child: Icon(
              Icons.person_outline,
              color: AppTheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard(bool isDesktop) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'COMMAND CENTER',
            style: TextStyle(
              color: AppTheme.primary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'Welcome to NEXIS.',
            style: TextStyle(
              fontSize: isDesktop ? 32 : 26,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your personal intelligence system.',
            style: TextStyle(color: AppTheme.secondary),
          ),

          const SizedBox(height: 30),

          _buildSystemStatus(),

          const SizedBox(height: 32),

          const Text(
            'SYSTEM OVERVIEW',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 18),

          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 700 ? 4 : 2;
              final width =
                  (constraints.maxWidth - (columns - 1) * 12) /
                      columns;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: width,
                    child: const MetricCard(
                      icon: Icons.smart_toy_outlined,
                      title: 'AI Agents',
                      value: '05',
                      subtitle: 'Modules planned',
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: const MetricCard(
                      icon: Icons.devices_outlined,
                      title: 'Devices',
                      value: '00',
                      subtitle: 'Not connected',
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: const MetricCard(
                      icon: Icons.psychology_outlined,
                      title: 'Memory',
                      value: 'LOCAL',
                      subtitle: 'Foundation ready',
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: const MetricCard(
                      icon: Icons.security_outlined,
                      title: 'Security',
                      value: 'READY',
                      subtitle: 'Setup pending',
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 32),

          const Text(
            'QUICK ACCESS',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 16),

          _quickAction(
            Icons.chat_outlined,
            'AI Assistant',
            'Talk to your personal intelligence system',
            1,
          ),

          _quickAction(
            Icons.smart_toy_outlined,
            'AI Agents',
            'Manage your intelligent specialists',
            2,
          ),

          _quickAction(
            Icons.devices_outlined,
            'Device Management',
            'Connect and manage your devices',
            4,
          ),

          _quickAction(
            Icons.settings_outlined,
            'System Settings',
            'Configure your NEXIS environment',
            6,
          ),

          const SizedBox(height: 30),

          const Center(
            child: Text(
              'NEXIS • PERSONAL INTELLIGENCE SYSTEM',
              style: TextStyle(
                color: AppTheme.secondary,
                fontSize: 10,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemStatus() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF29332C)),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.circle,
            color: AppTheme.primary,
            size: 12,
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NEXIS CORE',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),
                Text(
                  'Dashboard interface operational',
                  style: TextStyle(
                    color: AppTheme.secondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'ONLINE',
            style: TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickAction(
    IconData icon,
    String title,
    String description,
    int index,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFF29332C)),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: AppTheme.primary,
                size: 25,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(
                        color: AppTheme.secondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: AppTheme.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            menuIcons[selectedIndex],
            color: AppTheme.primary,
            size: 55,
          ),
          const SizedBox(height: 20),
          Text(
            menuItems[selectedIndex],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'This module is awaiting implementation.',
            style: TextStyle(color: AppTheme.secondary),
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {
              setState(() {
                selectedIndex = 0;
              });
            },
            child: const Text('Back to Overview'),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNavigation() {
    return NavigationBar(
      backgroundColor: AppTheme.surface,
      selectedIndex: selectedIndex == 0
          ? 0
          : selectedIndex == 1
              ? 1
              : selectedIndex == 2
                  ? 2
                  : selectedIndex == 4
                      ? 3
                      : 4,
      onDestinationSelected: (index) {
        const destinations = [0, 1, 2, 4, 6];
        setState(() {
          selectedIndex = destinations[index];
        });
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.grid_view),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.chat_outlined),
          label: 'Assistant',
        ),
        NavigationDestination(
          icon: Icon(Icons.smart_toy_outlined),
          label: 'Agents',
        ),
        NavigationDestination(
          icon: Icon(Icons.devices_outlined),
          label: 'Devices',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          label: 'Settings',
        ),
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;

  const MetricCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF29332C)),
      ),
      child: SingleChildScrollView(
  child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primary, size: 25),
          const SizedBox(height: 20),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppTheme.secondary,
              fontSize: 10,
            ),
          ),
        ],
     ), // Column
  ), // SingleChildScrollView
  ); // Container
}
}
