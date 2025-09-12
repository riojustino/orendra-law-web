import 'package:flutter/material.dart';
import 'package:lawfirm/core/values/constant.dart' as constant;

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth <= 600;

        if (isMobile) {
          // ================= MOBILE VIEW =================
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                const Text(
                  'What ORD do',
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.orange,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 24),

                // Image full width
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    constant.what,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 32),

                // Services stacked
                const ServiceItem(
                  icon: Icons.gavel_outlined,
                  title: 'COMMERCIAL LITIGATION',
                  description:
                      'Commercial Litigation; Financial Lawsuits; Manpower;\nCorporate Crime; Alternative Dispute Resolutions;\nArbitrations; Bankruptcy and Debt Restructuring.',
                ),
                const SizedBox(height: 32),
                const ServiceItem(
                  icon: Icons.handshake_outlined,
                  title: 'TRANSACTION, MERGER AND ACQUISITIONS',
                  description:
                      'Trade; Corporate Acquisitions; Entity Merger; Contract;\nCommercial Negotiations; Equity and Debt Fundraise.',
                ),
                const SizedBox(height: 32),
                const ServiceItem(
                  icon: Icons.sync_alt_outlined,
                  title: 'COMPLIANCES AND STRUCTURING',
                  description:
                      'Foreign Direct Investment; Corporate Structuring;\nFund Structuring; Mining Compliance; Divestment\nScheme;',
                ),
              ],
            ),
          );
        }

        // ================= DESKTOP/TABLET VIEW =================
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 80),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: title + image
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'What ORD do',
                      style: TextStyle(
                        fontSize: 60,
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Image.asset(
                      constant.what,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 60),

              // Right: services
              const Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 50),
                    ServiceItem(
                      icon: Icons.gavel_outlined,
                      title: 'COMMERCIAL LITIGATION',
                      description:
                          'Commercial Litigation; Financial Lawsuits; Manpower;\nCorporate Crime; Alternative Dispute Resolutions;\nArbitrations; Bankruptcy and Debt Restructuring.',
                    ),
                    SizedBox(height: 50),
                    ServiceItem(
                      icon: Icons.handshake_outlined,
                      title: 'TRANSACTION, MERGER AND ACQUISITIONS',
                      description:
                          'Trade; Corporate Acquisitions; Entity Merger; Contract;\nCommercial Negotiations; Equity and Debt Fundraise.',
                    ),
                    SizedBox(height: 50),
                    ServiceItem(
                      icon: Icons.sync_alt_outlined,
                      title: 'COMPLIANCES AND STRUCTURING',
                      description:
                          'Foreign Direct Investment; Corporate Structuring;\nFund Structuring; Mining Compliance; Divestment\nScheme;',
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

class ServiceItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width <= 600;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 46, 85, 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: isMobile ? 36 : 60, color: Colors.white),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: isMobile ? 18 : 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  color: Colors.black,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
