unit SelectTipTara0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons, CheckLst;

type
  TfmSelectTipTara = class(TForm)
    CheckListBox1: TCheckListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmSelectTipTara: TfmSelectTipTara;

function SelectTipTara(Tips:string):string;
implementation

uses IUtils;

{$R *.dfm}
function SelectTipTara(Tips:string):string;
var arTipNo : TList;
    TipNo : ^Integer;
    i : integer;
begin
arTipNo := GetListFromString(Tips);
fmSelectTipTara := TfmSelectTipTara.Create(Application);
try
with  fmSelectTipTara do
 begin
 for i := 0 to arTipNo.Count-1 do
  begin
     TipNo := arTipNo[i];
     CheckListBox1.Checked[TipNo^-1] := True;
  end;
  if ShowModal = mrOK then
    begin
      Result := '(';
      for i := 0 to CheckListBox1.Count -1 do
        begin
          if CheckListBox1.Checked[i] then
           begin
            if Result <> '(' then Result := Result + ',';
            Result := Result + IntToStr(i+1);
           end;
        end;
      if Result = '(' then Result := '-1'
                      else Result := Result + ')'
    end
    else
      Result := '-1';
 end;
finally
  fmSelectTipTara.Free;
end;
end;

end.
