import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hng_portfolioapp/project_page.dart';
import 'package:hng_portfolioapp/reusables/stylings.dart';
import 'about_page.dart';
import 'contact_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme
          .of(context)
          .colorScheme
          .background,
      body: Container(
        padding: const EdgeInsets.only(top: 40),
        decoration: const BoxDecoration(
          // gradient: LinearGradient(
          //   begin: Alignment.topCenter,
          //   end: Alignment.bottomCenter,
          //   colors: [Colors.grey.shade200 , Stylings.background2],
          // ),
        ),
        height: Get.height,
        width: Get.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  child: const Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Text(
                            'Victor Eze',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 35,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Text(
                            'Mobile Developer',
                            style: TextStyle(
                              fontFamily: 'OpenSans',
                              fontSize: 20,
                              // fontWeight: FontWeight.w100,
                            ),
                          ),
                        ),
                      ]
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                      onTap: () {
                        Get.isDarkMode
                            ? Get.changeThemeMode(ThemeMode.light)
                            : Get.changeThemeMode(ThemeMode.dark);
                      },
                      child: Container(
                        child: Icon(
                          Get.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                          size: 55,),
                      )),
                ),
                // Padding(
                //   padding: const EdgeInsets.all(10.0),
                //   child: GestureDetector(
                //     onTap: () {
                //       Get.bottomSheet(
                //           Container(
                //               decoration: BoxDecoration(
                //                 color: Theme.of(context).colorScheme.secondary,
                //                 borderRadius: BorderRadius.only(
                //                     topLeft: Radius.circular(20),
                //
                //                     topRight: Radius.circular(20)),),
                //
                //                 height: Get.height * 0.15,
                //
                //                 child: Column(
                //                   children: [
                //                     ListTile(
                //                       leading: Icon(Icons.light_mode),
                //                       title: Text('Light theme', style: TextStyle(
                //                         fontWeight: FontWeight.w600,
                //                         fontSize: 20
                //                       ),),
                //                       onTap: () {
                //                         Get.changeTheme(ThemeData.light());
                //                         Navigator.of(context).pop();
                //
                //                       },
                //                     ),
                //                     ListTile(
                //                       leading: Icon(Icons.dark_mode),
                //                       title: Text('Dark theme', style: TextStyle(
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 20
                //                       ),),
                //                       onTap: (){
                //                         Get.changeTheme(ThemeData.dark());
                //                         Navigator.of(context).pop();
                //                       },
                //                     ),
                //                   ],
                //                 ),
                //               )
                //           );
                //       },
                //     child: Container(
                //       width: Get.width * 0.35,
                //       height: Get.height * 0.06,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(20),
                //         border: Border.fromBorderSide(
                //           BorderSide(
                //             color: Colors.grey,
                //             width: 2,
                //             style: BorderStyle.solid,
                //           ),
                //         ),
                //       ),
                //       child: Center(
                //         child: Text(
                //           'Theme',
                //           style: TextStyle(
                //             fontFamily: 'OpenSans',
                //             fontSize: 18,
                //             fontWeight: FontWeight.bold,
                //           ),
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),

            Container(
              clipBehavior: Clip.hardEdge,
              decoration: const BoxDecoration(

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              //color: Colors.lightGreen.withOpacity(0.8),
              child: const Image(
                fit: BoxFit.fill,
                image: AssetImage('assets/images/profile_headshot.png'),
              ),
            ),
            SizedBox(height: Get.height * 0.03,),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                  color: Colors.grey.shade500,
                ),

                //height: Get.height * 0.35,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Can I help you?',
                                style: TextStyle(
                                  fontFamily: 'OpenSans',
                                  fontSize: 20,
                                ),
                              ),

                              Text(
                                'Let\'s work',
                                style: TextStyle(
                                  fontFamily: 'OpenSans',
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const ContactPage());
                            },
                            child: Container(
                              width: Get.width * 0.35,
                              height: Get.height * 0.06,
                              decoration: BoxDecoration(
                                color: Colors.purpleAccent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Center(
                                child: Text(
                                  'Contact me',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'OpenSans',
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const ProjectPage());
                            },
                            child: Container(
                              height: Get.height * 0.2,
                              width: Get.width * 0.4,
                              decoration: BoxDecoration(
                                color: Colors.pinkAccent.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.work_outline,
                                    size: 100,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    'Projects',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'OpenSans',
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => const AboutPage());
                            },
                            child: Container(
                              height: Get.height * 0.2,
                              width: Get.width * 0.4,
                              decoration: BoxDecoration(
                                color: Colors.blueAccent.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.person_outline_rounded,
                                    color: Colors.white,
                                    size: 100,
                                  ),
                                  Text(
                                    'About me',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'OpenSans',
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Container(
                          //   height: Get.height * 0.3,
                          //   width: Get.width *0.4,
                          //   color: Colors.red,
                          // )
                        ],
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
