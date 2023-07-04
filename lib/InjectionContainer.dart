import 'package:chakura/features/Products/Domain/usecases/AddToFvoritesUseCases.dart';
import 'package:chakura/features/Products/Domain/usecases/CheckstatusUsecase.dart';
import 'package:chakura/features/Products/Domain/usecases/DeletFromFavorites.dart';
import 'package:chakura/features/Products/Domain/usecases/GetAllItemsUseCase.dart';
import 'package:chakura/features/Products/Domain/usecases/GetfurProducts.dart';
import 'package:chakura/features/Products/Domain/usecases/GetgamesUSeCase.dart';
import 'package:chakura/features/Products/presentation/Blocs/bloc/fur_bloc.dart';
import 'package:chakura/features/Products/presentation/Page/Cart.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import 'core/Network/connection_info.dart';
import 'features/Products/Domain/entities/Product.dart';
import 'features/Products/Domain/repositries/ProductRepositry.dart';
import 'features/Products/Domain/usecases/AddNewProductsUSecase.dart';
import 'features/Products/Domain/usecases/DeleteProductUseCase.dart';
import 'features/Products/Domain/usecases/GetAllproductUseCase.dart';
import 'features/Products/Domain/usecases/UpdateProductUseCase.dart';
import 'features/Products/data/DataProviders/LocalDB.dart';
import 'features/Products/data/DataProviders/ProductsDataSource.dart';
import 'features/Products/data/Repositries/repositry.dart';
import 'features/Products/presentation/Blocs/bloc/addto_hive_bloc.dart';
import 'features/Products/presentation/Blocs/bloc/get_add_up_delete_bloc.dart';
import 'features/Products/presentation/Cubit/chooseTypeCubit.dart/cubit/choose_type_cubit.dart';

final GetIt dependecy = GetIt.instance;

Future<void> init() async {
//Bloc
// registerFactory we use it when we need to define more than one obj
  dependecy.registerFactory(() => GetAddUpDeleteBloc(
      addNewProductsUSecase: dependecy(),
      getAllproductUseCase: dependecy(),
      updateProductUseCase: dependecy()));
  dependecy.registerFactory(() => FurBloc(
        dependecy(),
      ));
  dependecy.registerFactory(() => ChooseTypeCubit());
  dependecy.registerFactory(
      () => AddtoHiveBloc(dependecy(), dependecy(), dependecy(), dependecy()));
//usecases
// registerSingleton we use it when we need to define only one obj
  dependecy
      .registerLazySingleton(() => GetElectronicsProductUseCase(dependecy()));
  dependecy.registerLazySingleton(() => GetfurProductUseCase(dependecy()));
  dependecy.registerLazySingleton(() => GetgamesProductUseCase(dependecy()));
  dependecy.registerLazySingleton(() => UpdateProductUseCase(dependecy()));
  dependecy.registerLazySingleton(() => DeleteProductUseCase(dependecy()));
  dependecy.registerLazySingleton(() => AddNewProductsUSecase(dependecy()));
  dependecy.registerLazySingleton(() => AddToFvoritesUseCases(dependecy()));
  dependecy.registerLazySingleton(() => CheckStatusUseCase(dependecy()));
  dependecy.registerLazySingleton(() => GetAllItemsUseCase(dependecy()));
  dependecy.registerLazySingleton(() => Remove_Product_FromLocal(dependecy()));
//repository
  dependecy.registerLazySingleton<ProductsRepositry>(() => ProductRepositryImpl(
        remoteDataSource: dependecy(),
        localDB: dependecy(),
        networkInfo: dependecy(),
      ));
//data Sources
  dependecy.registerLazySingleton<ProductREmoteDataSource>(
      () => RemoteDataWithHttp());
  dependecy.registerLazySingleton<LocalDB>(() => LocalDB());

//core
  dependecy
      .registerLazySingleton<NetworkInfo>(() => NetworkInfoImp(dependecy()));

//ex
  await Hive.initFlutter();
  Hive.registerAdapter(ProductAdapter());
  await LocalDB.instance.openFavoritesBox();
  await LocalDB.instance.opencartsBox();
  // dependecy.registerLazySingleton(() => favoritesBox);
  // // dependecy.registerLazySingleton(() => carts);
  dependecy.registerLazySingleton(() => InternetConnectionChecker());
}
