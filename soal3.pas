program soal3;
var
isBPJS: char;
nama: string;
konsultasi,total,obat:longint;

function HitungTotalBiaya(konsultasi, obat: longint):longint;
begin
HitungTotalBiaya:= konsultasi+obat;
end;

procedure CetakTagihan(nama: string; total: longint; isBPJS: char);
begin
writeln('NAMA PASIEN: ', nama);
if (isBPJS = 'y') or (isBPJS= 'Y') then
begin
writeln('Biaya gratis karena bpjs');
end;
else
begin
writeln('TOTAL BIAYA: ', total)
end;
end;

begin
write('masukkan namamu: ');
readln(nama);
 write('masukkan biaya konsultasi: ');
 readln(konsultasi);
 write('masukkan biaya obat: ');
 readln(obat);
write('Apakah ada BPS (y/Y);  ');
readln(isBPJS);

total:= HitungTotalBiaya(konsultasi,obat);
CetakTagihan(nama,total,isBPJS);
end.
