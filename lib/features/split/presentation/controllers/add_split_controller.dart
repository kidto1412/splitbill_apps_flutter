import 'package:di_splitaja/features/split/domain/entities/split_entity.dart';
import 'package:get/get.dart';
import '../../domain/usecases/add_split_usecase.dart';
import '../../data/repositories/split_repository_impl.dart';

class AddSplitController extends GetxController {
  final AddSplitUseCase addSplitUseCase = AddSplitUseCase(
    SplitRepositoryImpl(),
  );

  var eventName = ''.obs;
  var totalAmount = 0.obs;
  var selectedContacts = <String>[].obs;

  Future<void> addSplit() async {
    await addSplitUseCase.call(
      SplitEntity(
        eventName: eventName.value,
        totalAmount: totalAmount.value,
        selectedContacts: selectedContacts,
      ),
    );
  }
}
