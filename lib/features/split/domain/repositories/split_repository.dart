import '../entities/split_entity.dart';

abstract class SplitRepository {
  Future<void> addSplit(SplitEntity split);
}
