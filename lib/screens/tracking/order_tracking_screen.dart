import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/booking_model.dart';

class OrderTrackingScreen extends StatefulWidget {
  final BookingModel booking;

  const OrderTrackingScreen({super.key, required this.booking});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  // simulasi status tracking
  int _currentStep = 1; // 0=Diterima, 1=Menuju Lokasi, 2=Membersihkan, 3=Selesai

  final List<_TrackingStep> _steps = [
    _TrackingStep(
      title: 'Pesanan Diterima',
      subtitle: 'Mitra Aloklean Order #001 ...',
      time: '09:12',
      icon: Icons.check_circle_outline,
    ),
    _TrackingStep(
      title: 'Cleaner Menuju Lokasi',
      subtitle: 'Estimasi tiba dalam 30 mnt.',
      time: '09:18',
      icon: Icons.directions_bike_outlined,
    ),
    _TrackingStep(
      title: 'Sedang Membersihkan',
      subtitle: '',
      time: '',
      icon: Icons.cleaning_services_outlined,
    ),
    _TrackingStep(
      title: 'Selesai',
      subtitle: '',
      time: '',
      icon: Icons.celebration_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // ── Peta placeholder ──
          _buildMapSection(),

          // ── Konten tracking ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info cleaner
                  _buildCleanerRow(),
                  const SizedBox(height: 20),
                  // Timeline tracking
                  _buildTimeline(),
                  const SizedBox(height: 24),
                  // Tombol batalkan
                  if (_currentStep < 2)
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => _showCancelDialog(),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red, width: 1.5),
                          foregroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: const Text('Batalkan Pesanan',
                            style: TextStyle(
                                fontFamily: 'Plus Jakarta Sans',
                                fontWeight: FontWeight.w700)),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapSection() {
    return Stack(
      children: [
        // Peta custom
        Container(
          height: 280,
          color: const Color(0xFFD4E9E2),
          child: CustomPaint(
            painter: _SimpleMapPainter(),
            size: const Size(double.infinity, 280),
          ),
        ),

        // Overlay gradient bawah
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 60,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.background,
                ],
              ),
            ),
          ),
        ),

        // Appbar transparan
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8)
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          color: AppColors.textDark, size: 20),
                    ),
                  ),
                  Text(
                    'Pelacakan Pesanan',
                    style: AppTextStyles.heading(
                        fontSize: 16, color: AppColors.textDark),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8)
                      ],
                    ),
                    child: ClipOval(
                      child: Image.network('https://i.pravatar.cc/80?img=3',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Icon(Icons.person,
                              color: AppColors.primary)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Pin lokasi di peta
        Positioned(
          left: 180,
          top: 120,
          child: _MapPin(label: 'CLEANER', color: AppColors.primary),
        ),
        Positioned(
          right: 60,
          bottom: 80,
          child: _MapPin(label: 'LOKASI ANDA', color: AppColors.accent),
        ),
      ],
    );
  }

  Widget _buildCleanerRow() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              widget.booking.cleanerImage,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 50,
                height: 50,
                color: AppColors.border,
                child: const Icon(Icons.person, color: AppColors.textGray),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.booking.cleanerName,
                    style: AppTextStyles.heading(fontSize: 14)),
                const SizedBox(height: 2),
                Text('Mitra Aloklean Order #001',
                    style: AppTextStyles.body(fontSize: 11)),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        color: AppColors.primary, size: 12),
                    Text(' ${widget.booking.cleanerRating}',
                        style: AppTextStyles.body(
                            fontSize: 11, color: AppColors.primary)),
                  ],
                ),
              ],
            ),
          ),
          // Tombol chat
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.chat_bubble_outline,
                color: AppColors.primary, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline() {
    return Column(
      children: List.generate(_steps.length, (i) {
        final isDone = i < _currentStep;
        final isActive = i == _currentStep;
        final isLast = i == _steps.length - 1;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kolom kiri: icon + garis
            Column(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isDone || isActive
                        ? AppColors.primary
                        : AppColors.border,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _steps[i].icon,
                    color: isDone || isActive ? Colors.white : AppColors.textGray,
                    size: 18,
                  ),
                ),
                if (!isLast)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 2,
                    height: 48,
                    color: isDone ? AppColors.primary : AppColors.border,
                  ),
              ],
            ),
            const SizedBox(width: 14),
            // Konten
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _steps[i].title,
                          style: AppTextStyles.body(
                            fontSize: 13,
                            fontWeight: isDone || isActive
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: isDone || isActive
                                ? AppColors.textDark
                                : AppColors.textGray,
                          ),
                        ),
                        if (_steps[i].time.isNotEmpty)
                          Text(_steps[i].time,
                              style: AppTextStyles.body(
                                  fontSize: 11, color: AppColors.textGray)),
                      ],
                    ),
                    if (_steps[i].subtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(_steps[i].subtitle,
                          style:
                              AppTextStyles.body(fontSize: 11)),
                    ],
                    // Simulasi progress cleaner
                    if (isActive && i == 1) ...[
                      const SizedBox(height: 8),
                      Text('Sedang Membersihkan',
                          style: AppTextStyles.body(
                              fontSize: 11, color: AppColors.primary)),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  void _showCancelDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Batalkan Pesanan?',
            style: AppTextStyles.heading(fontSize: 16)),
        content: Text('Apakah Anda yakin ingin membatalkan pesanan ini?',
            style: AppTextStyles.body(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tidak',
                style: AppTextStyles.body(
                    color: AppColors.textGray, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999)),
            ),
            child: const Text('Ya, Batalkan',
                style: TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

// ── Helpers ──

class _TrackingStep {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  _TrackingStep(
      {required this.title,
      required this.subtitle,
      required this.time,
      required this.icon});
}

class _MapPin extends StatelessWidget {
  final String label;
  final Color color;
  const _MapPin({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w700)),
        ),
        Container(width: 2, height: 8, color: color),
        Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      ],
    );
  }
}

class _SimpleMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..strokeWidth = 14
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
        Offset(0, size.height * 0.5), Offset(size.width, size.height * 0.5), road);
    canvas.drawLine(
        Offset(size.width * 0.4, 0), Offset(size.width * 0.4, size.height), road);

    final block = Paint()..color = const Color(0xFFB8D8D0);
    final rects = [
      Rect.fromLTWH(20, size.height * 0.2, 100, 70),
      Rect.fromLTWH(size.width * 0.5, size.height * 0.2, 80, 60),
      Rect.fromLTWH(20, size.height * 0.6, 90, 55),
      Rect.fromLTWH(size.width * 0.5, size.height * 0.6, 110, 65),
    ];
    for (final r in rects) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(r, const Radius.circular(8)), block);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}