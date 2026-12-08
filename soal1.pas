program perulangan_gabungan;

var
    i, angka, total: integer;

begin

    { Validasi input }
    repeat
        write('Masukkan batas angka (1-20): ');
        readln(angka);
    until (angka >= 1) and (angka <= 20);

      writeln('Deret angka:');

    total := 0;

    for i := 1 to angka do
    begin
        write(i, ' ');
        total := total + i;
    end;


end.    