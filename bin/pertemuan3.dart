class Mahasiswa {
  // 1. Properti
  String nama = "Marsella Anatasa";
  String npm = "2428250035";
  int totalSks = 0;
  Map<String, String> daftarNilai = {};

  // 2. Constructor
  Mahasiswa(this.nama, this.npm, this.totalSks, this.daftarNilai);

  // 3. Method hitung IPK (rata-rata huruf saja, tanpa SKS)
  double hitungIPK() {
    double totalBobot = 0.0;
    double amount = 0;

    for (var nilaiHuruf in daftarNilai.values) {
      if (nilaiHuruf == "A") {
        totalBobot += 4;
      } else if (nilaiHuruf == "B") {
        totalBobot += 3;
      } else if (nilaiHuruf == "C") {
        totalBobot += 2;
      } else if (nilaiHuruf == "D") {
        totalBobot += 1;
      } else {
        totalBobot += 0;
      }
      amount += 1;
    }

    return amount > 0 ? totalBobot / amount : 0.0;
  }

  // 4. Method mendapatkan status akademik
  String getStatusAkademik() {
    double ipk = hitungIPK();
    if (ipk >= 3.5) {
      return "Cumlaude";
    } else if (ipk >= 3.0) {
      return "Sangat Baik";
    } else if (ipk >= 2.5) {
      return "Baik";
    } else if (ipk >= 2.0) {
      return "Cukup";
    } else {
      return "Kurang";
    }
  }

  // 5. Method untuk menampilkan seluruh informasi
  void tampilInfo() {
    print("Nama: $nama");
    print("NPM: $npm");
    print("Total SKS: $totalSks");
    print("Daftar Nilai: $daftarNilai");
    print("IPK: ${hitungIPK().toStringAsFixed(2)}");
    print("Status Akademik: ${getStatusAkademik()}");
  }
}

void main(List<String> arguments) {
  Map<String, String> nilai = {
    "Algoritma": "A",
    "Basis Data": "B",
    "Pemrograman": "C",
  };

  Mahasiswa mhs = Mahasiswa("Nick", "123456", 10, nilai);

  mhs.tampilInfo();
}
