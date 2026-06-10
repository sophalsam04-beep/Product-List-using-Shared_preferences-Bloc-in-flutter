import 'package:flutter/material.dart';
import 'package:self_learning1/bloc/product_bloc.dart';
import 'package:self_learning1/bloc/product_event.dart';
import 'package:self_learning1/bloc/product_model.dart';
import 'package:self_learning1/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';


abstract class ProductEvent{}

class LoadProduct extends ProductEvent{}
class AddProduct extends ProductEvent{
      final String name;
      final double price;

      AddProduct(this.name,this.price);


}


class DeleteProduct extends ProductEvent{
      final int index;


    DeleteProduct(this.index);


    
}