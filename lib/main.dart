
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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087B48),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String country = 'Bangladesh';
  String currency = 'BDT';

  final List<String> transactions = [];

  void showTransfer() {
    final nameController = TextEditingController();
    final amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Transfer'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Country: $country ($currency)'),
            const SizedBox(height: 15),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Receiver Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount ($currency)',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'DEMO ONLY - No real money will be sent.',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              final amount = amountController.text.trim();

              if (name.isEmpty ||
                  amount.isEmpty ||
                  double.tryParse(amount) == null ||
                  double.parse(amount) <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Enter a valid name and amount'),
                  ),
                );
                return;
              }

              setState(() {
                transactions.insert(
                  0,
                  'Demo transfer: $amount $currency to $name',
                );
              });

              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Demo transfer recorded successfully'),
                ),
              );
            },
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  }

  void showWallet() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('My Wallet'),
        content: Text(
          'Demo Balance: 0.00 $currency\n\n'
          'This wallet does not hold real money.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void showHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryPage(
          transactions: transactions,
        ),
      ),
    );
  }

  Widget serviceButton(
    String title,
    IconData icon,
    VoidCallback action,
  ) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE4F3EA),
          child: Icon(icon, color: const Color(0xFF087B48)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: action,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF087B48),
        foregroundColor: Colors.white,
        title: const Text(
          'BD MY PAY',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'One Wallet • Two Countries',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF087B48),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF087B48),
                    Color(0xFF0DAD68),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Text(
                    'Demo Wallet Balance',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '৳ 0.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'DEMO ONLY - NO REAL MONEY',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              'Choose Your Country',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: country,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Bangladesh',
                  child: Text('Bangladesh - BDT'),
                ),
                DropdownMenuItem(
                  value: 'Malaysia',
                  child: Text('Malaysia - MYR'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    country = value;
                    currency = value == 'Bangladesh' ? 'BDT' : 'MYR';
                  });
                }
              },
            ),

            const SizedBox(height: 25),
            const Text(
              'Wallet Services',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            serviceButton(
              'My Wallet',
              Icons.account_balance_wallet,
              showWallet,
            ),
            serviceButton(
              'Transfer',
              Icons.send,
              showTransfer,
            ),
            serviceButton(
              'Transaction History',
              Icons.history,
              showHistory,
            ),
            serviceButton(
              'Customer Support',
              Icons.support_agent,
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Customer Support will be available soon.'),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),
            const Center(
              child: Text(
                'BD MY PAY • Bangladesh & Malaysia',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HistoryPage extends StatelessWidget {
  final List<String> transactions;

  const HistoryPage({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        backgroundColor: const Color(0xFF087B48),
        foregroundColor: Colors.white,
      ),
      body: transactions.isEmpty
          ? const Center(
              child: Text('No transactions yet'),
            )
          : ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(
                    Icons.receipt_long,
                    color: Color(0xFF087B48),
                  ),
                  title: Text(transactions[index]),
                );
              },
            ),
    );
  }
}
).