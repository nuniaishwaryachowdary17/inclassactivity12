import 'dart:math';
import 'package:flutter/material.dart';
import 'dart:ui';

void main() => runApp(const BlossomApp());

class BlossomApp extends StatelessWidget {
  const BlossomApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blossom Signup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Nunito',
        colorSchemeSeed: Colors.pinkAccent,
        useMaterial3: true,
      ),
      home: const SignupScreen(),
    );
  }
}

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _pwd = TextEditingController();
  final _confirm = TextEditingController();
  String? _avatar;
  final List<String> avatars = ['🐰', '🐻', '🐥', '🐱', '🦄'];

  void _submit() {
    if (_formKey.currentState!.validate() && _avatar != null) {
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 800),
          pageBuilder: (_, __, ___) =>
              WelcomeScreen(name: _name.text, avatar: _avatar!),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please pick an avatar 🐰")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const _BlossomBackground(),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: 350,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Welcome to Blossom 🌸",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _field("Full Name", _name),
                        _field("Email", _email),
                        _field("Password", _pwd, obscure: true),
                        _field("Confirm Password", _confirm, obscure: true),
                        const SizedBox(height: 16),
                        const Text(
                          "Pick your cute avatar ✨",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          children: avatars.map((a) {
                            final selected = _avatar == a;
                            return GestureDetector(
                              onTap: () => setState(() => _avatar = a),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: selected
                                      ? Colors.pinkAccent.withOpacity(0.3)
                                      : Colors.white,
                                  border: Border.all(
                                    color: selected
                                        ? Colors.pink
                                        : Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                                child: Text(
                                  a,
                                  style: const TextStyle(fontSize: 28),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 60,
                              vertical: 14,
                            ),
                            backgroundColor: Colors.pinkAccent,
                            shape: const StadiumBorder(),
                            elevation: 8,
                          ),
                          child: const Text(
                            "Sign up 🌷",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController c, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (v) => v!.isEmpty ? "Enter $label" : null,
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  final String name;
  final String avatar;
  const WelcomeScreen({super.key, required this.name, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD6E8),
      body: Stack(
        children: [
          const _BlossomBackground(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(avatar, style: const TextStyle(fontSize: 80)),
                Text(
                  "Hi $name!",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "You’re blooming beautifully 🌸",
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.pinkAccent,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text("Back to signup"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Floating petal background painter
class _BlossomBackground extends StatefulWidget {
  const _BlossomBackground();
  @override
  State<_BlossomBackground> createState() => _BlossomBackgroundState();
}

class _BlossomBackgroundState extends State<_BlossomBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  final Random _r = Random();
  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 20))
      ..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        return CustomPaint(
          painter: _PetalPainter(_r, _c.value),
          child: Container(),
        );
      },
    );
  }
}

class _PetalPainter extends CustomPainter {
  final Random r;
  final double t;
  _PetalPainter(this.r, this.t);
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.pinkAccent.withOpacity(0.15);
    for (int i = 0; i < 25; i++) {
      final x = (i * 50 + 30 * sin(t * 2 * pi + i)) % size.width;
      final y = (t * size.height + i * 30) % size.height;
      canvas.drawCircle(Offset(x, y), 8 + 4 * sin(t * 2 * pi + i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _PetalPainter oldDelegate) => true;
}
