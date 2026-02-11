import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:cloud_functions/cloud_functions.dart';

class PaymentScreen extends StatefulWidget {
  final int amount; // dollars
  final String orgStripeAccountId;

  const PaymentScreen({
    super.key,
    required this.amount,
    required this.orgStripeAccountId,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool isLoading = false;
  String errorMessage = '';

  Future<void> makePayment() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final callable =
          FirebaseFunctions.instance.httpsCallable('createPaymentIntent');

      final response = await callable.call({
        'amount': widget.amount,
        'stripeAccountId': widget.orgStripeAccountId,
      });

      final clientSecret = response.data['clientSecret'];

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'DuesPay',
          style: ThemeMode.light,
        ),
      );

      await Stripe.instance.presentPaymentSheet();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payment successful 🎉')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Payment failed. Please try again.';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pay Dues')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '\$${widget.amount}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Amount Due',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 32),

            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(col
