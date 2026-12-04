import 'dart:async';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../widgets/live_map_view.dart'; // IMPORT PARA SA TOTOONG MAPA

class StudentFindRideScreen extends StatefulWidget {
  const StudentFindRideScreen({super.key});

  @override
  State<StudentFindRideScreen> createState() => _StudentFindRideScreenState();
}

class _StudentFindRideScreenState extends State<StudentFindRideScreen> {
  final TextEditingController _pickupController = TextEditingController(text: 'asd');
  final TextEditingController _destinationController = TextEditingController(text: 'CMDI Main Campus');
  
  String? _selectedVehicle = 'Shuttle';
  String? _selectedPassengers = '1 · just me';

  final List<String> _vehicles = ['Shuttle', 'Car', 'Motorcycle'];
  final List<String> _passengers = ['1 · just me', '2 · with a friend', '3 · small group'];

  bool _isBooking = false;
  int _secondsRemaining = 20;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _pickupController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  void _startBooking() {
    setState(() {
      _isBooking = true;
      _secondsRemaining = 20;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _timer?.cancel();
      }
    });
  }

  void _cancelBooking() {
    _timer?.cancel();
    setState(() {
      _isBooking = false;
      _secondsRemaining = 20;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // ==========================================
          // HEADER
          // ==========================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
            decoration: const BoxDecoration(color: AppColors.headerNavy),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Book a Ride',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Set your route. We\'ll find your driver.',
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ==========================================
          // TOTOONG MAPA
          // ==========================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Presentation demo · dispatch, routes and fares are simulated.',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 12),
                ),
                const SizedBox(height: 12),
                const LiveMapView(height: 200),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ==========================================
          // FORM OR BOOKING STATUS
          // ==========================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _isBooking ? _buildBookingStatusCard() : _buildFormCard(),
          ),

          const SizedBox(height: 24),

          // ==========================================
          // RATING SECTION
          // ==========================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildInfoCard(
              title: 'Your rating · —',
              content: 'Rating history',
              isExpansion: true,
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // ==========================================
  // FORM CARD
  // ==========================================
  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel('Pickup address'),
          TextField(controller: _pickupController, decoration: _inputDecoration()),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity, height: 48,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.my_location, size: 18),
              label: const Text('Use current location'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryPurple,
                side: BorderSide(color: AppColors.primaryPurple.withOpacity(0.5)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildLabel('Destination'),
          TextField(controller: _destinationController, decoration: _inputDecoration()),
          const SizedBox(height: 20),
          _buildLabel('Vehicle'),
          DropdownButtonFormField<String>(
            value: _selectedVehicle, decoration: _inputDecoration(),
            icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textGrey),
            items: _vehicles.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (val) => setState(() => _selectedVehicle = val),
          ),
          const SizedBox(height: 20),
          _buildLabel('Passengers · 8 demo seats available'),
          DropdownButtonFormField<String>(
            value: _selectedPassengers, decoration: _inputDecoration(),
            icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textGrey),
            items: _passengers.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
            onChanged: (val) => setState(() => _selectedPassengers = val),
          ),
          const SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.inputBorder),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                childrenPadding: const EdgeInsets.all(16),
                title: const Text('Fare breakdown · ₱32.00', style: TextStyle(color: AppColors.textDark, fontSize: 14, fontWeight: FontWeight.bold)),
                children: [
                  _buildFareRow('Base fare', '₱20.00'),
                  _buildFareRow('Distance (3.2 km)', '₱8.00'),
                  _buildFareRow('Platform fee', '₱4.00'),
                  const Divider(),
                  _buildFareRow('Total', '₱32.00', isTotal: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity, height: 56,
            child: ElevatedButton(
              onPressed: _startBooking,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Confirm route & find driver', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // BOOKING STATUS CARD
  // ==========================================
  Widget _buildBookingStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Booking status', style: TextStyle(color: AppColors.textDark, fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Driver request pending', style: TextStyle(color: AppColors.textDark, fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFFF0F1FF), borderRadius: BorderRadius.circular(8)),
                child: Text('${_secondsRemaining}s remaining', style: const TextStyle(color: AppColors.primaryPurple, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildBookingDetailRow('asd → CMDI Main Campus'),
          const SizedBox(height: 4),
          _buildBookingDetailRow('Shuttle · 1 reserved seat · 7 remaining'),
          const SizedBox(height: 4),
          _buildBookingDetailRow('Estimated total ₱32.00'),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity, height: 48,
            child: OutlinedButton(
              onPressed: _cancelBooking,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryPurple,
                side: BorderSide(color: AppColors.primaryPurple.withOpacity(0.5)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Cancel booking', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingDetailRow(String text) {
    return Text(text, style: const TextStyle(color: AppColors.textGrey, fontSize: 13, height: 1.5));
  }

  // ==========================================
  // HELPERS
  // ==========================================
  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFFAFAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.inputBorder)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primaryPurple)),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(color: AppColors.textGrey, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildFareRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isTotal ? AppColors.textDark : AppColors.textGrey, fontSize: 13, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(color: isTotal ? AppColors.primaryPurple : AppColors.textDark, fontSize: 13, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required String content, bool isExpansion = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: AppColors.textDark, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              if (isExpansion) const Icon(Icons.arrow_right, size: 20, color: AppColors.textDark),
              Text(content, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}