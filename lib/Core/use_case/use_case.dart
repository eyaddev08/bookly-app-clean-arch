import 'package:dartz/dartz.dart';

import '../errors/failure.dart';

abstract class UseCase<Type, Parameter, Category> {
  Future<Either<Failure, Type>> call(Parameter parameter, Category category);
}

class NoParameter{}
