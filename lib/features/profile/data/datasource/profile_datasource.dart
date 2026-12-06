import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/utils/app_utils.dart';
import '../models/combine_credit_model.dart';
import '../models/external_id_model.dart';
import '../models/profile_details_model.dart';
import '../../../../core/network/dio_provider.dart';
import '../../../../core/utils/custom_exception.dart';
import '../../../../features/profile/data/models/movie_credit_model.dart';
abstract class ProfileDatasource {

  Future<MovieCreditModel> creditMovies({required String userId, required String type});
  Future<ProfileDetailsModel> profileDetails({required String userId});
  Future<ExternlIDModel> profileExternalIds({required String userId});
  Future<CombineCreditModel> profileCombinedCredit({required String userId});
}
class ProfileDatasourceImp implements ProfileDatasource {

  final Dio dioClient;

  ProfileDatasourceImp(this.dioClient);

  @override
  Future<MovieCreditModel> creditMovies({required String userId, required String type}) async {
    final response = await dioClient.get('/3/person/$userId/$type');
    if (response.statusCode == 200) {
      // return MovieCreditModel.fromJson(response.data);
      return await AppUtils.parseResponse(response.data, MovieCreditModel.fromJson);
    }
    throw CustomFailureException(message: 'Something went wrong');
  }
  

  @override
  Future<ProfileDetailsModel> profileDetails({required String userId}) async {
    final response = await dioClient.get('/3/person/$userId');
    if (response.statusCode == 200) {
      // return ProfileDetailsModel.fromJson(response.data);
      return await AppUtils.parseResponse(response.data, ProfileDetailsModel.fromJson);
    }
    throw CustomFailureException(message: 'Something went wrong');
  }

  @override
  Future<ExternlIDModel> profileExternalIds({required String userId}) async {
    final response = await dioClient.get('/3/person/$userId/external_ids');
    if (response.statusCode == 200) {
      // return ExternlIDModel.fromJson(response.data);
      return await AppUtils.parseResponse(response.data, ExternlIDModel.fromJson);
    }
    throw CustomFailureException(message: 'Something went wrong');
  }

  @override
  Future<CombineCreditModel> profileCombinedCredit({required String userId}) async {
    final response = await dioClient.get('/3/person/$userId/combined_credits');
    if (response.statusCode == 200) {
      // return CombineCreditModel.fromJson(response.data);
      return await AppUtils.parseResponse(response.data, CombineCreditModel.fromJson);
    }
    throw CustomFailureException(message: 'Something went wrong');
  }

}

final profileDataSourceProvider = Provider<ProfileDatasource>((ref) {
  final dioClient = ref.read(dioProvider);
  return ProfileDatasourceImp(dioClient);
});