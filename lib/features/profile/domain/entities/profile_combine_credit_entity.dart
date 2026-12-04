import 'package:my_show/features/profile/domain/entities/combined_credit_entity.dart';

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