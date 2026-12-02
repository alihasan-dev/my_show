import 'package:dartz/dartz.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:my_show/features/profile/domain/entities/combined_credit_entity.dart';
import '../../data/repository/profile_repository_imp.dart';
import '../repository/profile_repository.dart';
import '../../../../core/utils/custom_exception.dart';

class CombinedCreditUsecase {

  final ProfileRepository profileRepository;

  CombinedCreditUsecase(this.profileRepository);

  Future<Either<CustomFailureException, CombinedCreditEntity>> profileCombinedCredit({required String userId}) async {
    return await profileRepository.combinedCredits(userId: userId);
  }

}

final profileCombinedCreditUseCaseProvider = Provider<CombinedCreditUsecase>((ref) {
  return CombinedCreditUsecase(ref.read(profileRepoProvider));
});