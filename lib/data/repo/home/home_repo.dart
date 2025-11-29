import 'package:booking_saas/core/utils/method.dart';
import 'package:booking_saas/core/utils/url_container.dart';
import 'package:booking_saas/data/model/global/response_model/response_model.dart';
import 'package:booking_saas/data/services/api_service.dart';

class HomeRepo{

  ApiClient apiClient;
  HomeRepo({required this.apiClient});

  Future<ResponseModel> getData() async{
    String url = "${UrlContainer.baseUrl}${UrlContainer.homeEndPoint}";
    ResponseModel responseModel = await apiClient.request(url, Method.getMethod, null, passHeader: true);
    return responseModel;
  }

  Future<ResponseModel> getSearchDestinationData(String keywords, String pageNumber) async{
    String url = "${UrlContainer.baseUrl}${UrlContainer.searchDestinationEndPoint}?keywords=$keywords&page=$pageNumber";
    ResponseModel responseModel = await apiClient.request(url, Method.getMethod, null, passHeader: true);
    return responseModel;
  }

  Future<ResponseModel> getUserData() async {
    String url = '${UrlContainer.baseUrl}${UrlContainer.getProfileEndPoint}';
    ResponseModel responseModel = await apiClient.request(url, Method.getMethod, null, passHeader: true);
    return responseModel;
  }

}