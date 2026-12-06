mixin Diskon {
  double? _hargadiskon = 0;

  double hargaDiskon(int persen, double harga) {
    var hargadiskon = harga - (harga * persen / 100);
    return hargadiskon;
  }

  get gethargadiskon => _hargadiskon;
  set sethargadiskon(hargadiskon) => _hargadiskon = hargadiskon;
}
