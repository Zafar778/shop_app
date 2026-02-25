import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled24/category.dart';
import 'package:untitled24/order_provider.dart';
import 'package:provider/provider.dart';

import '../product_model.dart';
import '../detail_page.dart';
import '../favorite_provider.dart';
import '../home_provider.dart';
import '../product_page.dart';

class CategoryView extends StatelessWidget {
  final Category category;

  const CategoryView({super.key, required this.category});

  void openDetailPage({
    required BuildContext context,
    required Product product,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailPage(product: product)),
    );
  }

  void openProductsPage({required BuildContext context, required String id}) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProductsPage(categoryId: id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context, listen: false);
    final fav = context.watch<FavoriteProvider>();
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${category.icon} ${category.name}",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap:
                    () => openProductsPage(context: context, id: category.id),
                child: const Text(
                  "See all",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 325,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: homeProvider.getGridSize(category),
              itemBuilder: (context, index) {
                Product product = category.products[index];
                return AspectRatio(
                  aspectRatio: 3 / 5,
                  child: Card(
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 16,
                            child: GestureDetector(
                              onTap:
                                  () => openDetailPage(
                                context: context,
                                product: product,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage(product.images[0]),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.topRight,
                                        child: Container(
                                          height: 40,
                                          width: 40,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade200,
                                            borderRadius: BorderRadius.circular(
                                              25,
                                            ),
                                          ),
                                          child: IconButton(
                                            icon: Icon(
                                              fav.isFavorite(product.id) ? Icons.favorite : CupertinoIcons.heart,
                                              color: fav.isFavorite(product.id) ? Colors.red : Colors.black,
                                              size: 27.5,
                                            ),
                                            onPressed: () => context.read<FavoriteProvider>().toggle(product.id),
                                          ),
                                        ),
                                      ),
                                    ),
                                    product.discount != null
                                        ? Expanded(
                                      child: Align(
                                        alignment: Alignment.bottomLeft,
                                        child: Container(
                                          padding: const EdgeInsets.all(5),
                                          transform: Matrix4.rotationZ(
                                            -pi / 20,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            borderRadius:
                                            BorderRadius.circular(7.5),
                                          ),
                                          child: Text(
                                            "-${product.discount! * 100} %",
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                        : const SizedBox.shrink(),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // #title
                          Expanded(
                            flex: 4,
                            child: Text(
                              "${product.title} ${product.companyName}",
                              maxLines: 2,
                            ),
                          ),
                          // #price
                          Expanded(
                            flex: 4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                (product.discount != null)
                                    ? Text(
                                  "${product.price} sum",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                  textAlign: TextAlign.center,
                                )
                                    : const SizedBox.shrink(),
                                Text(
                                  "${product.discount != null ? (product.price - product.price * product.discount!) : product.price} sum",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color:
                                    product.discount != null
                                        ? Colors.red
                                        : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            flex: 4,
                            child: Padding(
                              padding: EdgeInsets.only(top: 5),
                              child: Consumer<OrderProvider>(
                                builder: (context, provider, child) {
                                  bool isBooking = provider.checkProduct(
                                    product,
                                  );
                                  return ElevatedButton(
                                    onPressed: () {
                                      if (isBooking) {
                                        provider.removeToCart(product);
                                      } else {
                                        provider.addToCart(product);
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                      isBooking
                                          ? Colors.red.shade600
                                          : Colors.green.shade600,
                                      elevation: 0,
                                      minimumSize: const Size(
                                        double.infinity,
                                        30,
                                      ),
                                    ),
                                    child: Text(
                                      "${!isBooking ? "Add" : "Remove"} to cart",
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}