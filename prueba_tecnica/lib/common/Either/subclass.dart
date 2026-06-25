// Subclase para el fallo

import 'package:prueba_tecnica/common/Either/either.dart';

class Left<L, R> extends Either<L, R> {
  final L value;

  const Left(this.value);

  @override
  T fold<T>(T Function(L l) left, T Function(R r) right) {
    return left(value);
  }
}

// Subclase para el éxito
class Right<L, R> extends Either<L, R> {
  final R value;

  const Right(this.value);

  @override
  T fold<T>(T Function(L l) left, T Function(R r) right) {
    return right(value);
  }
}
