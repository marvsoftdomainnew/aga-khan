import 'package:flutter/material.dart';

import '../../constants/app_keys.dart';
import '../../services/sharedpreferences_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Dummy Data (Replace with API values)
  String totalUsers = "1200";
  String billedAmount = "₹50,000";
  String collectedAmount = "₹40,000";
  String dueAmount = "₹10,000";

  double progressCompleted = 0.7;
  double progressInProgress = 0.2;
  double progressNotStarted = 0.1;

  @override
  void initState() {
    super.initState();
    _getToken();
  }

  Future<void> _getToken() async {
    final prefs = await SharedPreferencesService.getInstance();
    final token = prefs.getString(AppKeys.token);
    // Print token in console
    debugPrint("🔑 Token: $token");
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double cardHeight = size.height * 0.12; // Responsive height
    final double fontSize = size.width * 0.04; // Responsive font size

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(size.width * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverviewSection(cardHeight, fontSize),
            SizedBox(height: size.height * 0.02),
            _buildCollectionDetails(cardHeight, fontSize),
            SizedBox(height: size.height * 0.04),
            Text(
              'Water Supply Progress जल आपूर्ति की प्रगति',
              style: TextStyle(
                fontSize: fontSize + 2,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: size.height * 0.01),
            _buildProgressIndicators(),
          ],
        ),
      ),
    );
  }

  /// Overview Cards
  Widget _buildOverviewSection(double cardHeight, double fontSize) {
    return Row(
      children: [
        _buildOverviewCard(
          title: 'Total Villages \n कुल गाँव',
          value: '120',
          color: Colors.blue,
          height: cardHeight,
          fontSize: fontSize,
        ),
        _buildOverviewCard(
          title: 'Completed \n समाप्त',
          value: '80',
          color: Colors.green,
          height: cardHeight,
          fontSize: fontSize,
        ),
      ],
    );
  }

  Widget _buildOverviewCard({
    required String title,
    required String value,
    required Color color,
    required double height,
    required double fontSize,
  }) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: color,
        elevation: 4,
        child: Container(
          height: height,
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: fontSize + 4,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: height * 0.05),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: fontSize),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Collection Details
  Widget _buildCollectionDetails(double cardHeight, double fontSize) {
    return Column(
      children: [
        Row(
          children: [
            _buildCollectionCard('Total Users \n कुल उपयोगकर्ता', totalUsers, Colors.blueAccent, cardHeight, fontSize),
            _buildCollectionCard('Billed Amount \n बिल राशि', billedAmount, Colors.orangeAccent, cardHeight, fontSize),
          ],
        ),
        Row(
          children: [
            _buildCollectionCard('Collected Amount \n एकत्रित राशि', collectedAmount, Colors.green, cardHeight, fontSize),
            _buildCollectionCard('Due Amount \n बकाया राशि', dueAmount, Colors.red, cardHeight, fontSize),
          ],
        ),
      ],
    );
  }

  Widget _buildCollectionCard(String title, String value, Color color, double height, double fontSize) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: TextStyle(color: Colors.white, fontSize: fontSize), textAlign: TextAlign.center),
              SizedBox(height: height * 0.05),
              Text(
                value,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: fontSize + 4,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Progress Indicators
  Widget _buildProgressIndicators() {
    return Column(
      children: [
        _progressTile("Completed", progressCompleted, Colors.green),
        _progressTile("In Progress", progressInProgress, Colors.orange),
        _progressTile("Not Started", progressNotStarted, Colors.red),
      ],
    );
  }

  Widget _progressTile(String title, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title (${(value * 100).toStringAsFixed(1)}%)",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: value,
            color: color,
            backgroundColor: Colors.grey[300],
            minHeight: 10,
          ),
        ],
      ),
    );
  }
}
