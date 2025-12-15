import 'package:admin_app/Views/categories_page.dart';
import 'package:admin_app/Views/coupons.dart';
import 'package:admin_app/Views/home_page.dart';
import 'package:admin_app/Views/login.dart';
import 'package:admin_app/Views/modify_product.dart';
import 'package:admin_app/Views/modify_promo.dart';
import 'package:admin_app/Views/orders_page.dart';
import 'package:admin_app/Views/products_page.dart';
import 'package:admin_app/Views/promo_banners_page.dart';
import 'package:admin_app/Views/signup.dart';
import 'package:admin_app/Views/view_product.dart';
import 'package:admin_app/admin_provider.dart';
import 'package:admin_app/controllers/auth_service.dart';
import 'package:admin_app/firebase_options.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AdminProvider(),
      builder:
          (context, child) => MaterialApp(
            title: 'Admin App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),

            // home: AnimatedSplashScreenWidget(),
            routes: {
              // "/": (context) => AnimatedSplashScreenWidget(),
              "/":
                  (context) => AnimatedSplashScreen(
                    splash: Center(
                      child: Lottie.asset('assets/animation.json'),
                    ),
                    nextScreen: CheckUser(),
                    splashIconSize: 300,
                    backgroundColor: Color(0xFFCFDFEA),
                    duration: 4000,
                  ),

              "/login": (context) => LoginPage(),
              "/signup": (context) => SignupPage(),
              "/home": (context) => AdminHome(),
              "/category": (context) => CategoriesPage(),
              "/products": (context) => ProductsPage(),
              "/add_product": (context) => ModifyProduct(),
              "/view_product": (context) => ViewProduct(),
              "/promos": (context) => PromoBannersPage(),
              "/up_promo": (context) => ModifyPromo(),
              "/coupons": (context) => CouponsPage(),
              "/orders": (context) => OrdersPage(),
              "/view_order": (context) => ViewOrder(),
            },
          ),
    );
  }
}

class CheckUser extends StatefulWidget {
  const CheckUser({super.key});

  @override
  State<CheckUser> createState() => _CheckUserState();
}

class _CheckUserState extends State<CheckUser> {
  @override
  void initState() {
    AuthService().isLoggedIn().then((value) {
      if (value) {
        Navigator.pushReplacementNamed(context, "/home");
      } else {
        Navigator.pushReplacementNamed(context, "/login");
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
