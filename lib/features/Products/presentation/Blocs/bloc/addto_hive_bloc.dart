// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:chakura/features/Products/Domain/usecases/DeletFromFavorites.dart';
import 'package:chakura/features/Products/Domain/usecases/GetAllItemsUseCase.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

import 'package:chakura/features/Products/Domain/usecases/AddToFvoritesUseCases.dart';

import '../../../../../core/errors/failures.dart';
import '../../../Domain/entities/Product.dart';
import '../../../Domain/usecases/CheckstatusUsecase.dart';
import '../../../data/DataProviders/LocalDB.dart';

part 'addto_hive_event.dart';
part 'addto_hive_state.dart';

class AddtoHiveBloc extends Bloc<AddtoHiveEvent, AddtoHiveState> {
  final AddToFvoritesUseCases addToFvoritesUseCases;
  final CheckStatusUseCase checkStatusUseCase;
  final GetAllItemsUseCase getAllItemsUseCase;
  final Remove_Product_FromLocal remove_product_fromLocal;
  bool contain = false;
  AddtoHiveBloc(
    this.addToFvoritesUseCases,
    this.checkStatusUseCase,
    this.getAllItemsUseCase,
    this.remove_product_fromLocal,
  ) : super(AddtoHiveInitial()) {
    on<CheckEvent>((event, emit) async {
      var failureOrDone = await checkStatusUseCase(event.pro);
      failureOrDone
          .fold((l) => emit(ErrorAdd(messege: _mapFailureTomessege(l))), (r) {
        contain = r;
        emit(AddtoHiveInitial());
      });
    });
    on<AddtofavoritesEvent>((event, emit) async {
      var failureOrDone = await addToFvoritesUseCases(
          LocalDB.instance.getFavoritesBox(), event.pro);
      failureOrDone
          .fold((l) => emit(ErrorAdd(messege: _mapFailureTomessege(l))), (r) {
        contain = true;
        emit(AddtoFavorites());
      });
    });
    on<RemoveFromLocalEvent>((event, emit) async {
      var failureOrDone = await remove_product_fromLocal(event.box, event.pro);
      failureOrDone
          .fold((l) => emit(ErrorAdd(messege: _mapFailureTomessege(l))), (r) {
        contain = false;
        emit(RemovefromLocal());
      });
    });
    on<GetItems>((event, emit) async {
      emit(AddtoHiveInitial());
      var failureOrDone = await getAllItemsUseCase(
        event.box,
      );
      failureOrDone
          .fold((l) => emit(ErrorAdd(messege: _mapFailureTomessege(l))), (r) {
        contain = true;
        emit(ItemsLoaded(products: r));
      });
    });
  }
  String _mapFailureTomessege(Failure fail) {
    switch (fail.runtimeType) {
      case ServicesFailure:
        return '';
      case DataSourceFailure:
        return '';
      case OffLineFailure:
        return '';
      default:
        return "UnEcpected Error";
    }
  }
}
