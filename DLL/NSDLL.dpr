library NSDLL;


uses
  SysUtils,
  Classes;

function Coder(Value:string):string;
var i:integer;
begin
 Result:='';
 for i:=1 to length(Value) do
 // if (i mod 2) =0 then
   Result:=Result+Chr(Ord(Value[i]) xor $A5);
end;

function GetGP():PChar; export; stdcall;
begin
 Result:=PChar(Coder('√â÷Õ¡√Œ–'));
end;

function GetGL():PChar; export; stdcall;
begin
 Result:=PChar(Coder('Ú ◊ŒÈ ¬ÃÀ'));
end;




exports  GetGP;
exports  GetGL;

begin
end.
