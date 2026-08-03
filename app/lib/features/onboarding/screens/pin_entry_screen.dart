import 'package:app/features/home/home_screen.dart';
import 'package:app/features/search/services/product_search_service.dart';
import 'package:flutter/material.dart';

import '../data/pin_service.dart';

class PinEntryScreen extends StatefulWidget {
  final PinService pinService;
  final ProductSearchService productSearchService;

  const PinEntryScreen({
    super.key,
    required this.pinService,
    required this.productSearchService,
  });

  @override
  State<PinEntryScreen> createState() => _PinEntryScreenState();
}

class _PinEntryScreenState extends State<PinEntryScreen> {
  final TextEditingController _pinController = TextEditingController();

  bool _isLoading = false;

  Future<void> _continue() async {
    final pin = _pinController.text.trim();

    if (pin.length != 6) {
      _showMessage('Please enter a valid 6-digit PIN code.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final userContext = await widget.pinService.validatePin(pin);

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoading = false;
    });

    if (userContext == null) {
      _showMessage(
        "We couldn't find this PIN code. Please check and try again.",
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(
          userContext: userContext,
          productSearchService: widget.productSearchService,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Set Delivery Location',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Enter your delivery location PIN code',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "We'll show retailers, products, prices, and delivery estimates available for this PIN code.",
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: _pinController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: const InputDecoration(
                      labelText: 'PIN Code',
                      hintText: 'e.g. 560037',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _continue,
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Continue'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}