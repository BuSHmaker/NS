unit SelectSkladTara0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ActnList, Grids, DBGrids, RXDBCtrl;

type
  TfmSelectSkladTara = class(TForm)
    RxDBGrid1: TRxDBGrid;
    ActionList1: TActionList;
    Panel1: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type
  TRetSkladTara=record
   OtdelNo   : SmallInt;
   OtdelName : string;
end;

var
  fmSelectSkladTara: TfmSelectSkladTara;
  function SelectSkladTara:TRetSkladTara;
implementation

uses data;

{$R *.DFM}
function SelectSkladTara:TRetSkladTara;
begin
 Result.OtdelNo:=0;
 fmSelectSkladTara:=TfmSelectSkladTara.Create(Application);
 try
 with fmSelectSkladTara do
  begin
   dmDataModule.quSkladsTara.Open;
   RxDBGrid1.Col:=2;
   if fmSelectSkladTara.ShowModal=mrOk then
    begin
     Result.OtdelNo:=dmDataModule.quSkladsTaraOtdelNo.AsInteger;
     Result.OtdelName:=dmDataModule.quSkladsTaraNameOtdel.AsString;
    end;
  end;
 finally
 fmSelectSkladTara.Free;
 end;
end;

end.
