
program STAYORA;

uses crt;

const
  MAX = 100;

type
  DataPemesanan = record
    nama: string;
    tipe: string;
    harga: longint;
    lama: integer;
    subtotal: longint;
    diskon: longint;
    pajak: longint;
    total: longint;
    bayar: longint;
    kembalian: longint;
  end;

var
  data: array[1..MAX] of DataPemesanan;
  jumlah, pilihan, i: integer;

procedure TampilKamar;
begin
  writeln('======================================');
  writeln('           PILIHAN KAMAR');
  writeln('======================================');
  writeln('1. Standard  - Rp250.000 / malam');
  writeln('2. Deluxe    - Rp400.000 / malam');
  writeln('3. Suite     - Rp750.000 / malam');
  writeln('======================================');
end;

function HitungTotal(harga: longint;
  lama: integer): longint;
var
  subtotal, diskon, pajak: longint;
begin
  subtotal := harga * lama;

  if lama >= 5 then
    diskon := subtotal * 10 div 100
  else
    diskon := 0;

  pajak := (subtotal - diskon) * 10 div 100;

  HitungTotal := subtotal - diskon + pajak;
end;

procedure PesanKamar;
var
  pilihKamar: integer;
begin
  clrscr;

  if jumlah >= MAX then
  begin
    writeln('Data pemesanan sudah penuh!');
    readln;
    exit;
  end;

  writeln('======================================');
  writeln('           PEMESANAN KAMAR');
  writeln('======================================');

  write('Nama pelanggan : ');
  readln(data[jumlah + 1].nama);

  TampilKamar;

  write('Pilih kamar (1-3): ');
  readln(pilihKamar);

  case pilihKamar of
    1:
    begin
      data[jumlah + 1].tipe := 'Standard';
      data[jumlah + 1].harga := 250000;
    end;

    2:
    begin
      data[jumlah + 1].tipe := 'Deluxe';
      data[jumlah + 1].harga := 400000;
    end;

    3:
    begin
      data[jumlah + 1].tipe := 'Suite';
      data[jumlah + 1].harga := 750000;
    end;
  else
    begin
      writeln('Pilihan kamar tidak valid!');
      readln;
      exit;
    end;
  end;

  write('Lama menginap (malam): ');
  readln(data[jumlah + 1].lama);

  if data[jumlah + 1].lama <= 0 then
  begin
    writeln('Lama menginap tidak valid!');
    readln;
    exit;
  end;

  data[jumlah + 1].subtotal :=
    data[jumlah + 1].harga *
    data[jumlah + 1].lama;

  if data[jumlah + 1].lama >= 5 then
    data[jumlah + 1].diskon :=
      data[jumlah + 1].subtotal * 10 div 100
  else
    data[jumlah + 1].diskon := 0;

  data[jumlah + 1].pajak :=
    (data[jumlah + 1].subtotal -
    data[jumlah + 1].diskon) * 10 div 100;

  data[jumlah + 1].total :=
    HitungTotal(data[jumlah + 1].harga,
    data[jumlah + 1].lama);

  writeln;
  writeln('Total pembayaran: Rp',
    data[jumlah + 1].total);

  write('Uang pembayaran: Rp');
  readln(data[jumlah + 1].bayar);

  while data[jumlah + 1].bayar <
    data[jumlah + 1].total do
  begin
    writeln('Uang pembayaran kurang!');
    write('Masukkan pembayaran kembali: Rp');
    readln(data[jumlah + 1].bayar);
  end;

  data[jumlah + 1].kembalian :=
    data[jumlah + 1].bayar -
    data[jumlah + 1].total;

  jumlah := jumlah + 1;

  writeln;
  writeln('======================================');
  writeln('        PEMESANAN BERHASIL!');
  writeln('======================================');
  writeln('Nama      : ', data[jumlah].nama);
  writeln('Kamar     : ', data[jumlah].tipe);
  writeln('Total     : Rp', data[jumlah].total);
  writeln('Kembalian : Rp', data[jumlah].kembalian);
  writeln('======================================');

  writeln('Tekan ENTER untuk kembali...');
  readln;
end;

procedure LihatPemesanan;
begin
  clrscr;

  writeln('======================================');
  writeln('           DATA PEMESANAN');
  writeln('======================================');

  if jumlah = 0 then
    writeln('Belum ada pemesanan.')
  else
  begin
    for i := 1 to jumlah do
    begin
      writeln;
      writeln('Pemesanan ke-', i);
      writeln('Nama       : ', data[i].nama);
      writeln('Tipe kamar : ', data[i].tipe);
      writeln('Harga      : Rp', data[i].harga);
      writeln('Lama inap  : ', data[i].lama, ' malam');
      writeln('Subtotal   : Rp', data[i].subtotal);
      writeln('Diskon     : Rp', data[i].diskon);
      writeln('Pajak      : Rp', data[i].pajak);
      writeln('Total      : Rp', data[i].total);
    end;
  end;

  writeln;
  writeln('Tekan ENTER untuk kembali...');
  readln;
end;

procedure CariPelanggan;
var
  cari: string;
  ditemukan: boolean;
begin
  clrscr;

  ditemukan := false;

  writeln('======================================');
  writeln('           CARI PELANGGAN');
  writeln('======================================');

  write('Masukkan nama pelanggan: ');
  readln(cari);

  for i := 1 to jumlah do
  begin
    if data[i].nama = cari then
    begin
      ditemukan := true;

      writeln;
      writeln('Data pelanggan ditemukan!');
      writeln('Nama       : ', data[i].nama);
      writeln('Tipe kamar : ', data[i].tipe);
      writeln('Lama inap  : ', data[i].lama, ' malam');
      writeln('Total      : Rp', data[i].total);
    end;
  end;

  if ditemukan = false then
    writeln('Data pelanggan tidak ditemukan.');

  readln;
end;

begin
  jumlah := 0;

  repeat
    clrscr;

    writeln('======================================');
    writeln('              STAYORA');
    writeln('      HOTEL BOOKING MANAGEMENT');
    writeln('======================================');
    writeln('1. Pesan Kamar');
    writeln('2. Lihat Tipe Kamar');
    writeln('3. Lihat Data Pemesanan');
    writeln('4. Cari Data Pelanggan');
    writeln('5. Keluar');
    writeln('======================================');

    write('Masukkan pilihan menu: ');
    readln(pilihan);

    case pilihan of
      1: PesanKamar;

      2:
      begin
        clrscr;
        TampilKamar;
        readln;
      end;

      3: LihatPemesanan;

      4: CariPelanggan;

      5:
      begin
        writeln('Terima kasih telah menggunakan STAYORA!');
        readln;
      end;

    else
      begin
        writeln('Pilihan tidak tersedia!');
        readln;
      end;
    end;

  until pilihan = 5;
end.
