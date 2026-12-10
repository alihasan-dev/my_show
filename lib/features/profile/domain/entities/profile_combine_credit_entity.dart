import '../../../../features/profile/domain/entities/combined_credit_entity.dart';
class ProfileCombinedCreditEntity {
  String year;
  String totalCredit;
  List<CastCrewEntity> castCrewEntity;

  ProfileCombinedCreditEntity({
    this.year = '',
    this.totalCredit = '',
    this.castCrewEntity = const []
  });
}

class CombineCreditEntity {
  bool hide;
  List<ProfileCombinedCreditEntity> profileCombinedCreditEntityList;

  CombineCreditEntity({
    this.hide = true,
    this.profileCombinedCreditEntityList = const []
  });
}