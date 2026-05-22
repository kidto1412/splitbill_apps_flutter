import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/add_split_controller.dart';

class AddSplitPage extends GetView<AddSplitController> {
  const AddSplitPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Tambah Split'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Nama Event'),
            const SizedBox(height: 8),
            TextField(
              onChanged: (val) => controller.eventName.value = val,
              decoration: InputDecoration(
                hintText: 'Misal: Ngopi Senja',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            const Text('Total Tagihan'),
            const SizedBox(height: 8),
            TextField(
              keyboardType: TextInputType.number,
              onChanged:
                  (val) =>
                      controller.totalAmount.value = int.tryParse(val) ?? 0,
              decoration: InputDecoration(
                prefixText: 'Rp ',
                hintText: '0',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Pilih Teman'),
                Obx(
                  () => Text(
                    '${controller.selectedContacts.length} Terpilih',
                    style: const TextStyle(color: Colors.green),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Cari nama atau nomor HP',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            const Text('Sering Ditagih'),
            const SizedBox(height: 8),
            SizedBox(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _FrequentContact(
                    name: 'Sarah',
                    onTap: () => controller.selectedContacts.add('Sarah'),
                  ),
                  _FrequentContact(
                    name: 'Budi',
                    onTap: () => controller.selectedContacts.add('Budi'),
                  ),
                  _FrequentContact(
                    name: 'Anita',
                    onTap: () => controller.selectedContacts.add('Anita'),
                  ),
                  _FrequentContact(
                    name: 'Rian',
                    onTap: () => controller.selectedContacts.add('Rian'),
                  ),
                  _FrequentContact(
                    name: 'Lidya',
                    onTap: () => controller.selectedContacts.add('Lidya'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Kontak Ponsel'),
            const SizedBox(height: 8),
            _PhoneContactTile(
              id: "1",
              name: 'Doni Pratama',
              phone: '0812–3456–7890',
              color: Colors.deepPurple,
              initial: 'D',
              onTap: () => controller.selectedContacts.add('Doni Pratama'),
            ),
            const SizedBox(height: 8),
            _PhoneContactTile(
              id: "2",
              name: 'Eka Putri',
              phone: '0812–9876–5432',
              color: Colors.orange,
              initial: 'E',
              onTap: () => controller.selectedContacts.add('Eka Putri'),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  await controller.addSplit();
                  Get.toNamed('/split-summary');
                  Get.snackbar('Sukses', 'Split berhasil ditambahkan');
                },
                child: const Text(
                  'Lanjut ke Pembagian',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
      backgroundColor: const Color(0xFFF8F9FB),
    );
  }
}

class _FrequentContact extends StatelessWidget {
  final String name;
  final VoidCallback onTap;
  const _FrequentContact({required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.person, color: Colors.white, size: 32),
            ),
            const SizedBox(height: 4),
            Text(name, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _PhoneContactTile extends StatelessWidget {
  final String id;
  final String name;
  final String phone;
  final Color color;
  final String initial;
  final VoidCallback onTap;
  const _PhoneContactTile({
    required this.id,
    required this.name,
    required this.phone,
    required this.color,
    required this.initial,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Text(initial, style: const TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(phone, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.grey),
            onPressed: onTap,
          ),
        ],
      ),
    );
  }
}
