program latihan;

var
  a, b, hasil: integer;

function hitungtotaltiket(harga:longint;jumlah :integer): integer;
begin
  hitungtotaltiket := x + y;
end;

procedure tampilkan(nilai: integer);
begin
  writeln('Hasil = ', nilai);
end;

begin
  write('Masukkan harga: ');
  readln(a);

  write('Masukkan jumlah: ');
  readln(b);

  hasil := hitungtotaltiket(a, b);
 if hasil >= 3 then
    writeln(hasil-10:2)
     
  tampilkan(hasil);
end.