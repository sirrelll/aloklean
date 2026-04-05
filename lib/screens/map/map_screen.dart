import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/cleaner_model.dart';
import '../cleaner/cleaner_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  CleanerModel? _selectedCleaner;
  int _selectedIndex = 1; // 'Jelajah' aktif

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Latar belakang peta (placeholder abu) ──
          _buildMapBackground(),

          // ── Pin lokasi pembersih di peta ──
          ..._buildMapPins(),

          // ── Tombol kontrol kanan (zoom, lokasi) ──
          _buildMapControls(),

          // ── AppBar transparan ──
          _buildTopBar(),

          // ── Search bar ──
          _buildSearchBar(),

          // ── Kartu pembersih di bagian bawah ──
          _buildBottomCleanerCards(),

          // ── Bottom navigation ──
          _buildBottomNav(),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // LATAR BELAKANG PETA
  // ─────────────────────────────────────────────
  Widget _buildMapBackground() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFFD4E9E2),
      child: CustomPaint(painter: _MapPainter()),
    );
  }

  // ─────────────────────────────────────────────
  // PIN PETA
  // ─────────────────────────────────────────────
  List<Widget> _buildMapPins() {
    final pins = [
      _PinData(left: 214.5, top: 309.39, rating: '4.9', cleaner: dummyCleaners[0]),
      _PinData(left: 97.5, top: 442, rating: '4.8', cleaner: dummyCleaners[2]),
    ];

    return pins.map((pin) {
      final isSelected = _selectedCleaner?.id == pin.cleaner.id;
      return Positioned(
        left: pin.left,
        top: pin.top,
        child: GestureDetector(
          onTap: () => setState(() => _selectedCleaner = pin.cleaner),
          child: _MapPin(rating: pin.rating, isSelected: isSelected),
        ),
      );
    }).toList();
  }

  // ─────────────────────────────────────────────
  // KONTROL PETA (kanan)
  // ─────────────────────────────────────────────
  Widget _buildMapControls() {
    return Positioned(
      right: 16,
      top: 354,
      child: Column(
        spacing: 8,
        children: [
          _MapControlButton(icon: Icons.add),
          _MapControlButton(icon: Icons.remove),
          _MapControlButton(
            icon: Icons.my_location,
            backgroundColor: AppColors.primary,
            iconColor: Colors.white,
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  // TOP BAR
  // ─────────────────────────────────────────────
  Widget _buildTopBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          border: Border(
            bottom: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo + nama aplikasi
              Row(
                spacing: 8,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.cleaning_services,
                        color: Colors.white, size: 20),
                  ),
                  Text(
                    'Aloklean',
                    style: AppTextStyles.heading(
                      fontSize: 18,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              // Avatar pengguna
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primaryLight, width: 2),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://i.pravatar.cc/80?img=3',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.person,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // SEARCH BAR
  // ─────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Positioned(
      top: 72,
      left: 16,
      right: 16,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 6,
              offset: Offset(0, 4),
              spreadRadius: -4,
            ),
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 15,
              offset: Offset(0, 10),
              spreadRadius: -3,
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: AppColors.textGray, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Cari pembersih...',
                style: AppTextStyles.body(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textLight,
                ),
              ),
            ),
            Container(
              width: 1,
              height: 24,
              color: AppColors.border,
            ),
            const SizedBox(width: 12),
            const Icon(Icons.tune, color: AppColors.textGray, size: 20),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // KARTU PEMBERSIH BAWAH
  // ─────────────────────────────────────────────
  Widget _buildBottomCleanerCards() {
    return Positioned(
      bottom: 80,
      left: 0,
      right: 0,
      child: SizedBox(
        height: 170,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 16, right: 8),
          itemCount: dummyCleaners.length,
          itemBuilder: (context, index) {
            return _CleanerCard(
              cleaner: dummyCleaners[index],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CleanerDetailScreen(cleaner: dummyCleaners[index]),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // BOTTOM NAVIGATION
  // ─────────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      _NavItem(icon: Icons.home_outlined, label: 'Beranda'),
      _NavItem(icon: Icons.explore_outlined, label: 'Jelajah'),
      _NavItem(icon: Icons.history, label: 'Riwayat'),
      _NavItem(icon: Icons.person_outline, label: 'Profil'),
    ];

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final isActive = i == _selectedIndex;
            return GestureDetector(
              onTap: () => setState(() => _selectedIndex = i),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  Icon(
                    items[i].icon,
                    color: isActive ? AppColors.primary : AppColors.textGray,
                    size: 22,
                  ),
                  Text(
                    items[i].label,
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: isActive ? AppColors.primary : AppColors.textGray,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// WIDGET: PIN PETA
// ─────────────────────────────────────────────
class _MapPin extends StatelessWidget {
  final String rating;
  final bool isSelected;

  const _MapPin({required this.rating, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.accent : AppColors.primary,
            borderRadius: BorderRadius.circular(9999),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              const Icon(Icons.star, color: Colors.white, size: 12),
              Text(
                rating,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 2,
          height: 8,
          color: isSelected ? AppColors.accent : AppColors.primary,
        ),
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.accent : AppColors.primary,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// WIDGET: TOMBOL KONTROL PETA
// ─────────────────────────────────────────────
class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  const _MapControlButton({
    required this.icon,
    this.backgroundColor = Colors.white,
    this.iconColor = AppColors.textGray,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 6,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }
}

// ─────────────────────────────────────────────
// WIDGET: KARTU PEMBERSIH
// ─────────────────────────────────────────────
class _CleanerCard extends StatelessWidget {
  final CleanerModel cleaner;
  final VoidCallback onTap;

  const _CleanerCard({required this.cleaner, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        margin: const EdgeInsets.only(right: 12, bottom: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 10,
              offset: Offset(0, 8),
              spreadRadius: -6,
            ),
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 25,
              offset: Offset(0, 20),
              spreadRadius: -5,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            // Gambar + badge terlaris
            Stack(
              children: [
                Container(
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      cleaner.imageUrl,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.border,
                        child: const Icon(Icons.person,
                            color: AppColors.textGray, size: 32),
                      ),
                    ),
                  ),
                ),
                if (cleaner.isBestSeller)
                  Positioned(
                    left: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: const Text(
                        'TERLARIS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            // Info pembersih
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                // Nama + rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      cleaner.name,
                      style: AppTextStyles.heading(fontSize: 14),
                    ),
                    Row(
                      spacing: 2,
                      children: [
                        const Icon(Icons.star,
                            color: AppColors.primary, size: 14),
                        Text(
                          cleaner.rating.toString(),
                          style: AppTextStyles.heading(
                            fontSize: 12,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // Jarak
                Row(
                  spacing: 4,
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: AppColors.textGray, size: 14),
                    Text(
                      '${cleaner.distanceKm} km dari lokasimu',
                      style: AppTextStyles.body(fontSize: 11),
                    ),
                  ],
                ),
                // Harga + tombol pesan
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Rp ${(cleaner.pricePerHour / 1000).round()}k',
                            style: AppTextStyles.heading(
                              fontSize: 16,
                              color: AppColors.primary,
                            ),
                          ),
                          TextSpan(
                            text: ' /jam',
                            style: AppTextStyles.body(fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: const Text(
                        'Pesan',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DATA HELPER
// ─────────────────────────────────────────────
class _PinData {
  final double left;
  final double top;
  final String rating;
  final CleanerModel cleaner;
  _PinData(
      {required this.left,
      required this.top,
      required this.rating,
      required this.cleaner});
}

class _NavItem {
  final IconData icon;
  final String label;
  _NavItem({required this.icon, required this.label});
}

// ─────────────────────────────────────────────
// PAINTER: LATAR PETA SEDERHANA
// ─────────────────────────────────────────────
class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..strokeWidth = 16
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final roadThin = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // jalan horizontal
    canvas.drawLine(
        Offset(0, size.height * 0.4),
        Offset(size.width, size.height * 0.4),
        roadPaint);
    canvas.drawLine(
        Offset(0, size.height * 0.65),
        Offset(size.width, size.height * 0.65),
        roadThin);

    // jalan vertikal
    canvas.drawLine(
        Offset(size.width * 0.3, 0),
        Offset(size.width * 0.3, size.height),
        roadPaint);
    canvas.drawLine(
        Offset(size.width * 0.7, 0),
        Offset(size.width * 0.7, size.height),
        roadThin);

    // blok bangunan
    final buildingPaint = Paint()
      ..color = const Color(0xFFB8D8D0)
      ..style = PaintingStyle.fill;

    final blocks = [
      Rect.fromLTWH(20, size.height * 0.45, 80, 60),
      Rect.fromLTWH(120, size.height * 0.45, 60, 55),
      Rect.fromLTWH(size.width * 0.35, size.height * 0.45, 90, 65),
      Rect.fromLTWH(size.width * 0.75, size.height * 0.45, 70, 50),
      Rect.fromLTWH(20, size.height * 0.25, 70, 50),
      Rect.fromLTWH(size.width * 0.35, size.height * 0.2, 80, 60),
      Rect.fromLTWH(size.width * 0.75, size.height * 0.2, 60, 55),
    ];

    for (final r in blocks) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(6)),
        buildingPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_) => false;
}