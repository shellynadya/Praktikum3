class Mobil {
  String merk;
  String warna;
  int kecepatan;

  Mobil(this.merk, this.warna, this.kecepatan);

  void jalan() {
    print("Mobil $merk melaju dengan kecepatan $kecepatan km/jam");
  }

  // a. Method ubahKecepatan(int nilai)
  void ubahKecepatan(int nilai) {
    if (nilai >= 0) {
      kecepatan = nilai;
      print("Kecepatan diubah menjadi $kecepatan km/jam");
    } else {
      print("Error: Nilai kecepatan tidak boleh negatif!");
    }
  }

  // b. Method berhenti()
  void berhenti() {
    kecepatan = 0;
    print("Mobil berhenti.");
  }
}

void main() {
  // c. Buat 2 objek dan uji
  var m1 = Mobil("Toyota", "Merah", 50);
  var m2 = Mobil("Honda", "Hitam", 80);

  m1.jalan();
  m1.ubahKecepatan(70);
  m1.ubahKecepatan(-10);
  m1.berhenti();

  print("");

  m2.jalan();
  m2.ubahKecepatan(100);
  m2.berhenti();
}
