import 'package:chakura/core/AppRouter.dart';
import 'package:chakura/features/Products/data/DataProviders/LocalDB.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/add_tofavorites_cubit.dart';

import 'InjectionContainer.dart';
import 'SplashScreen.dart';
import 'bloc/splass_bloc.dart';
import 'InjectionContainer.dart' as dependency;
import 'core/themes/Thems.dart';
import 'features/Products/presentation/Blocs/bloc/addto_hive_bloc.dart';
import 'features/Products/presentation/Blocs/bloc/fur_bloc.dart';
import 'features/Products/presentation/Blocs/bloc/get_add_up_delete_bloc.dart';
import 'features/getInScreen.dart/Login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dependency.init();
  // dependency.dependecy<LocalDB>();
  runApp(MyApp());
}

AddTofavoritesCubit favoriteCubit = AddTofavoritesCubit();

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider(
        //   create: (context) => dependecy<AddtoHiveBloc>(),
        // ),
        BlocProvider<GetAddUpDeleteBloc>(
          create: (context) => dependecy<GetAddUpDeleteBloc>(),
        ),
        BlocProvider<FurBloc>(
          create: (context) => dependecy<FurBloc>(),
        ),
      ],
      child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          onGenerateRoute: AppRouter.onGenerateRoute,
          theme: ThemeData(
              primarySwatch: Colors.grey, canvasColor: ColorTheme.main),
          initialRoute: SplashScreen.routeName),
    );
  }
}
