import 'package:booking_saas/core/utils/method.dart';
import 'package:booking_saas/core/utils/url_container.dart';
import 'package:booking_saas/data/model/auth/sign_up_model/sign_up_model.dart';
import 'package:booking_saas/data/model/global/response_model/response_model.dart';
import 'package:booking_saas/data/services/api_service.dart';


class RegistrationRepo {
  ApiClient apiClient;

  RegistrationRepo({required this.apiClient});

  Future<ResponseModel> registerUser(SignUpModel model) async {

    final map = model.toMap();
    String url ='${UrlContainer.baseUrl}${UrlContainer.registrationEndPoint}';
    ResponseModel responseModel = await apiClient.request(url, Method.postMethod, map,passHeader: true,isOnlyAcceptType: true);

    return responseModel;
  }

}