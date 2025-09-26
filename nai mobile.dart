import 'dart:io';

// List global untuk menyimpan data mahasiswa. Setiap mahasiswa adalah sebuah Map.
List<Map<String, String>> dataMahasiswa = [];
const int MINIMAL_DATA = 10;

void main() {
  menuProgram();
}

// ===================================
// FUNGSI UTAMA PROGRAM (MENU)
// ===================================

void menuProgram() {
  while (true) {
    print('\n==================================');
    print(' PROGRAM DATA MAHASISWA (MIN. 10) ');
    print(' Status: Sudah ada ${dataMahasiswa.length} dari $MINIMAL_DATA data');
    print('==================================');

    // Tampilkan opsi yang tersedia berdasarkan status jumlah data
    if (dataMahasiswa.length < MINIMAL_DATA) {
        print('Entry data harus mencapai minimal $MINIMAL_DATA untuk membuka fitur pencarian.');
        print('1. Entry Data Mahasiswa');
        print('4. Keluar');
    } else {
        print('1. Entry Data Mahasiswa (Tambahkan data lagi)');
        print('2. Cari & Tampilkan Detail Mahasiswa');
        print('3. Tampilkan Semua Data');
        print('4. Keluar');
    }
    
    stdout.write('Masukkan pilihan (1/2/3/4): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        entryDataMahasiswa();
        break;
      case '2':
        // Hanya izinkan pencarian jika data sudah minimal 10
        if (dataMahasiswa.length >= MINIMAL_DATA) {
            cariDanTampilkanMahasiswa();
        } else {
            print('Pilihan tidak tersedia. Data minimal belum tercapai.');
        }
        break;
      case '3':
        // Hanya izinkan tampilkan semua jika data sudah minimal 10
        if (dataMahasiswa.length >= MINIMAL_DATA) {
            tampilkanSemuaData();
        } else {
            print('Pilihan tidak tersedia. Data minimal belum tercapai.');
        }
        break;
      case '4':
        print('\nProgram selesai. Sampai jumpa! 👋');
        return;
      default:
        print('Pilihan tidak valid. Silakan coba lagi.');
    }
  }
}


void entryDataMahasiswa() {
  print('\n=== ENTRY DATA MAHASISWA ===');

  int dataDibutuhkan = MINIMAL_DATA - dataMahasiswa.length;
  if (dataDibutuhkan > 0) {
    print('Target: Minimal $MINIMAL_DATA data. Perlu input **${dataDibutuhkan} data** lagi.');
  } else {
    print('Target minimal $MINIMAL_DATA data sudah terpenuhi. Anda bisa menambah lagi.');
  }

  int jumlahInput = 0;
  while (true) {
    stdout.write('Berapa data mahasiswa yang ingin Anda masukkan sekarang? (Angka): ');
    String? input = stdin.readLineSync();
    try {
      jumlahInput = int.parse(input!);
      if (jumlahInput < 0) {
        print('Jumlah input tidak boleh negatif.');
      } else {
        break;
      }
    } catch (e) {
      print('Input tidak valid. Masukkan angka yang benar.');
    }
  }

  if (jumlahInput == 0) {
    print('Tidak ada data baru yang dimasukkan. Kembali ke menu.');
    return;
  }

  for (var i = 0; i < jumlahInput; i++) {
    print('\n--- Data Mahasiswa ke-${dataMahasiswa.length + 1} ---');

    // Input NIM dengan validasi kosong dan duplikasi
    String nim = '';
    while (nim.isEmpty) {
      stdout.write('NIM: ');
      nim = stdin.readLineSync() ?? '';
      if (nim.isEmpty) {
        print('NIM tidak boleh kosong.');
      } else if (dataMahasiswa.any((mhs) => mhs['NIM']!.toLowerCase() == nim.toLowerCase())) {
        print('NIM ini sudah ada dalam daftar. Mohon masukkan NIM yang berbeda.');
        nim = ''; // Reset nim untuk mengulang loop
      }
    }

    stdout.write('Nama Lengkap: ');
    String nama = stdin.readLineSync() ?? 'Data Kosong';

    stdout.write('Jurusan: ');
    String jurusan = stdin.readLineSync() ?? 'Data Kosong';

    Map<String, String> mahasiswa = {
      'NIM': nim,
      'Nama': nama.isNotEmpty ? nama : 'Data Kosong',
      'Jurusan': jurusan.isNotEmpty ? jurusan : 'Data Kosong',
    };

    dataMahasiswa.add(mahasiswa);
    print('Data berhasil ditambahkan! ✅');
  }
}



void cariDanTampilkanMahasiswa() {
  print('\n=== CARI DATA MAHASISWA ===');
  stdout.write('Masukkan **NIM** mahasiswa yang dicari: ');
  String? nimCari = stdin.readLineSync();

  if (nimCari == null || nimCari.isEmpty) {
    print('Input NIM tidak boleh kosong.');
    return;
  }

  try {
    // Mencari data menggunakan firstWhere. Perbandingan case-insensitive.
    Map<String, String> mahasiswaDitemukan = dataMahasiswa.firstWhere(
      (mhs) => mhs['NIM']!.toLowerCase() == nimCari.toLowerCase(),
    );

    print('\n--- DETAIL MAHASISWA DITEMUKAN ---');
    print('NIM    : ${mahasiswaDitemukan['NIM']}');
    print('Nama   : ${mahasiswaDitemukan['Nama']}');
    print('Jurusan: ${mahasiswaDitemukan['Jurusan']}');
  } catch (e) {
    // Menangkap error jika data tidak ditemukan
    print('\nMahasiswa dengan NIM "$nimCari" **tidak ditemukan**.');
  }
}




void tampilkanSemuaData() {
    print('\n--- Daftar Semua Data Mahasiswa (${dataMahasiswa.length} total) ---');
    for (var i = 0; i < dataMahasiswa.length; i++) {
        var mhs = dataMahasiswa[i];
        print('${i + 1}. NIM: ${mhs['NIM']}, Nama: ${mhs['Nama']}, Jurusan: ${mhs['Jurusan']}');
    }
}