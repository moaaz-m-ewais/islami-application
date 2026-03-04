import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  late Timer _timer;
  late DateTime _now;

  final List<Map<String, String>> _prayerTimes = [
    {'name': 'Fajr', 'time': '04:04'},
    {'name': 'Dhuhr', 'time': '01:01'},
    {'name': 'ASR', 'time': '04:38'},
    {'name': 'Maghrib', 'time': '07:57'},
    {'name': 'Isha', 'time': '09:15'},
  ];

  final String _nextPrayer = 'ASR';
  final String _countdown = '02:32';

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1200),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildDateRow(),
            _buildPrayerTimesRow(),
            _buildNextPrayer(),
            const SizedBox(height: 24),
            _buildAzkarSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(top: 50, bottom: 16),
      child: Center(
        child: Image.asset(
          'assets/images/islami_logo.png',
          height: 70,
          errorBuilder:
              (_, __, ___) => const Text(
                'Islami',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
        ),
      ),
    );
  }

  Widget _buildDateRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1F00),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('dd MMM, yyyy').format(_now),
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  DateFormat('EEEE').format(_now),
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFD4AF37).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFD4AF37).withOpacity(0.5),
              ),
            ),
            child: const Text(
              'Pray Time',
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text(
                  '09 Muh,',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '1446',
                  style: TextStyle(color: Color(0xFFD4AF37), fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerTimesRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children:
            _prayerTimes.map((prayer) {
              final isNext = prayer['name'] == _nextPrayer;
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.only(right: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color:
                        isNext
                            ? const Color(0xFFD4AF37)
                            : const Color(0xFF2A1F00),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(
                        0xFFD4AF37,
                      ).withOpacity(isNext ? 1 : 0.3),
                    ),
                    boxShadow:
                        isNext
                            ? [
                              BoxShadow(
                                color: const Color(0xFFD4AF37).withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ]
                            : [],
                  ),
                  child: Column(
                    children: [
                      Text(
                        prayer['name']!,
                        style: TextStyle(
                          color:
                              isNext ? Colors.black : const Color(0xFFD4AF37),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        prayer['time']!,
                        style: TextStyle(
                          color: isNext ? Colors.black : Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'PM',
                        style: TextStyle(
                          color: isNext ? Colors.black54 : Colors.white54,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }

  Widget _buildNextPrayer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1F00),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.access_time, color: Color(0xFFD4AF37), size: 18),
              const SizedBox(width: 8),
              Text(
                'Next Pray - $_countdown',
                style: const TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Icon(Icons.volume_up, color: Color(0xFFD4AF37), size: 20),
        ],
      ),
    );
  }

  Widget _buildAzkarSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Azkar',
            style: TextStyle(
              color: Color(0xFFD4AF37),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildAzkarCard('Evening Azkar', isEvening: true),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildAzkarCard('Morning Azkar', isEvening: false),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAzkarCard(String title, {required bool isEvening}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: const Color(0xFF2A1F00),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.4)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  isEvening
                      ? 'assets/images/evening_azkar.png'
                      : 'assets/images/morning_azkar.png',
                  fit: BoxFit.cover,
                  errorBuilder:
                      (_, __, ___) => Center(
                        child: Icon(
                          isEvening
                              ? Icons.nightlight_round
                              : Icons.wb_sunny_rounded,
                          color: const Color(0xFFD4AF37),
                          size: 60,
                        ),
                      ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.85),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFFD4AF37),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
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
}
