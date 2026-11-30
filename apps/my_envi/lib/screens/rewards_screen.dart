import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _RewardCatalogItem {
  final String title;
  final String subtitle;
  final int points;
  final String category;
  final String imagePath;
  final bool popular;
  final IconData fallbackIcon;

  const _RewardCatalogItem({
    required this.title,
    required this.subtitle,
    required this.points,
    required this.category,
    required this.imagePath,
    this.popular = false,
    required this.fallbackIcon,
  });
}

class RewardsScreen extends StatefulWidget {
  final String userName;

  const RewardsScreen({
    super.key,
    this.userName = 'Arya Putra Perdana',
  });

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  int _points = 2450;
  String _selectedCategory = 'Semua';

  final List<_RewardCatalogItem> _items = const [
    _RewardCatalogItem(
      title: 'Saldo GoPay Rp\n25.000',
      subtitle: 'E-Wallet Instant',
      points: 2500,
      category: 'E-Wallet',
      imagePath: 'assets/images/reward_gopay.png',
      popular: true,
      fallbackIcon: Icons.account_balance_wallet_rounded,
    ),
    _RewardCatalogItem(
      title: 'Token Listrik PLN\nRp 20.000',
      subtitle: 'Kode Token 20 Digit',
      points: 2000,
      category: 'Pulsa & Data',
      imagePath: 'assets/images/reward_pln.png',
      fallbackIcon: Icons.bolt_rounded,
    ),
    _RewardCatalogItem(
      title: 'Saldo OVO Rp\n20.000',
      subtitle: 'E-Wallet Instant',
      points: 2000,
      category: 'E-Wallet',
      imagePath: 'assets/images/reward_gopay.png',
      fallbackIcon: Icons.account_balance_wallet_outlined,
    ),
    _RewardCatalogItem(
      title: 'Paket Data 5GB\n30 Hari',
      subtitle: 'Semua Operator',
      points: 1800,
      category: 'Pulsa & Data',
      imagePath: 'assets/images/reward_pln.png',
      fallbackIcon: Icons.signal_cellular_alt_rounded,
    ),
  ];

  void _redeem(_RewardCatalogItem item) {
    if (_points < item.points) {
      final shortage = item.points - _points;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.error,
          content: Text(
            'Poin kurang ${_formatThousands(shortage)} Poin untuk menukar ${item.title.replaceAll('\n', ' ')}.',
          ),
        ),
      );
      return;
    }

    setState(() => _points -= item.points);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text('Berhasil menukar ${item.title.replaceAll('\n', ' ')} (-${_formatThousands(item.points)} Poin).'),
      ),
    );
  }

  String _formatThousands(int value) {
    final s = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buffer.write('.');
      buffer.write(s[i]);
    }
    return buffer.toString();
  }

  Widget _buildAvatar() {
    return ClipOval(
      child: Image.asset(
        'assets/images/avatar.png',
        width: 44,
        height: 44,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFFCE4EC),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: const Icon(Icons.face_retouching_natural, color: Color(0xFF880E4F)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      ('Semua', Icons.grid_view_rounded),
      ('E-Wallet', Icons.account_balance_wallet_outlined),
      ('Pulsa & Data', Icons.bar_chart_rounded),
    ];

    final filtered = _selectedCategory == 'Semua'
        ? _items
        : _items.where((e) => e.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            Row(
              children: [
                _buildAvatar(),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo, ${widget.userName}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 14, color: AppColors.primary),
                          SizedBox(width: 2),
                          Text(
                            'Kp. Babakan, RT 02 / RW 01',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.notifications_none_rounded, size: 24),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF262A28), Color(0xFF171918)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3CD),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star_rounded, size: 14, color: AppColors.accent),
                            SizedBox(width: 4),
                            Text(
                              "Folk's Lovers (Level 3)",
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF3E2723),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.verified_user_outlined, size: 15, color: Color(0xFF81C784)),
                      const SizedBox(width: 4),
                      const Text(
                        'TERVERIFIKASI',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF81C784),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'SALDO POIN SAAT INI',
                    style: TextStyle(fontSize: 11.5, color: Colors.white60, letterSpacing: 0.7),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        _formatThousands(_points),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Poin Envi',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '+350 poin didapat minggu ini',
                    style: TextStyle(fontSize: 12, color: Color(0xFF66BB6A), fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text('Kategori Reward', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((cat) {
                  final active = _selectedCategory == cat.$1;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      selected: active,
                      onSelected: (_) => setState(() => _selectedCategory = cat.$1),
                      avatar: Icon(
                        cat.$2,
                        size: 16,
                        color: active ? AppColors.primary : AppColors.navInactive,
                      ),
                      label: Text(cat.$1),
                      labelStyle: TextStyle(
                        color: active ? AppColors.primary : AppColors.textDark,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      ),
                      selectedColor: AppColors.secondary,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: active ? AppColors.primary : const Color(0xFFE0E0E0),
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 14),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.64,
              ),
              itemBuilder: (context, index) {
                final item = filtered[index];
                final canRedeem = _points >= item.points;
                final shortage = item.points - _points;

                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: canRedeem ? AppColors.secondary : const Color(0xFFEEEEEE),
                      width: canRedeem ? 1.5 : 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              item.imagePath,
                              height: 104,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: 104,
                                width: double.infinity,
                                color: AppColors.secondary,
                                child: Icon(item.fallbackIcon, size: 42, color: AppColors.primary),
                              ),
                            ),
                          ),
                          if (item.popular)
                            Positioned(
                              top: 8,
                              left: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.error,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.local_fire_department, size: 12, color: Colors.white),
                                    SizedBox(width: 2),
                                    Text(
                                      'Populer',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.subtitle,
                        style: const TextStyle(fontSize: 11.5, color: AppColors.navInactive),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded, size: 16, color: AppColors.accent),
                          const SizedBox(width: 4),
                          Text(
                            _formatThousands(item.points),
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                              color: canRedeem ? AppColors.primary : AppColors.textDark,
                            ),
                          ),
                          const SizedBox(width: 3),
                          const Text(
                            'Poin',
                            style: TextStyle(fontSize: 11.5, color: AppColors.navInactive),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: canRedeem
                            ? ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size(0, 40),
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                ),
                                onPressed: () => _redeem(item),
                                icon: const Icon(Icons.shopping_cart_outlined, size: 15),
                                label: const Text(
                                  'Tukar Sekarang',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                                ),
                              )
                            : OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF5F5F5),
                                  foregroundColor: AppColors.navInactive,
                                  side: BorderSide.none,
                                  minimumSize: const Size(0, 40),
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () => _redeem(item),
                                icon: const Icon(Icons.lock_outline_rounded, size: 14),
                                label: Text(
                                  'Kurang ${_formatThousands(shortage)} Poin',
                                  style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                                ),
                              ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}