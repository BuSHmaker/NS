unit Supplier0;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, RxQuery, Grids, DBGrids, RXDBCtrl, StdCtrls,
  Buttons, ExtCtrls;

type
  TfmSupplier = class(TForm)
    Panel3: TPanel;
    bbOk: TBitBtn;
    bbCancel: TBitBtn;
    RxDBGrid1: TRxDBGrid;
    quSupplier: TRxQuery;
    dsSupplier: TDataSource;
    quSupplierContractNo: TSmallintField;
    quSupplierOKPO: TStringField;
    quSupplierNomContract: TStringField;
    quSupplierDateContract: TDateTimeField;
    quSupplierNameContract: TStringField;
    quSupplierName: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type
 TRetSupplier=record
  ContractNo  :SmallInt;
  Name:string;
end;
var
  fmSupplier: TfmSupplier;
  function LoadSupplier: TRetSupplier;
implementation

{$R *.dfm}
function LoadSupplier: TRetSupplier;
begin
 Result.ContractNo:=-1;
 Result.Name:='';
 fmSupplier:=TfmSupplier.Create(Application);

 try
 fmSupplier.quSupplier.Open;
 if fmSupplier.ShowModal=mrOk then
  begin
   Result.ContractNo:=fmSupplier.quSupplierContractNo.AsInteger;
   Result.Name:=fmSupplier.quSupplierName.AsString;
  end;

 finally
 fmSupplier.quSupplier.Close;
 fmSupplier.Free;
 end;
end;

end.
