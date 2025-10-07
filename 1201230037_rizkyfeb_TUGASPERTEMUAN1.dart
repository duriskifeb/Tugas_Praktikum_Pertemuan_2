import 'dart:io';

//Deklarasi class Mahasiswa
class Mahasiswa {
  String nim;
  String nama;
  String jurusan;

  Mahasiswa(this.nim, this.nama, this.jurusan);

  void tampilkan() {
    print("NIM: $nim | NAMA: $nama | JURUSAN: $jurusan");
  }
}

List<Mahasiswa> daftarMahasiswa = []; //data nya nnti di simapan dalam list ini!

//fungction addMahasiswa baru
void tambahMahasiswa() {
  clearScreen();
  print("=> TAMBAH MAHASISWA BARU <==");
  print("Masukkan NIM : ");
  String? nim = stdin.readLineSync();
  print("Masukkan Nama : ");
  String? nama = stdin.readLineSync();
  print("Masukkan Jurusan : ");
  String? Jurusan = stdin.readLineSync();

  if (nim != null &&
      nama != null &&
      Jurusan != null &&
      nim.isNotEmpty &&
      nama.isNotEmpty &&
      Jurusan.isNotEmpty) {
    // Cek apakah NIM sudah ada
    if (daftarMahasiswa.any((mhs) => mhs.nim == nim)) {
      print("MAHASISWA DENGAN NIM $nim SUDAH ADA. PENAMBAHAN DIBATALKAN.");
    } else {
      daftarMahasiswa.add(Mahasiswa(nim, nama, Jurusan));
      print("MAHASISWA BERHASIL DITAMBAHKAN!");
    }
  } else {
    print(
      "NIM, Nama, dan Jurusan tidak boleh kosong. Mahasiswa gagal ditambahkan.",
    );
  }
}

// tampilkan semua mahasiswa nya
void tampilkanSemuaMahasiswa() {
  clearScreen();
  print("=> TAMBAH MAHASISWA BARU <==");
  if (daftarMahasiswa.isEmpty) {
    print("belum ada data mahasiswa");
  } else {
    for (var mahasiswa in daftarMahasiswa) {
      mahasiswa.tampilkan();
    }
  }
}

//method cari mahasiswa()
void cariMahasiswa() {
  clearScreen();
  print("=> CARI MAHASISWA <==");
  String? nimCari = stdin.readLineSync();

  if (nimCari != null && nimCari.isNotEmpty) {
    try {
      Mahasiswa mahasiswa = daftarMahasiswa.firstWhere(
        (mhs) => mhs.nim == nimCari,
      );
      print("mahasiswa ditemukan");
      mahasiswa.tampilkan();
    } catch (e) {
      print("Mahasiswa dengan NIm $nimCari tidak ditemukan!");
    }
  } else {
    print("NIM Tidak Boleh Kosong!.");
  }
}

void hapusMahasiswa() {
  clearScreen();
  print("=> Hapus Mahasiswa <==");
  String? nimHapus = stdin.readLineSync();

  if (nimHapus != null && nimHapus.isNotEmpty) {
    int inisialLenght = daftarMahasiswa.length;
    daftarMahasiswa.removeWhere((mhs) => mhs.nim == nimHapus);

    if (daftarMahasiswa.length < inisialLenght) {
      print("Mahasiswa dengan NIM $nimHapus BERHASIL DI HAPUS!");
    } else {
      print("Mahasiswa dengan NIM $nimHapus TIDAK DITEMUKAN, HAPUS GAGAL!");
    }
  } else {
    print("NIM Tidak Boleh Kosong!.");
  }
}

//saya menambakan method clear screen agar kelihatan rapi!
void clearScreen() {
  Process.runSync('cls', [], runInShell: true);
}

//method maind
void main() {
  daftarMahasiswa.add(
    Mahasiswa("2311001", "Rizky Febriyanto", "Rekayasa Perangkat Lunak"),
  );

  String? pilihan;
  while (true) {
    clearScreen();
    print("=== SISTEM DATA MAHASISWA ===");
    print("1. Tambah Mahasiswa");
    print("2. Tampilkan Semua Mahasiswa");
    print("3. Cari Mahasiswa");
    print("4. Hapus Mahasiswa");
    print("5. Keluar");
    print("PILIH MENU : ");
    pilihan = stdin.readLineSync();

    clearScreen();

    if (pilihan == '1') {
      tambahMahasiswa();
    } else if (pilihan == '2') {
      tampilkanSemuaMahasiswa();
    } else if (pilihan == '3') {
      cariMahasiswa();
    } else if (pilihan == '4') {
      hapusMahasiswa();
    } else if (pilihan == '5') {
      print("PROGRAM SELESAI. TERIMA KASIH!");
      break; // 2. ...sampai bertemu perintah 'break' ini.
    } else {
      print("Pilihan tidak valid. Silakan coba lagi.");
    }

    // Bagian "Tekan Enter" tetap sama
    print("\nTekan Enter untuk kembali ke menu...");
    stdin.readLineSync();
  }
}
