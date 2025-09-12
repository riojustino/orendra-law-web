import 'package:flutter/material.dart';
import 'package:lawfirm/core/values/constant.dart' as constant;

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final isMobile = c.maxWidth <= 600;

        if (isMobile) {
          // ============ MOBILE VIEW ============
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Let’s make magic works!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(height: 32),
                Image.asset(
                  constant.logo,
                  height: 180,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 32),

                // Contact info stacked
                const _ContactItem(
                  title: 'Mailing Address',
                  detail: '123 Anywhere St. Any City, ST 12345',
                ),
                const SizedBox(height: 24),
                const _ContactItem(
                  title: 'Phone Number',
                  detail: '(123) 456-7890',
                ),
                const SizedBox(height: 24),
                const _ContactItem(
                  title: 'Email Address',
                  detail: 'info@orendalaw.co',
                ),
              ],
            ),
          );
        }

        // ============ DESKTOP/TABLET VIEW ============
        return SingleChildScrollView(
          padding: const EdgeInsets.all(40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                child: Text(
                  'Let’s make magic works!',
                  style: TextStyle(
                    fontSize: 70,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange,
                  ),
                ),
              ),
              const SizedBox(height: 80),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: Image.asset(
                        constant.logo,
                        height: 250,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Contact info
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 32),
                        _ContactItem(
                          title: 'Mailing Address',
                          detail: '123 Anywhere St. Any City, ST 12345',
                        ),
                        SizedBox(height: 32),
                        _ContactItem(
                          title: 'Phone Number',
                          detail: '(123) 456-7890',
                        ),
                        SizedBox(height: 32),
                        _ContactItem(
                          title: 'Email Address',
                          detail: 'info@orendalaw.co',
                        ),
                        SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ContactItem extends StatelessWidget {
  final String title;
  final String detail;

  const _ContactItem({
    required this.title,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 600;

    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          title,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 20 : 28,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          detail,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            height: 1.4,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
