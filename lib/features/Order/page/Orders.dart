import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:sidebarx/sidebarx.dart';

import '../../../Widgets/SideBarXCustom.dart';
import '../../../core/themes/Thems.dart';

class Order extends StatefulWidget {
  const Order({super.key});
  static const routeName = '/Orders';
  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          iconTheme: const IconThemeData(color: Colors.white)),
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5),
            child: Text(
              'Orders ',
              style: Theme.of(context).textTheme.bodyText1!.copyWith(
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w300,
                  ),
            ),
          ),
          Card(
            color: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              constraints: BoxConstraints(
                  minWidth: media.width * 0.9,
                  maxWidth: media.width * 0.9,
                  maxHeight: media.height * 0.25,
                  minHeight: media.height * 0.25),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                      colors: [ColorTheme.mainLight, ColorTheme.main])),
              child: LayoutBuilder(builder: (context, constrainet) {
                return Stack(children: [
                  Positioned(
                      left: constrainet.maxWidth * 0.05,
                      top: constrainet.maxHeight * 0.05,
                      width: constrainet.maxWidth * 0.5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            maxLines: 3,
                            "Mother Board,Kyebord,speaker ,tankum cahir",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: media.width * 0.056),
                          ),
                          TextButton(
                              onPressed: () {},
                              child: Text(
                                "view deitels",
                                style: TextStyle(
                                    color: ColorTheme.mainOpa,
                                    fontSize: media.width * 0.04),
                              ))
                        ],
                      )),
                  Positioned(
                      right: constrainet.maxWidth * 0.001,
                      child: Image.asset(
                          width: constrainet.maxWidth * 0.4,
                          'assets/Shopping bag-amico.png')),
                  Positioned(
                    width: constrainet.maxWidth,
                    bottom: media.height * 0.001,
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Image.asset(
                                width: constrainet.minWidth / 8,
                                // height: constrainet.,
                                'assets/1495815224-jd15_84582.png',
                              ),
                              SizedBox(
                                width: constrainet.minWidth / 6.5,
                                child: const FittedBox(
                                  child: Text(
                                    'Master',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                size: constrainet.minWidth / 16,
                                Icons.done_all,
                                color: Colors.green,
                              ),
                              SizedBox(
                                width: constrainet.minWidth / 4.5,
                                child: const FittedBox(
                                  child: Text(
                                    ' Delevired',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Icon(
                                size: constrainet.minWidth / 16,
                                Icons.monetization_on_outlined,
                                color: Colors.green,
                              ),
                              SizedBox(
                                width: constrainet.minWidth / 6.5,
                                child: const FittedBox(
                                  child: Text(
                                    ' 200\$',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ]);
              }),
            ),
          )
        ],
      )),
    );
  }
}
