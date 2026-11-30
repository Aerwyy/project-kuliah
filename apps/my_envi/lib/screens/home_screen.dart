import 'package:flutter/material.dart';
import '../models/tip_article.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/tip_card.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final VoidCallback onGoToRewards;
  final VoidCallback onGoToTracking;

  const HomeScreen({
    super.key,
    this.userName = 'Arya Putra Perdana',
    required this.onGoToRewards,
    required this.onGoToTracking,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<TipArticle>> _tipsFuture;
  bool _showAllTips = false;

  @override
  void initState() {
    super.initState();
    _loadTips();
  }

  void _loadTips() {
    setState(() {
      _tipsFuture = _apiService.fetchTips(limit: _showAllTips ? 8 : 3);
    });
  }

  void _toggleShowAll() {
    setState(() {
      _showAllTips = !_showAllTips;
      _tipsFuture = _apiService.fetchTips(limit: _showAllTips ? 8 : 3);
    });
  }

  void _showTipDetail(TipArticle tip) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PENGOLAHAN SAMPAH • #${tip.id}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 6),
            Text(tip.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Text(tip.body, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onServiceTap(String label) {
    if (label == 'Panggil Petugas') {
      widget.onGoToTracking();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text('Menu "$label" Coming soon...'),
      ),
    );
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
    final services = [
      ('Panggil\nPetugas', Icons.hail_rounded, const Color(0xFFE8F5E9), AppColors.primary),
      ('Bank\nSampah', Icons.storefront_rounded, const Color(0xFFE8F5E9), const Color(0xFF2E7D32)),
      ('Panduan', Icons.menu_book_rounded, const Color(0xFFF1F3F4), const Color(0xFF5F6368)),
      ('Lapor\nPengaduan', Icons.report_problem_outlined, const Color(0xFFFDECEA), AppColors.error),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () async {
            _loadTips();
            await _tipsFuture;
          },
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
                  IconButton(
                    tooltip: 'Muat Ulang Tips API',
                    onPressed: _loadTips,
                    icon: const Icon(Icons.notifications_none_rounded, size: 24),
                  ),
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
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'SALDO POIN SAAT INI',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Colors.white60,
                        letterSpacing: 0.7,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        const Text(
                          '2.450',
                          style: TextStyle(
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
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF66BB6A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Divider(color: Colors.white12, height: 1),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.accent,
                              foregroundColor: AppColors.textDark,
                              minimumSize: const Size(48, 46),
                            ),
                            onPressed: widget.onGoToRewards,
                            icon: const Icon(Icons.card_giftcard_rounded, size: 18),
                            label: const Text(
                              'Tukar Hadiah',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white.withValues(alpha: 0.08),
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white24),
                              minimumSize: const Size(48, 46),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () => _onServiceTap('Riwayat Poin'),
                            icon: const Icon(Icons.history_rounded, size: 18),
                            label: const Text(
                              'Riwayat Poin',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text('Layanan Lingkungan', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: services
                    .map(
                      (item) => Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _onServiceTap(item.$1.replaceAll('\n', ' ')),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: item.$3,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(item.$2, color: item.$4, size: 26),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.$1,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textDark,
                                    height: 1.25,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Tips Hari Ini', style: Theme.of(context).textTheme.titleLarge),
                  GestureDetector(
                    onTap: _toggleShowAll,
                    child: Text(
                      _showAllTips ? 'Ringkas' : 'Lihat Semua',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              FutureBuilder<List<TipArticle>>(
                future: _tipsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Column(
                          children: [
                            CircularProgressIndicator(color: AppColors.primary),
                            SizedBox(height: 12),
                            Text('Coming Soon...'),
                          ],
                        ),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.wifi_off_rounded,
                              color: AppColors.error,
                              size: 36,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Gagal memuat data dari API',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.error,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${snapshot.error}',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: _loadTips,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Coba Lagi'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final tips = snapshot.data ?? [];
                  if (tips.isEmpty) {
                    return const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Coming Soon...'),
                      ),
                    );
                  }

                  return Column(
                    children: tips
                        .map(
                          (tip) => TipCard(
                            tip: tip,
                            onTap: () => _showTipDetail(tip),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}