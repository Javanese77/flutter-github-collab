import 'package:material_ui/material_ui.dart';

import '../../models/booking.dart';
import '../home/room_model.dart';

class BookingFormPage extends StatefulWidget {
  final Room? room;

  const BookingFormPage({super.key, this.room});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();

  late Room _selectedRoom;
  DateTime? _checkIn;
  DateTime? _checkOut;
  int _jumlahTamu = 1;
  String? _dateError;

  @override
  void initState() {
    super.initState();
    _selectedRoom = widget.room ?? sampleRooms.first;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal({required bool isCheckIn}) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initialDate = isCheckIn
        ? (_checkIn ?? today)
        : (_checkOut ?? (_checkIn ?? today).add(const Duration(days: 1)));

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );

    if (picked == null) return;

    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
      } else {
        _checkOut = picked;
      }
      _dateError = null;
    });
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Pilih tanggal';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  void _submitBooking() {
    final isFormValid = _formKey.currentState?.validate() ?? false;

    String? dateValidationError;
    if (_checkIn == null || _checkOut == null) {
      dateValidationError = 'Tanggal check-in dan check-out wajib diisi.';
    } else if (!_checkOut!.isAfter(_checkIn!)) {
      dateValidationError =
          'Tanggal check-out harus setelah tanggal check-in.';
    }

    setState(() {
      _dateError = dateValidationError;
    });

    if (!isFormValid || dateValidationError != null) {
      return;
    }

    final booking = Booking(
      bookingId: 'SW-${DateTime.now().millisecondsSinceEpoch}',
      nama: _namaController.text.trim(),
      email: _emailController.text.trim(),
      tipeKamar: _selectedRoom.tipeKamar,
      checkIn: _checkIn!,
      checkOut: _checkOut!,
      jumlahTamu: _jumlahTamu,
      hargaPerMalam: _selectedRoom.hargaPerMalam,
    );

    // TODO(Anggota B): Hubungkan ke halaman ringkasan/pembayaran di features/payment/
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => _BookingPreviewPlaceholderPage(booking: booking),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final jumlahMalam =
        (_checkIn != null && _checkOut != null && _checkOut!.isAfter(_checkIn!))
            ? _checkOut!.difference(_checkIn!).inDays
            : 0;
    final estimasiTotal = jumlahMalam * _selectedRoom.hargaPerMalam;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Booking'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (widget.room == null)
              DropdownButtonFormField<Room>(
                initialValue: _selectedRoom,
                decoration: const InputDecoration(
                  labelText: 'Pilih Tipe Kamar',
                  prefixIcon: Icon(Icons.hotel_rounded),
                ),
                items: sampleRooms
                    .map(
                      (room) => DropdownMenuItem<Room>(
                        value: room,
                        child: Text(
                          '${room.tipeKamar} (${formatRupiah(room.hargaPerMalam)})',
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (room) {
                  if (room == null) return;
                  setState(() {
                    _selectedRoom = room;
                    if (_jumlahTamu > _selectedRoom.kapasitasTamu) {
                      _jumlahTamu = _selectedRoom.kapasitasTamu;
                    }
                  });
                },
              )
            else
              Card(
                child: ListTile(
                  leading: Icon(
                    _selectedRoom.ikon,
                    color: colorScheme.primary,
                  ),
                  title: Text(
                    _selectedRoom.tipeKamar,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${formatRupiah(_selectedRoom.hargaPerMalam)} / malam • Maks. ${_selectedRoom.kapasitasTamu} tamu',
                  ),
                ),
              ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (value) {
                final text = value?.trim() ?? '';
                if (text.isEmpty) {
                  return 'Email tidak boleh kosong';
                }
                if (!text.contains('@') || !text.contains('.')) {
                  return 'Format email tidak valid';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pilihTanggal(isCheckIn: true),
                    icon: const Icon(Icons.login_rounded),
                    label: Text('Check-in\n${_formatDate(_checkIn)}'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pilihTanggal(isCheckIn: false),
                    icon: const Icon(Icons.logout_rounded),
                    label: Text('Check-out\n${_formatDate(_checkOut)}'),
                  ),
                ),
              ],
            ),
            if (_dateError != null) ...[
              const SizedBox(height: 8),
              Text(
                _dateError!,
                style: textTheme.bodySmall?.copyWith(color: colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Jumlah Tamu'),
                    Row(
                      children: [
                        IconButton(
                          onPressed: _jumlahTamu > 1
                              ? () => setState(() => _jumlahTamu--)
                              : null,
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text(
                          '$_jumlahTamu',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: _jumlahTamu < _selectedRoom.kapasitasTamu
                              ? () => setState(() => _jumlahTamu++)
                              : null,
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (jumlahMalam > 0)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Estimasi ($jumlahMalam malam)'),
                    Text(
                      formatRupiah(estimasiTotal),
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submitBooking,
              child: const Text('Lanjut ke Pembayaran'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingPreviewPlaceholderPage extends StatelessWidget {
  final Booking booking;

  const _BookingPreviewPlaceholderPage({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Booking Terkirim')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Objek Booking siap dikirim ke fitur Pembayaran (Anggota B):',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 12),
                Text('ID: ${booking.bookingId}'),
                Text('Nama: ${booking.nama}'),
                Text('Email: ${booking.email}'),
                Text('Kamar: ${booking.tipeKamar}'),
                Text('Jumlah Tamu: ${booking.jumlahTamu}'),
                Text('Lama Menginap: ${booking.jumlahMalam} malam'),
                Text('Total Bayar: ${formatRupiah(booking.totalBayar)}'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
