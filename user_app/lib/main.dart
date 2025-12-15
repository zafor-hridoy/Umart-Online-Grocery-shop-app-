import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:user_app/controllers/auth_service.dart';
import 'package:user_app/firebase_options.dart';
import 'package:user_app/providers/cart_provider.dart';
import 'package:user_app/providers/user_provider.dart';
import 'package:user_app/views/cart_page.dart';
import 'package:user_app/views/checkout_page.dart';
import 'package:user_app/views/discount_page.dart';
import 'package:user_app/views/home.dart';
import 'package:user_app/views/home_nav.dart';
import 'package:user_app/views/login.dart';
import 'package:user_app/views/orders_page.dart';
import 'package:user_app/views/signup.dart';
import 'package:user_app/views/specific_products.dart';
import 'package:user_app/views/update_profile.dart';
import 'package:user_app/views/view_product.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await dotenv.load(fileName: ".env");
  Stripe.publishableKey = dotenv.env["STRIPE_PUBLISH_KEY"]!;
  Stripe.merchantIdentifier = 'merchant.flutter.stripe.test';
  Stripe.urlScheme = 'flutterstripe';
  await Stripe.instance.applySettings();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'User App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        routes: {
          "/":
              (context) => AnimatedSplashScreen(
                splash: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset('assets/animation(1).json', height: 300),
                      SizedBox(height: 20),
                      DefaultTextStyle(
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        child: AnimatedTextKit(
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'Umart Grocery',
                              speed: Duration(milliseconds: 100),
                            ),
                          ],
                          totalRepeatCount: 1,
                        ),
                      ),
                      SizedBox(height: 8),
                      DefaultTextStyle(
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        child: AnimatedTextKit(
                          animatedTexts: [
                            TypewriterAnimatedText(
                              'The Grocery Store in your Pocket',
                              speed: Duration(milliseconds: 100),
                            ),
                          ],
                          totalRepeatCount: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                nextScreen: CheckUser(),
                splashIconSize: 450,
                backgroundColor: Color(0xFFCFDFEA),

                duration: 4000,
              ),
          "/login": (context) => LoginPage(),
          "/home": (context) => HomeNav(),
          "/signup": (context) => SignupPage(),
          "/update_profile": (context) => UpdateProfile(),
          "/discount": (context) => DiscountPage(),
          "/specific": (context) => SpecificProducts(),
          "/view_product": (context) => ViewProduct(),
          "/cart": (context) => CartPage(),
          "/checkout": (context) => CheckoutPage(),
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
