import 'package:booking_saas/core/utils/method.dart';
import 'package:booking_saas/core/utils/my_strings.dart';
import 'package:booking_saas/core/utils/url_container.dart';
import 'package:booking_saas/data/model/global/response_model/response_model.dart';
import 'package:booking_saas/data/services/api_service.dart';


class GeneralSettingRepo {

  ApiClient apiClient;
  GeneralSettingRepo({required this.apiClient});

  Future<dynamic> getGeneralSetting() async {
    String url='${UrlContainer.baseUrl}${UrlContainer.generalSettingEndPoint}';
    ResponseModel response= await apiClient.request(url,Method.getMethod, null,passHeader: false);
    return response;
  }

  Future<dynamic> getLanguage(String languageCode) async {
    try{

      String url='${UrlContainer.baseUrl}${UrlContainer.languageUrl}$languageCode';
      ResponseModel response= await apiClient.request(url,Method.getMethod, null,passHeader: false);
      return response;

    }catch(e){
      return ResponseModel(false, MyStrings.somethingWentWrong, 300, '');
    }
  }
}
