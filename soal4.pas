program soal4;
const
max= 30;

type
Tpasien = record
nama: string;
konsultasi: real;
obat: real;
totalbayar: real;
end;

var
 n,i: integer;
 idpasien: array[1..MAX] of Tpasien;


begin
repeat
    write('Masukkan jumlah data pasien (1-', MAX, '): ');
    readln(n);
  until (n >= 1) and (n <= MAX);

  for i := 1 to n do
  begin
    write('masukkan namamu: ');
    readln(idpasien[i].nama);
    write('masukkan biaya konsultasi: ');
    readln(idpasien[i].konsultasi);
    write('masukkan biaya obat: ');
    readln(idpasien[i].obat);
    idpasien[i].totalbayar:= idpasien[i].konsultasi + idpasien[i].obat;
    writeln('tagihannya adalah:  ',idpasien[i].totalbayar:0:2);
  end;
   
end.