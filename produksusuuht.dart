import 'produk.dart';

class Produksusuuht extends Produk {
  String? _rasa;

  Produksusuuht({super.id, super.nama, super.harga, rasa}) {
    _rasa = rasa;
  }

  get getrasa => _rasa;
  set setrasa(rasa) => _rasa = rasa;
}
