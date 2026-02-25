import 'package:flutter/material.dart';
import 'package:untitled24/order_model.dart';
import 'package:untitled24/product_model.dart';
import 'package:untitled24/product_page.dart';
import 'package:untitled24/orders_model.dart';

import '../mock_data.dart';

class OrderProvider extends ChangeNotifier{
  OrdersModel orders = OrdersModel(id: "01", orders: [], createTime: "", total: 0.0);
  int orderNumber = 0;
  bool aniqla = false;

  void addToCart(Product product,[int quantity = 1]){
    double total = (quantity*product.price).toDouble();
    Order order = Order(product: product, quantity: quantity, total: total);
    if(orders.orders.isNotEmpty){
      orders.orders.add(order);
      orders.createTime = DateTime.now().toString();
      orders.total+=order.total;
    }else{
      orders = OrdersModel(id: "01", orders: [order], createTime: DateTime.now().toString(), total: order.total);
    }

    orderNumber = orders.orders.length;
    notifyListeners();
  }

  void removeToCart(Product product, {int quantity = 1}) {
    double total = (quantity * product.price).toDouble();
    Order order = Order(product: product, quantity: quantity, total: total);
    orders.orders.remove(order);
    orders.updateTime = DateTime.now().toString();
    orders.total -= order.total;

    orderNumber = orders.orders.length;
    notifyListeners();
  }

  void removeOrder(int index){
    orders.total-=orders.orders[index].total;
    orders.orders.removeAt(index);
    notifyListeners();
  }
  void like(int index){
    if(productsMock[index]['isFavorite'] == false) {
      productsMock[index]['isFavorite'] = true;
      aniqla = false;
    }else{
      productsMock[index]['isFavorite'] = false;
      aniqla = true;
    }
    notifyListeners();
  }

  bool checkProduct(Product product){
    if(orders.orders.isEmpty) return false;

    var list = orders.orders.where((order)=>order.product.id==product.id).toList();

    return list.isNotEmpty;
  }

  Order getOrder(Product product) {
    if(orders.orders.isEmpty) return Order(product: product, total: 0.0, quantity: 0);
    Order order = orders.orders.firstWhere((order) => order.product.id == product.id, orElse: () => Order(product: product, total: 0.0, quantity: 0));
    return order;
  }

  void clearOrders(){
    orders.orders.clear();
    orderNumber = 0;
    orders.total = 0;
    notifyListeners();
  }

  void plus(Order order) {
    order.quantity++;
    order.total += order.product.price;
    orders.total += order.product.price;
    int index = orders.orders.indexOf(order);
    if(index != -1) {
      orders.orders[index] = order;
    } else {
      orders.orders.add(order);
      orderNumber = orders.orders.length;
    }
    notifyListeners();
  }

  void minus(Order order) {
    if(order.quantity == 1) {
      removeToCart(order.product);
      orderNumber = orders.orders.length;
      notifyListeners();
    } else if(order.quantity > 1) {
      order.quantity--;
      order.total -= order.product.price;
      orders.total -= order.product.price;
      int index = orders.orders.indexOf(order);
      orders.orders[index] = order;
      notifyListeners();
    }
  }



}