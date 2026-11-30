import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrackingScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;

  const TrackingScreen({
    super.key,
    this.onBackToHome,
  });

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  bool _arrivedConfirmed = false;

  void _notify(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF2EA),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: widget.onBackToHome,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lacak Truk Pengangkut',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                        ),
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined, size: 13, color: AppColors.primary),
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
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/map_preview.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFE3EFE5), Color(0xFFD7E8DA)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.only(top: 130, left: 24, right: 24),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _TrackMapTag(label: 'Jl. Babakan', icon: Icons.route_rounded),
                              _TrackMapTag(label: 'Armada 1.8 km', icon: Icons.local_shipping_rounded),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 14,
                    right: 14,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 46,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: AppColors.secondary,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.schedule_rounded, color: AppColors.primary),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Text(
                                          'ESTIMASI TIBA',
                                          style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.navInactive,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppColors.secondary,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Text(
                                            'Tepat Waktu',
                                            style: TextStyle(
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    RichText(
                                      text: const TextSpan(
                                        style: TextStyle(color: AppColors.textDark, fontSize: 12.5),
                                        children: [
                                          TextSpan(
                                            text: '12 Menit ',
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w800,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                          TextSpan(text: 'lagi (09.45 WIB)'),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.secondary,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.map_outlined, size: 13, color: AppColors.primary),
                                        SizedBox(width: 3),
                                        Text(
                                          '1.8 km',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  const Text(
                                    'Sisa 1 titik jemput',
                                    style: TextStyle(fontSize: 10.5, color: AppColors.navInactive),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Divider(height: 1, color: Color(0xFFEEEEEE)),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.inventory_2_outlined, size: 15, color: AppColors.navInactive),
                              const SizedBox(width: 6),
                              const Text(
                                'Jenis Penjemputan Hari Ini:',
                                style: TextStyle(fontSize: 11.5, color: AppColors.navInactive),
                              ),
                              const Spacer(),
                              const _TrackMiniTag(
                                text: 'Anorganik',
                                bg: AppColors.secondary,
                                fg: AppColors.primary,
                              ),
                              const SizedBox(width: 6),
                              const _TrackMiniTag(
                                text: 'Daur Ulang',
                                bg: Color(0xFFFFF8E1),
                                fg: Color(0xFFB26A00),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      constraints: const BoxConstraints(maxHeight: 430),
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 16,
                            offset: const Offset(0, -4),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                width: 38,
                                height: 4,
                                margin: const EdgeInsets.only(bottom: 12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD0D5DD),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Icon(Icons.local_shipping_rounded, color: AppColors.primary),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Armada Truk Hijau 67',
                                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                                      ),
                                      SizedBox(height: 4),
                                      Row(
                                        children: [
                                          DecoratedBox(
                                            decoration: BoxDecoration(
                                              color: Color(0xFFF2F4F7),
                                              borderRadius: BorderRadius.all(Radius.circular(6)),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              child: Text(
                                                'F 1975 THE',
                                                style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700),
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 6),
                                          Text(
                                            '• Kapasitas 4.5 Ton',
                                            style: TextStyle(fontSize: 11.5, color: AppColors.navInactive),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFF8E1),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.star_rounded, size: 14, color: AppColors.accent),
                                          SizedBox(width: 3),
                                          Text(
                                            '4.9',
                                            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    const Text(
                                      '380+ Ulasan',
                                      style: TextStyle(fontSize: 10.5, color: AppColors.navInactive),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFAFAFA),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: const Color(0xFFEEEEEE)),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundColor: AppColors.secondary,
                                    child: const Icon(Icons.person_outline_rounded, color: AppColors.primary),
                                  ),
                                  const SizedBox(width: 10),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Aery Vollerei',
                                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                                        ),
                                        Text(
                                          'Koordinator Lapangan Sektor Timur',
                                          style: TextStyle(fontSize: 11.5, color: AppColors.navInactive),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.secondary,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'Bertugas',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'STATUS RUTE PERJALANAN',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.navInactive,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _notify('Status rute armada diperbarui.'),
                                  child: const Text(
                                    'Perbarui',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            const _RouteStepItem(
                              title: 'Depo Sukasari',
                              subtitle: 'Berangkat menuju titik pengumpulan',
                              badge: '08.30 WIB',
                              done: true,
                            ),
                            const _RouteStepItem(
                              title: 'TPS Blok C',
                              subtitle: 'Pengangkutan 12 kontainer pilah anorganik',
                              badge: '09.05 WIB',
                              done: true,
                            ),
                            Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withValues(alpha: 0.65),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFA5D6A7)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.radio_button_checked, color: AppColors.primary, size: 18),
                                  const SizedBox(width: 8),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Jalan Kenanga (Lokasi Anda)',
                                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                                        ),
                                        Text(
                                          'Armada sedang melaju ke alamat Anda (± 1.8 km)',
                                          style: TextStyle(fontSize: 11, color: AppColors.navInactive),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      _arrivedConfirmed ? 'Tiba' : 'Sedang Menuju',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const _RouteStepItem(
                              title: 'TPST Bantar Gebang / Pusat Kompos',
                              subtitle: 'Bongkar muatan akhir & penimbangan daur ulang',
                              badge: 'Menunggu',
                              done: false,
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  setState(() => _arrivedConfirmed = true);
                                  _notify('Kedatangan petugas dikonfirmasi.');
                                },
                                icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                                label: const Text(
                                  'Konfirmasi Kedatangan Petugas',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.primary,
                                      side: const BorderSide(color: AppColors.primary),
                                      minimumSize: const Size(48, 42),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                    onPressed: () => _notify('Menghubungi petugas'),
                                    icon: const Icon(Icons.call_outlined, size: 17),
                                    label: const Text('Telepon Petugas', style: TextStyle(fontSize: 12.5)),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: AppColors.secondary.withValues(alpha: 0.45),
                                      foregroundColor: AppColors.primary,
                                      side: const BorderSide(color: Color(0xFFA5D6A7)),
                                      minimumSize: const Size(48, 42),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                    onPressed: () => _notify('Membuka WhatsApp'),
                                    icon: const Icon(Icons.chat_bubble_outline_rounded, size: 17),
                                    label: const Text('Kirim Chat WA', style: TextStyle(fontSize: 12.5)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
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

class _TrackMiniTag extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;

  const _TrackMiniTag({required this.text, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}

class _TrackMapTag extends StatelessWidget {
  final String label;
  final IconData icon;

  const _TrackMapTag({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _RouteStepItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badge;
  final bool done;

  const _RouteStepItem({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            done ? Icons.check_circle_outline_rounded : Icons.radio_button_unchecked,
            size: 18,
            color: done ? AppColors.primary : const Color(0xFFB0B7C3),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12.5,
                    color: done ? AppColors.textDark : AppColors.navInactive,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: AppColors.navInactive),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: done ? AppColors.secondary : const Color(0xFFF2F4F7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badge,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: done ? AppColors.primary : AppColors.navInactive,
              ),
            ),
          ),
        ],
      ),
    );
  }
}