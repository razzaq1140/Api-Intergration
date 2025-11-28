import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/item_model.dart';

class ItemsViewModel extends GetxController {
  final api = ApiService();
  var items = <ItemModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchItems();
  }

  Future<void> fetchItems() async {
    try {
      isLoading.value = true;
      final res = await api.getItems();
      items.assignAll(res);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addItem(String title, String desc) async {
    try {
      final newItem = await api.createItem(title, desc);
      items.add(newItem);
    } catch (e) {
      Get.snackbar('Create error', e.toString());
    }
  }

  Future<void> updateItem(int id, String title, String desc) async {
    try {
      final updated = await api.updateItem(id, title, desc);
      final idx = items.indexWhere((e) => e.id == id);
      if (idx != -1) items[idx] = updated;
    } catch (e) {
      Get.snackbar('Update error', e.toString());
    }
  }

  Future<void> deleteItem(int id) async {
    try {
      await api.deleteItem(id);
      items.removeWhere((e) => e.id == id);
    } catch (e) {
      Get.snackbar('Delete error', e.toString());
    }
  }

  Future<void> logout() async {
    await api.logout();
    Get.offAllNamed('/');
  }
}
