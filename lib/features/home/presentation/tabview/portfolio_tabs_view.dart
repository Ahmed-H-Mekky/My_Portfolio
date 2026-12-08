import 'package:flutter/material.dart';
import 'package:my_portfolio/features/home/presentation/widgets/hire_me_button.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/theme_manager.dart';
import '../../../aboutme/presentation/pages/about_section.dart';
import '../../../contactme/presentation/pages/contact_section.dart';
import '../../../projects/presentation/pages/projects_section.dart';
import '../widgets/home_section.dart';
import '../widgets/portfolio_drawer.dart';

class PortfolioTabsView extends StatefulWidget {
  const PortfolioTabsView({super.key});

  @override
  State<PortfolioTabsView> createState() => _PortfolioTabsViewState();
}

class _PortfolioTabsViewState extends State<PortfolioTabsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> _tabs = ["Home", "About me", "Portfolio", "Contact me"];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: _tabs.length, vsync: this);

    _tabController.addListener(_onTabChanged);
  }

  // Update selected tab
  void _onTabChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  // Navigate to next tab (Right side)
  void _goNextTab() {
    if (_tabController.index < _tabs.length - 1) {
      _tabController.animateTo(_tabController.index + 1);
    }
  }

  // Navigate to previous tab (Left side)
  void _goPreviousTab() {
    if (_tabController.index > 0) {
      _tabController.animateTo(_tabController.index - 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context) || Responsive.isTablet(context)) {
      return _buildDesktopLayout(context);
    }

    return _buildMobileLayout(context);
  }

  // Mobile Layout
  Widget _buildMobileLayout(BuildContext context) {
    Provider.of<ThemeManager>(context);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        centerTitle: true,
        title: ShaderMask(
          shaderCallback:
              (bounds) => const LinearGradient(
                colors: [Colors.blue, Colors.deepPurpleAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds),
          child: Image.asset(
            'assets/my_logo.webp',
            width: 50,
            height: 50,
            fit: BoxFit.contain,
          ),
        ),
      ),
      drawer: PortfolioDrawer(tabController: _tabController, tabs: _tabs),
      body: _buildTabViews(),
    );
  }

  // Desktop / Tablet Layout
  Widget _buildDesktopLayout(BuildContext context) {
    Provider.of<ThemeManager>(context);

    final color = Theme.of(context).primaryColor;

    final horizontalPadding = Responsive.isDesktop(context) ? 80.0 : 40.0;

    final tabSpacing = Responsive.isDesktop(context) ? 60.0 : 30.0;

    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 18,
            ),
            color: Theme.of(context).appBarTheme.backgroundColor,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo with left/right navigation
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: Stack(
                        children: [
                          ShaderMask(
                            shaderCallback:
                                (bounds) => const LinearGradient(
                                  colors: [
                                    Colors.blue,
                                    Colors.deepPurpleAccent,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ).createShader(bounds),
                            child: const Center(
                              child: Icon(
                                Icons.code,
                                size: 50,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          // Left and Right click areas
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: _goPreviousTab,
                                ),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: _goNextTab,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Tabs Navigation
                    Expanded(
                      child: Center(
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          spacing: tabSpacing,
                          runSpacing: 10,
                          children:
                              _tabs.asMap().entries.map((entry) {
                                final index = entry.key;
                                final tab = entry.value;

                                final selected = _tabController.index == index;

                                return InkWell(
                                  onTap: () {
                                    _tabController.animateTo(index);
                                  },
                                  child: Text(
                                    tab,
                                    style: TextStyle(
                                      fontSize:
                                          Responsive.isDesktop(context)
                                              ? 18
                                              : 16,
                                      fontWeight:
                                          selected
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                      color: selected ? color : Colors.white70,
                                    ),
                                  ),
                                );
                              }).toList(),
                        ),
                      ),
                    ),

                    // Hire Me Button
                    Wrap(
                      spacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [HireMeButton()],
                    ),
                  ],
                );
              },
            ),
          ),

          // Tab Content
          Expanded(child: _buildTabViews()),
        ],
      ),
    );
  }

  // Tab Views
  Widget _buildTabViews() {
    return TabBarView(
      controller: _tabController,
      children: const [
        HomeSection(),
        AboutSection(),
        Projectssection(),
        ContactMeSection(),
      ],
    );
  }
}
