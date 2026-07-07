unit qrOstatokZerro0;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, QRExport;

type
  TqrOstatokZerro = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand3: TQRBand;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText6: TQRDBText;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText7: TQRDBText;
    QRBand4: TQRBand;
    QRLabel17: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel18: TQRLabel;
    QRExpr2: TQRExpr;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRExpr3: TQRExpr;
    QRTextFilter1: TQRTextFilter;
    QRHTMLFilter1: TQRHTMLFilter;
    QRDBText8: TQRDBText;
    QRLabel21: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel6Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrOstatokZerro: TqrOstatokZerro;

implementation

uses Ostatok3;

{$R *.DFM}

procedure TqrOstatokZerro.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
 PrintBand:=fmOstatok3.RxDBGrid1.SelectedRows.CurrentRowSelected or
            (fmOstatok3.spOstatokAndSaleKolZak.AsFloat<>0);
end;

procedure TqrOstatokZerro.QRLabel6Print(sender: TObject;
  var Value: String);
begin
 if fmOstatok3.spOstatokAndSaleKolZak.AsCurrency<>0 then
  Value:=format('%.0f',[fmOstatok3.spOstatokAndSaleKolZak.AsCurrency]);
end;

end.
