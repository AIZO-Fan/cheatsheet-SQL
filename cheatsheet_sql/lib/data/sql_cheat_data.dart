import 'package:wisata_candi/models/SqlCheat.dart';

var sqlCheatList = [
  SqlCheat(
    title: 'SELECT',
    subtitle: 'Querying Data',
    image: 'images/sql_select.png',
    description:
        'Perintah SELECT digunakan untuk mengambil (menampilkan) data dari satu atau lebih tabel dalam database. '
        'SELECT merupakan perintah SQL yang paling sering digunakan, baik untuk menampilkan seluruh data, '
        'data tertentu, maupun data yang telah difilter menggunakan kondisi tertentu.',
    example: '''
-- Menampilkan seluruh data dari tabel users
SELECT * FROM users;

-- Menampilkan kolom tertentu
SELECT name, email FROM users;

-- Menggunakan kondisi WHERE
SELECT * FROM users WHERE age > 18;

-- Mengurutkan data
SELECT * FROM users ORDER BY name ASC;

-- Membatasi jumlah data
SELECT * FROM users LIMIT 5;
''',
  ),

  SqlCheat(
    title: 'INSERT',
    subtitle: 'Insert Data',
    image: 'images/sql_insert.png',
    description:
        'INSERT digunakan untuk menambahkan data baru ke dalam sebuah tabel. '
        'Perintah ini biasanya digunakan saat pengguna melakukan pendaftaran, '
        'menyimpan data transaksi, atau memasukkan data awal ke dalam database.',
    example: '''
-- Menambahkan satu data ke tabel
INSERT INTO users (name, email, age)
VALUES ('Andi', 'andi@mail.com', 20);

-- Menambahkan banyak data sekaligus
INSERT INTO users (name, email, age) VALUES
('Budi', 'budi@mail.com', 25),
('Siti', 'siti@mail.com', 22);
''',
  ),

  SqlCheat(
    title: 'UPDATE',
    subtitle: 'Update Data',
    image: 'images/sql_update.png',
    description:
        'UPDATE digunakan untuk mengubah atau memperbarui data yang sudah ada di dalam tabel. '
        'Penggunaan klausa WHERE sangat disarankan agar perubahan data tidak terjadi pada seluruh baris.',
    example: '''
-- Mengubah satu kolom
UPDATE users
SET email = 'baru@mail.com'
WHERE id = 1;

-- Mengubah lebih dari satu kolom
UPDATE users
SET name = 'Andi Wijaya', age = 21
WHERE id = 1;
''',
  ),

  SqlCheat(
    title: 'DELETE',
    subtitle: 'Delete Data',
    image: 'images/sql_delete.png',
    description:
        'DELETE digunakan untuk menghapus data dari sebuah tabel. '
        'Penggunaan WHERE sangat penting untuk menghindari penghapusan seluruh data secara tidak sengaja.',
    example: '''
-- Menghapus satu data berdasarkan id
DELETE FROM users WHERE id = 1;

-- Menghapus data berdasarkan kondisi tertentu
DELETE FROM users WHERE age < 18;
''',
  ),

  SqlCheat(
    title: 'JOIN',
    subtitle: 'Combining Tables',
    image: 'images/sql_join.png',
    description:
        'JOIN digunakan untuk menggabungkan data dari dua atau lebih tabel berdasarkan kolom yang memiliki relasi. '
        'JOIN sangat umum digunakan dalam database relasional untuk mengambil data yang saling berhubungan.',
    example: '''
-- Menggabungkan tabel users dan orders
SELECT users.name, orders.total
FROM users
JOIN orders ON users.id = orders.user_id;

-- LEFT JOIN (menampilkan semua data dari tabel kiri)
SELECT users.name, orders.total
FROM users
LEFT JOIN orders ON users.id = orders.user_id;
''',
  ),

  SqlCheat(
    title: 'USER & PRIVILEGES',
    subtitle: 'Access Control',
    image: 'images/sql_user.png',
    description:
        'USER & PRIVILEGES digunakan untuk mengelola akun pengguna database dan mengatur hak aksesnya. '
        'Fitur ini penting untuk menjaga keamanan database dan membatasi akses pengguna sesuai peran.',
    example: '''
-- Membuat user baru
CREATE USER 'admin'@'localhost'
IDENTIFIED BY 'password';

-- Memberikan hak akses penuh
GRANT ALL PRIVILEGES ON db_name.* 
TO 'admin'@'localhost';

-- Mencabut hak akses
REVOKE ALL PRIVILEGES ON db_name.* 
FROM 'admin'@'localhost';
''',
  ),
];
