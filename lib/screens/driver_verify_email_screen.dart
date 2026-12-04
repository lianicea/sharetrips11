import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/constants/app_colors.dart';

class DriverVerifyEmailScreen extends StatefulWidget {
  const DriverVerifyEmailScreen({super.key});

  @override
  State<DriverVerifyEmailScreen> createState() => _DriverVerifyEmailScreenState();
}

class _DriverVerifyEmailScreenState extends State<DriverVerifyEmailScreen> {
  // 6 Controllers para sa 6 boxes
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  
  bool _isError = false;
  int _secondsRemaining = 42;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _secondsRemaining = 42;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _checkIfComplete() {
    String code = _controllers.map((c) => c.text).join();
    if (code.length == 6) {
      setState(() {
        _isError = false;
      });
    } else {
      setState(() {
        _isError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA), // Light grey background
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ==========================================
            // HEADER
            // ==========================================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 50, left: 24, right: 24, bottom: 30),
              decoration: const BoxDecoration(color: AppColors.headerNavy),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Verify Your School Email',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We sent a 6-digit code to your school inbox',
                    style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),
                  ),
                ],
              ),
            ),

            // ==========================================
            // BODY (CARD)
            // ==========================================
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Envelope Icon Box
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F1FF), // Light purple
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.email_outlined, color: AppColors.primaryPurple, size: 32),
                    ),
                    const SizedBox(height: 20),
                    
                    const Text(
                      'Check your school email',
                      style: TextStyle(color: AppColors.textDark, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Enter the verification code below to finish creating your ShareTrip Drive account.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textGrey, fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 24),

                    // OTP INPUT BOXES
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) {
                        return SizedBox(
                          width: 48, 
                          height: 56,
                          child: TextFormField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xFFFAFAFC),
                              contentPadding: EdgeInsets.zero,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: _isError ? Colors.red : AppColors.inputBorder,
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: _isError ? Colors.red : AppColors.primaryPurple,
                                  width: 1.5,
                                ),
                              ),
                            ),
                            onChanged: (value) {
                              // Reset error kapag may tinype
                              if (_isError) setState(() => _isError = false);

                              // Automatic lipat sa next box
                              if (value.length == 1 && index < 5) {
                                _focusNodes[index + 1].requestFocus();
                              }
                              // Kapag na-delete, bumalik sa previous
                              else if (value.isEmpty && index > 0) {
                                _focusNodes[index - 1].requestFocus();
                              }

                              _checkIfComplete();
                            },
                          ),
                        );
                      }),
                    ),

                    // ERROR MESSAGE
                    if (_isError) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'Please enter the full 6-digit code.',
                        style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // VERIFY BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          _checkIfComplete();
                          if (!_isError) {
                             // Dito mo ilalagay yung logic pag success
                             ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Verifying code...')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryPurple,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: const Text('Verify Account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // RESEND CODE TEXT
                    TextButton(
                      onPressed: _secondsRemaining == 0 ? () {
                        _startTimer();
                        // Logic para mag-resend ng code
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('New code sent!')),
                        );
                      } : null,
                      child: Text(
                        _secondsRemaining > 0 
                            ? 'Resend Code in 00:${_secondsRemaining.toString().padLeft(2, '0')}'
                            : 'Resend Code',
                        style: TextStyle(
                          color: _secondsRemaining > 0 ? AppColors.primaryPurple : Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}