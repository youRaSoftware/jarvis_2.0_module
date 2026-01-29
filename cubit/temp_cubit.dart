import 'package:core/core.dart';
import 'package:domain/domain.dart';

part 'temp_state.dart';

class TempCubit extends Cubit<TempState> {
  final StackRouter appRouter;

  TempCubit({
    required this.appRouter,
  }) : super(const TempState()) {
    onInit();
  }

  Future<void> onInit() async {
    // TODO: Initialize your cubit
  }

  // TODO: Add your business logic methods here
}
