import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Katalog menyimpan semua objek produk yang ditambahkan selama program berjalan.
List<Produk> katalog = [];
// Nomor ID diberikan ke produk baru dan bertambah setelah produk berhasil dibuat.
int nomor = 1;

// Titik awal program: tampilkan menu berulang kali dan jalankan pilihan pengguna.
void main() {
  while (true) {
    // Langkah 1: tampilkan pilihan menu dan baca masukan pengguna.
    tampilmenu();
    stdout.write('Pilih menu: ');
    String? pilihan = stdin.readLineSync();

    // Langkah 2: arahkan pilihan ke proses tambah, lihat, atau hapus produk.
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
    // Setelah proses pilihan selesai, while kembali menampilkan menu.
    // Perulangan belum memiliki menu keluar, sehingga program terus berjalan.
  }
}

// Menampilkan pilihan yang dapat dijalankan dari menu utama.
void tampilmenu() {
  print('\n--Supermarket Apa Adanya--');
  print('====================================');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print('====================================');
}

// Alur tambah: pilih jenis, isi data, buat objek, lalu simpan ke katalog.
void tambahproduk() {
  // Langkah 1: tentukan jenis produk yang akan dibuat.
  print('\n1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih jenis produk: ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // Langkah 2a: untuk susu steril, masukkan nama dan harga produk.
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    // Langkah 3a: pilih kemasan dan ubah pilihan angka menjadi nama kemasan.
    print('Kemasan: 1. Kaca / 2. Kaleng');
    stdout.write('Pilih kemasan: ');
    String? pilihKemasan = stdin.readLineSync();
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    // Langkah 4a: tanyakan diskon; jika ada, baca persentasenya.
    stdout.write('Apakah ada diskon? (ya/tidak): ');
    String? adaDiskon = stdin.readLineSync();
    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Persentase diskon (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    // Langkah 5a: buat objek susu steril dengan ID dan data yang sudah diinput.
    var produk = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Langkah 6a: hitung dan simpan harga diskon jika persentasenya lebih dari 0.
    if (persen > 0) {
      produk.sethargadiskon = produk.hargaDiskon(persen, harga);
    }

    // Langkah 7a: simpan objek susu steril ke katalog.
    katalog.add(produk);
  } else if (jenis == '2') {
    // Langkah 2b: untuk susu UHT, masukkan nama, harga, dan rasa produk.
    stdout.write('Nama Produk: ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Harga Produk: ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;
    stdout.write('Rasa Produk: ');
    String rasa = stdin.readLineSync() ?? '';

    // Langkah 3b: buat objek susu UHT lalu simpan ke katalog.
    var produk = Produksusuuht(id: nomor, nama: nama, harga: harga, rasa: rasa);

    katalog.add(produk);
  } else {
    // Pilihan jenis selain 1 atau 2 membatalkan proses tambah.
    print('Jenis produk tidak valid');
    return;
  }

  // Langkah terakhir: siapkan ID berikutnya dan beri tahu bahwa proses berhasil.
  nomor++;
  print('Produk berhasil ditambahkan');
}

// Alur lihat: validasi katalog, lalu tampilkan data setiap produk.
void lihatproduk() {
  // Langkah 1: jika katalog kosong, tampilkan pesan dan hentikan fungsi.
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  // Langkah 2: telusuri katalog dan siapkan nomor urut tampilan.
  // Tampilkan judul daftar; \n memberi satu baris kosong sebelumnya.
  print('\n=== Daftar Produk ===');
  // Nomor urut tampilan dimulai dari 1.
  int no = 1;
  // Ambil dan proses setiap produk yang tersimpan di katalog.
  for (var element in katalog) {
    // Periksa jenis produk agar atribut khususnya ikut ditampilkan.
    if (element is Produksususteril) {
      // Tampilkan harga diskon jika tersedia; jika tidak, tampilkan keterangannya.
      var diskon = element.gethargadiskon > 0
          ? element.gethargadiskon
          : 'Tidak ada Diskon';
      // Tampilkan data susu steril, termasuk kemasan dan diskon.
      print(
        '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | $diskon',
      );
    } else if (element is Produksusuuht) {
      // Tampilkan data susu UHT, termasuk rasa.
      print(
        '$no. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}',
      );
    }
    // Naikkan nomor untuk produk berikutnya.
    no++;
  }
}

// Alur hapus: tampilkan katalog, cari produk berdasarkan ID, lalu konfirmasi.
void hapusproduk() {
  // Langkah 1: tampilkan produk agar pengguna dapat melihat ID yang tersedia.
  lihatproduk();

  // Langkah 2: hentikan proses jika katalog kosong.
  if (katalog.isEmpty) return;

  // Langkah 3: minta ID produk yang ingin dihapus.
  stdout.write('Masukkan ID produk yang ingin dihapus: ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  // Langkah 4: cari posisi produk dengan mencocokkan ID, bukan nomor urut tampilan.
  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  // Langkah 5: jika ID tidak ditemukan, tampilkan pesan dan hentikan proses.
  if (index == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  // Langkah 6: minta konfirmasi sebelum menghapus produk yang ditemukan.
  stdout.write(
    'Apakah Anda yakin hapus produk ${katalog[index].getnama}? (ya/tidak): ',
  );
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi == 'ya') {
    // Langkah 7a: hapus produk dari katalog jika pengguna menyetujui.
    katalog.removeAt(index);
    print('Produk berhasil dihapus');
  } else {
    // Langkah 7b: katalog tetap sama jika pengguna tidak menyetujui.
    print('Produk tidak jadi dihapus');
  }
}
