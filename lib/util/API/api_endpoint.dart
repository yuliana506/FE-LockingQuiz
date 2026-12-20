/// Daftar endpoint API (Laravel).
/// Mengikuti pola yang sudah dipakai di LoginController:
///   ApiEndpoint.baseUrl + ApiEndpoint.auth.login
///
/// Pemakaian endpoint biodata:
///   ApiEndpoint.baseUrl + ApiEndpoint.biodata.mulai
///   ApiEndpoint.baseUrl + ApiEndpoint.biodata.nama(id)
class ApiEndpoint {
  ApiEndpoint._();

  // Ganti sesuai server. Route Laravel ada di routes/api.php,
  // jadi otomatis berawalan /api.
  // Emulator Android : http://10.0.2.2:8000/api
  // HP fisik (satu WiFi): http://IP_KOMPUTER:8000/api
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  // static const String baseUrl = 'http://127.0.0.1:8000/api';

  static final AuthEndpoint auth = AuthEndpoint();
  static final BiodataEndpoint biodata = BiodataEndpoint();
  static final ProfileEndpoint profile = ProfileEndpoint();
  static final KuisEndpoint kuis = KuisEndpoint();
}

class AuthEndpoint {
  final String register = '/register';
  final String login = '/login';
  final String me = '/me';
  final String logout = '/logout';
  final String forgotPassword = '/forgot-password';
  final String resendOtp = '/resend-otp';
  final String verifyOtp = '/verify-otp';
  final String resetPassword = '/reset-password';
}

class BiodataEndpoint {
  // Data pilihan untuk layar onboarding
  final String jurusan = '/jurusan';
  final String tingkatKelas = '/tingkat-kelas';

  // POST: tombol "Mulai", membuat data siswa baru
  final String mulai = '/biodata';

  // GET: ambil biodata
  String show(int id) => '/biodata/$id';

  // PUT: simpan per langkah
  String nama(int id) => '/biodata/$id/nama';
  String nis(int id) => '/biodata/$id/nis';
  String simpanJurusan(int id) => '/biodata/$id/jurusan';
  String simpanTingkat(int id) => '/biodata/$id/tingkat';

  // GET: daftar rombel, PUT: simpan rombel
  String kelas(int id) => '/biodata/$id/kelas';
}

class ProfileEndpoint {
  final String show = '/profile';
  final String update = '/profile';
  final String password = '/profile/password'; // belum dipakai di UI
  final String foto = '/profile/foto';
}

class KuisEndpoint {
  final String daftarMapel = '/siswa/mapel';
  final String daftarKuis = '/siswa/quizzes';
  final String riwayat = '/siswa/riwayat';

  String detailKuis(int kuisId) => '/siswa/quizzes/$kuisId';
  String mulaiPercobaan(int kuisId) => '/siswa/quizzes/$kuisId/attempts';
  String percobaan(int percobaanId) => '/siswa/attempts/$percobaanId';
  String simpanJawaban(int percobaanId) => '/siswa/attempts/$percobaanId/answers';
  String kumpulkan(int percobaanId) => '/siswa/attempts/$percobaanId/submit';
  String hasil(int percobaanId) => '/siswa/attempts/$percobaanId/result';
  String pembahasan(int percobaanId) => '/siswa/attempts/$percobaanId/review';
  String pelanggaran(int percobaanId) => '/siswa/attempts/$percobaanId/violations';
  final String tebusToken = '/unlock-token/redeem';
}