
import 'package:flutter/material.dart';

void main() {
  runApp(const BdMyPayApp());
}

class BdMyPayApp extends StatelessWidget {
  const BdMyPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BD MY PAY',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF087A45),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8F4),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF087A45),
        foregroundColor: Colors.white,
        title: const Text(
          'BD MY PAY',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF087A45), Color(0xFF12A66A)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'One Wallet • Two Countries',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 18),
                  Text(
                    'Demo Wallet Balance',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '৳ 0.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'DEMO ONLY • NO REAL MONEY',
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Choose Your Country',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: countryCard('🇧🇩', 'Bangladesh', 'BDT'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: countryCard('🇲🇾', 'Malaysia', 'MYR'),
                ),
              ],
            ),
            const SizedBox(height: 26),
            const Text(
              'Wallet Services',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.35,
              children: const [
                ServiceCard(Icons.account_balance_wallet, 'My Wallet'),
                ServiceCard(Icons.swap_horiz, 'Transfer Demo'),
                ServiceCard(Icons.receipt_long, 'Transaction History'),
                ServiceCard(Icons.support_agent, 'Customer Support'),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4D6),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'Notice: This is a demonstration app. Real deposits, '
                'remittance and withdrawals are not available.',
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget countryCard(String flag, String country, String currency) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCE9DF)),
      ),
      child: Column(
        children: [
          Text(flag, style: const TextStyle(fontSize: 34)),
          const SizedBox(height: 8),
          Text(country, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(currency, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const ServiceCard(this.icon, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0EAE2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30, color: const Color(0xFF087A45)),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
