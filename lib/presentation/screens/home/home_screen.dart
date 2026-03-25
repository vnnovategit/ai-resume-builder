import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../routes/app_routes.dart';
import '../../state/providers/product_provider.dart';
import '../../widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = ProductProvider()..loadProducts();
    final highlights = const [
      ('Target Role', 'Senior Flutter Developer'),
      ('Template', 'Modern Edge'),
      ('Status', 'Ready for recruiter review'),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.darkPanel,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.studioTitle,
                    style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.studioSubtitle,
                    style: TextStyle(color: Color(0xFFD1D5DB), height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final item in highlights) _StudioTag(title: item.$1, value: item.$2),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.sectionSpacing),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSizes.cardRadius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Resume Workspace', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: 'Editor',
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.editor),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          label: 'Score',
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.score),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  CustomButton(
                    label: 'Preview',
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.preview),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Snehal Chauhan', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                        SizedBox(height: 6),
                        Text('Flutter Developer', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                        SizedBox(height: 16),
                        Divider(height: 1),
                        SizedBox(height: 16),
                        Text('Summary', style: TextStyle(fontWeight: FontWeight.w800)),
                        SizedBox(height: 8),
                        Text('Mobile developer focused on clean architecture, sharp UI systems, and practical product execution.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (final item in provider.products)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                                Text(item.description),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 6),
                  CustomButton(
                    label: 'Open Full Preview',
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.preview),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudioTag extends StatelessWidget {
  final String title;
  final String value;

  const _StudioTag({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF374151)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
