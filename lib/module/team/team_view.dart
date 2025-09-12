import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lawfirm/core/values/constant.dart' as constant;
import 'package:lawfirm/module/team/team_detail.dart';

class TeamView extends StatelessWidget {
  const TeamView({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      {
        'name': 'M. KHAIDIR H',
        'fullname': 'Muhammad Khaidir\nHarahap',
        'job': 'Managing Partner',
        'image': constant.p1,
        'academics': [
          'Bachelor of Law, Islamic University of North Sumatra (UISU)',
          'Master of Law, North Sumatra University'
        ]
      },
      {
        'name': 'YOHANES P H',
        'fullname': 'Yohanes Pattijaya\nHutabarat',
        'job': 'Partner',
        'image': constant.p2,
        'academics': ['Bachelor of Law, Brawijaya University']
      },
      {
        'name': 'FRINCEN L S',
        'fullname': 'Frincen Luhertry\nSitorus',
        'job': 'Partner',
        'image': constant.p3,
        'academics': ['Bachelor of Law, Jayabaya University']
      },
      {
        'name': 'MORGAN S',
        'fullname': 'Morganda Salmnaro\nSilalahi',
        'job': 'Partner',
        'image': constant.p4,
        'academics': ['Bachelor of Law, Mulawarman University']
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth <= 600;

        if (isMobile) {
          // ====================== MOBILE VIEW (≤600 px) ======================
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ORD Partners',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'These are the founding Partners of our offices, comprises of four lawyer from different ages and background, and we also came from previously different firm and expertise. Thus with the establishment of Orenda, we are ready to transform to become a greater partners with you.',
                  style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.4),
                ),
                const SizedBox(height: 24),

                GridView.builder(
                  itemCount: features.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    // tinggi kartu tetap agar tidak overflow
                    mainAxisExtent: 280,
                  ),
                  itemBuilder: (context, i) {
                    final f = features[i];
                    return _TeamCardMobile(feature: f);
                  },
                ),
              ],
            ),
          );
        }

        // ====================== DESKTOP/TABLET (tetap seperti semula) ======================
        return SingleChildScrollView(
          padding: const EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ORD Partners',
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'These are the founding Partners of our offices, comprises of four lawyer from different ages and background, and we\nalso came from previously different firm and expertise.Thus with the establishment of Orenda, we are ready to\ntransform to become a greater partners with you.',
                style: TextStyle(fontSize: 24, color: Colors.black87),
              ),
              const SizedBox(height: 40),
              Row(
                children: features.map((feature) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.to(() => TeamDetailPage(
                              name: feature['fullname'].toString(),
                              job: feature['job'].toString(),
                              image: feature['image'].toString(),
                              academics: feature['academics'] as List<String>,
                            ));
                      },
                      child: Column(
                        children: [
                          AspectRatio(
                            aspectRatio: 1.3,
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(feature['image'].toString()),
                                  fit: BoxFit.contain,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.transparent,
                              ),
                            ),
                          ),
                          Container(
                            decoration: const BoxDecoration(color: Colors.orange),
                            width: 260,
                            child: Column(
                              children: [
                                const SizedBox(height: 8),
                                Text(
                                  feature['name'].toString(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  feature['job'].toString(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w200,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ====================== CARD KHUSUS MOBILE ======================
class _TeamCardMobile extends StatelessWidget {
  final Map<String, dynamic> feature;
  const _TeamCardMobile({required this.feature});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => TeamDetailPage(
              name: feature['fullname'].toString(),
              job: feature['job'].toString(),
              image: feature['image'].toString(),
              academics: feature['academics'] as List<String>,
            ));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // 👈 penting
        children: [
          // gambar: rasio kotak
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(feature['image'].toString()),
                  fit: BoxFit.contain,
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                color: Colors.transparent,
              ),
            ),
          ),
          // bar oranye full width
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: const BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(12), // 👈 biar nyambung dengan gambar
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
            child: Column(
              children: [
                Text(
                  feature['name'].toString(),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  feature['job'].toString(),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


