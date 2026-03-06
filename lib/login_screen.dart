import 'package:flutter/material.dart';
import 'package:device_frame/device_frame.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF192C3D),
        body: Center(
          child: SizedBox(
            width: 380,
            height: 820,
            child: DeviceFrame(
              device: Devices.ios.iPhone15Pro,
              isFrameVisible: true,
              orientation: Orientation.portrait,
              screen: const LoginScreen(),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  bool showEmail = false;
  bool showPassword = false;
  bool showForgot = false;
  bool showButtons = false;

  late final AnimationController _carController;
  late final Animation<double> _carAnimation;

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();

    // Animation للعربية
    _carController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _carAnimation = Tween<double>(begin: -100, end: 0).animate(
      CurvedAnimation(parent: _carController, curve: Curves.easeOut),
    );

    // بداية الانيميشن بعد build
    Future.delayed(const Duration(milliseconds: 300), () {
      _carController.forward();
      setState(() => showEmail = true);
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() => showPassword = true);
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      setState(() => showForgot = true);
    });
    Future.delayed(const Duration(milliseconds: 1200), () {
      setState(() => showButtons = true);
    });
  }

  @override
  void dispose() {
    _carController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFF00D5BE);
    const Color secondary = Color(0xFF14B8A6);
    const Color labelColor = Color(0xFFDDDDDD);

    return Scaffold(
      backgroundColor: const Color(0xFF192C3D),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: 820, // ثابت على حجم الشاشة داخل DeviceFrame
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // العربية تتحرك
                  AnimatedBuilder(
                    animation: _carAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _carAnimation.value),
                        child: Stack(
                          alignment: Alignment.center,
                          children: const [
                            Icon(Icons.local_shipping_rounded,
                                size: 70, color: primary),
                            Icon(Icons.local_shipping_rounded,
                                size: 58, color: Color(0xFF192C3D)),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "TruckMate",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white),
                  ),

                  const SizedBox(height: 4),
                  Text(
                    "Smart Logistics App",
                    style: TextStyle(
                        fontSize: 24, color: Colors.white.withOpacity(0.65)),
                  ),

                  const Spacer(flex: 3),

                  // Email
                  AnimatedOpacity(
                    opacity: showEmail ? 1 : 0,
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Email",
                          style: TextStyle(
                              color: labelColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          style: const TextStyle(color: Colors.white),
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: "driver@truckmate.com",
                            hintStyle:
                                TextStyle(color: Colors.white.withOpacity(0.45)),
                            prefixIcon:
                                const Icon(Icons.email_outlined, color: primary),
                            filled: true,
                            fillColor: const Color(0xFF141A2E),
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: primary, width: 1.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),
                  // Password
                  AnimatedOpacity(
                    opacity: showPassword ? 1 : 0,
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Password",
                          style: TextStyle(
                              color: labelColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          obscureText: _obscurePassword,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Enter your password",
                            hintStyle: TextStyle(
                                color: Colors.white.withOpacity(0.45)),
                            prefixIcon:
                                const Icon(Icons.lock_outline, color: primary),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: primary,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            filled: true,
                            fillColor: const Color(0xFF141A2E),
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 16),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: primary, width: 1.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Forgot
                  AnimatedOpacity(
                    opacity: showForgot ? 1 : 0,
                    duration: const Duration(milliseconds: 500),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot password?",
                          style: TextStyle(color: primary, fontSize: 14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),
                  // Buttons
                  AnimatedOpacity(
                    opacity: showButtons ? 1 : 0,
                    duration: const Duration(milliseconds: 500),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 52,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [primary, secondary],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: primary.withOpacity(0.35),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                                child: Divider(
                                    color: Colors.white.withOpacity(0.25))),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                "or",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 14),
                              ),
                            ),
                            Expanded(
                                child: Divider(
                                    color: Colors.white.withOpacity(0.25))),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          height: 52,
                          decoration: BoxDecoration(
                            border: Border.all(color: primary, width: 1.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: BorderSide.none,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text(
                              "Create Account",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 2),
                  Text(
                    "© 2025 TruckMate",
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.35), fontSize: 13),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}