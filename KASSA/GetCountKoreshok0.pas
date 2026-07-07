unit GetCountKoreshok0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, RXCtrls, Mask, ToolEdit, CurrEdit;

type
  TfmGetCountKoreshok = class(TForm)
    RxCalcEdit1: TRxCalcEdit;
    RxLabel1: TRxLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmGetCountKoreshok: TfmGetCountKoreshok;
function GetCountKoreshkov:integer;
implementation

{$R *.DFM}
function GetCountKoreshkov:integer;
begin
Result := 0;
  fmGetCountKoreshok:= TfmGetCountKoreshok.Create(Application);
  try
   if fmGetCountKoreshok.ShowModal = mrOk then
       Result := Round(fmGetCountKoreshok.RxCalcEdit1.Value);
  finally
   fmGetCountKoreshok.Free;
  end;
end;
end.
