program Soal2_Array;


uses crt;

const
  MAKS = 30;

var
  data: array[1..MAKS] of integer;   
  n, i: integer;
  total: longint;
  rata: real;
  maks, min: integer;
  idxMaks, idxMin: integer;

begin
  clrscr;
  writeln('=== PROGRAM ARRAY SATU DIMENSI ===');
  writeln;

 
  repeat
    write('Jumlah data (1 - ', MAKS, '): ');
    readln(n);
    if (n < 1) or (n > MAKS) then
      writeln('  Jumlah tidak valid! Ulangi.');
  until (n >= 1) and (n <= MAKS);
  writeln;

 
  for i := 1 to n do
  begin
    write('Data ke-', i, ' : ');
    readln(data[i]);
  end;
  writeln;


  writeln('--- Data yang dimasukkan ---');
  for i := 1 to n do
    writeln('data[', i, '] = ', data[i]);
  writeln;


  total := 0;
  for i := 1 to n do
    total := total + data[i];


  rata := total / n;

}
  maks := data[1];
  min := data[1];
  idxMaks := 1;
  idxMin := 1;
  for i := 2 to n do
  begin
    if data[i] > maks then
    begin
      maks := data[i];
      idxMaks := i;
    end;
    if data[i] < min then
    begin
      min := data[i];
      idxMin := i;
    end;
  end;

  writeln('--- Hasil ---');
  writeln('Total        : ', total);
  writeln('Rata-rata    : ', rata:0:2);
  writeln('Nilai maks   : ', maks, ' (indeks ke-', idxMaks, ')');
  writeln('Nilai min    : ', min, ' (indeks ke-', idxMin, ')');

  writeln;
  writeln('Tekan ENTER untuk keluar...');
  readln;
end.
