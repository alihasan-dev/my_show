import 'package:riverpod/legacy.dart';
import 'package:riverpod/riverpod.dart';
import '../../domain/entities/profile_combine_credit_entity.dart';
import '../../../../core/utils/app_enums.dart';
import '../../../../core/utils/app_extension_method.dart';
import '../../../../features/profile/domain/entities/combined_credit_entity.dart';
import '../../../../features/profile/domain/usecases/combined_credit_usecase.dart';
class ProfileCombinedCreditNotifier extends StateNotifier<AsyncValue<CombineCreditEntity>> {

  final CombinedCreditUsecase profileCombinedCreditUseCase;
  List<CastCrewEntity> castEntityList = [];
  List<CastCrewEntity> crewEntityList = [];

  ProfileCombinedCreditNotifier(this.profileCombinedCreditUseCase) : super(AsyncValue.loading());

  Future<void> getProfileCombinedCredit({required String userId, ProfileCombinedCreditType type = ProfileCombinedCreditType.all}) async {
    final result = await profileCombinedCreditUseCase.profileCombinedCredit(userId: userId);
    result.fold(
      (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
      (provider) {
        castEntityList.clear();
        crewEntityList.clear();
        castEntityList.addAll(provider.castEntity ?? []);
        crewEntityList.addAll(provider.crewEntity ?? []);
      },
    );
    if (castEntityList.isEmpty && crewEntityList.isEmpty) {
      state = AsyncValue.error('Unable to fetch the combine credit', StackTrace.current); 
    } else {
      _setCombinedCredit();
    }
  }

  void filterCombinedCredit({ProfileCombinedCreditType type = ProfileCombinedCreditType.all}) { 
    _setCombinedCredit(type: type);
  }

  void _setCombinedCredit({ProfileCombinedCreditType type = ProfileCombinedCreditType.all}) {
    if (castEntityList.isNotEmpty && crewEntityList.isNotEmpty) {
      final map = <String, List<CastCrewEntity>>{};
      for (final item in castEntityList) {
        final mediaType = item.mediaType ?? '';

        if (type == ProfileCombinedCreditType.movie && mediaType == 'tv') continue;

        if (type == ProfileCombinedCreditType.tv && mediaType == 'movie') continue;

        final date = (item.releaseDate ?? '');
        if (date.isBlank || date.length < 4) {
          if (map['NA'] == null) {
            map['NA'] = [item];
          } else {
            map['NA'] = [item, ...map['NA']!];
          }
          continue;
        }

        final year = date.substring(0, 4);
        if (map[year] == null) {
          map[year] = [item];
        } else {
          map[year] = [item, ...map[year]!];
        }
      }
      final profileCreditList = <ProfileCombinedCreditEntity>[];
      map.forEach((key, value) {
        profileCreditList.add(ProfileCombinedCreditEntity(
          year: key,
          totalCredit: value.length.toString(),
          castCrewEntity: value
        ));
      });
      profileCreditList.sort((a, b) => b.year.compareTo(a.year));
      state = AsyncValue.data(CombineCreditEntity(hide: castEntityList.isEmpty, profileCombinedCreditEntityList: profileCreditList));
    }
  }

}

final profileCombinedCreditProvider = StateNotifierProvider.autoDispose.family<ProfileCombinedCreditNotifier, AsyncValue<CombineCreditEntity>, String>((ref, userId) {
  return ProfileCombinedCreditNotifier(ref.read(profileCombinedCreditUseCaseProvider));
});

