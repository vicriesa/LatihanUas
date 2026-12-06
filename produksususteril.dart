import 'diskon.dart';
import 'produk.dart';

class Produksususteril extends Produk with Diskon {
  String? _kemasan;

  Produksususteril({super.id, super.nama, super.harga, kemasan}) {
    _kemasan = kemasan;
  }

  get getkemasan => _kemasan;
  set setkemasan(kemasan) => _kemasan = kemasan;
}
