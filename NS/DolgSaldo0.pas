unit DolgSaldo0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Grids, DBGrids, RXDBCtrl, Db, DBTables, RxQuery, StdCtrls,
  Buttons, ComCtrls;

type
  TfmDolgSaldo = class(TForm)
    RxDBGrid1: TRxDBGrid;
    Panel1: TPanel;
    bbExit: TBitBtn;
    HeaderControl1: THeaderControl;
    bbPrint: TBitBtn;
    spDolgSaldo: TStoredProc;
    spDolgSaldoPostNo: TSmallintField;
    spDolgSaldoSummaPrih: TBCDField;
    spDolgSaldoSummaPrihTara: TBCDField;
    spDolgSaldoSummaRash: TBCDField;
    spDolgSaldoSummaRashTara: TBCDField;
    spDolgSaldoSummaPrihPlat: TBCDField;
    spDolgSaldoSummaRashPlat: TBCDField;
    spDolgSaldoName: TStringField;
    dsDolgSaldo: TDataSource;
    spDolgSaldoSaldo: TBCDField;
    spDolgSaldoSaldoTara: TBCDField;
    procedure bbPrintClick(Sender: TObject);
    procedure spDolgSaldoCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmDolgSaldo: TfmDolgSaldo;
  procedure DolgSaldo;
implementation

uses qrDolgSaldo0;

{$R *.DFM}
procedure DolgSaldo;
begin
 fmDolgSaldo:=TfmDolgSaldo.Create(Application);
 Screen.Cursor:=crHourGlass;
 try
 fmDolgSaldo.spDolgSaldo.Open;
 Screen.Cursor:=crDefault;
 fmDolgSaldo.ShowModal;
 finally
 Screen.Cursor:=crDefault;
 fmDolgSaldo.spDolgSaldo.Close;
 fmDolgSaldo.Free;
 end;
end;

procedure TfmDolgSaldo.bbPrintClick(Sender: TObject);
begin
 qrDolgSaldo:=TqrDolgSaldo.Create(Application);
 try
 qrDolgSaldo.Preview;
 finally
 qrDolgSaldo.Free;
 end;
end;

procedure TfmDolgSaldo.spDolgSaldoCalcFields(DataSet: TDataSet);
begin
 spDolgSaldoSaldo.AsFloat:=spDolgSaldoSummaRash.AsFloat-
                          spDolgSaldoSummaPrih.AsFloat+
                          spDolgSaldoSummaRashPlat.AsFloat-
                          spDolgSaldoSummaPrihPlat.AsFloat;
 spDolgSaldoSaldoTara.AsFloat:=spDolgSaldoSummaRashTara.AsFloat-spDolgSaldoSummaPrihTara.AsFloat;

end;

end.
