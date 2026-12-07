import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Katalog menyimpan semua objek produk yang ditambahkan selama program berjalan.
List<Produk> katalog = [];
// Nomor ID diberikan ke produk baru dan bertambah setelah produk berhasil dibuat.
int nomor = 1;
// Kasir yang sedang bertugas; diisi saat program dimulai atau saat ganti kasir.
String kasirAktif = '';

// Titik awal program: tampilkan menu berulang kali dan jalankan pilihan pengguna.
void main() {
  // Sebelum masuk menu, pengguna memilih kasir; pilihan 0 langsung keluar.
  if (!pilihkasir()) {
    print('Terima kasih, program selesai');
    return;
  }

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
      case '4':
        // Ganti kasir; pilihan 0 di sini hanya membatalkan, bukan keluar program.
        pilihkasir(awal: false);
        break;
      case '0':
        // Keluar dari program dengan menghentikan fungsi main.
        print('Terima kasih, program selesai');
        return;
      default:
        print('Pilihan tidak valid');
    }
    // Setelah proses pilihan selesai, while kembali menampilkan menu.
    // Perulangan berhenti hanya saat pengguna memilih menu 0 (Keluar).
  }
}

// Menampilkan pilihan yang dapat dijalankan dari menu utama.
void tampilmenu() {
  print('\n--Supermarket Apa Adanya--');
  print('Kasir aktif: $kasirAktif');
  print('====================================');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
  print('4. Ganti Kasir');
  print('0. Keluar');
  print('====================================');
}

// Memilih kasir yang bertugas. Mengembalikan true jika kasir dipilih,
// false jika pengguna memilih 0 (keluar saat awal, batal saat ganti kasir).
bool pilihkasir({bool awal = true}) {
  while (true) {
    print('\n--Pilih Kasir--');
    print('1. Kasir 1');
    print('2. Kasir 2');
    print(awal ? '0. Keluar' : '0. Batal');
    stdout.write('Pilih kasir: ');
    String? pilihan = stdin.readLineSync();

    if (pilihan == '1') {
      kasirAktif = 'Kasir 1';
      return true;
    } else if (pilihan == '2') {
      kasirAktif = 'Kasir 2';
      return true;
    } else if (pilihan == '0') {
      return false;
    }
    print('Pilihan tidak valid');
  }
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
  print('Produk berhasil ditambahkan oleh $kasirAktif');
}

// Alur lihat: validasi katalog, lalu tampilkan data setiap produk.
void lihatproduk() {
  // Langkah 1: jika katalog kosong, tampilkan pesan dan hentikan fungsi.
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  // Langkah 2: telusuri katalog dan siapkan nomor urut tampilan.
  print('\n=== Daftar Produk ===');
  int no = 1;
  for (var element in katalog) {
    // Langkah 3: periksa jenis objek agar atribut khususnya ikut ditampilkan.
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
