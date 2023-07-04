import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  CustomButtom({
    super.key,
    required this.msg,
    required this.show,
  });
  final String msg;
  final bool show;

  // ImagePicker picker = ImagePicker();
  // XFile? image;
  // StorageService storageService = StorageService();

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.sizeOf(context);
    return Expanded(
      flex: 1,
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(
            horizontal: media.width * 0.05, vertical: media.height * 0.01),
        child: InkWell(
          // onTap: show
          //     ? () {
          //         Get.toNamed(AddProductScreen.routeName);
          //       }
          //     : () async {
          //         image = await picker.pickImage(source: ImageSource.gallery);
          //         if (image == null) {}
          //         if (image != null) {
          //           Get.snackbar(
          //             "please Wait",
          //             'we are uploading the image',
          //           );
          //           await storageService.uploadImage(image);
          //           Get.snackbar(
          //             "Keep Waiting",
          //             '',
          //           );
          //           String imageURl =
          //               await storageService.getDownloadUrl(image!.name);
          //           productController!.newProduct.update(
          //             'imgUrl',
          //             (_) => imageURl,
          //             ifAbsent: () => imageURl,
          //           );
          //           Get.snackbar(
          //               "upload Done", 'You can now press the button send');
          //         }
          //       },
          child: Card(
            color: Colors.deepOrange,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(
                        width: media.width * 0.6,
                        child: FittedBox(
                          child: Text(
                            msg,
                            maxLines: 1,
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge!
                                .copyWith(fontSize: 28),
                          ),
                        )),
                    SizedBox(
                        width: media.width * 0.1,
                        child: Icon(
                          Icons.add_circle,
                          color: Colors.white,
                          size: media.width * 0.08,
                        ))
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}
