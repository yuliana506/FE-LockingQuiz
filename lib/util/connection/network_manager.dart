import 'dart:async';


import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;

  @override
  void onInit() {
    super.onInit();
    // Inisialisasi status koneksi awal tanpa memunculkan UI SnackBar dulu
    _initConnectivity();
    
    // Listen perubahan koneksi setelahnya
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
  }

  // Cek koneksi awal saat controller pertama di-bind
  Future<void> _initConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _connectionStatus.value = result.isNotEmpty ? result.first : ConnectivityResult.none;
    } on PlatformException catch (_) {
      _connectionStatus.value = ConnectivityResult.none;
    }
  }

  // Update status koneksi dari stream
  Future<void> _updateConnectionStatus(List<ConnectivityResult> result) async {
    final status = result.isNotEmpty ? result.first : ConnectivityResult.none;

    // Hanya tampilkan snackbar JIKA koneksi berubah menjadi NONE dan memang sebelumnya bukan NONE
    // Ini mencegah snackbar muncul mendadak saat splash screen rilis
    if (status == ConnectivityResult.none && _connectionStatus.value != ConnectivityResult.none) {
      CLoaders.warningSnackbar(title: 'No Internet Connection');
    }

    _connectionStatus.value = status;
  }

  // Method helper untuk mengecek apakah terhubung ke internet
  Future<bool> isConnected() async {
    try {
      final result = await _connectivity.checkConnectivity();
      if (result.contains(ConnectivityResult.none) || result.isEmpty) {
        return false;
      } else {
        return true;
      }
    } on PlatformException catch (_) {
      return false;
    }
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}