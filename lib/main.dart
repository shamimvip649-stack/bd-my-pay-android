import 'package:flutter/material.dart';

void main() => runApp(const BdMyPayApp());

const green = Color(0xFF087B48);
const darkGreen = Color(0xFF075B38);
const pageBg = Color(0xFFF4F7F5);
const logoPath = 'IMG_20261210_033359.jpg';

class BdMyPayApp extends StatelessWidget {
  const BdMyPayApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BD MY PAY',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: green),
          scaffoldBackgroundColor: pageBg,
        ),
        home: const LoginPage(),
      );
}

class BrandLogo extends StatelessWidget {
  final double size;
  final double radius;
  const BrandLogo({super.key, this.size = 88, this.radius = 24});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset(
          logoPath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            width: size,
            height: size,
            color: green,
            alignment: Alignment.center,
            child: Icon(Icons.account_balance_wallet_rounded,
                color: Colors.white, size: size * .55),
          ),
        ),
      );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final fullName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final otp = TextEditingController();
  final pin = TextEditingController();
  final confirmPin = TextEditingController();
  int step = 0;
  String country = 'Malaysia';
  bool nameConfirmed = false;

  void msg(String s) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(s)));

  void next() {
    if (step == 0) {
      if (fullName.text.trim().length < 3 || !nameConfirmed) {
        msg('পাসপোর্ট বা NID অনুযায়ী পূর্ণ নাম লিখে নিশ্চিত করুন');
        return;
      }
      if (!email.text.contains('@') || phone.text.trim().length < 8) {
        msg('সঠিক Email ও Mobile Number লিখুন');
        return;
      }
      setState(() => step = 1);
    } else if (step == 1) {
      if (otp.text.trim() != '123456') {
        msg('Demo OTP হলো 123456');
        return;
      }
      setState(() => step = 2);
    } else {
      if (pin.text.length != 6 || pin.text != confirmPin.text) {
        msg('একই ৬ সংখ্যার PIN দুইবার লিখুন');
        return;
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MainShell(
            fullName: fullName.text.trim(),
            email: email.text.trim(),
            phone: phone.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    fullName.dispose();
    email.dispose();
    phone.dispose();
    otp.dispose();
    pin.dispose();
    confirmPin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titles = [
      'Create your account',
      'Verify your account',
      'Create 6-digit PIN'
    ];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const BrandLogo(),
              const SizedBox(height: 14),
              const Text('BD MY PAY',
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: green)),
              const Text('One Wallet • Two Countries',
                  style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 28),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(titles[step],
                            style: const TextStyle(
                                fontSize: 21, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 20),
                        if (step == 0) ...[
                          TextField(
                            controller: fullName,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              labelText: 'Full Name (As on Passport / NID)',
                              helperText:
                                  'পাসপোর্ট বা NID-তে যেভাবে আছে ঠিক সেভাবে লিখুন',
                              prefixIcon: Icon(Icons.badge_outlined),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            value: nameConfirmed,
                            onChanged: (v) =>
                                setState(() => nameConfirmed = v ?? false),
                            title: const Text(
                              'I confirm my name matches my Passport or NID.',
                              style: TextStyle(fontSize: 13),
                            ),
                            controlAffinity: ListTileControlAffinity.leading,
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                                labelText: 'Email address',
                                prefixIcon: Icon(Icons.email_outlined),
                                border: OutlineInputBorder()),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                                labelText: 'Mobile number with country code',
                                prefixIcon: Icon(Icons.phone_android),
                                border: OutlineInputBorder()),
                          ),
                          const SizedBox(height: 14),
                          DropdownButtonFormField<String>(
                            value: country,
                            decoration: const InputDecoration(
                                labelText: 'Country',
                                border: OutlineInputBorder()),
                            items: const [
                              DropdownMenuItem(
                                  value: 'Malaysia',
                                  child: Text('Malaysia')),
                              DropdownMenuItem(
                                  value: 'Bangladesh',
                                  child: Text('Bangladesh')),
                            ],
                            onChanged: (v) => setState(
                                () => country = v ?? 'Malaysia'),
                          ),
                        ],
                        if (step == 1) ...[
                          const Text(
                            'Demo OTP: 123456\nReal SMS and email OTP are not connected yet.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: otp,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                                labelText: 'Enter demo OTP',
                                border: OutlineInputBorder()),
                          ),
                        ],
                        if (step == 2) ...[
                          const Text(
                              'Demo PIN only. Do not use a real banking PIN.'),
                          const SizedBox(height: 14),
                          TextField(
                            controller: pin,
                            obscureText: true,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                                labelText: 'Create PIN',
                                border: OutlineInputBorder()),
                          ),
                          TextField(
                            controller: confirmPin,
                            obscureText: true,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            decoration: const InputDecoration(
                                labelText: 'Confirm PIN',
                                border: OutlineInputBorder()),
                          ),
                        ],
                        const SizedBox(height: 12),
                        FilledButton(
                          style: FilledButton.styleFrom(
                              backgroundColor: green,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16)),
                          onPressed: next,
                          child: Text(
                              step == 2 ? 'Enter Demo App' : 'Continue'),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'DEMO ONLY • NO REAL MONEY, OTP OR ID VERIFICATION',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: 10,
                              fontWeight: FontWeight.w600),
                        ),
                      ]),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final String fullName, email, phone;
  const MainShell(
      {super.key,
      required this.fullName,
      required this.email,
      required this.phone});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  String country = 'Malaysia';
  final activities = <String>[];
  final notices = <Map<String, String>>[
    {
      'title': 'Welcome to BD MY PAY',
      'body': 'Your demo wallet is ready. Explore the app safely.',
      'date': 'Today'
    },
    {
      'title': 'Remittance demo available',
      'body': 'Preview Malaysia ↔ Bangladesh. No real transfer is processed.',
      'date': 'Today'
    },
  ];

  String get currency => country == 'Malaysia' ? 'RM' : '৳';

  void demo(String title) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: const Text(
            'Demo preview only. Real payments and transfers are not enabled. An authorised provider and secure backend are required.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'))
        ],
      ),
    );
  }

  void openNotifications() => Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => NotificationPage(items: notices)));

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        fullName: widget.fullName,
        country: country,
        currency: currency,
        noticeCount: notices.length,
        onCountry: (v) => setState(() => country = v),
        onNotifications: openNotifications,
        onDemo: demo,
        onRemittance: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) =>
                    RemittancePage(currency: currency, onDemo: demo))),
      ),
      TransferPage(currency: currency, onDemo: demo),
      ActivityPage(items: activities),
      ProfilePage(
        fullName: widget.fullName,
        email: widget.email,
        phone: widget.phone,
        onDemo: demo,
        onLogout: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (_) => false),
      ),
    ];
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        indicatorColor: const Color(0xFFDDEFE4),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.swap_horiz), label: 'Transfer'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Activity'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String fullName, country, currency;
  final int noticeCount;
  final ValueChanged<String> onCountry;
  final VoidCallback onNotifications, onRemittance;
  final ValueChanged<String> onDemo;
  const HomePage(
      {super.key,
      required this.fullName,
      required this.country,
      required this.currency,
      required this.noticeCount,
      required this.onCountry,
      required this.onNotifications,
      required this.onDemo,
      required this.onRemittance});

  Widget quick(String title, IconData icon, VoidCallback action) => InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(18),
        child: Column(children: [
          Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                  color: const Color(0xFFE8F4EC),
                  borderRadius: BorderRadius.circular(18)),
              child: Icon(icon, color: green, size: 27)),
          const SizedBox(height: 7),
          Text(title,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ]),
      );

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
        children: [
          Row(children: [
            const BrandLogo(size: 42, radius: 13),
            const SizedBox(width: 10),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  const Text('Good day,',
                      style: TextStyle(color: Colors.black54, fontSize: 12)),
                  Text(fullName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w900)),
                ])),
            IconButton(
                onPressed: onNotifications,
                icon: Badge(
                    label: Text('$noticeCount'),
                    child: const Icon(Icons.notifications_none_rounded,
                        size: 27))),
          ]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    colors: [green, darkGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24)),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('My Wallet Balance',
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text('$currency 0.00',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w800)),
                  const Text('Demo balance • Not real money',
                      style: TextStyle(color: Colors.white70, fontSize: 11)),
                  const SizedBox(height: 14),
                  const Row(children: [
                    Icon(Icons.stars_rounded,
                        color: Color(0xFFD6AD45), size: 20),
                    SizedBox(width: 6),
                    Text('+ 0 Points',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600))
                  ]),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(
                        child: OutlinedButton.icon(
                            onPressed: () => onDemo('Add Money / Deposit'),
                            icon: const Icon(Icons.add, size: 17),
                            label: const Text('Add Money'),
                            style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side:
                                    const BorderSide(color: Colors.white54)))),
                    const SizedBox(width: 8),
                    Expanded(
                        child: OutlinedButton.icon(
                            onPressed: () => onDemo('Wallet Transfer'),
                            icon: const Icon(Icons.send, size: 16),
                            label: const Text('Transfer'),
                            style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side:
                                    const BorderSide(color: Colors.white54)))),
                  ]),
                ]),
          ),
          const SizedBox(height: 18),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Country',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                DropdownButton<String>(
                  value: country,
                  underline: const SizedBox(),
                  items: const [
                    DropdownMenuItem(
                        value: 'Malaysia', child: Text('🇲🇾 Malaysia')),
                    DropdownMenuItem(
                        value: 'Bangladesh', child: Text('🇧🇩 Bangladesh')),
                  ],
                  onChanged: (v) {
                    if (v != null) onCountry(v);
                  },
                ),
              ]),
          const SizedBox(height: 12),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                quick('Top Up', Icons.phone_android,
                    () => onDemo('Mobile Top-Up')),
                quick('Remittance', Icons.public, onRemittance),
                quick('DuitNow', Icons.qr_code_2, () => onDemo('DuitNow')),
                quick('Payment', Icons.credit_card, () => onDemo('Payment')),
              ]),
          const SizedBox(height: 22),
          const Text('Business',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
                color: const Color(0xFFE7F2E9),
                borderRadius: BorderRadius.circular(20)),
            child: Row(children: [
              const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.shield_outlined, color: green)),
              const SizedBox(width: 12),
              const Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('WalletSafe',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('Explore balance protection options',
                        style: TextStyle(fontSize: 12)),
                  ])),
              TextButton(
                  onPressed: () => onDemo('WalletSafe'),
                  child: const Text('Explore')),
            ]),
          ),
          const SizedBox(height: 20),
          const Text('Payment',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 10),
          ...[
            ['Visa Card', Icons.credit_card],
            ['DuitNow', Icons.qr_code],
            ['Bank Card', Icons.account_balance],
            ['Auto Payment', Icons.autorenew],
            ['Payment Order', Icons.receipt_long],
            ['Permission & Auto Debit', Icons.lock_outline],
          ].map((e) => menuTile(
              e[0] as String, e[1] as IconData, () => onDemo(e[0] as String))),
          const Center(
              child: Text('BD MY PAY • DEMO PROTOTYPE',
                  style: TextStyle(color: Colors.black45, fontSize: 11))),
        ],
      );
}

class TransferPage extends StatelessWidget {
  final String currency;
  final ValueChanged<String> onDemo;
  const TransferPage(
      {super.key, required this.currency, required this.onDemo});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Transfer',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Money movement options • Demo only'),
          const SizedBox(height: 18),
          menuTile('Send Money', Icons.send, () => onDemo('Send Money')),
          menuTile(
              'Receive Money', Icons.call_received, () => onDemo('Receive Money')),
          menuTile(
              'Remittance',
              Icons.public,
              () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          RemittancePage(currency: currency, onDemo: onDemo)))),
          menuTile('Beneficiary List', Icons.people_outline,
              () => onDemo('Beneficiary List')),
          menuTile(
              'Transfer Limits', Icons.speed, () => onDemo('Transfer Limits')),
        ],
      );
}

class RemittancePage extends StatefulWidget {
  final String currency;
  final ValueChanged<String> onDemo;
  const RemittancePage(
      {super.key, required this.currency, required this.onDemo});
  @override
  State<RemittancePage> createState() => _RemittancePageState();
}

class _RemittancePageState extends State<RemittancePage> {
  String route = 'Malaysia → Bangladesh';
  final amount = TextEditingController();

  @override
  void dispose() {
    amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Remittance')),
        body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: green, borderRadius: BorderRadius.circular(22)),
                child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cross-border transfer',
                          style: TextStyle(color: Colors.white70)),
                      SizedBox(height: 8),
                      Text('🇲🇾 Malaysia   ⇄   🇧🇩 Bangladesh',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('Demo preview • No real transfer',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12)),
                    ]),
              ),
              const SizedBox(height: 20),
              const Text('Transfer direction',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: route,
                decoration:
                    const InputDecoration(border: OutlineInputBorder()),
                items: const [
                  DropdownMenuItem(
                      value: 'Malaysia → Bangladesh',
                      child: Text('Malaysia → Bangladesh')),
                  DropdownMenuItem(
                      value: 'Bangladesh → Malaysia',
                      child: Text('Bangladesh → Malaysia')),
                ],
                onChanged: (v) => setState(() => route = v ?? route),
              ),
              const SizedBox(height: 16),
              TextField(
                  controller: amount,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: 'Amount (${widget.currency})',
                      border: const OutlineInputBorder())),
              const SizedBox(height: 12),
              const ListTile(
                  leading: Icon(Icons.currency_exchange, color: green),
                  title: Text('Exchange Rate'),
                  subtitle: Text('Rate provider not connected')),
              const ListTile(
                  leading: Icon(Icons.payments_outlined, color: green),
                  title: Text('Transfer Fee'),
                  subtitle: Text('Shown after partner integration')),
              const ListTile(
                  leading: Icon(Icons.person_add_alt_1, color: green),
                  title: Text('Receiver / Beneficiary'),
                  subtitle: Text('Add receiver — demo')),
              const SizedBox(height: 12),
              FilledButton(
                  onPressed: () => widget.onDemo('Remittance: $route'),
                  style: FilledButton.styleFrom(
                      backgroundColor: green, padding: const EdgeInsets.all(16)),
                  child: const Text('Preview Transfer')),
              const SizedBox(height: 10),
              const Text(
                  'Real remittance requires an authorised provider, compliance checks and secure backend.',
                  style: TextStyle(color: Colors.red, fontSize: 12)),
            ]),
      );
}

class ActivityPage extends StatelessWidget {
  final List<String> items;
  const ActivityPage({super.key, required this.items});
  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Activity',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Recent demo activity and transaction receipts.'),
          const SizedBox(height: 14),
          if (items.isEmpty)
            const Center(
                child: Padding(
                    padding: EdgeInsets.all(36),
                    child: Column(children: [
                      Icon(Icons.receipt_long_outlined,
                          size: 54, color: Colors.black26),
                      SizedBox(height: 12),
                      Text('No transactions yet'),
                    ])))
          else
            ...items.map((e) => Card(
                  elevation: 0,
                  child: ListTile(
                    leading: const CircleAvatar(
                        backgroundColor: Color(0xFFE7F2E9),
                        child: Icon(Icons.receipt, color: green)),
                    title: Text(e),
                    subtitle: const Text(
                        'Pending Demo • Not a real transaction'),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                )),
        ],
      );
}

class NotificationPage extends StatelessWidget {
  final List<Map<String, String>> items;
  const NotificationPage({super.key, required this.items});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Notifications')),
        body: items.isEmpty
            ? const Center(child: Text('No notifications'))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) => Card(
                    elevation: 0,
                    child: ListTile(
                      leading: const CircleAvatar(
                          backgroundColor: Color(0xFFE7F2E9),
                          child: Icon(Icons.notifications_active_outlined,
                              color: green)),
                      title: Text(items[i]['title'] ?? ''),
                      subtitle: Text(items[i]['body'] ?? ''),
                      trailing: Text(items[i]['date'] ?? '',
                          style: const TextStyle(fontSize: 10)),
                    )),
              ),
      );
}

class ProfilePage extends StatelessWidget {
  final String fullName, email, phone;
  final ValueChanged<String> onDemo;
  final VoidCallback onLogout;
  const ProfilePage(
      {super.key,
      required this.fullName,
      required this.email,
      required this.phone,
      required this.onDemo,
      required this.onLogout});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Profile',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          Card(
              elevation: 0,
              child: ListTile(
                  leading: const BrandLogo(size: 48, radius: 14),
                  title: Text(fullName),
                  subtitle: Text('$email\n$phone'),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right))),
          const SizedBox(height: 14),
          const Text('Security',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          ...[
            ['Account Verification', Icons.verified_user],
            ['Email Verification', Icons.email_outlined],
            ['Linked Devices', Icons.devices],
            ['Security Authentication', Icons.lock_outline],
            ['Report Unauthorised Transaction', Icons.report_gmailerrorred],
            ['TapSecure Approval', Icons.phonelink_lock],
            ['Change 6-digit PIN', Icons.password],
            ['Transaction Limit', Icons.speed],
            ['Reset Security Question', Icons.help_outline],
            ['Change Mobile Number', Icons.phone_android],
            ['App Protection / Kill Switch', Icons.shield],
          ].map((e) => menuTile(
              e[0] as String, e[1] as IconData, () => onDemo(e[0] as String))),
          const SizedBox(height: 12),
          const Text('General',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          ...[
            ['My Wallet Limit', Icons.account_balance_wallet_outlined],
            ['My Vehicles', Icons.directions_car_outlined],
            ['Language', Icons.language],
            ['Invite a Friend', Icons.group_add_outlined],
            ['Help Centre', Icons.support_agent],
            ['Policies & Disclosures', Icons.policy_outlined],
            ['Ask Questions', Icons.chat_bubble_outline],
            ['Delete Account', Icons.delete_outline],
          ].map((e) => menuTile(
              e[0] as String, e[1] as IconData, () => onDemo(e[0] as String))),
          Card(
              elevation: 0,
              child: ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: const Text('Log Out'),
                  onTap: onLogout)),
          const Padding(
              padding: EdgeInsets.all(12),
              child: Text('BD MY PAY • DEMO VERSION',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black45, fontSize: 11))),
        ],
      );
}

Widget menuTile(String title, IconData icon, VoidCallback action) => Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: green),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        trailing: const Icon(Icons.chevron_right, color: Colors.black45),
        onTap: action,
      ),
    );
