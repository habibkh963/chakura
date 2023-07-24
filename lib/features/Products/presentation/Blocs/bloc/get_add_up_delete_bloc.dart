import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/errors/failures.dart';
import '../../../Domain/entities/Product.dart';
import '../../../Domain/usecases/AddNewProductsUSecase.dart';
import '../../../Domain/usecases/GetAllproductUseCase.dart';

import '../../../Domain/usecases/GetfurProducts.dart';
import '../../../Domain/usecases/UpdateProductUseCase.dart';

part 'get_add_up_delete_event.dart';
part 'get_add_up_delete_state.dart';

class GetAddUpDeleteBloc
    extends Bloc<GetAddUpDeleteEvent, GetAddUpDeleteState> {
  final GetElectronicsProductUseCase getAllproductUseCase;
  final GetfurProductUseCase getfurProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final AddNewProductsUSecase addNewProductsUSecase;
  GetAddUpDeleteBloc(
      {required this.getfurProductUseCase,
      required this.addNewProductsUSecase,
      required this.getAllproductUseCase,
      required this.updateProductUseCase})
      : super(GetEleInitial()) {
    on<GetElectronicProEvent>((event, emit) async {
      emit(GetEleInitial());
      var products = await getAllproductUseCase();
      products.fold((l) => emit(GetError(messege: _mapFailureTomessege(l))),
          (r) => emit(GetEleLoaded(products: r)));
    });
    on<GetFurnitureProEvent>((event, emit) async {
      emit(GetEleInitial());
      var products = await getfurProductUseCase();
      products.fold((l) => emit(GetError(messege: _mapFailureTomessege(l))),
          (r) => emit(GetEleLoaded(products: r)));
    });
    on<UpdateEvent>((event, emit) async {
      emit(AddUpDeleteInitial());
      var failureOrDone = await updateProductUseCase(event.pro);
      if (isClosed) return;
      failureOrDone.fold(
          (l) => emit(
              AddUpDeleteErrorMessegeState(messege: _mapFailureTomessege(l))),
          (r) => emit(AddUpDeleteMessegeState(messege: "Done")));
    });
    on<AddProductEvent>((event, emit) async {
      var failureOrDone = await addNewProductsUSecase(event.pro);
      print('a');
      failureOrDone.fold((l) {
        print(l);
        return emit(
            AddUpDeleteErrorMessegeState(messege: _mapFailureTomessege(l)));
      }, (r) => emit(AddUpDeleteMessegeState(messege: "Add Done")));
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
