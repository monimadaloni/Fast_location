import 'package:fast_location/src/http/app_http_client.dart';
import 'package:fast_location/src/modules/home/model/address_model.dart';

class AddressRepository {
  Future<AddressModel> getAddress(String cep) async {
    final response = await AppHttpClient.dio.get('$cep/json/');
    return AddressModel.fromMap(response.data);
  }
}
