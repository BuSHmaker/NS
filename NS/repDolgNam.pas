unit repDolgNam;

interface

uses Windows, SysUtils, Messages, Classes, Graphics, Controls,
  StdCtrls, ExtCtrls, Forms, Quickrpt, QRCtrls, Db, DBTables;

type
  TqrDolgNam = class(TQuickRep)
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRBand3: TQRBand;
    QRShape1: TQRShape;
    QRExpr1: TQRExpr;
    QRLabel6: TQRLabel;
    QRDBText5: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRDBText7: TQRDBText;
    QRLabel9: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel11: TQRLabel;
    QRDBText8: TQRDBText;
    QRLabel13: TQRLabel;
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRLabel11Print(sender: TObject; var Value: String);
  private

  public

  end;

var
  qrDolgNam: TqrDolgNam;

implementation

uses DolgNam;

{$R *.DFM}

procedure TqrDolgNam.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
var Srok:double;
begin
 QRDBText1.Font.Color:=clBlack;
 if fmDolgNam.quDolgDolg.AsFloat>0 then
 begin
  Srok:=Date-fmDolgNam.quDolgMinDate.AsDateTime;
  if Srok>0 then QRDBText1.Font.Color:=clBlue;
  if Srok>3 then QRDBText1.Font.Color:=clRed;
 end;
end;

procedure TqrDolgNam.QRLabel11Print(sender: TObject; var Value: String);
begin
 if fmDolgNam.quDolgDolg.AsFloat>0 then
  begin
   if fmDolgNam.quDolgPSrok.AsInteger>3 then Value:='! !'
   else
    if fmDolgNam.quDolgPSrok.AsInteger>0 then Value:='!';
  end;
end;

end.
