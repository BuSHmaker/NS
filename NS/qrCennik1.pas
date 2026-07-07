unit qrCennik1;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrCennikOtdel_1 = class(TQuickRep)
    QRBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    quWork: TQuery;
    QRDBText3: TQRDBText;
    QRLabel6: TQRLabel;
    QRLabel1: TQRLabel;
    QRDBText4: TQRDBText;
    QRLabel7: TQRLabel;
    QRDBText5: TQRDBText;
    procedure QRBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel6Print(sender: TObject; var Value: String);
  private
  public
    PrintAll:boolean;

  end;

var
  qrCennikOtdel_1: TqrCennikOtdel_1;

implementation

uses  Data, Cennik0;

{$R *.DFM}

procedure TqrCennikOtdel_1.QRBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var
 FSize:TSize;
begin
 if qrCennikOtdel_1.PrintAll then
  PrintBand:=True
 else
  PrintBand:=fmCennikOtdel.RxDBGrid1.SelectedRows.CurrentRowSelected;
 if PrintBand then
  begin
   GetTextExtentPoint32(qrCennikOtdel_1.Canvas.Handle,
                        PChar(fmCennikOtdel.quOstatokNameTovar.AsString),
                        Length(fmCennikOtdel.quOstatokNameTovar.AsString),
                        FSize);
   if FSize.cx>=145 then
    QRDBText1.Font.Size:=14
   else
    QRDBText1.Font.Size:=16;
   //QRLabel3.Caption:=IntToStr(FSize.cx);
  end;
end;

procedure TqrCennikOtdel_1.QRLabel6Print(sender: TObject;
  var Value: String);
begin
 if fmCennikOtdel.quOstatokTip.AsInteger=2 then
  Value:=format('%.2f',[fmCennikOtdel.quOstatokSurPrice0.AsFloat])
 else
  Value:='';
end;

end.
