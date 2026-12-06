import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

List<Produk> katalog = [];
int nomor = 1;

void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu: ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid');
    }
  }
}

void tampilmenu() {
  print('\n--Supermarket Apa Adanya--');
  print('====================================');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print('====================================');
}

void tambahproduk() {
  print('\n1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih jenis produk: ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // 1. Input data dasar
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    // 2. Input kemasan, lalu ubah angka menjadi teks
    print('Kemasan: 1. Kaca / 2. Kaleng');
    stdout.write('Pilih kemasan: ');
    String? pilihKemasan = stdin.readLineSync();
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    // 3. Tanya diskon
    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String? adaDiskon = stdin.readLineSync();
    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Persentase diskon (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    // 4. Buat objek dengan ID otomatis
    var produk = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // 5. Hitung dan simpan harga diskon jika persen > 0
    if (persen > 0) {
      produk.sethargadiskon = produk.hargaDiskon(persen, harga);
    }

    // 6. Masukkan ke katalog
    katalog.add(produk);
  } else if (jenis == '2') {
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;
    stdout.write('Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    var produk = Produksusuuht(id: nomor, nama: nama, harga: harga, rasa: rasa);

    katalog.add(produk);
  } else {
    print('Jenis produk tidak valid');
    return;
  }

  nomor++;
  print('Produk berhasil ditambahkan');
}

//-----Fungsi untuk melihat daftar produk-----
void lihatproduk() {
  // 1. Validasi katalog kosong
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  // 2. Tampilkan semua produk, nomor urut mulai dari 1
  print('\n=== Daftar Produk ===');
  int no = 1;
  for (var element in katalog) {
    // 3. Cek tipe objek, lalu tampilkan sesuai jenisnya
    if (element is Produksususteril) {
      var diskon = element.gethargadiskon > 0
          ? element.gethargadiskon
          : 'Tidak ada Diskon';
      print(
        '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | $diskon',
      );
    } else if (element is Produksusuuht) {
      print(
        '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}',
      );
    }
    no++;
  }
}

void hapusproduk() {
  // 1. Tampilkan daftar dulu agar user tahu ID-nya
  lihatproduk();

  // 2. Proses hanya jalan jika katalog tidak kosong
  if (katalog.isEmpty) return;

  // 3. Minta ID yang ingin dihapus
  stdout.write('Masukkan ID produk yang ingin dihapus: ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  // 4. Cari berdasarkan getid (bukan berdasarkan indeks)
  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  // 5. ID tidak ditemukan
  if (index == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  // 6. Konfirmasi dengan menyebut nama produk
  stdout.write(
    'Apakah Anda yakin hapus produk ${katalog[index].getnama}? (ya/tidak): ',
  );
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}
