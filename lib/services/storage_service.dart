import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';

class StorageService extends GetxService {
  final Logger _logger = Logger();
  late GetStorage _storage;

  Future<StorageService> init() async {
    await GetStorage.init();
    _storage = GetStorage();
    _logger.i("StorageService initialized");
    return this;
  }

  // Keys
  static const String keyProfileStep = 'profile_step';
  static const String keyIsProfileInProgress = 'is_profile_in_progress';

  // Methods
  void saveProfileStep(int step) {
    _storage.write(keyProfileStep, step);
    _storage.write(keyIsProfileInProgress, true);
  }

  bool isProfileInProgress() {
    return _storage.read(keyIsProfileInProgress) ?? false;
  }

  void clearProfileProgress() {
    _storage.remove(keyProfileStep);
    _storage.write(keyIsProfileInProgress, false);
  }
}
