import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lawfirm/core/values/constant.dart' as constant;
import 'package:lawfirm/home/controllers/home_controller.dart';

class TeamDetailPage extends StatelessWidget {
  final String name;
  final String job;
  final String image;
  final List<String> academics;

  const TeamDetailPage({
    super.key,
    required this.name,
    required this.job,
    required this.image,
    required this.academics,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    final tabs = const ['ABOUT ORD', 'WHAT ORD DO', 'ORD TEAM', 'CONTACT ORD'];

    return LayoutBuilder(
      builder: (context, c) {
        final isMobile = c.maxWidth <= 600;

        if (isMobile) {
          // ================= MOBILE =================
          return DefaultTabController(
            length: tabs.length,
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.orange,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Get.back(),
                ),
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
                        height: 24,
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
                  onTap: (i) {
                    // kembali ke Home lalu pindah tab
                    Get.back();
                    controller.changeTab(i);
                  },
                  tabs: tabs.map((label) {
                    const ordText = 'ORD';
                    final parts = label.split(ordText);
                    return Tab(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: parts[0],
                              style: const TextStyle(color: Colors.black, fontSize: 14),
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
                              style: const TextStyle(color: Colors.black, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Foto full width
                    AspectRatio(
                      aspectRatio: 4 / 5,
                      child: Image.asset(image, fit: BoxFit.contain),
                    ),
                    const SizedBox(height: 16),

                    // Nama & jabatan
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "$job, co-founder",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Deskripsi
                    const Text(
                      'Lorem ipsum dolor sit amet, Lorem ipsum dolor sit\n'
                      'amet, Lorem ipsum dolor sit amet, Lorem ipsum\n'
                      'dolor sit amet, Lorem ipsum dolor sit amet, Lorem\n'
                      'psum dolor sit amet, Lorem ipsum dolor sit amet,',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Academics
                    const _SectionTitle('Academics'),
                    const SizedBox(height: 8),
                    ...academics.map(
                      (item) => _Bullet(text: item, fontSize: 14),
                    ),
                    const SizedBox(height: 24),

                    // Membership
                    const _SectionTitle('Membership'),
                    const SizedBox(height: 8),
                    const Text(
                      "Indonesian Advocates Association (PERADI)",
                      style: TextStyle(fontSize: 14, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // ================= DESKTOP/TABLET =================
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // Header lama (desktop)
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
                            const _Pipe(),
                            for (int i = 0; i < tabs.length; i++) ...[
                              Obx(() {
                                final isSelected = controller.currentIndex.value == i;
                                final label = tabs[i];
                                const ordText = 'ORD';
                                final parts = label.split(ordText);
                                return GestureDetector(
                                  onTap: () {
                                    Get.back();
                                    controller.changeTab(i);
                                  },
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
                              const _Pipe(),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Konten 2 kolom
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(40),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(width: 110),

                        // Left: Image
                        Expanded(
                          flex: 1,
                          child: Image.asset(
                            image,
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(width: 200),

                        // Right: Text
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                  fontSize: 45,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "$job, co-founder",
                                style: const TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'Lorem ipsum dolor sit amet, Lorem ipsum dolor sit\n'
                                'amet, Lorem ipsum dolor sit amet, Lorem ipsum\n'
                                'dolor sit amet, Lorem ipsum dolor sit amet, Lorem\n'
                                'psum dolor sit amet, Lorem ipsum dolor sit amet,',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w100,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 100),
                              const _SectionTitle('Academics', fontSize: 20),
                              const SizedBox(height: 8),
                              ...academics.map(
                                (item) => const SizedBox.shrink(),
                              ),
                              ...academics.map(
                                (item) => _Bullet(text: item, fontSize: 18),
                              ),
                              const SizedBox(height: 40),
                              const _SectionTitle('Membership', fontSize: 20),
                              const SizedBox(height: 8),
                              const Text(
                                "Indonesian Advocates Association (PERADI)",
                                style: TextStyle(fontSize: 18),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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

class _Pipe extends StatelessWidget {
  const _Pipe();

  @override
  Widget build(BuildContext context) {
    return const Text(
      '|',
      style: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  final double fontSize;
  const _SectionTitle(this.text, {this.fontSize = 16});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: Colors.orange,
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  final double fontSize;
  const _Bullet({required this.text, this.fontSize = 14});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: TextStyle(fontSize: 16)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: fontSize, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
