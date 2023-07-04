import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:chakura/features/Products/presentation/Blocs/bloc/fur_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../InjectionContainer.dart';
import '../../core/themes/Thems.dart';
import '../Products/presentation/Blocs/bloc/get_add_up_delete_bloc.dart';
import '../Products/presentation/Cubit/Navigationcubit/navidation_cubit.dart';
import '../Products/presentation/Widget/CustombottomBar.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const routeName = '/login';
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          top: false,
          child: Container(
            color: ColorTheme.main,
            width: double.infinity,
            height: media.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: media.height * 0.55,
                  child: Stack(
                    children: [
                      Lottie.asset('animation/125329-gaming-vr-blue.json',
                          width: media.width * 0.95,
                          height: media.height * 0.6),
                      Positioned(
                        top: media.height * 0.45,
                        right: media.width * 0.18,
                        child: AnimatedTextKit(
                            repeatForever: true,
                            animatedTexts: [
                              TypewriterAnimatedText(
                                'Login',
                                textStyle: TextStyle(
                                    fontSize: 45.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[350]),
                                speed: const Duration(milliseconds: 500),
                              ),
                            ]),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: media.width * 0.9,
                  height: media.height * 0.3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      defultTextForm(
                          label: 'Email',
                          controller: _emailcontroller,
                          kyprdtype: TextInputType.emailAddress),
                      defultTextForm(
                          label: 'Password',
                          controller: _passwordcontroller,
                          ispassowrd: true,
                          kyprdtype: TextInputType.visiblePassword),
                      TextButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacementNamed(
                                CustomBottomBar.routeName);
                          },
                          child: Text(
                            'New ? Register for free',
                            style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.bold,
                                color: ColorTheme.mainOpa),
                          ))
                    ],
                  ),
                )
              ],
            ),
          )),
    );
    ;
  }

  Widget defultTextForm(
          {required TextEditingController controller,
          bool ispassowrd = false,
          required TextInputType kyprdtype,
          var onsubmated,
          var ontap,
          var onchange,
          // required var validate,
          required String label,
          IconData? prefix,
          IconData? suffix,
          var onpressed}) =>
      TextFormField(
        onChanged: onchange,
        onTap: ontap,
        // validator: validate,
        controller: controller,
        obscureText: ispassowrd,
        keyboardType: kyprdtype,
        onFieldSubmitted: onsubmated,
        decoration: InputDecoration(
          hintText: label,
          prefixIcon: prefix != null
              ? IconButton(
                  icon: Icon(prefix),
                  onPressed: onpressed,
                )
              : null,
          suffixIcon: suffix != null
              ? IconButton(
                  icon: Icon(suffix),
                  onPressed: onpressed,
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.only(left: 12),
          hintStyle: TextStyle(color: Colors.black54, fontSize: 20),
          focusedBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              borderSide: BorderSide(width: 2, color: ColorTheme.mainLight)),
          border: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              borderSide: BorderSide(width: 3, color: ColorTheme.mainLight)),
          disabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(width: 3),
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(20)),
              borderSide: BorderSide(width: 2, color: ColorTheme.mainLight)),
        ),
      );
}
