program proyek2;
uses crt;
var
    arrjenis : array[1..100] of string;
    arrnominal : array[1..100] of real;
    arrKategori : array[1..100]of string;
    jumlahdata : integer;
    batasAnggaran : real;
    pilihanMenu : integer;
function hitungtotal(targetjenis :string): real;
var
    i : integer;
    total : real;
begin
    total := 0;
    for i := 1 to jumlahdata do
    begin
        if arrjenis[i] = targetjenis then
            total := total + arrnominal[i];
    end;
    hitungtotal := total;
end;
function hitungsaldo :real;
var
    masuk : real;
    keluar : real;
begin
  masuk  := HitungTotal('Pemasukan');   
  keluar := HitungTotal('Pengeluaran');
  HitungSaldo := masuk - keluar;       
end;
function sisaAnggaran: real;
var
    totalkeluar :real;
    sisa :real;
begin
    totalkeluar := hitungTotal('Pengeluaran');
    sisa := batasAnggaran-totalkeluar;
    sisaAnggaran := sisa;
end;
function hitungtotalkategori(targetKategori:string):real;
var
    i :integer;
    total :real;
begin
    total := 0;
    for i := 1 to jumlahData do 
    begin
    if arrKategori[i]=targetKategori then
    total := total + arrNominal[i];
    end;
    hitungtotalkategori := total;
end;
procedure TambahTransaksi;
var
    pilihanJenis : integer;
    inJenis : string;
    inKategori : string;
    inNominal : real;
begin
    clrscr;
    if jumlahData >= 100 then
    begin
        writeln('Penuh!'); readkey;
        exit;
    end;
    repeat
        writeln('1. Pemasukan/2. Pengeluaran (pilih 1/2)');
        readln(pilihanJenis); 
    until (pilihanJenis = 1) or (pilihanJenis = 2);
    case pilihanJenis of
        1 : inJenis := 'Pemasukan';
        2 : inJenis := 'Pengeluaran';
    end;
    write('Kategori :');
    readln(inKategori);
    repeat
        write('Jumlah transaksi :');
        readln(inNominal);
        if inNominal <= 0 then
            writeln('Angka yang anda input terlalu kecil! coba input ulang:');
    until inNominal > 0;
    if inJenis = 'Pengeluaran' then
    begin
        if inNominal > hitungsaldo then
        begin
            write('Saldo tidak mencukupi!');
            readkey; 
            exit;
        end;
        if inNominal > sisaAnggaran then
            writeln('Transaksi ini melebihi anggaran kamu!');
    end; 
    jumlahData := jumlahData + 1;
    arrjenis[jumlahData] := inJenis;
    arrKategori[jumlahData] := inKategori;
    arrnominal[jumlahData] := inNominal;
    write('Pencatatan berhasil dilakukan! Transaksi yang terjadi adalah :', inJenis, ' dengan nominal: ', inNominal:0:2); 
    readkey;
end;
procedure TampilkanRiwayat;
var
    i : integer;
begin
    clrscr;
    if jumlahData = 0 then
    begin
        write('Belum ada transaksi yang tercatat!');
    end
    else
    begin
        writeln('Nomor|Jenis|Kategori|Nominal');
        for i := 1 to jumlahData do 
        begin
            writeln(i,'|',arrjenis[i],'|' ,arrKategori[i],'|',arrnominal[i]:0:2);
        end;
    end;
    readkey;
end;
procedure tampilkanLaporan;
var
    cariKategori : string;
begin
    clrscr;
    writeln('Total Pemasukan anda adalah :',hitungTotal('Pemasukan'):0:2);
    writeln('Total Pengeluaran anda adalah :',hitungTotal('Pengeluaran'):0:2);
    writeln('Saldo Bersih saat ini adalah :',hitungsaldo:0:2);
    writeln('Sisa Kuota Anggaran anda adalah :',sisaAnggaran:0:2);
    if sisaAnggaran >=0 then
    begin
        writeln('Anggaran anda masih aman');
    end
    else
    begin
        writeln('Anda sudah Overbudget!');
    end;
    writeln;
    write('Masukkan nama kategori yang ingin dicek: ');
    readln(cariKategori);
    writeln('Total nominal untuk kategori ', cariKategori, ' adalah : ', hitungtotalkategori(cariKategori):0:2);
    readkey;
end;
begin
    jumlahData := 0;
    clrscr;
    repeat
        write('Masukkan batas anggaran bulanan Anda (Rp): ');
        readln(batasAnggaran);
        if batasAnggaran <= 0 then
            writeln('Batas anggaran harus lebih besar dari 0!');
    until batasAnggaran > 0;
    repeat
    clrscr;
    writeln ('1. Catat Transaksi Baru | 2. Lihat Riwayat Transaksi | 3. Laporan Ringkasan & Kategori | 4. Keluar ');
    readln(pilihanMenu);
    case pilihanMenu of
            1 : TambahTransaksi;
            2 : TampilkanRiwayat;
            3 : tampilkanLaporan;
            4 : begin
                    writeln('Terimakasih telah menggunakan program ini!');
                    readkey;
                end;
            else
            begin
                write('Input tidak valid!'); 
                readkey;
            end;
        end;
    until (pilihanMenu = 4);
end.