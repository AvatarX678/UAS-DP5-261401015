program soal2;
const
max= 50;
var
data: array[1..MAX] of real;
  n, i, idxMax, idxMin: integer;
   rata: real;
   total: integer;
begin
  repeat
    write('Masukkan jumlah data suhu tubuh (1-', MAX, '): ');
    readln(n);
  until (n >= 1) and (n <= MAX);

for i := 1 to n do
  begin
    write('Data ke-', i, ': ');
    readln(data[i]);
  end;

  { hitung total, cari max dan min }
  total := 0;
  idxMax := 1;
  idxMin := 1;
  for i := 1 to n do
  begin
    if data[i] >= 37.5 then  total:= total+1;
    if data[i] > data[idxMax] then idxMax := i;
    if data[i] < data[idxMin] then idxMin := i;
  end;
  rata := total / n;

  writeln('jumlah pasien demam    : ', total);
  writeln('Rata-rata : ', rata:0:2);
  writeln('Maksimum  : ', data[idxMax]:0:2, ' (data ke-', idxMax, ')');
  writeln('Minimum   : ', data[idxMin]:0:2, ' (data ke-', idxMin, ')');
end.
