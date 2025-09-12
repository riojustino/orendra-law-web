import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lawfirm/core/values/constant.dart' as constant;
import 'package:lawfirm/home/controllers/home_controller.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    // Hindari membuat instance baru; ambil yang sudah ada
    final controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return LayoutBuilder(
      builder: (context, c) {
        final isMobile = c.maxWidth <= 600;

        if (isMobile) {
          // ======== MOBILE: Title → Cover Image → Text → Button ========
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'About ORD',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.orange,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Cover Image (full width)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    child: Image.asset(
                      constant.about,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Text (full width)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: RichText(
                    textAlign: TextAlign.justify,
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        height: 1.5,
                      ),
                      children: [
                        TextSpan(
                          text:
                              'We establish our office, in the principle of trust, wisdom and The name of ',
                        ),
                        TextSpan(
                          text: 'Orenda',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' are taken from Hindi language which means the power of ',
                        ),
                        TextSpan(
                          text: 'magic',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: '. The name of '),
                        TextSpan(
                          text: 'Orenda',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: ' also means '),
                        TextSpan(
                          text: 'knowledge',
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text:
                              '. Within this principle and meanings, we put our believe that our people and clients shall be the people that put their reliance on trust, the power to transform like magic, to excel in our field of law while ',
                        ),
                        TextSpan(
                          text: 'always watching our clients “six”.',
                          style: TextStyle(
                            color: Colors.orange,
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Button (full width)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ElevatedButton(
                    onPressed: () => controller.changeTab(2),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    child: const Text(
                      'Learn More >',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        // ======== DESKTOP/TABLET: layout 2 kolom seperti semula ========
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Picture
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Image.asset(
                      constant.about,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    const Text(
                      'About ORD',
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: Get.width / 2.5,
                      child: RichText(
                        textAlign: TextAlign.justify,
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.black,
                            height: 1.5,
                          ),
                          children: [
                            TextSpan(
                                text:
                                    'We establish our office, in the principle of trust, wisdom and The name of '),
                            TextSpan(
                              text: 'Orenda',
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                                text:
                                    ' are taken from Hindi language which means the power of '),
                            TextSpan(
                              text: 'magic',
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: '. The name of '),
                            TextSpan(
                              text: 'Orenda',
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: ' also means '),
                            TextSpan(
                              text: 'knowledge',
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                                text:
                                    '. Within this principle and meanings, we put our believe that our people and clients shall be the people that put their reliance on trust, the power to transform like magic, to excel in our field of law while '),
                            TextSpan(
                              text: 'always watching our clients “six”.',
                              style: TextStyle(
                                  color: Colors.orange,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: () => controller.changeTab(2),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      child: const Text(
                        'Learn More >',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
