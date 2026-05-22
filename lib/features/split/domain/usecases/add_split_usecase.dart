import '../entities/split_entity.dart';
import '../repositories/split_repository.dart';

class AddSplitUseCase {
  final SplitRepository repository;
  AddSplitUseCase(this.repository);

  Future<void> call(SplitEntity split) async {
    await repository.addSplit(split);
  }
}
