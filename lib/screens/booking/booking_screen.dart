import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/cleaner_model.dart';
import '../../models/booking_model.dart';
import '../tracking/order_tracking_screen.dart';

class BookingScreen extends StatefulWidget {
  final CleanerModel? preselectedCleaner;

  const BookingScreen({super.key, this.preselectedCleaner});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  ServiceType _serviceType = ServiceType.general;
  int _selectedDateIndex = 1; // 13 default
  String _selectedTime = '10:00';
  int _selectedDuration = 3;
  CleanerModel? _selectedCleaner;

  final List<_DateOption> _dates = [
    _DateOption(day: 'SEN', date: '12'),
    _DateOption(day: 'SEL', date: '13'),
    _DateOption(day: 'RAB', date: '14'),
    _DateOption(day: 'KAM', date: '15'),
    _DateOption(day: 'JUM', date: '16'),
  ];

  final List<String> _times = ['08:00', '10:00', '13:00'];
  final List<int> _durations = [2, 3, 4];

  @override
  void initState() {
    super.initState();
    _selectedCleaner = widget.preselectedCleaner ?? dummyCleaners[0];
  }

  int get _totalPrice {
    final basePrice = _selectedCleaner?.pricePerHour ?? 75000;
    final multiplier = _serviceType == ServiceType.deepClean ? 1.5 : 1.0;
    return (basePrice * _selectedDuration * multiplier).round();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLocationSection(),
            const SizedBox(height: 20),
            _buildServiceTypeSection(),
            const SizedBox(height: 20),
            _buildDateSection(),
            const SizedBox(height: 20),
            _buildTimeSection(),
            const SizedBox(height: 20),
            _buildDurationSection(),
            const SizedBox(height: 20),
            _buildCleanerSection(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
              color: AppColors.background, shape: BoxShape.circle),
          child: const Icon(Icons.arrow_back_rounded,
              color: AppColors.textDark, size: 20),
        ),
      ),
      title: Row(
        children: [
          Text('Aloklean',
              style: AppTextStyles.heading(
                  fontSize: 16, color: AppColors.primary)),
        ],
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryLight, width: 2),
          ),
          child: ClipOval(
            child: Image.network('https://i.pravatar.cc/80?img=3',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.person, color: AppColors.primary)),
          ),
        ),
      ],
      centerTitle: false,
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: AppTextStyles.heading(fontSize: 15)),
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Lokasi Pembersihan'),
        Row(
          children: [
            Expanded(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on,
                        color: AppColors.primary, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('Jl. Gajah Mada No. 12, Samarinda',
                          style: AppTextStyles.body(fontSize: 13),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('Ubah Alamat',
                    style: AppTextStyles.body(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Pilih Jenis Layanan'),
        Row(
          children: [
            Expanded(
              child: _ServiceTypeCard(
                icon: Icons.home_work_outlined,
                label: 'General',
                sublabel: 'Cleaning',
                isSelected: _serviceType == ServiceType.general,
                onTap: () =>
                    setState(() => _serviceType = ServiceType.general),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ServiceTypeCard(
                icon: Icons.cleaning_services_rounded,
                label: 'Deep',
                sublabel: 'Clean',
                isSelected: _serviceType == ServiceType.deepClean,
                onTap: () =>
                    setState(() => _serviceType = ServiceType.deepClean),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Waktu Kunjungan'),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_dates.length, (i) {
            final isSelected = i == _selectedDateIndex;
            return GestureDetector(
              onTap: () => setState(() => _selectedDateIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 60,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    Text(_dates[i].day,
                        style: TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.white70
                                : AppColors.textGray)),
                    const SizedBox(height: 4),
                    Text(_dates[i].date,
                        style: TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color:
                                isSelected ? Colors.white : AppColors.textDark)),
                  ],
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 12),
        // Waktu
        Row(
          children: _times.map((t) {
            final isSelected = t == _selectedTime;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _selectedTime = t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.border),
                  ),
                  child: Text(t,
                      style: TextStyle(
                          fontFamily: 'Plus Jakarta Sans',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textDark)),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTimeSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _buildSectionTitle('Pilih Jam'),
      Row(
        children: _times.map((t) {
          final isSelected = t == _selectedTime;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () => setState(() => _selectedTime = t),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  t,
                  style: TextStyle(
                    color:
                        isSelected ? Colors.white : AppColors.textDark,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ],
  );
}

  Widget _buildDurationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Durasi Kerja'),
        Row(
          children: _durations.map((d) {
            final isSelected = d == _selectedDuration;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _selectedDuration = d),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.border),
                  ),
                  child: Text('$d jam',
                      style: TextStyle(
                          fontFamily: 'Plus Jakarta Sans',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : AppColors.textDark)),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCleanerSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle('Pilih Cleaner'),
            TextButton(
              onPressed: () {},
              child: Text('Lihat Semua',
                  style: AppTextStyles.body(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13)),
            ),
          ],
        ),
        Row(
          children: dummyCleaners.take(3).map((c) {
            final isSelected = _selectedCleaner?.id == c.id;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _selectedCleaner = c),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: isSelected ? 3 : 1,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.network(c.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                                Icons.person,
                                color: AppColors.textGray)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(c.name.split(' ').first,
                        style: AppTextStyles.body(
                            fontSize: 12,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.textDark,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500)),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            color: AppColors.primary, size: 11),
                        Text(' ${c.rating}',
                            style: AppTextStyles.body(
                                fontSize: 11, color: AppColors.primary)),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, -4)),
        ],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Total Pembayaran',
                  style: AppTextStyles.body(fontSize: 11)),
              Row(
                children: [
                  Text(
                    'Rp ${(_totalPrice / 1000).round()}.000',
                    style: AppTextStyles.heading(
                        fontSize: 20, color: AppColors.primary),
                  ),
                ],
              ),
              Text(
                '${_selectedDuration} jam ${_serviceType == ServiceType.deepClean ? "Deep Clean" : "General Clean"}',
                style: AppTextStyles.body(fontSize: 10),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                final booking = BookingModel(
                  id: 'BK_NEW',
                  cleanerId: _selectedCleaner?.id ?? '1',
                  cleanerName: _selectedCleaner?.name ?? '',
                  cleanerImage: _selectedCleaner?.imageUrl ?? '',
                  cleanerRating: _selectedCleaner?.rating ?? 4.9,
                  address: 'Jl. Gajah Mada No. 12, Samarinda',
                  visitDate: DateTime.now().add(const Duration(days: 1)),
                  visitTime: _selectedTime,
                  durationHours: _selectedDuration,
                  serviceType: _serviceType,
                  totalPrice: _totalPrice,
                  status: BookingStatus.confirmed,
                  createdAt: DateTime.now(),
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderTrackingScreen(booking: booking),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9999)),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Pesan Sekarang  →',
                      style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Widget helpers ──

class _ServiceTypeCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sublabel;
  final bool isSelected;
  final VoidCallback onTap;

  const _ServiceTypeCard({
    required this.icon,
    required this.label,
    required this.sublabel,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon,
                  color: isSelected ? Colors.white : AppColors.primary,
                  size: 22),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : AppColors.textDark)),
                Text(sublabel,
                    style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 11,
                        color: isSelected
                            ? Colors.white70
                            : AppColors.textGray)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DateOption {
  final String day;
  final String date;
  _DateOption({required this.day, required this.date});
}