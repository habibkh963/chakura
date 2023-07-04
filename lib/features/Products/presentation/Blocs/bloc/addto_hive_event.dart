part of 'addto_hive_bloc.dart';

abstract class AddtoHiveEvent extends Equatable {
  const AddtoHiveEvent();

  @override
  List<Object> get props => [];
}

class CheckEvent extends AddtoHiveEvent {
  final Product pro;

  CheckEvent(this.pro);
}

class AddtofavoritesEvent extends AddtoHiveEvent {
  final Product pro;
  final Box box;
  AddtofavoritesEvent({
    required this.pro,
    required this.box,
  });
}

class RemoveFromLocalEvent extends AddtoHiveEvent {
  final Product pro;
  final Box box;
  RemoveFromLocalEvent({
    required this.pro,
    required this.box,
  });
}

class GetItems extends AddtoHiveEvent {
  final Box box;
  GetItems({
    required this.box,
  });
}

class AddtoCartEvent extends AddtoHiveEvent {
  final Product pro;
  final Box box;
  AddtoCartEvent({
    required this.pro,
    required this.box,
  });
}

class RemoveFromCartEvent extends AddtoHiveEvent {
  final Product pro;
  final Box box;
  RemoveFromCartEvent({
    required this.pro,
    required this.box,
  });
}
