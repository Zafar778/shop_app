import 'package:flutter/material.dart';
import 'package:untitled24/home_provider.dart';
import 'package:untitled24/order_provider.dart';
import 'package:untitled24/category_view.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (context)=>HomeProvider(),
      builder: (context,widget){
        final homeProvider = Provider.of<HomeProvider>(context,listen: false);
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(title: Text("Home", style: TextStyle(color: Colors.black)),
            actions: [
              Padding(padding: EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  onTap: (){
                    homeProvider.onTapBasket(context: context);
                  },
                  child: Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.shopping_cart,color: Colors.black,size: 35,),
                      ),
                      Container(
                        height: 20,
                        width: 20,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Consumer<OrderProvider>(builder: (_,order,_){
                          return Text(order.orderNumber.toString(),style: TextStyle(color: Colors.white),);
                        }),
                      )
                    ],
                  ),
                ),)
            ],),
          body: ListView.builder(
              padding: EdgeInsets.all(15),
              itemCount: homeProvider.categories.length,
              shrinkWrap: true,
              itemBuilder: (_,index){
                return CategoryView(category: homeProvider.categories[index]);
              }),
        );
      },);
  }
}
