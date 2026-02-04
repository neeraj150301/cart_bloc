import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class LoadProducts extends ProductEvent {}

class FilterProducts extends ProductEvent {
  final String? query;

  const FilterProducts({this.query});

  @override
  List<Object?> get props => [query];
}
