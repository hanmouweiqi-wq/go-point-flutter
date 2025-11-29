import 'package:booking_saas/core/utils/method.dart';
import 'package:booking_saas/core/utils/url_container.dart';
import 'package:booking_saas/data/model/global/response_model/response_model.dart';
import 'package:booking_saas/data/services/api_service.dart';


class FilterPramRepo{

  ApiClient apiClient;
  FilterPramRepo({required this.apiClient});

  Future<ResponseModel> getData() async{
    String url = "${UrlContainer.baseUrl}${UrlContainer.filterPramEndPoint}";
    ResponseModel responseModel = await apiClient.request(url, Method.getMethod, null, passHeader: true);
    return responseModel;
  }

}