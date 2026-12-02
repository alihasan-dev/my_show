import 'package:my_show/features/profile/domain/entities/combined_credit_entity.dart';
import 'package:my_show/features/profile/domain/usecases/combined_credit_usecase.dart';
import 'package:riverpod/riverpod.dart';

final profileCombinedCreditProvider = FutureProvider.autoDispose.family<CombinedCreditEntity, String>((ref, userId) async {
  final profileCombinedUseCase = ref.read(profileCombinedCreditUseCaseProvider);
  final response = await profileCombinedUseCase.profileCombinedCredit(userId: userId);
  return response.fold(
    (left) => throw left, 
    (right) => right
  );
});