unit Appendix0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, RXDBCtrl, StdCtrls, Buttons, ExtCtrls, DB,
  DBTables, RxQuery;

type
  TfmAppendix = class(TForm)
    Panel3: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quAppendix: TRxQuery;
    quAppendixContractNo: TSmallintField;
    quAppendixAppendixNo: TSmallintField;
    quAppendixDateAppendix: TDateTimeField;
    dsAppendix: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type
 TRetAppendix=record
  AppendixNo  :SmallInt;
  AppendixDate:string;
end;

var
  fmAppendix: TfmAppendix;
  function LoadAppendix(ContractNo: integer): TRetAppendix;

implementation

{$R *.dfm}
function LoadAppendix(ContractNo: integer): TRetAppendix;
begin
 Result.AppendixNo:=-1;
 Result.AppendixDate:='';
 fmAppendix:=TfmAppendix.Create(Application);

 try
 fmAppendix.quAppendix.ParamByName('ContractNo').AsInteger:=ContractNo;
 fmAppendix.quAppendix.Open;
 if fmAppendix.ShowModal=mrOk then
  begin
   Result.AppendixNo :=fmAppendix.quAppendixAppendixNo.AsInteger;
   Result.AppendixDate:=fmAppendix.quAppendixDateAppendix.AsString;
  end;

 finally
 fmAppendix.quAppendix.Close;
 fmAppendix.Free;
 end;
end;

end.
