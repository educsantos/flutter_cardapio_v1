import 'package:flutter/material.dart';
import 'repositories/menu_repository.dart';
import 'models/product.dart';

void main() => runApp(const MaterialApp(home: MenuPage()));

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Injeção de dependência manual (KISS)
    final IMenuRepository repository = MockMenuRepository();

    return Scaffold(
      appBar: AppBar(title: const Text("Cardápio Digital"), backgroundColor: Colors.redAccent),
      body: FutureBuilder<List<Product>>(
        future: repository.getProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) 
            return const Center(child: CircularProgressIndicator());
          
          return ListView.builder(
            itemCount: snapshot.data?.length ?? 0,
            itemBuilder: (context, i) {
              final item = snapshot.data![i];
              return ListTile(
                title: Text(item.name),
                trailing: Text("R\$ ${item.price.toStringAsFixed(2)}"),
                leading: const Icon(Icons.fastfood),
              );
            },
          );
        },
      ),
    );
  }
}