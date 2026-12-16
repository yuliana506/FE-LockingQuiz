/// Waktu dari server: berformat ISO (dengan zona) atau 'Y-m-d H:i:s' (waktu setempat).
DateTime? bacaWaktu(dynamic nilai) {
  if (nilai is! String || nilai.isEmpty) return null;
  return DateTime.tryParse(nilai)?.toLocal();
}