import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hng_portfolioapp/profile_page.dart';
import 'package:hng_portfolioapp/reusables/stylings.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              GestureDetector( onTap: (){
                Get.to(()=> ProfilePage());
              },
                  child: Icon(Icons.arrow_back_ios_new, size: 30)),
        Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Center(
          child: Text(
            'Victor Eze',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 35,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Center(
            child: Text(
              'Mobile Developer',
              style: TextStyle(
                fontFamily: 'OpenSans',
                fontSize: 20,
                // fontWeight: FontWeight.w100,
              ),
            ),
          ),
        ),
        Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(

            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(50),
              bottomRight: Radius.circular(50),
            ),
          ),
          //color: Colors.lightGreen.withOpacity(0.8),
          child: Image(
            fit: BoxFit.fill,
            image: AssetImage('assets/images/profile_headshot.png'),
          ),
        ),
              Expanded(
                child: Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50),
                      topRight: Radius.circular(50),
                    ),
                    color: Stylings.bottombackground,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Get In Touch', style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 19
                      ),),
                      Text('Contact Me', style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 40
                      ),),
                      Container(
                        width: Get.width * 0.9,
                        height: Get.height* 0.08,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.fromBorderSide(BorderSide(
                            color: Colors.grey,
                            width: 2,
                          ))
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Icon(Icons.mail, size: 30),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: Text('maxivictorious@gmail.com', style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 19
                              ),),
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: Get.width * 0.9,
                        height: Get.height* 0.08,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            border: Border.fromBorderSide(BorderSide(
                              color: Colors.grey,
                              width: 2,
                            ))
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Icon(Icons.phone, size: 30),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: Text('+234 905 510 6494', style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 19
                              ),),
                            )
                          ],
                        ),
                      )
                    ],
                  )

                ),
              )

            ]
        )
    )
    );
  }
}
