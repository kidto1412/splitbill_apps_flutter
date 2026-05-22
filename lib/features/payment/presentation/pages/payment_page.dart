import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/payment_controller.dart';

class PaymentPage extends GetView<PaymentController> {
  final String userId;
  const PaymentPage({Key? key, required this.userId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (controller.payment.value == null && !controller.isLoading.value) {
      controller.loadPayment(userId);
    }
    return Obx(() {
      if (controller.isLoading.value || controller.payment.value == null) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      final payment = controller.payment.value!;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Record Payment'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
          actions: [
            IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(payment.userImageUrl),
                  ),
                  title: Text('Pembayaran untuk:'),
                  subtitle: Text(payment.userName),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'SISA HUTANG',
                        style: TextStyle(fontSize: 12, color: Colors.red),
                      ),
                      Text(
                        'Rp ${payment.remainingDebt}',
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Jumlah Bayar',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    'Rp',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.number,
                      onChanged:
                          (val) => controller.amountController.value = val,
                      controller: TextEditingController(
                          text: controller.amountController.value,
                        )
                        ..selection = TextSelection.collapsed(
                          offset: controller.amountController.value.length,
                        ),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Masukkan nominal',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  ActionChip(
                    label: const Text('Bayar Lunas'),
                    onPressed:
                        () =>
                            controller.amountController.value =
                                payment.remainingDebt.toString(),
                  ),
                  ActionChip(
                    label: const Text('Rp 10.000'),
                    onPressed:
                        () => controller.amountController.value = '10000',
                  ),
                  ActionChip(
                    label: const Text('Rp 20.000'),
                    onPressed:
                        () => controller.amountController.value = '20000',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Riwayat Pembayaran',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Lihat Semua'),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: payment.history.length,
                  itemBuilder: (context, i) {
                    final h = payment.history[i];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(h.description),
                        subtitle: Text(
                          '${h.date.day}/${h.date.month}/${h.date.year}',
                        ),
                        trailing: Text(
                          'Rp${h.amount}',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () async {
                    await controller.savePayment(userId);
                    Get.snackbar('Sukses', 'Pembayaran disimpan');
                  },
                  child: const Text('Simpan Pembayaran'),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
