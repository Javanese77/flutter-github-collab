import '../../models/hotel_room.dart';

const sampleRooms = <HotelRoom>[
  HotelRoom(
    id: 'room-deluxe',
    nama: 'Kamar Deluxe',
    deskripsi: 'Kamar nyaman dengan tempat tidur queen dan sarapan.',
    hargaPerMalam: 650000,
    kapasitasTamu: 2,
  ),
  HotelRoom(
    id: 'room-family',
    nama: 'Kamar Family',
    deskripsi: 'Kamar luas untuk keluarga dengan dua tempat tidur.',
    hargaPerMalam: 950000,
    kapasitasTamu: 4,
  ),
  HotelRoom(
    id: 'room-suite',
    nama: 'Suite',
    deskripsi: 'Suite dengan ruang duduk dan pemandangan kota.',
    hargaPerMalam: 1500000,
    kapasitasTamu: 3,
  ),
];
