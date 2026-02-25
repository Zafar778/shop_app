import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled24/product_model.dart';
import 'package:untitled24/mock_data.dart';
import 'package:untitled24/category.dart';

import '../order_page.dart';
class HomeProvider extends ChangeNotifier{
  int orderNumber = 0;
  List<Category> categories = [];

  HomeProvider(){
    getAllCategories();
  }

  void onTapBasket({required BuildContext context}){
    Navigator.push(context, MaterialPageRoute(builder: (context)=>const OrderPage()));
  }

  void getAllCategories(){
    categories = categoriesMock.map((category)=>Category.fromJson(category)).toList();
    final List<Category> items = [];

    for(int i = 0;i<categories.length;i++){
      final product = productsMock.where((product)=>product["categoryId"]==categories[i].id)
          .map((product)=>Product.fromJson(product)).toList();
      items.add(categories[i].copyWith(products: product));
    }
    categories = items;
  }

  int getGridSize(Category category){
    if(category.products.length>=4){
      return 4;
    }else{
      return category.products.length;
    }
  }
}