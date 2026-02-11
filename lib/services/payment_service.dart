import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class PaymentService {
  final FirebaseFunctions _functions =
      FirebaseFunctions.instance;

  /// Creates a Stripe PaymentIntent via Firebase Cloud Functions
  Future<String> createPaymentIntent({
    required int amount,
    required String stripeAccountId,
  }) async {
    final callable =
        _functions.httpsCallable('createPaymentIntent');

    final response = await callable.call({
      'amount': amount,
      'stripeAccountId': stripeAccountId,
    });

    return response.data['clientSecret'];
  }

  /// Initializes and presents Stripe Payment Sheet
  Future<void> processPayment({
    required int amount,
    required String stripeAccountId,
    required String merchantName,
  }) async {
    final clientSecret = await createPaymentIntent(
      amount: amount,
      stripeAccountId: stripeAccountId,
    );

    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: merchantName,
        style: ThemeMode.light,
        allowsDelayedPaymentMethods: true,
      ),
    );

    await Stripe.instance.presentPaymentSheet();
  }
}
