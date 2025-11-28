import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/item_model.dart';
import '../view_models/items_vm.dart';

class ItemDetailView extends StatelessWidget {
  final item = Get.arguments as ItemModel;
  final titleC = TextEditingController();
  final descC = TextEditingController();

  ItemDetailView() {
    titleC.text = item.title;
    descC.text = item.description;
  }

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<ItemsViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text('Edit Item')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: titleC, decoration: InputDecoration(labelText: 'Title')),
            TextField(controller: descC, decoration: InputDecoration(labelText: 'Description')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {
              vm.updateItem(item.id, titleC.text, descC.text);
              Get.back();
            }, child: Text('Save')),
          ],
        ),
      ),
    );
  }
}
