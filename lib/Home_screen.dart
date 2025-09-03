import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Razorpay _razorpay;
  TextEditingController amtController = TextEditingController();

  void openCheckout(amount) async {
    amount = amount * 100;
    var options = {
      'key': 'rzp_nir_2122sd2',
      'amount': amount,
      'name': 'Nirmal Dev',
      'prefill': {'contact': '12001200', 'email': 'nirmal@gmail.com'},
      'external': {
        'wallets': ['paytm'],
      },
    };
    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error : e');
    }
  }

  void handlePaymentSuccess(PaymentSuccessResponse response) {
    Fluttertoast.showToast(
      msg: 'Payment Successful' + response.paymentId!,
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  void handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(
      msg: 'Payment Fail' + response.message!,
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(
      msg: 'External Wallet' + response.walletName!,
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _razorpay.clear();
  }

  @override
  void initState() {
    super.initState();

    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWallet);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 100,),
            Image.network(
                'https://bsmedia.business-standard.com/_media/bs/img/article/2025-08/01/full/1754035642-6752.jpg?im=FitAndFill=(826,465)',
                height: 150, width: 300, fit: BoxFit.cover
            ),
            SizedBox(height: 10),
            Text('Welcome To PhonePay', style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              textAlign: TextAlign.center,),
            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                cursorColor:Colors.white ,
                autofocus: false,
                style: TextStyle(color: Colors.white),
                decoration:InputDecoration(
                  labelText: 'Enter Amount ti be paid',
                labelStyle: TextStyle(fontSize: 15,color: Colors.white),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.white,
                      width: 1.0
                    )
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.white,
                      width: 1.0
                    )
                  ),
                  errorStyle: TextStyle(color: Colors.red,fontSize: 15)
                ),
                controller: amtController,
                validator: (value){
                  if(value==null|| value.isEmpty){
                    return 'Please Enter Amount to be paid';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed:(){
              if(amtController.text.toString().isNotEmpty){
                setState(() {
                  int amount=int.parse(amtController.text.toString());
                  openCheckout(amount);
                });
              }else {
                Fluttertoast.showToast(
                  msg: "Please enter amount first",
                  toastLength: Toast.LENGTH_SHORT,
                );
              }
            }, child:Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Make Payment'),
            ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green
              ),
            )
          ],
        ),
      ),
    );
  }
}
