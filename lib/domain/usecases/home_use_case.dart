import 'package:booktable/data/network/failure.dart';
import 'package:booktable/domain/models.dart';
import 'package:booktable/domain/repository/repository.dart';
import 'package:booktable/domain/usecases/base_usecases.dart';
import 'package:dartz/dartz.dart';

class HomeUseCase implements BaseUseCase{
 final Repository repository;
 HomeUseCase(this.repository);
  @override
  Future<Either<Failure, HomeData>> execute(i)async {
   return await repository.getHomeData();
  }
}