import 'package:fast_location/src/modules/home/model/address_model.dart';
import 'package:fast_location/src/shared/storage/app_storage.dart';

class LocalAddressRepository {
  Future<void> saveAddress(AddressModel address) async {
    await AppStorage.box.add(address);
  }

  List<AddressModel> getAddresses() {
    return AppStorage.box.values.cast<AddressModel>().toList();
  }
}
