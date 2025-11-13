import 'package:ecommerce_app/providers/cart_provider.dart'; // 1. Need this
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart'; // 2. Need this
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart'; // 1. ADD THIS IMPORT
import 'package:flutter/foundation.dart';

const Color kRichBlack = Color(0xFF121212); // A dark, rich black
const Color kGunmetal = Color(0xFF1E1E1E); // Our main "coffee" brown
const Color kSlateGray = Color(0xFF2E2E2E); // A lighter tan/beige
const Color kAshGray = Color(0xFFB0B0B0); // A warm, off-white background
const Color kAccentGold = Color(0xFFC6A664);
const Color kOffWhite = Color(0xFFF2F2F2);

// const Color kRichBlack = Color(0xFF1D1F24);
// const Color kBrown = Color(0xFF8B5E3C);
// const Color kLightBrown = Color(0xFFD2B48C);
// const Color kOffWhite = Color(0xFFF8F4F0);

// void main() async {
//   // 1. Preserve splash screen (Unchanged)
//   WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
//   FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
//
//   // 2. Initialize Firebase (Unchanged)
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//
//   // 3. Set web persistence (Unchanged)
//   await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
//
//   // 4. --- THIS IS THE FIX ---
//   // We manually create the CartProvider instance *before* runApp
//   final cartProvider = CartProvider();
//
//   // 5. We call our new initialize method *before* runApp
//   cartProvider.initializeAuthListener();
//
//   // 7. This is the NEW code for runApp
//   runApp(
//     // 8. We use ChangeNotifierProvider.value
//     ChangeNotifierProvider.value(
//       value: cartProvider, // 9. We provide the instance we already created
//       child: const MyApp(),
//     ),
//   );
//
//   // 10. Remove splash screen (Unchanged)
//   FlutterNativeSplash.remove();
// }

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    if (kIsWeb) {
      await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
    }

    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<CartProvider>(
            create: (_) {
              final cartProvider = CartProvider();
              cartProvider.initializeAuthListener();
              return cartProvider;
            },
          ),
        ],
        child: MyApp(),
      ),
    );
  } catch (e, stack) {
    print('Initialization error: $e');
    print(stack);
    runApp( MyApp());
  } finally {
    FlutterNativeSplash.remove();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',

      // 1. --- THIS IS THE NEW, COMPLETE THEME ---
      theme: ThemeData(
        // 2. Set the main color scheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccentGold, // Our new primary color
          brightness: Brightness.dark,
          primary: kAccentGold,
          onPrimary: Colors.black,
          secondary: kAshGray,
          background: kRichBlack, // Our new app background
        ),
        useMaterial3: true,

        // 3. Set the background color for all screens
        scaffoldBackgroundColor: kRichBlack,

        // 4. --- (FIX) APPLY THE GOOGLE FONT ---
        // This applies "Lato" to all text in the app
        textTheme: GoogleFonts.latoTextTheme(Theme.of(context).textTheme),

        // 5. --- (FIX) GLOBAL BUTTON STYLE ---
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kAccentGold, // Use our new brown
            foregroundColor: Colors.black, // Text color
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12), // Rounded corners
            ),
          ),
        ),

        // 6. --- (FIX) GLOBAL TEXT FIELD STYLE ---
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[400]!),
          ),
          labelStyle: TextStyle(color: kAshGray.withOpacity(0.8)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kAccentGold, width: 2.0),
          ),
        ),

        // 7. --- (FIX) GLOBAL CARD STYLE ---
        cardTheme: CardThemeData(
          elevation: 1, // A softer shadow
          color: kGunmetal, // Pure white cards on the off-white bg
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          // 8. This ensures the images inside the card are rounded
          clipBehavior: Clip.antiAlias,
        ),

        // 9. --- (NEW) GLOBAL APPBAR STYLE ---
        appBarTheme: const AppBarTheme(
          backgroundColor: kGunmetal, // Clean white AppBar
          foregroundColor: kOffWhite, // Black icons and text
          elevation: 0, // No shadow, modern look
          centerTitle: true,
          // titleTextStyle: GoogleFonts.lato(
          //   color: kOffWhite,
          //   fontSize: 20,
          //   fontWeight: FontWeight.w600n
          // ),
        ),
      ),

      // --- END OF NEW THEME ---
      home: const AuthWrapper(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
