unit SelectSklad0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ActnList, Grids, DBGrids, RXDBCtrl;

type
  TfmSelectSklad = class(TForm)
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
  TRetSklad=record
   SkladNo   : SmallInt;
   SkladName : string;
end;

var
  fmSelectSklad: TfmSelectSklad;
  function SelectSklad:TRetSklad;
implementation

uses data;

{$R *.DFM}
function SelectSklad:TRetSklad;
begin
 Result.SkladNo := 0;
 fmSelectSklad:=TfmSelectSklad.Create(Application);
 try
 with fmSelectSklad do
  begin
   dmDataModule.quSkladsTovar.Open;
   RxDBGrid1.Col:=2;
   if fmSelectSklad.ShowModal=mrOk then
    begin
     Result.SkladNo:=dmDataModule.quSkladsTovarSkladNo.AsInteger;
     Result.SkladName:=dmDataModule.quSkladsTovarSkladName.AsString;
    end;
  end;
 finally
 fmSelectSklad.Free;
 end;
end;

end.
