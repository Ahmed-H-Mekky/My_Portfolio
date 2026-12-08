import 'package:flutter/material.dart';

class PortfolioDrawer extends StatefulWidget {
  const PortfolioDrawer({
    super.key,
    required this.tabController,
    required this.tabs,
  });

  final TabController tabController;
  final List<String> tabs;

  @override
  State<PortfolioDrawer> createState() => _PortfolioDrawerState();
}

class _PortfolioDrawerState extends State<PortfolioDrawer> {
  static const Color _primaryColor = Color(0xFF4776E6);
  static const Color _secondaryColor = Color(0xFF8E54E9);

  static const String _logoPath = 'assets/my_logo.webp';

  final List<IconData> _icons = [
    Icons.home_rounded,
    Icons.person_outline_rounded,
    Icons.work_outline_rounded,
    Icons.mail_outline_rounded,
  ];

  @override
  void initState() {
    super.initState();
    widget.tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    widget.tabController.removeListener(_onTabChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Drawer(
      width: 300,
      backgroundColor: theme.scaffoldBackgroundColor,
      elevation: 12,
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'MENU',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: theme.hintColor,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                itemCount: widget.tabs.length,
                itemBuilder: (context, index) {
                  final isSelected = widget.tabController.index == index;

                  return _buildNavigationItem(
                    context: context,
                    title: widget.tabs[index],
                    icon: _icons[index % _icons.length],
                    isSelected: isSelected,
                    isDark: isDark,
                    onTap: () {
                      widget.tabController.animateTo(index);
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),

            _buildFooter(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_primaryColor, _secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -35,
            top: -35,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),

          Positioned(
            left: -40,
            bottom: -65,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 90,
                  height: 90,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Image.asset(
                    _logoPath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.code_rounded,
                        size: 48,
                        color: Colors.white,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  'AHMED MEKKY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Flutter Developer',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationItem({
    required BuildContext context,
    required String title,
    required IconData icon,
    required bool isSelected,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color:
            isSelected
                ? _primaryColor.withValues(alpha: 0.12)
                : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border:
                  isSelected
                      ? Border.all(color: _primaryColor.withValues(alpha: 0.2))
                      : null,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 22,
                  color:
                      isSelected
                          ? _primaryColor
                          : theme.iconTheme.color?.withValues(alpha: 0.7),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color:
                          isSelected
                              ? _primaryColor
                              : theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                ),

                if (isSelected)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: _primaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: theme.dividerColor.withValues(alpha: 0.2)),
        ),
      ),
      child: Column(
        children: [
          Text(
            'Flutter Developer',
            style: TextStyle(fontSize: 11, color: theme.hintColor),
          ),
          const SizedBox(height: 5),
          const Text(
            'Ahmed Mekky',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: _primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
