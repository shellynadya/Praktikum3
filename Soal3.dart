// 1. Definisikan antarmuka Bottle menggunakan abstract class
abstract class Bottle {
  void open();
}

// 2. Buat kelas CokeBottle yang mengimplementasikan Bottle
class CokeBottle implements Bottle {
  // Constructor default
  CokeBottle();

  @override
  void open() {
    print("Coke bottle is opened");
  }

  // 4. Tambahkan factory constructor
  factory CokeBottle.create() {
    return CokeBottle();
  }
}

// 5. Jalankan di main
void main() {
  Bottle botol = CokeBottle.create();
  botol.open();
}

