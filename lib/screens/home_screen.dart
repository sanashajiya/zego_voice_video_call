import 'package:flutter/material.dart';
import 'package:voice_vedio_call/screens/voice_call_screen.dart';
import 'package:voice_vedio_call/screens/video_call_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _userIDController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _callIDController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Set default values for demo
    _userIDController.text = 'user_${DateTime.now().millisecondsSinceEpoch}';
    _userNameController.text = 'User ${DateTime.now().millisecondsSinceEpoch % 10000}';
    _callIDController.text = 'call_${DateTime.now().millisecondsSinceEpoch}';
  }

  @override
  void dispose() {
    _userIDController.dispose();
    _userNameController.dispose();
    _callIDController.dispose();
    super.dispose();
  }

  void _startVoiceCall() {
    if (_validateInputs()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VoiceCallScreen(
            userID: _userIDController.text.trim(),
            userName: _userNameController.text.trim(),
            callID: _callIDController.text.trim(),
          ),
        ),
      );
    }
  }

  void _startVideoCall() {
    if (_validateInputs()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => VideoCallScreen(
            userID: _userIDController.text.trim(),
            userName: _userNameController.text.trim(),
            callID: _callIDController.text.trim(),
          ),
        ),
      );
    }
  }

  bool _validateInputs() {
    if (_userIDController.text.trim().isEmpty) {
      _showError('Please enter a User ID');
      return false;
    }
    if (_userNameController.text.trim().isEmpty) {
      _showError('Please enter a User Name');
      return false;
    }
    if (_callIDController.text.trim().isEmpty) {
      _showError('Please enter a Call ID');
      return false;
    }
    return true;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade50,
              Colors.purple.shade50,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                // App Icon/Logo
                Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade400, Colors.purple.shade400],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.videocam,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 40),
                // Title
                const Text(
                  'Voice & Video Call',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Powered by ZEGOCLOUD',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                // Input Fields
                _buildInputField(
                  controller: _userIDController,
                  label: 'User ID',
                  icon: Icons.person,
                  hint: 'Enter your user ID',
                ),
                const SizedBox(height: 16),
                _buildInputField(
                  controller: _userNameController,
                  label: 'User Name',
                  icon: Icons.badge,
                  hint: 'Enter your name',
                ),
                const SizedBox(height: 16),
                _buildInputField(
                  controller: _callIDController,
                  label: 'Call ID',
                  icon: Icons.call,
                  hint: 'Enter call ID',
                ),
                const SizedBox(height: 40),
                // Voice Call Button
                _buildCallButton(
                  onPressed: _startVoiceCall,
                  icon: Icons.phone,
                  label: 'Start Voice Call',
                  color: Colors.green,
                ),
                const SizedBox(height: 16),
                // Video Call Button
                _buildCallButton(
                  onPressed: _startVideoCall,
                  icon: Icons.videocam,
                  label: 'Start Video Call',
                  color: Colors.blue,
                ),
                const SizedBox(height: 24),
                // Info Text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    'Note: Use the same Call ID on both devices to connect',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: Colors.blue.shade400),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.blue.shade400, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCallButton({
    required VoidCallback onPressed,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.8)],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

