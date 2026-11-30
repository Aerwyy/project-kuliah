import 'package:flutter/material.dart';
import '../models/tip_article.dart';
import '../theme/app_theme.dart';

class TipCard extends StatelessWidget {
  final TipArticle tip;
  final VoidCallback onTap;

  const TipCard({
    super.key,
    required this.tip,
    required this.onTap,
  });

  Widget _buildBannerImage(bool isOrganic, String badgeText) {
    final assetPath = isOrganic
        ? 'assets/images/tip_compost.png'
        : 'assets/images/tip_recycle.png';

    return Stack(
      children: [
        Image.asset(
          assetPath,
          height: 150,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isOrganic
                    ? [const Color(0xFF1B5E20), const Color(0xFF4CAF50)]
                    : [const Color(0xFF1E3A5F), const Color(0xFF2E7D32)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Icon(Icons.eco_rounded, size: 44, color: Colors.white54),
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isOrganic ? AppColors.primary : const Color(0xFF2E7D32),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              badgeText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isOrganic = tip.id.isOdd;
    final badgeBg = isOrganic ? AppColors.secondary : const Color(0xFFFFF8E1);
    final badgeFg = isOrganic ? AppColors.primary : const Color(0xFFB26A00);
    final badgeText = isOrganic ? 'PENGOLAHAN SAMPAH' : 'DAUR ULANG ANORGANIK';

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBannerImage(isOrganic, badgeText),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.schedule_rounded, size: 14, color: AppColors.navInactive),
                      const SizedBox(width: 4),
                      Text(
                        '3 Menit Baca',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const Spacer(),
                      Text(
                        'Tips #${tip.id}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tip.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tip.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textDark.withValues(alpha: 0.78),
                        ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: AppColors.borderLight),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: badgeBg,
                        child: Text(
                          'A',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: badgeFg,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Admin Aery',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textDark,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      const Spacer(),
                      Text(
                        'Baca Selengkapnya ↗',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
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