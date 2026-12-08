program Soal4_Record;

uses crt;

const
  MAKS = 50;

type

  TTiket = record
 kodebooking,namapenumpang : string;
 harga :longint;
 jumlahtiket: integer;
 totalbayar:longint;
   
  end;

var
  mhs: array[1..MAKS] of tiket;  
  totalNilai: real;



function BacaNilai(pesan: string): real;
var
  x: real;
begin
  repeat
    write(pesan);
    readln(x);
    if (x < 0) or (x > 100) then
      writeln('  Nilai harus 0 - 100!');
  until (x >= 0) and (x <= 100);
  BacaNilai := x;
end;

procedure InputMahasiswa(var m: penumpang);
begin
  write('  NIM    : ');
  readln(m.nim);
  write('  Nama   : ');
  readln(m.nama);


procedure TampilSatu(m: Mahasiswa);
begin
  writeln('kodeboking      : ', m.nim);
  writeln('Nama   : ', m.nama);
  writeln('Tujuan       : ', m.tugas:0:2);
  writeln('total      : ', m.uts:0:2);


begin
  clrscr;
  writeln('=== PROGRAM DATA (RECORD)');
  writeln;

  repeat
    write('Jumlahpenumpang (1 - ', MAKS, '): ');
    readln(n);
    if (n < 1) or (n > MAKS) then
      writeln('  Jumlah tidak valid!');
  until (n >= 1) and (n <= MAKS);
  writeln;


  for i := 1 to n do
  begin
    writeln('Data penumpang ke-', i);
    Inputpenumpang(TTiket[i]);
    writeln;
  end;

  writeln('--- Detail Data ---');
  for i := 1 to n do
  begin
    writeln('[', i, ']');
    TampilSatu(mhs[i]);
    writeln;
  end;

  writeln('--- Tabel data---');
  writeln('No Namapenumpang         Nama                  Akhir   Grade');
  writeln('--------------------------------------------------');
  totalNilai := 0;
  terbaik := 1;
  for i := 1 to n do
 
  writeln;
  writeln('Tekan ENTER untuk keluar...');
  readln;
end.
