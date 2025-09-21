import 'package:fast_location/src/modules/home/model/address_model.dart';
import 'package:fast_location/src/modules/home/service/address_service.dart';
import 'package:mobx/mobx.dart';

part 'home_controller.g.dart';

class HomeController = _HomeControllerBase with _$HomeController;

abstract class _HomeControllerBase with Store {
  final AddressService _service = AddressService();

  @observable
  AddressModel? address;

  @observable
  bool isLoading = false;

  @action
  Future<void> getAddress(String cep) async {
    isLoading = true;
    try {
      address = await _service.getAddress(cep);
    } catch (e) {
      address = null;
    } finally {
      isLoading = false;
    }
  }
}
