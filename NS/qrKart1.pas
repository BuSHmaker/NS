unit qrKart1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables, QrExpr,
  QRExport;

type
  TqrKartTovar = class(TQuickRep)
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRBand3: TQRBand;
    QRLabel8: TQRLabel;
    crKart: TQRCompositeReport;
    QRExpr1: TQRExpr;
    QRLabel7: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText6: TQRDBText;
    QRTextFilter1: TQRTextFilter;
    procedure crKartAddReports(Sender: TObject);
    procedure QuickRepBeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRExpr1Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrKartTovar: TqrKartTovar;
  procedure PrintKart;
implementation

uses Kart, qrKart2, qrKart3;

{$R *.DFM}
procedure PrintKart;
begin
 qrKartTovar:=TqrKartTovar.Create(Application);
 qrKartTovar2:=TqrKartTovar2.Create(Application);
 qrKartTovar3:=TqrKartTovar3.Create(Application);
 try
 with qrKartTovar do
  begin
  end;
 qrKartTovar.QRLabel7.Caption:=fmKart.Caption;
 qrKartTovar.crKart.Preview;
 finally
 qrKartTovar.Free;
 qrKartTovar2.Free;
 qrKartTovar3.Free;
 end;
end;

procedure TqrKartTovar.crKartAddReports(Sender: TObject);
begin
  with Sender as TQRCompositeReport do
  begin
   Reports.Add(qrKartTovar);
   Reports.Add(qrKartTovar2);
   Reports.Add(qrKartTovar3);
  end;
end;

procedure TqrKartTovar.QuickRepBeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
 fmKart.KolOstatokOut:=fmKart.KolOstatokIn;
 QRDBText2.Enabled:=False;
 QRLabel3.Enabled:=False;
 QRLabel9.Caption:=format('Остаток %s  %.3n',[DateToStr(fmKart.LastDatePere),fmKart.KolOstatokIn]);
end;

procedure TqrKartTovar.QRExpr1Print(sender: TObject; var Value: String);
begin
 if QRExpr1.Value.Kind<>resError then
  fmKart.KolOstatokOut:=fmKart.KolOstatokOut+QRExpr1.Value.dblResult;
end;

end.
