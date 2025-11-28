import 'package:get/get.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';
import 'views/item_detail_view.dart';
import 'view_models/auth_vm.dart';
import 'view_models/items_vm.dart';

class AppRoutes {
  static const login = '/';
  static const home = '/home';
  static const detail = '/detail';
}

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => LoginView(), binding: BindingsBuilder(() {
      Get.put(AuthViewModel());
    })),
    GetPage(name: AppRoutes.home, page: () => HomeView(), binding: BindingsBuilder(() {
      Get.put(ItemsViewModel());
    })),
    GetPage(name: AppRoutes.detail, page: () => ItemDetailView()),
  ];
}
