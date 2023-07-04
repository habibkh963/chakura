// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/errors/failures.dart';
import '../../../Domain/entities/Product.dart';
import '../../../Domain/usecases/GetfurProducts.dart';

part 'fur_event.dart';
part 'fur_state.dart';

class FurBloc extends Bloc<FurEvent, FurState> {
  final GetfurProductUseCase getfurproductUseCase;
  FurBloc(
    this.getfurproductUseCase,
  ) : super(FurInitial()) {
    on<GetFurProEvent>((event, emit) async {
      emit(FurInitial());
      var products = await getfurproductUseCase();
      products.fold((l) => emit(GetFError(messege: _mapFailureTomessege(l))),
          (r) => emit(GetLoaded(products: r)));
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
