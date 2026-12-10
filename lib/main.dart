
import 'package:flutter/material.dart';

void main() {
  runApp(const BdMyPayApp());
}

const green = Color(0xFF087B48);
const gold = Color(0xFFD6AD45);

class BdMyPayApp extends StatelessWidget {
  const BdMyPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BD MY PAY',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final phone = TextEditingController();
  final otp = TextEditingController();
  final pin = TextEditingController();
  final confirmPin = TextEditingController();

  int step = 0;
  String country = 'Bangladesh';

  void next() {
    if (step == 0) {
      if (!email.text.contains('@') || phone.text.length < 8) {
        message('সঠিক Gmail ও মোবাইল নম্বর লিখুন');
        return;
      }
      setState(() => step = 1);
    } else if (step == 1) {
      if (otp.text != '123456') {
        message('Demo OTP সঠিক নয়');
        return;
      }
      setState(() => step = 2);
    } else {
      if (pin.text.length != 6 ||
          pin.text != confirmPin.text) {
        message('৬ সংখ্যার একই PIN দুইবার লিখুন');
        return;
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomePage(
            email: email.text,
            phone: phone.text,
            securityPin: pin.text,
          ),
        ),
      );
    }
  }

  void message(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Create Account / Sign In',
      'OTP Verification',
      'Create Security PIN'
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F4),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const Icon(Icons.account_balance_wallet,
                    size: 82, color: green),
                const SizedBox(height: 10),
                const Text('BD MY PAY',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: green)),
                const Text('One Wallet • Two Countries'),
                const SizedBox(height: 25),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(titles[step],
                            style: const TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 20),
                        if (step == 0) ...[
                          TextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              labelText: 'Gmail Address',
                              prefixIcon: Icon(Icons.email),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: 'Mobile Number (+country code)',
                              prefixIcon: Icon(Icons.phone_android),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 14),
                          DropdownButtonFormField<String>(
                            value: country,
                            decoration: const InputDecoration(
                              labelText: 'Country',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'Bangladesh',
                                child: Text('Bangladesh'),
                              ),
                              DropdownMenuItem(
                                value: 'Malaysia',
                                child: Text('Malaysia'),
                              ),
                            ],
                            onChanged: (v) =>
                                setState(() => country = v!),
                          ),
                        ],
                        if (step == 1) ...[
                          const Text(
                            'Demo OTP: 123456\n'
                            'Real SMS and Gmail OTP will be connected later.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            controller: otp,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                              labelText: 'Enter OTP',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                        if (step == 2) ...[
                          const Text(
                            'Create a private 6-digit Security PIN.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            controller: pin,
                            obscureText: true,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                              labelText: 'Create PIN',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          TextField(
                            controller: confirmPin,
                            obscureText: true,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                              labelText: 'Confirm PIN',
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: green,
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 15),
                            ),
                            onPressed: next,
                            child: Text(
                              step == 2 ? 'Complete Demo Sign In' : 'Continue',
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'DEMO VERSION — NOT FOR REAL MONEY OR IDENTITY VERIFICATION',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.red, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final String email;
  final String phone;
  final String securityPin;

  const HomePage({
    super.key,
    required this.email,
    required this.phone,
    required this.securityPin,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String country = 'Bangladesh';
  final List<String> history = [];

  String get currency => country == 'Bangladesh' ? 'BDT ৳' : 'MYR RM';

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Future<bool> checkPin() async {
    final controller = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Security PIN'),
        content: TextField(
          controller: controller,
          obscureText: true,
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: const InputDecoration(
            labelText: 'Enter 6-digit PIN',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(
              ctx,
              controller.text == widget.securityPin,
            ),
            child: const Text('Verify PIN'),
          ),
        ],
      ),
    );
    if (result != true) showMessage('PIN verification failed');
    return result == true;
  }

  Future<void> request(String title) async {
    if (!await checkPin()) return;

    final amount = TextEditingController();
    final reference = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amount,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Amount ($currency)',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: reference,
              decoration: const InputDecoration(
                labelText: 'Transaction ID / Reference (if any)',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Demo request only. No real money will be moved.',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Submit Demo Request'),
          ),
        ],
      ),
    );

    if (ok == true && amount.text.trim().isNotEmpty) {
      setState(() {
        history.insert(
          0,
          '$title: ${amount.text} $currency — Pending Demo',
        );
      });
      showMessage('Demo request saved on this screen only');
    }
  }

  Widget service(String title, IconData icon, VoidCallback action) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE4F3EA),
          child: Icon(icon, color: green),
        ),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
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
        backgroundColor: green,
        foregroundColor: Colors.white,
        title: const Text('BD MY PAY'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: Text('One Wallet • Two Countries',
                style: TextStyle(
                    color: green,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 15),
          Card(
            color: green,
            child: const Padding(
              padding: EdgeInsets.all(22),
              child: Column(
                children: [
                  Text('Demo Wallet Balance',
                      style: TextStyle(color: Colors.white)),
                  SizedBox(height: 8),
                  Text('0.00',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold)),
                  Text('DEMO ONLY — NO REAL MONEY',
                      style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          DropdownButtonFormField<String>(
            value: country,
            decoration: const InputDecoration(
              labelText: 'Choose Country',
              border: OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
            items: const [
              DropdownMenuItem(
                  value: 'Bangladesh', child: Text('Bangladesh — BDT ৳')),
              DropdownMenuItem(
                  value: 'Malaysia', child: Text('Malaysia — MYR RM')),
            ],
            onChanged: (v) => setState(() => country = v!),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.currency_exchange, color: green),
              title: const Text('Exchange Rate'),
              subtitle: const Text(
                'Live rate provider not connected yet.',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => showMessage('Exchange rate API will be connected'),
            ),
          ),
          service('Add Money / Deposit Request',
              Icons.add_card, () => request('Deposit Request')),
          service('Transfer Money',
              Icons.send, () => request('Demo Transfer')),
          service('Bangladesh Mobile Top-Up',
              Icons.phone_android, () => request('Mobile Top-Up Demo')),
          service('Transaction History', Icons.history, () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Transaction History'),
                content: SizedBox(
                  width: double.maxFinite,
                  child: history.isEmpty
                      ? const Text('No demo requests yet')
                      : ListView(
                          shrinkWrap: true,
                          children: history.map((e) => ListTile(
                            title: Text(e),
                          )).toList(),
                        ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Close'),
                  ),
                ],
              ),
            );
          }),
          service('NID / Passport Verification Request',
              Icons.verified_user, () {
            showMessage(
              'Verification provider is not connected. Do not upload real ID yet.',
            );
          }),
          service('AI Live Chat Support', Icons.chat, () {
            showMessage('AI service will be connected through secure backend.');
          }),
          service('Customer Help: +601169512535',
              Icons.support_agent, () {
            showMessage('Help Number: +601169512535');
          }),
          const SizedBox(height: 18),
          const Center(
            child: Text(
              'BD MY PAY • Demo Prototype',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
