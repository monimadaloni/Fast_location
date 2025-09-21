import 'package:hive/hive.dart';

part 'address_model.g.dart';

@HiveType(typeId: 0)
class AddressModel extends HiveObject {
  @HiveField(0)
  String? cep;
  @HiveField(1)
  String? logradouro;
  @HiveField(2)
  String? complemento;
  @HiveField(3)
  String? bairro;
  @HiveField(4)
  String? localidade;
  @HiveField(5)
  String? uf;
  @HiveField(6)
  String? ibge;
  @HiveField(7)
  String? gia;
  @HiveField(8)
  String? ddd;
  @HiveField(9)
  String? siafi;

  AddressModel({
    this.cep,
    this.logradouro,
    this.complemento,
    this.bairro,
    this.localidade,
    this.uf,
    this.ibge,
    this.gia,
    this.ddd,
    this.siafi,
  });

  factory AddressModel.fromMap(Map<String, dynamic> map) {
    return AddressModel(
      cep: map['cep'],
      logradouro: map['logradouro'],
      complemento: map['complemento'],
      bairro: map['bairro'],
      localidade: map['localidade'],
      uf: map['uf'],
      ibge: map['ibge'],
      gia: map['gia'],
      ddd: map['ddd'],
      siafi: map['siafi'],
    );
  }
}
