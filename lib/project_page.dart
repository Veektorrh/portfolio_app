import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hng_portfolioapp/profile_page.dart';
import 'package:hng_portfolioapp/reusables/project_cards.dart';
import 'package:hng_portfolioapp/reusables/stylings.dart';

class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Container(
        padding: EdgeInsets.only(top: 40),
        decoration: BoxDecoration(
          // gradient: LinearGradient(
          //   begin: Alignment.topCenter,
          //   end: Alignment.bottomCenter,
          //   colors: [Stylings.background1, Stylings.background2],
          // ),
        ),
        height: Get.height,
        width: Get.width,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: (){
                      Get.to(()=> ProfilePage());
                    },
                      child: Icon(Icons.arrow_back_ios, size: 30)),
                ),
                Text(
                  'Projects',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 40,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Icons.work_outline, size: 30),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                children: [
                  ProjectCards(image: AssetImage('assets/images/book.jpg'),
                      subText: 'Mobile Learning App',
                      name: 'lEARNable'),
                  ProjectCards(image: AssetImage('assets/images/weather.png'),
                      subText: 'A Realtime Weather App',
                      name: 'cLOUDS'),
                  ProjectCards(image: AssetImage('assets/images/commerce.jpg'),
                      subText: 'E-Commerec Mobile App',
                      name: 'Shopify')


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
