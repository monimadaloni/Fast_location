import 'package:fast_location/src/modules/home/model/address_model.dart';
import 'package:fast_location/src/modules/home/repositories/local_address_repository.dart';
import 'package:mobx/mobx.dart';

part 'history_controller.g.dart';

class HistoryController = _HistoryControllerBase with _$HistoryController;

abstract class _HistoryControllerBase with Store {
  final LocalAddressRepository _localRepository = LocalAddressRepository();

  @observable
  ObservableList<AddressModel> history = ObservableList<AddressModel>();

  @action
  void loadHistory() {
    history = ObservableList.of(_localRepository.getAddresses().reversed);
  }
}
