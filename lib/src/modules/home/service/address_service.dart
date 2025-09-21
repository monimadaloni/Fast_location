import 'package:fast_location/src/modules/home/model/address_model.dart';
import 'package:fast_location/src/modules/home/repositories/address_repository.dart';
import 'package:fast_location/src/modules/home/repositories/local_address_repository.dart';

class AddressService {
  final AddressRepository _repository = AddressRepository();
  final LocalAddressRepository _localRepository = LocalAddressRepository();

  Future<AddressModel> getAddress(String cep) async {
    final address = await _repository.getAddress(cep);
    if (address.cep != null) {
      await _localRepository.saveAddress(address);
    }
    return address;
  }
}
