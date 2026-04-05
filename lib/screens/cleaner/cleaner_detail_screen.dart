import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/cleaner_model.dart';
import '../booking/booking_screen.dart';

class CleanerDetailScreen extends StatelessWidget {
  final CleanerModel cleaner;
  const CleanerDetailScreen({super.key, required this.cleaner});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.white,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
                ),
                child: const Icon(Icons.arrow_back_rounded, color: AppColors.textDark),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                width: 36, height: 36,
                decoration: BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
                ),
                child: ClipOval(
                  child: Image.network('https://i.pravatar.cc/80?img=3',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(Icons.person, color: AppColors.primary)),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(cleaner.imageUrl, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFF1A2E2B),
                          child: const Icon(Icons.person, size: 80, color: AppColors.textGray))),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.4)],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 80, left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                      child: const Text('VERIFIED PROFESSIONAL',
                          style: TextStyle(color: Colors.white, fontSize: 9,
                              fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                    ),
                  ),
                  Positioned(
                    bottom: 20, left: 16, right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(cleaner.name,
                            style: const TextStyle(fontFamily: 'Plus Jakarta Sans',
                                fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                        Text('Spesialis Kebersihan Samarinda',
                            style: TextStyle(fontFamily: 'Plus Jakarta Sans',
                                fontSize: 13, color: Colors.white.withOpacity(0.8))),
                      ],
                    ),
                  ),
                  if (cleaner.isBestSeller)
                    Positioned(
                      top: 80, right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(9999)),
                        child: const Text('TERLARIS',
                            style: TextStyle(color: Colors.white, fontSize: 10,
                                fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w700)),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    _StatBadge(icon: Icons.star_rounded, value: cleaner.rating.toString(), label: 'Rating Pelanggan'),
                    const SizedBox(width: 24),
                    const _StatBadge(icon: Icons.work_outline_rounded, value: '150+', label: 'Selesai'),
                  ]),
                  const SizedBox(height: 24),
                  Text('Layanan Unggulan', style: AppTextStyles.heading(fontSize: 15)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: ['Cuci Kasur', 'Bersih Rumah', 'Setrika', 'Pel Lantai', 'Bersih Kamar']
                        .map((s) => _ServiceChip(label: s)).toList(),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Ulasan Pelanggan', style: AppTextStyles.heading(fontSize: 15)),
                      Text('Lihat Semua',
                          style: AppTextStyles.body(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ReviewCard(
                    name: 'Rina Wijaya', rating: 5,
                    text: '"Mbak sangat teliti membersihkan tiap sudut kamar. Rumah jadi harum dan rapi sekali. Sangat direkomendasikan!"',
                    imageUrl: 'https://i.pravatar.cc/60?img=9',
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: AppColors.border))),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Harga per jam', style: AppTextStyles.body(fontSize: 11)),
                RichText(
                  text: TextSpan(children: [
                    TextSpan(text: 'Rp ${(cleaner.pricePerHour / 1000).round()}k',
                        style: AppTextStyles.heading(fontSize: 20, color: AppColors.primary)),
                    TextSpan(text: ' /jam', style: AppTextStyles.body(fontSize: 12)),
                  ]),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => BookingScreen(preselectedCleaner: cleaner))),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
                  elevation: 0,
                ),
                child: const Text('Pesan Sekarang',
                    style: TextStyle(fontSize: 14, fontFamily: 'Plus Jakarta Sans', fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatBadge({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, color: AppColors.primary, size: 20),
      const SizedBox(width: 6),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: AppTextStyles.heading(fontSize: 16, color: AppColors.primary)),
        Text(label, style: AppTextStyles.body(fontSize: 11)),
      ]),
    ]);
  }
}

class _ServiceChip extends StatelessWidget {
  final String label;
  const _ServiceChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Text(label,
          style: const TextStyle(fontSize: 12, fontFamily: 'Plus Jakarta Sans',
              fontWeight: FontWeight.w600, color: AppColors.primary)),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final int rating;
  final String text;
  final String imageUrl;
  const _ReviewCard({required this.name, required this.rating, required this.text, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          ClipOval(
            child: Image.network(imageUrl, width: 36, height: 36, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(width: 36, height: 36,
                    color: AppColors.border, child: const Icon(Icons.person, color: AppColors.textGray, size: 20))),
          ),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: AppTextStyles.heading(fontSize: 13)),
            Row(children: List.generate(rating, (_) =>
                const Icon(Icons.star_rounded, color: AppColors.accent, size: 13))),
          ]),
        ]),
        const SizedBox(height: 10),
        Text(text, style: AppTextStyles.body(fontSize: 13, color: AppColors.textGray)),
      ]),
    );
  }
}