abstract class Produk {
  int? _id;
  String? _nama;
  double? _harga;

  Produk({id, nama, berat, harga}) {
    _id = id;
    _nama = nama;
    _harga = harga;
  }

  get getnama => _nama;
  get getid => _id;
  get getharga => _harga;

  set setnama(nama) => _nama = nama;
  set setid(id) => _id = id;
  set setharga(harga) => _harga = harga;
}
