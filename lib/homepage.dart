import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/circular_reveal_clipper.dart';
import 'package:hng_portfolioapp/profile_page.dart';
import 'package:hng_portfolioapp/reusables/stylings.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Container(
        decoration: const BoxDecoration(
            // gradient: LinearGradient(
            //     begin: Alignment.topCenter,
            //     end: Alignment.bottomCenter,
            //     colors: [
            //       Colors.white,
            //       Colors.white,
            //     ])
        ),
        height: Get.height,
        width: Get.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //Spacer(),
            //Text('Welcome', style: Stylings.displayBold,),
            const Spacer(),
            Container(
              clipBehavior: Clip.hardEdge,
              height: Get.height * 0.36,
              width: Get.width * 0.8,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(200)),
               // color: Colors.red
              ),
              child: const Image(fit: BoxFit.contain,
                  image: AssetImage('assets/images/headshot.jpg')),
            ),
            const Spacer(),
            const Text('Hello I\'m', style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 25
            )),
            const Text('Victor', style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w800,
              fontSize: 30
            ),),
            Text('Mobile Developer', style: Stylings.displayBoldSmall),
            Text('Flutter | Dart', style: Stylings.displayBoldSmall),
            const Spacer(),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.brown.shade200),
                fixedSize: WidgetStatePropertyAll(Size(Get.width* 0.7, Get.height * 0.06))
                ),
                onPressed: (){
                Get.to(() => const ProfilePage());
                },
                child: const Text('Get Started', style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 25
                ),)),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
