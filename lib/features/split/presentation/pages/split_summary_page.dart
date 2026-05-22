import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_split_controller.dart';

class SplitSummaryPage extends GetView<AddSplitController> {
  const SplitSummaryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final total = controller.totalAmount.value;
    final eventName = controller.eventName.value;
    final contacts = controller.selectedContacts;
    final int count = contacts.length + 1; // +1 untuk kamu
    final int perOrang = count > 0 ? (total / count).round() : 0;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Split Bill + Hutang'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
          ),
        ],
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stepper
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _stepCircle(1, true),
                _stepLine(),
                _stepCircle(2, true),
                _stepLine(),
                _stepCircle(3, true),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Input'),
                Text('Pilih Teman'),
                Text('Ringkasan'),
              ],
            ),
            const SizedBox(height: 20),
            // Card Total Transaksi
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1CBF73), Color(0xFF0FA958)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Transaksi\n$eventName',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rp ${total.toString()}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Rincian Patungan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            // Kamu
            _payerCard(perOrang, total),
            const SizedBox(height: 8),
            // Teman-teman
            ...contacts
                .map(
                  (c) => GestureDetector(
                    onTap: () => Get.toNamed('/payment', arguments: c),
                    child: _debtCard(c, perOrang),
                  ),
                )
                .toList(),
            const SizedBox(height: 20),
            const Text(
              'Preview Pesan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _messagePreview(eventName, contacts, perOrang, total),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.send),
                    label: const Text('Share ke WhatsApp'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.green),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {},
                child: const Text('Simpan Transaksi'),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFF8F9FB),
    );
  }

  Widget _stepCircle(int step, bool active) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF1CBF73) : Colors.grey[300],
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          '$step',
          style: TextStyle(
            color: active ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _stepLine() {
    return Container(width: 32, height: 4, color: Colors.green[200]);
  }

  Widget _payerCard(int perOrang, int total) {
    return Card(
      color: const Color(0xFFE8F5E9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundImage: AssetImage('assets/profile.jpg'),
        ),
        title: const Text('Kamu'),
        subtitle: const Text('Pembayar'),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Bayar ${total}k',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Beban kamu: ${perOrang}k',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _debtCard(String name, int perOrang) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundImage: AssetImage('assets/profile.jpg'),
        ),
        title: Text(name),
        subtitle: const Text('Teman'),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Utang ${perOrang}k',
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              width: 60,
              child: LinearProgressIndicator(
                value: 0.5,
                color: Colors.red,
                backgroundColor: Colors.red[100],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _messagePreview(
    String event,
    List<String> contacts,
    int perOrang,
    int total,
  ) {
    final msg =
        'Halo teman-teman! 👋\nBerikut rincian patungan *$event*:\n' +
        contacts.map((c) => '- *$c*: Rp $perOrang').join('\n') +
        '\n\nTotal: Rp $total\nDibayar oleh: *Kamu*\n\nBisa transfer ke BCA 123456789 a/n Nama Kamu. Makasih! 🙏';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(msg),
    );
  }
}
