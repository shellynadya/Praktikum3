// a. Jalankan kode A dan B, hasilnya sama.
//    Berikut versi dengan constructor (Kode B).

class Mahasiswa {
  String nama;
  int nim;
  String jurusan;

  // Constructor
  Mahasiswa(this.nama, this.nim, this.jurusan);

  // Method untuk menampilkan data
  void tampilkanData() {
    print("Nama    : $nama");
    print("NIM     : $nim");
    print("Jurusan : $jurusan");
  }
}

void main() {
  // b. Buat objek pertama
  var m1 = Mahasiswa("Budi", 12345, "SIKC");

  // Menampilkan hasil m1
  m1.tampilkanData();

  print(""); 
  // c. Tambahkan objek m2
  var m2 = Mahasiswa("Ani", 67890, "TI");

  // Menampilkan hasil m2
  m2.tampilkanData();

  print("");
  // d. Analisis:
  // Kode B lebih efisien karena:
  // - Menghindari atribut kosong (null safety)
  // - Objek langsung siap pakai
  // - Lebih rapi dan mudah digunakan untuk banyak data
}
