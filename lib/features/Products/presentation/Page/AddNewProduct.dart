import 'package:chakura/core/themes/Thems.dart';
import 'package:chakura/features/Products/Domain/entities/Product.dart';
import 'package:chakura/features/Products/presentation/Blocs/bloc/get_add_up_delete_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../Cubit/chooseTypeCubit.dart/cubit/choose_type_cubit.dart';
import '../Widget/Custominput.dart';

class AddProductScreen extends StatelessWidget {
  AddProductScreen({super.key});
  static const routeName = '/addProduct';
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController brandController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.transparent,
        title: const Text(
          'A D D',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
          child: BlocListener<GetAddUpDeleteBloc, GetAddUpDeleteState>(
        listener: (context, state) {
          if (state is AddUpDeleteMessegeState) {
            Scaffold.of(context).showBottomSheet((context) => Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(5),
                  color: Colors.green,
                  child: const Text(
                    'Done',
                    style: TextStyle(color: Colors.white),
                  ),
                ));
          } else {
            Scaffold.of(context).showBottomSheet((context) => Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(5),
                  color: Colors.red,
                  child: const Text(
                    'Failed',
                    style: TextStyle(color: Colors.white),
                  ),
                ));
          }
        },
        child: Column(
          children: [
            // CustomButtom(
            //   productController: productControllor,
            //   show: false,
            //   msg: "Add Image :",
            // ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SingleChildScrollView(
                  child: Column(children: [
                    // CustomInput(
                    //   hint: "Product ID",
                    //   title: "id",
                    // ),
                    SizedBox(
                      height: media.height * 0.01,
                    ),
                    CustomInput(
                      number: false,
                      controller: nameController,
                      hint: "Product Name",
                      title: "name",
                    ),
                    SizedBox(
                      height: media.height * 0.01,
                    ),
                    CustomInput(
                      number: false,
                      controller: descriptionController,
                      hint: " Prduct Description",
                      title: "description",
                    ),
                    SizedBox(
                      height: media.height * 0.01,
                    ),
                    CustomInput(
                      number: false,
                      controller: brandController,
                      hint: " Prduct Brand",
                      title: "brand",
                    ),
                    SizedBox(
                      height: media.height * 0.01,
                    ),
                    CustomInput(
                      number: true,
                      controller: priceController,
                      hint: " Prduct Price",
                      title: "Price",
                    ),
                    SizedBox(
                      height: media.height * 0.01,
                    ),
                    BlocBuilder<ChooseTypeCubit, String>(
                      builder: (context, state) {
                        return DropdownButton(
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: media.width * 0.08),
                          onChanged: (value) {
                            context.read<ChooseTypeCubit>().chooseType(value!);
                          },
                          value: state,
                          alignment: AlignmentDirectional.centerStart,
                          hint: const Text(
                            'Choose Category',
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'electronics',
                              child: Text(
                                'electronics',
                                textAlign: TextAlign.center,
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'fur',
                              child: Text('Furniture',
                                  textAlign: TextAlign.center),
                            ),
                          ],
                        );
                      },
                    ),
                    SizedBox(
                      height: media.height * 0.01,
                    ),

                    InkWell(
                      onTap: () async {
                        context.read<GetAddUpDeleteBloc>().add(AddProductEvent(
                            pro: Product(
                                img:
                                    'https://img.freepik.com/free-photo/tv-with-wide-screen_144627-12166.jpg?w=740&t=st=1688301109~exp=1688301709~hmac=e2fa8ea6b35329d5e4e71cf64fd422fbfbd507d7de0cd123a541eeb3a1df0e8b',
                                pName: nameController.text,
                                brand: brandController.text,
                                creatorId: '44',
                                description: descriptionController.text,
                                price: double.parse("5.6"),
                                rate: 4.5,
                                type: context.read<ChooseTypeCubit>().state)));
                      },
                      child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 30),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15)),
                          width: media.width * 0.4,
                          height: media.width * 0.12,
                          child: Text(
                            "Send",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(color: ColorTheme.main, fontSize: 30),
                          )),
                    )
                  ]),
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
