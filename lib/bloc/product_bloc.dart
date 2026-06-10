import 'package:flutter/material.dart';
import 'package:self_learning1/bloc/product_bloc.dart';
import 'package:self_learning1/bloc/product_event.dart';
import 'package:self_learning1/bloc/product_model.dart';
import 'package:self_learning1/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {

        List<ProductModel> products = [];


  ProductBloc() : super(ProductIniialize()) {
        // Product may be that will call on event as loaded / add / delete

        on<LoadProduct>(_loadProduct);
        on<AddProduct>(_addProduct);
        on<DeleteProduct>(_deleteProduct);

    }


            // lOAD Products
  Future<void> _loadProduct(LoadProduct event, Emitter<ProductState> emit)async{
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? data = await prefs.getString('products');

          if(data != null){
              products = ProductModel.decode(data);
          }

          emit(ProductLoaded(products));

  }


      // Add Product

      Future<void> _addProduct(AddProduct event, Emitter<ProductState>emit)async{

              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.setString('products', ProductModel.encode(products));


              products.add(
                  ProductModel(
                      name: event.name,
                      price: event.price.toString(),
                    ),

              );

                    
            emit(ProductLoaded(List.from(products)));

      }


            // delete Products
            Future<void> _deleteProduct(DeleteProduct event , Emitter<ProductState> emit)async{
                  SharedPreferences prefs = await SharedPreferences.getInstance();

                  await prefs.setString('products', ProductModel.encode(products));

              products.removeAt(event.index);   // delete succesfully of index

              emit(ProductLoaded(List.from(products)));

            }
} 