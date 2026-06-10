import 'package:flutter/material.dart';
import 'package:self_learning1/bloc/product_bloc.dart';
import 'package:self_learning1/bloc/product_event.dart';
import 'package:self_learning1/bloc/product_model.dart';
import 'package:self_learning1/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScreenPage extends StatelessWidget {
  ScreenPage({super.key});

  final nameController = TextEditingController();
  final priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Product List",
          style: TextStyle(fontSize: 30, color: Colors.black),
        ),
      ),

      /// main ui
      body: Column(
        children: [
          SizedBox(height: 25),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: "Enter name",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),

          SizedBox(height: 15),
          TextField(
            controller: priceController,
            decoration: InputDecoration(
              hintText: "Enter Price",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),

          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              context.read<ProductBloc>().add(
                AddProduct(
                  nameController.text,
                  double.parse(priceController.text),
                ),
              );

              nameController.clear();
              priceController.clear();
            },
            child: Text("Add Products"),
          ),

          Expanded(
            // using to BlocBuilder for update State
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                // State will be update
                if (state is ProductLoaded) {
                  return ListView.builder(
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final product = state.products[index];

                      return ListTile(
                        title: Text("${product.name}"),

                        subtitle: Text("${product.price}"),

                        trailing: IconButton(
                          onPressed: () {
                            context.read<ProductBloc>().add(
                              DeleteProduct(index),
                            );
                          },
                          icon: Icon(Icons.delete),
                        ),
                      );
                    },
                  );
                }

                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }
}
