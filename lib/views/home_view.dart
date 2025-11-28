import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view_models/items_vm.dart';
import '../app_module.dart';

class HomeView extends StatelessWidget {
  final vm = Get.find<ItemsViewModel>();
  final titleC = TextEditingController();
  final descC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home - Items'),
        actions: [
          IconButton(icon: Icon(Icons.logout), onPressed: vm.logout),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(child: TextField(controller: titleC, decoration: InputDecoration(hintText: 'Title'))),
                SizedBox(width: 8),
                Expanded(child: TextField(controller: descC, decoration: InputDecoration(hintText: 'Description'))),
                IconButton(icon: Icon(Icons.add), onPressed: () {
                  if (titleC.text.isNotEmpty) {
                    vm.addItem(titleC.text, descC.text);
                    titleC.clear(); descC.clear();
                  }
                })
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (vm.isLoading.value) return Center(child: CircularProgressIndicator());
              return ListView.builder(
                itemCount: vm.items.length,
                itemBuilder: (_, i) {
                  final item = vm.items[i];
                  return ListTile(
                    title: Text(item.title),
                    subtitle: Text(item.description),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(icon: Icon(Icons.edit), onPressed: () {
                        // navigate to detail with item
                        Get.toNamed(AppRoutes.detail, arguments: item);
                      }),
                      IconButton(icon: Icon(Icons.delete), onPressed: () => vm.deleteItem(item.id)),
                    ]),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
