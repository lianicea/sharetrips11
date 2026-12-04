import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class StudentMyRidesScreen extends StatefulWidget {
  final VoidCallback onBookRide; // Callback para lumipat sa Find Ride tab

  const StudentMyRidesScreen({super.key, required this.onBookRide});

  @override
  State<StudentMyRidesScreen> createState() => _StudentMyRidesScreenState();
}

class _StudentMyRidesScreenState extends State<StudentMyRidesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ==========================================
        // HEADER
        // ==========================================
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 24),
          decoration: const BoxDecoration(
            color: AppColors.headerNavy,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'My Rides',
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                'Current rides, pending requests, and trip history',
                style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // ==========================================
        // TAB BAR
        // ==========================================
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F1F5), // Light grey bg
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2)),
                ],
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: const EdgeInsets.all(4),
              labelColor: AppColors.primaryPurple,
              unselectedLabelColor: AppColors.textGrey,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: 'Current'),
                Tab(text: 'Pending'),
                Tab(text: 'Past'),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // ==========================================
        // TAB CONTENT
        // ==========================================
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildCurrentTab(),
              _buildPendingTab(),
              _buildPastTab(),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // TAB 1: CURRENT (Empty State)
  // ==========================================
  Widget _buildCurrentTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          _buildEmptyState(
            icon: Icons.route_outlined,
            title: 'No current trips',
            subtitle: 'Accepted trips will appear here.',
          ),
          const SizedBox(height: 20),
          _buildBookRideButton(),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 2: PENDING (Empty State)
  // ==========================================
  Widget _buildPendingTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          _buildEmptyState(
            icon: Icons.route_outlined,
            title: 'No pending requests',
            subtitle: 'Bookings waiting for a driver will appear here.',
          ),
          const SizedBox(height: 20),
          _buildBookRideButton(),
        ],
      ),
    );
  }

  // ==========================================
  // TAB 3: PAST (May Sample Data)
  // ==========================================
  Widget _buildPastTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Sample Past Ride Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tranca Waiting Shed → CMDI Main Campus',
                  style: TextStyle(color: AppColors.textDark, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Shuttle · 3 passengers',
                  style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F8F0), // Light green
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Completed · sample',
                    style: TextStyle(color: Color(0xFF1B8A5A), fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildBookRideButton(),
        ],
      ),
    );
  }

  // ==========================================
  // HELPERS
  // ==========================================
  Widget _buildEmptyState({required IconData icon, required String title, required String subtitle}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F1FF), // Light purple
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: AppColors.primaryPurple, size: 32),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(color: AppColors.textDark, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildBookRideButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: widget.onBookRide, // Tatawagin yung callback para lumipat ng tab
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryPurple,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text('Book a ride', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}