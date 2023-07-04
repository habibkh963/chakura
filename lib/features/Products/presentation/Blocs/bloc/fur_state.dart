part of 'fur_bloc.dart';

abstract class FurState extends Equatable {
  const FurState();

  @override
  List<Object> get props => [];
}

class FurInitial extends FurState {}

class GetFError extends FurState {
  final String messege;

  GetFError({required this.messege});

  @override
  List<Object> get props => [messege];
}

class GetLoaded extends FurState {
  final List<Product> products;
  GetLoaded({
    required this.products,
  });
  @override
  List<Object> get props => [products];
}
