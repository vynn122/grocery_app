import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/controller/product_controller.dart';
import 'package:grocery_app/widget/cart_item_widget.dart';
import 'package:grocery_app/constants/constant.dart';
import 'package:grocery_app/widget/loading-widget/loading_gird_widget.dart';
import 'package:grocery_app/widget/loading-widget/product_shimmer.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final ProductController productController = Get.put(ProductController());

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      productController.fetchProducts();
    });

    // Infinite scroll listener
    productController.scrollController.addListener(() {
      if (productController.scrollController.position.pixels >=
              productController.scrollController.position.maxScrollExtent - 200 &&
          !productController.isProductsLoading.value &&
          productController.hasMore.value) {
        productController.fetchProducts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Product",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        final products = productController.products;

        if (productController.isProductsLoading.value && products.isEmpty) {
          return const ProductShimmer(itemCount: 6);
          // return const LoadingGridWidget();
        }

        if (products.isEmpty) {
          return const Center(child: Text("No products found."));
        }

        return RefreshIndicator(
          onRefresh: () async {
            await productController.fetchProducts(refresh: true);
          },
          child: GridView.builder(
            controller: productController.scrollController,
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.6,
            ),
            itemCount: products.length + (productController.hasMore.value ? 2 : 0),
            itemBuilder: (context, index) {
              if (index >= products.length) {
                return const ProductShimmer();
                // return const LoadingGridWidget();
              }

              final product = products[index];
              return CartItemWidget(product: product);
            },
          ),
        );
      }),
    );
  }
}
