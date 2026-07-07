unit Utils;
interface
uses Dialogs,SysUtils,Menus;
function IntToString(Value:LongInt):string;
function MonthToString(Value:integer;RodPad:boolean):string;
function QuarterToString(Value:integer;RodPad:boolean):string;
implementation
function IntToString(Value:LongInt):string;
var dig :array [1..7] of integer;
    i:integer;
    t,m:string;
begin
 Result:='';
 t:='тыс€ч ';
 m:='миллион ';
 if Value> 9999999 then
  begin
   Result:='******';
   exit;
  end;
 for i:=1 to 7 do
  begin
   dig[i]:=Value mod 10;
   Value:=Value div 10;
  end;
 case dig[7] of
  1:Result:=Result+'один миллион ';
  2:Result:=Result+'два миллиона ';
  3:Result:=Result+'три миллиона ';
  4:Result:=Result+'четыре миллиона ';
  5:Result:=Result+'п€ть миллионов ';
  6:Result:=Result+'шесть миллионов ';
  7:Result:=Result+'семь миллионов ';
  8:Result:=Result+'восемь миллионов ';
  9:Result:=Result+'дев€ть миллионов ';
 end;

 case dig[6] of
  1:Result:=Result+'сто ';
  2:Result:=Result+'двести ';
  3:Result:=Result+'триста ';
  4:Result:=Result+'четыреста ';
  5:Result:=Result+'п€тьсот ';
  6:Result:=Result+'шестьсот ';
  7:Result:=Result+'семьсот ';
  8:Result:=Result+'восемьсот ';
  9:Result:=Result+'дев€тьсот ';
 end;
 case dig[5] of
  1:begin
     case dig[4] of
      0:Result:=Result+'дес€ть ';
      1:Result:=Result+'одиннадцать ';
      2:Result:=Result+'двенадцать ';
      3:Result:=Result+'тринадцать ';
      4:Result:=Result+'четырнадцать ';
      5:Result:=Result+'п€тнадцать ';
      6:Result:=Result+'шестнадцать ';
      7:Result:=Result+'семнадцать ';
      8:Result:=Result+'восемнадцать ';
      9:Result:=Result+'дев€тнадцать ';
     end;
    end;
  2:Result:=Result+'двадцать ';
  3:Result:=Result+'тридцать ';
  4:Result:=Result+'сорок ';
  5:Result:=Result+'п€тьдес€т ';
  6:Result:=Result+'шестьдес€т ';
  7:Result:=Result+'семьдес€т ';
  8:Result:=Result+'восемьдес€т ';
  9:Result:=Result+'дев€носто ';
 end;
 if dig[5]<>1 then
  case dig[4] of
   1:begin
      Result:=Result+'одна ';
      t:='тыс€ча ';
     end;
   2:begin
      Result:=Result+'две ';
      t:='тыс€чи ';
     end;
   3:begin
      Result:=Result+'три ';
      t:='тыс€чи ';
     end;
   4:begin
      Result:=Result+'четыре ';
      t:='тыс€чи ';
     end;
   5:Result:=Result+'п€ть ';
   6:Result:=Result+'шесть ';
   7:Result:=Result+'семь ';
   8:Result:=Result+'восемь ';
   9:Result:=Result+'дев€ть ';
  end;
  if dig[7]+dig[6]+dig[5]+dig[4]>0 then Result:=Result+t;
//********************
 case dig[3] of
  1:Result:=Result+'сто ';
  2:Result:=Result+'двести ';
  3:Result:=Result+'триста ';
  4:Result:=Result+'четыреста ';
  5:Result:=Result+'п€тьсот ';
  6:Result:=Result+'шестьсот ';
  7:Result:=Result+'семьсот ';
  8:Result:=Result+'восемьсот ';
  9:Result:=Result+'дев€тьсот ';
 end;
 case dig[2] of
  1:begin
     case dig[1] of
      0:Result:=Result+'дес€ть ';
      1:Result:=Result+'одиннадцать ';
      2:Result:=Result+'двенадцать ';
      3:Result:=Result+'тринадцать ';
      4:Result:=Result+'четырнадцать ';
      5:Result:=Result+'п€тнадцать ';
      6:Result:=Result+'шестнадцать ';
      7:Result:=Result+'семнадцать ';
      8:Result:=Result+'восемнадцать ';
      9:Result:=Result+'дев€тнадцать ';
     end;
    end;
  2:Result:=Result+'двадцать ';
  3:Result:=Result+'тридцать ';
  4:Result:=Result+'сорок ';
  5:Result:=Result+'п€тьдес€т ';
  6:Result:=Result+'шестьдес€т ';
  7:Result:=Result+'семьдес€т ';
  8:Result:=Result+'восемьдес€т ';
  9:Result:=Result+'дев€носто ';
 end;
 if dig[2]<>1 then
  case dig[1] of
   1:Result:=Result+'одна ';
   2:Result:=Result+'две ';
   3:Result:=Result+'три ';
   4:Result:=Result+'четыре ';
   5:Result:=Result+'п€ть ';
   6:Result:=Result+'шесть ';
   7:Result:=Result+'семь ';
   8:Result:=Result+'восемь ';
   9:Result:=Result+'дев€ть ';
  end;
end;
function QuarterToString(Value:integer;RodPad:boolean):string;
begin
 Result:='';
 if RodPad then
  case Value of
   1:Result:='I квартала';
   2:Result:='II квартала';
   3:Result:='III квартала';
   4:Result:='IV квартала';
  end
 else
  case Value of
   1:Result:='I квартал';
   2:Result:='II квартал';
   3:Result:='III квартал';
   4:Result:='IV квартал';
  end;
end;
function MonthToString(Value:integer;RodPad:boolean):string;
begin
 Result:='';
 if RodPad then
  case Value of
   1:Result:='€нвар€';
   2:Result:='феврал€';
   3:Result:='марта';
   4:Result:='апрел€';
   5:Result:='ма€';
   6:Result:='июн€';
   7:Result:='июл€';
   8:Result:='августа';
   9:Result:='сент€бр€';
  10:Result:='окт€бр€';
  11:Result:='но€бр€';
  12:Result:='декабр€';
  end
 else
  case Value of
   1:Result:='€нварь';
   2:Result:='февраль';
   3:Result:='март';
   4:Result:='апрель';
   5:Result:='май';
   6:Result:='июнь';
   7:Result:='июль';
   8:Result:='август';
   9:Result:='сент€брь';
  10:Result:='окт€брь';
  11:Result:='но€брь';
  12:Result:='декабрь';
  end;
end;
end.
