import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lawfirm/home/controllers/home_controller.dart';
import 'package:lawfirm/module/about/about_view.dart';
import 'package:lawfirm/module/contact/contact_view.dart';
import 'package:lawfirm/module/dashboard/dashboard_view.dart';
import 'package:lawfirm/core/values/constant.dart' as constant;
import 'package:lawfirm/module/team/team_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final tabs = ['ABOUT ORD', 'WHAT ORD DO', 'ORD TEAM', 'CONTACT ORD'];

    final pages = [
      const AboutView(),
      const DashboardView(),
      const TeamView(),
      const ContactView(),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth <= 600;

        if (isMobile) {
          // ================= MOBILE LAYOUT =================
          return DefaultTabController(
            length: tabs.length,
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: Colors.orange,
                titleSpacing: 0,
                title: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      margin: const EdgeInsets.only(right: 12),
                      child: Image.asset(
                        constant.logo,
                        height: 28,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Text(
                      constant.companyname,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                bottom: TabBar(
                  isScrollable: true,
                  indicatorColor: Colors.black,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.black54,
                  tabs: tabs.map((label) {
                    const ordText = 'ORD';
                    final parts = label.split(ordText);
                    return Tab(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: parts[0],
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                            const TextSpan(
                              text: ordText,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            TextSpan(
                              text: parts.length > 1 ? parts[1] : '',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              body: TabBarView(children: pages),
            ),
          );
        }

        // ================= DESKTOP/TABLET LAYOUT =================
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Container(
                  color: Colors.orange,
                  child: Row(
                    children: [
                      Container(
                        color: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 8),
                        child: Image.asset(
                          constant.logo,
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 100),
                      Text(
                        constant.companyname,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(right: 100),
                        child: Row(
                          children: [
                            const Text('|',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                            for (int i = 0; i < tabs.length; i++) ...[
                              Obx(() {
                                final isSelected = controller.currentIndex.value == i;
                                final label = tabs[i];
                                const ordText = 'ORD';
                                final parts = label.split(ordText);
                                return GestureDetector(
                                  onTap: () => controller.changeTab(i),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: parts[0],
                                            style: TextStyle(
                                              color: isSelected ? Colors.white : Colors.white70,
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                              fontSize: 16,
                                            ),
                                          ),
                                          const TextSpan(
                                            text: ordText,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          TextSpan(
                                            text: parts.length > 1 ? parts[1] : '',
                                            style: TextStyle(
                                              color: isSelected ? Colors.white : Colors.white70,
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                              const Text('|',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    scrollDirection: Axis.vertical,
                    controller: controller.pageController,
                    onPageChanged: controller.changeTab,
                    physics: const ClampingScrollPhysics(),
                    children: pages,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
  
