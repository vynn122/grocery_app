import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:grocery_app/pages/main_page.dart';
import 'package:grocery_app/widget/primary_button.dart';

class OrderAcceptedPage extends StatefulWidget {
  const OrderAcceptedPage({super.key});

  @override
  State<OrderAcceptedPage> createState() => _OrderAcceptedPageState();
}

class _OrderAcceptedPageState extends State<OrderAcceptedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: SvgPicture.asset("assets/icons/order_accepted_icon.svg")),
            SizedBox(height: 40),
            Text(
              "You Order Has Been \nAccepted",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              textAlign: TextAlign.center,
              "Your item has been placed and is on \nit's way to being processed",
              style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PrimaryButton(
              text: "Back to home",
              onPressed: () {
                Get.offAll(() => MainPage());
              },
            ),
            // SizedBox(height: 10),
            // TextButton(
            //   style: TextButton.styleFrom(
            //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            //     minimumSize: Size(double.infinity, 60),
            //   ),
            //   onPressed: () {
            //     Get.offAll(() => MainPage());
            //   },
            //   child: Text("Back to home", style: TextStyle(color: Colors.black, fontSize: 18)),
            // ),
          ],
        ),
      ),
    );
  }
}
