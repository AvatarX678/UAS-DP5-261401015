program soal4;
var
massatubuh: real;
ceksuhutubuh:string;
kebutuhanair:real;
pilihan:integer;
beratbadan,tinggibadan,suhutubuh: real;

begin
 write('masukkan berat badan: ');
 readln(beratbadan);
 write('masukkan suhu tubuh: ');
 readln(suhutubuh);
 write('masukkan tinggi badan: ');
 readln(tinggibadan);

 repeat
    writeln;
    writeln('===== MENU=====');
    writeln('1. HITUNG MASA TUBUH');
    writeln('2. CEK SUHU TUBUH');
    writeln('3. CEK KEBUTUHAN AIR');
    writeln('4. KELUAR');
    write('Pilihan: ');
    readln(pilihan);

    case pilihan of
    1: begin
       massatubuh:= beratbadan/(tinggibadan*tinggibadan);
       writeln('masssa tubuhmu adalah: ',massatubuh:0:2);
       end;
    2: begin
        if suhutubuh >= 37.5 then
           begin
            ceksuhutubuh:= 'kamu demam';
            end
        else
         begin
          ceksuhutubuh:=' suhu tubuhmu normal';
         end;

         writeln(ceksuhutubuh);
        end;
    3: begin
        kebutuhanair:= beratbadan*30;
        writeln('kebutuhan air perhari mu adalah: ', kebutuhanair:0:2);
       end;
    4: writeln('terimakasih');

  else
   begin
   writeln('pilihan tidak ada');
   end;
end;
until pilihan = 4;
end.
       
