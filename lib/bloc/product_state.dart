import 'package:flutter/material.dart';
import 'package:self_learning1/bloc/product_bloc.dart';
import 'package:self_learning1/bloc/product_event.dart';
import 'package:self_learning1/bloc/product_model.dart';
import 'package:self_learning1/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';


abstract class ProductState{}

class ProductIniialize extends ProductState{}
class ProductLoaded extends ProductState{
      List<ProductModel> products;

      ProductLoaded(this.products);

      
}