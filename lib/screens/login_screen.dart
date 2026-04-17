// screens/login_screen.dart
// Entry screen: Phone/Email + Password + Login + Register + Guest


import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Navigate to Home (no real auth — hardcoded)
  //void _goHome() {
  //  Navigator.pushReplacement(
  //    context,
   //   MaterialPageRoute(builder: (_) => const HomeScreen()),
  //  );
  //}

  void _goHome() {
  final email = _emailController.text.trim();
  final password = _passwordController.text.trim();

  if (email.isEmpty || password.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter email and password'),
      ),
    );
    return;
  }

  // Fake validation 
  if (password.length < 4) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password must be at least 4 characters'),
      ),
    );
    return;
  }

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const HomeScreen()),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),

              // ── Globe Logo ─────────────────────────────────────────────────
              _buildLogo(),

              const SizedBox(height: 24),

              // ── Welcome Title ──────────────────────────────────────────────
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 24, color: Colors.black87),
                  children: [
                    TextSpan(
                      text: 'Welcome to ',
                      style: TextStyle(fontWeight: FontWeight.w400),
                    ),
                    TextSpan(
                      text: 'LuckyDraw',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1565C0),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // ── Phone / Email Field ────────────────────────────────────────
              _buildTextField(
                controller: _emailController,
                hint: 'Phone or Email',
                icon: Icons.person_outline,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 14),

              // ── Password Field ─────────────────────────────────────────────
              _buildTextField(
                controller: _passwordController,
                hint: 'Password',
                icon: Icons.lock_outline,
                obscure: _obscurePassword,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.grey,
                    size: 20,
                  ),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),

              const SizedBox(height: 22),

              // ── Login Button ───────────────────────────────────────────────
              _buildPrimaryButton(
                label: 'Login',
                onTap: _goHome,
                color: const Color(0xFF1565C0),
              ),

              const SizedBox(height: 12),

              // ── Register Button ────────────────────────────────────────────
              _buildOutlineButton(
                label: 'Register',
                onTap: _goHome, // Same destination for simplicity
              ),

              const SizedBox(height: 24),

              const Divider(
                  color: Color(0xFFE0E0E0),
                  thickness: 1,
                  indent: 60,
                  endIndent: 60,
              ),

              const SizedBox(height: 16),

              // ── Forgot Password ────────────────────────────────────────────
              GestureDetector(
                onTap: () {}, // No-op (no backend)
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ── Continue as Guest ──────────────────────────────────────────
             SizedBox(
                    width: 220,
                    child: _buildOutlineButton(
                      label: 'Continue as Guest',
                      onTap: _continueAsGuest,
                    ),
                  ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helper Widgets ─────────────────────────────────────────────────────────

  /// Blue/white gradient globe icon — matches the reference image logo
  Widget _buildLogo() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF42A5F5), Color(0xFF1565C0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1565C0).withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
  padding: const EdgeInsets.all(1),
  child: Image.asset(
    'assets/images/logo.png',
    fit: BoxFit.contain,
  ),
),
    );
  }

  /// Rounded text field with leading icon
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscure,
        style: const TextStyle(fontSize: 15, color: Colors.black87),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
          prefixIcon: Icon(icon, color: Colors.grey, size: 22),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  /// Solid blue rounded button
  Widget _buildPrimaryButton({
    required String label,
    required VoidCallback onTap,
    required Color color,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ),
    );
  }

  /// Outlined rounded button (white background, grey border)
  Widget _buildOutlineButton({
    required String label,
    required VoidCallback onTap,
    bool bold = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.black87,
          side: const BorderSide(color: Color(0xFFDDDDDD), width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  void _continueAsGuest() {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => const HomeScreen()),
  );
}


  
}
