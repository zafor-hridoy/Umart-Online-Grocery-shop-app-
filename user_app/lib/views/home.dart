import 'package:flutter/material.dart';
import 'package:user_app/containers/category_container.dart';
import 'package:user_app/containers/discount_container.dart';
import 'package:user_app/containers/home_page_maker_container.dart';
import 'package:user_app/containers/promo_container.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Best Deals",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          
        ),
        scrolledUnderElevation: 0,
        forceMaterialTransparency: true,
      ),
      backgroundColor: Colors.white30,
      body: SingleChildScrollView(
        child: Column(
          children: [
            PromoContainer(),
            DiscountContainer(),
            CategoryContainer(),

            HomePageMakerContainer(),
          ],
        ),
      ),
    );
  }
}
