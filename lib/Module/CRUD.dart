import 'package:flutter/material.dart';
import 'product_controller.dart';
import 'product_model.dart';

class CRUD extends StatefulWidget {
  const CRUD({super.key});

  @override
  State<CRUD> createState() => _CRUDState();
}

class _CRUDState extends State<CRUD> {
  ProductController controller = ProductController();

  TextEditingController nameCtrl = TextEditingController();
  TextEditingController codeCtrl = TextEditingController();
  TextEditingController priceCtrl = TextEditingController();
  TextEditingController qtyCtrl = TextEditingController();

  Future<void> createNew() async {
    bool success = await controller.createProduct({
      "ProductName": nameCtrl.text,
      "ProductCode": codeCtrl.text,
      "UnitPrice": priceCtrl.text,
      "Qty": qtyCtrl.text,
    });

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Product Created Successfully!")));
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CRUD Operation"),
        backgroundColor: Colors.green,
      ),

      body: FutureBuilder(
        future: controller.readProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData) {
            return const Center(child: Text("No Data Found"));
          }

          List<ProductModel> products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, index) {
              var p = products[index];
              return Card(
                child: ListTile(
                  title: Text(p.productName),
                  subtitle: Text("Code: ${p.productCode}\nPrice: ${p.unitPrice}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await controller.deleteProduct(p.id);
                      setState(() {});
                    },
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) {
              return AlertDialog(
                title: const Text("Add Product"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Product Name")),
                    TextField(controller: codeCtrl, decoration: const InputDecoration(labelText: "Product Code")),
                    TextField(controller: priceCtrl, decoration: const InputDecoration(labelText: "Price")),
                    TextField(controller: qtyCtrl, decoration: const InputDecoration(labelText: "Quantity")),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      createNew();
                      Navigator.pop(context);
                    },
                    child: const Text("Save"),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}