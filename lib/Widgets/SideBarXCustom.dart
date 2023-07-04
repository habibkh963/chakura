import 'package:flutter/material.dart';

import 'package:sidebarx/sidebarx.dart';

import '../core/themes/Thems.dart';
import '../features/Order/page/Orders.dart';
import '../features/Products/presentation/Page/AddNewProduct.dart';

class SideBarXWidget extends StatelessWidget {
  const SideBarXWidget({
    super.key,
    required SidebarXController controller,
  }) : _controller = controller;

  final SidebarXController _controller;

  @override
  Widget build(BuildContext context) {
    return SidebarX(
      controller: _controller,
      theme: SidebarXTheme(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: ColorTheme.main.withOpacity(0.8),
          borderRadius: BorderRadius.circular(20),
        ),
        hoverColor: Colors.white12,
        textStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        selectedTextStyle: const TextStyle(color: Colors.white),
        itemTextPadding: const EdgeInsets.only(left: 30),
        selectedItemTextPadding: const EdgeInsets.only(left: 30),
        itemDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.7)),
        ),
        selectedItemDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: ColorTheme.mainLight.withOpacity(0.37),
          ),
          gradient: LinearGradient(
            colors: [
              ColorTheme.mainLight,
              ColorTheme.mainLight.withOpacity(0.5)
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.28),
              blurRadius: 5,
            )
          ],
        ),
        iconTheme: IconThemeData(
          color: Colors.white.withOpacity(0.7),
          size: 20,
        ),
        selectedIconTheme: const IconThemeData(
          color: Colors.white,
          size: 20,
        ),
      ),
      extendedTheme: SidebarXTheme(
        width: 200,
        decoration: BoxDecoration(
          color: ColorTheme.main.withOpacity(0.9),
        ),
      ),
      footerDivider: Divider(
        color: Colors.white,
      ),
      headerBuilder: (context, extended) {
        return SizedBox(
          height: 100,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset('assets/old_man.png'),
          ),
        );
      },
      items: [
        SidebarXItem(
          icon: Icons.category_rounded,
          label: 'My Prouducts',
          onTap: () {
            debugPrint('Home');
          },
        ),
        SidebarXItem(
          icon: Icons.add_circle_outline_rounded,
          label: 'Add Products',
          onTap: () =>
              Navigator.of(context).pushNamed(AddProductScreen.routeName),
        ),
        SidebarXItem(
          icon: Icons.offline_pin_outlined,
          label: 'My Orders',
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => Order(),
          )),
        ),
        const SidebarXItem(
          icon: Icons.loyalty,
          label: 'loyalyty Offers',
        ),
        const SidebarXItem(
          icon: Icons.point_of_sale_sharp,
          label: 'offers',
        ),
        const SidebarXItem(
          icon: Icons.people,
          label: 'My Profile',
        ),
      ],
    );
  }
}
