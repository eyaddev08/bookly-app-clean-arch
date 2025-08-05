import 'package:dartz/dartz.dart';

import '../errors/failure.dart';

abstract class UseCase<Type, NoParameter, Param> {
  Future<Either<Failure, Type>> call(NoParameter parameter, Param param);
}

class NoParameter{}

class Param{}