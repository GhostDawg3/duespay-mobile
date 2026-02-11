const functions = require("firebase-functions");
const stripe = require("stripe")(process.env.STRIPE_SECRET);

exports.createPaymentIntent = functions.https.onCall(
  async (data, context) => {
    const paymentIntent = await stripe.paymentIntents.create({
      amount: data.amount * 100,
      currency: "usd",
      application_fee_amount: 0,
      transfer_data: {
        destination: data.stripeAccountId,
      },
    });
    return { clientSecret: paymentIntent.client_secret };
  }
);
