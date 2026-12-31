import 'package:material_ui/material_ui.dart';

import '../../models/booking.dart';

enum PaymentMethod {
  bankTransfer('Transfer bank', Icons.account_balance_outlined),
  virtualAccount('Virtual account', Icons.receipt_long_outlined),
  eWallet('E-wallet', Icons.account_balance_wallet_outlined);

  const PaymentMethod(this.label, this.icon);

  final String label;
  final IconData icon;
}

enum PaymentStatus {
  pending('Menunggu pembayaran'),
  paid('Lunas');

  const PaymentStatus(this.label);

  final String label;
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key, required this.booking});

  final Booking booking;

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  PaymentMethod _selectedMethod = PaymentMethod.bankTransfer;
  PaymentStatus _status = PaymentStatus.pending;

  @override
  Widget build(BuildContext context) {
    final booking = widget.booking;

    return Scaffold(
      appBar: AppBar(title: const Text('Ringkasan pesanan')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _SectionCard(
            title: 'Detail booking',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DetailRow(label: 'Nama', value: booking.nama),
                _DetailRow(label: 'Kamar', value: booking.tipeKamar),
                _DetailRow(
                  label: 'Check-in',
                  value: _formatDate(booking.checkIn),
                ),
                _DetailRow(
                  label: 'Check-out',
                  value: _formatDate(booking.checkOut),
                ),
                _DetailRow(
                  label: 'Durasi',
                  value:
                      '${booking.jumlahMalam} malam · ${booking.jumlahTamu} tamu',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Rincian pembayaran',
            child: Column(
              children: [
                _DetailRow(
                  label:
                      '${booking.jumlahMalam} malam × ${_formatRupiah(booking.hargaPerMalam)}',
                  value: _formatRupiah(booking.totalBayar),
                ),
                const Divider(height: 24),
                _DetailRow(
                  label: 'Total pembayaran',
                  value: _formatRupiah(booking.totalBayar),
                  emphasized: true,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('Status'),
                    const Spacer(),
                    _StatusChip(status: _status),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            title: 'Pilih metode pembayaran',
            child: Column(
              children: [
                RadioGroup<PaymentMethod>(
                  groupValue: _selectedMethod,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedMethod = value);
                    }
                  },
                  child: Column(
                    children: PaymentMethod.values.map((method) {
                      return RadioListTile<PaymentMethod>(
                        contentPadding: EdgeInsets.zero,
                        value: method,
                        title: Text(method.label),
                        secondary: Icon(method.icon),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => _completePayment(context),
            child: Text('Bayar ${_formatRupiah(booking.totalBayar)}'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              'Pembayaran ini hanya simulasi dan tidak menggunakan uang asli.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _completePayment(BuildContext context) {
    setState(() => _status = PaymentStatus.paid);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookingReceiptPage(
          booking: widget.booking,
          paymentMethod: _selectedMethod,
        ),
      ),
    );
  }
}

class BookingReceiptPage extends StatelessWidget {
  const BookingReceiptPage({
    super.key,
    required this.booking,
    required this.paymentMethod,
  });

  final Booking booking;
  final PaymentMethod paymentMethod;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bukti booking')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 72),
              const SizedBox(height: 12),
              Text(
                'Booking berhasil!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text('Pembayaran simulasi berhasil dikonfirmasi.'),
              const SizedBox(height: 24),
              _SectionCard(
                title: 'Bukti transaksi',
                child: Column(
                  children: [
                    _DetailRow(label: 'Kode booking', value: booking.bookingId),
                    _DetailRow(label: 'Nama', value: booking.nama),
                    _DetailRow(label: 'Kamar', value: booking.tipeKamar),
                    _DetailRow(
                      label: 'Tanggal',
                      value:
                          '${_formatDate(booking.checkIn)} – ${_formatDate(booking.checkOut)}',
                    ),
                    _DetailRow(
                      label: 'Metode bayar',
                      value: paymentMethod.label,
                    ),
                    _DetailRow(
                      label: 'Total dibayar',
                      value: _formatRupiah(booking.totalBayar),
                      emphasized: true,
                    ),
                    const _DetailRow(
                      label: 'Status pembayaran',
                      value: 'Lunas',
                      emphasized: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () =>
                    Navigator.of(context).popUntil((route) => route.isFirst),
                icon: const Icon(Icons.home_outlined),
                label: const Text('Kembali ke awal'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final style = emphasized
        ? const TextStyle(fontWeight: FontWeight.bold)
        : null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: style)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(value, textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final PaymentStatus status;

  @override
  Widget build(BuildContext context) {
    final isPaid = status == PaymentStatus.paid;
    return Chip(
      avatar: Icon(
        isPaid ? Icons.check_circle_outline : Icons.schedule,
        size: 18,
        color: isPaid ? Colors.green.shade800 : Colors.orange.shade900,
      ),
      label: Text(status.label),
      backgroundColor: isPaid ? Colors.green.shade50 : Colors.orange.shade50,
      side: BorderSide.none,
    );
  }
}

String _formatRupiah(int amount) {
  final digits = amount.toString();
  final grouped = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return 'Rp $grouped';
}

String _formatDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
